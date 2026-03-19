//
//  HTTPClient.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 04/01/17.
//  Copyright © 2017 Taran. All rights reserved.
//

import Foundation
import Alamofire
import MobileCoreServices
import FirebaseAppCheck
import Firebase

typealias HttpClientSuccess = (Any?) -> ()
typealias HttpClientFailure = (String) -> ()

class HTTPClient {
    
      
    var uploadProgress:((Progress)->())? = nil
    
    func JSONObjectWithData(data: NSData) -> Any? {
        do { return try JSONSerialization.jsonObject(with: data as Data, options: []) }
        catch { return .none }
    }
    
    func postRequest(withApi api : Router  , success : @escaping HttpClientSuccess , failure : @escaping HttpClientFailure ){
        
        let params = api.parameters

        AppCheck.appCheck().token(forcingRefresh: false) { token, error in
            guard error == nil else {
                // Handle any errors if the token was not retrieved.
                print("Unable to retrieve App Check token: \(error!)")
                failure(^error?.localizedDescription)

                return
            }
            guard let token = token else {
                print("Unable to retrieve App Check token.")
                failure("Internal Error")
                return
            }
            
            // Get the raw App Check token string.
            let tokenString = token.token
            
            var header = api.header
            header["x-firebase-appcheck"] = tokenString
            
            //Here I can differentiate betwen image and user
            let fullPath = api.baseURL + api.route
            let method = api.method
            debugPrint(header)
            debugPrint(fullPath)
            debugPrint(params ?? "No params")
            
            AF.request(fullPath,
                       method: method,
                       parameters: params,
                       encoding: URLEncoding.default,
                       headers: self.headerNeeded(api: api) ? HTTPHeaders(header) : nil)
            .responseJSON { response in
                
                //            AF.request(fullPath, method: method, parameters: params, encoding: URLEncoding.default, headers: self.headerNeeded(api: api) ? header : nil).responseJSON { (response) in
                
                if response.response?.statusCode == 502 {
                    failure("jsonFormatFailure".localized)
                    return // Handle Json
                }
                
                switch response.result {
                case .success(let data):
                    success(data)
                case .failure(let error):
                    print(error.localizedDescription)
                    var str = error.localizedDescription
                    if error._code == -999 {//cancelled
                        str = "cancelled"
                    } else if error._code == -1004 || error._code == -1005 || error._code == -1001 || error._code == 53 {//tcp connection failed
                        str = "connectionFailed"
                    }
                    
                    failure(str)
                }
            }
        }
        
    }

  /*  func postRequestWithImages(withApi api : Router , images : [UIImage]?, imageNames : [String]? , videos : [Data]?, videoExtentions: [String]?, videosName : [String]?, audios : [Data]? , audioNames : [String]? , success : @escaping HttpClientSuccess , failure : @escaping HttpClientFailure ) {
        
        AppCheck.appCheck().token(forcingRefresh: false) { [weak self] token, error in
            guard error == nil else {
                // Handle any errors if the token was not retrieved.
                print("Unable to retrieve App Check token: \(error!)")
                failure(^error?.localizedDescription)
                
                return
            }
            guard let token = token else {
                print("Unable to retrieve App Check token.")
                failure("Internal Error")
                return
            }
            
            // Get the raw App Check token string.
            let tokenString = token.token
            
            var header = api.header
            header["x-firebase-appcheck"] = tokenString
            
            let manager = Alamofire.Session.default
            manager.session.configuration.timeoutIntervalForRequest = 120
            manager.session.configuration.timeoutIntervalForResource = 120
            
            guard let params = api.parameters else {failure("empty"); return}
            let fullPath = api.baseURL + api.route
            
            print(fullPath)
            print(params)
            
            manager.upload(multipartFormData: { (multipartFormData) in
                
                if let arrayImages = images , let arrImagesName = imageNames {
                    
                    for (i, image) in arrayImages.enumerated() {
                        
                        guard let imageData = image.jpegData(compressionQuality: 0.65) else {
                            return }
                        
                        if arrImagesName.count == arrayImages.count{
                            multipartFormData.append(imageData, withName: arrImagesName[i], fileName: "photo\(i+1).jpeg", mimeType: "image/jpeg")
                        }else{
                            multipartFormData.append(imageData, withName: arrImagesName[0], fileName: "photo\(i+1).jpeg", mimeType: "image/jpeg")
                            
                        }
                    }
                }
                
                if let arrayVideos = videos , let arrVideosName = videosName {
                    
                    for (i, video) in arrayVideos.enumerated() {
                        
                        //var ext = videoExtentions[i]
                        //ext = ext.isEmpty ? "mp4" : ext
                        //let mimeType = self?.mimeTypeFor(pathExtension: ext) ?? "video/mpeg" // for future use, currenly at all platforms there are .mp4 checks to check video
                        multipartFormData.append(video, withName: arrVideosName[i], fileName: "video\(i+1).mp4", mimeType: "video/mp4")
                    }
                }
                
                if let arrayAudios = audios , let arrAudioNames = audioNames {
                    
                    for (i, audio) in arrayAudios.enumerated() {
                        
                        //  guard let videoData = else {return}
                        multipartFormData.append(audio, withName: arrAudioNames[i], fileName: "audio\(i+1).m4a", mimeType: "audio/mp4")
                        
                    }
                }
                
                for (key, value) in params {
                    multipartFormData.append((value as AnyObject).data(using: String.Encoding.utf8.rawValue)!, withName: key)
                }
                
                //            }, usingThreshold: UInt64(), to: fullPath, method: .post, headers: ^self?.headerNeeded(api: api) ? header : nil, encodingCompletion:  { (encodingResult) in
                
            }, usingThreshold: UInt64(), to: fullPath, method: .post, headers: (self?.headerNeeded(api: api) == true) ? HTTPHeaders(header) : nil, encodingCompletion: { encodingResult in
                
                switch encodingResult {
                    
                    
                    
                case .success(let upload,_,_):
                    
                    upload.uploadProgress(queue: .main) { (progress) in
                       
                        if (/GIFLoader.shared.loaderContainerView?.isHidden){
                            GIFLoader.shared.showGIFLoaderXib()
                        }
                       debugPrint("uploading:",progress)
                        self?.uploadProgress?(progress)
                    }
                    
                    upload.responseJSON { response in
                        
                        switch response.result {
                            
                        case .success(let data):
                            success(data)
                            
                        case .failure(let error):
                            var str = error.localizedDescription
                            if error._code == -1004 || error._code == -1005 || error._code == -1001 || error._code == 53 {//tcp or network connection failed
                                str = "connectionFailed"
                            }
                            failure(str)
                        }
                    }
                    
                case .failure(let encodingError):
                    print("**********",encodingError)
                }
            })
            
        }
        
        
        
    }*/
    
    func postRequestWithImages(withApi api: Router,
                               images: [UIImage]?,
                               imageNames: [String]?,
                               videos: [Data]?,
                               videoExtentions: [String]?,
                               videosName: [String]?,
                               audios: [Data]?,
                               audioNames: [String]?,videoAssetName:String,
                               success: @escaping HttpClientSuccess,
                               failure: @escaping HttpClientFailure) {

        AppCheck.appCheck().token(forcingRefresh: false) { [weak self] token, error in
            guard error == nil else {
                print("Unable to retrieve App Check token: \(error!)")
                failure(error?.localizedDescription ?? "Unknown Error")
                return
            }

            guard let token = token else {
                print("Unable to retrieve App Check token.")
                failure("Internal Error")
                return
            }

            var header = api.header
            header["x-firebase-appcheck"] = token.token
            let headers = (self?.headerNeeded(api: api) == true) ? HTTPHeaders(header) : nil

            guard let params = api.parameters else {
                failure("empty")
                return
            }

            let fullPath = api.baseURL + api.route
            print(fullPath)
            print(params)

            let manager = Alamofire.Session.default
            manager.session.configuration.timeoutIntervalForRequest = 120
            manager.session.configuration.timeoutIntervalForResource = 120

            let uploadRequest = manager.upload(
                multipartFormData: { multipartFormData in

                    if let arrayImages = images, let arrImagesName = imageNames {
                        for (i, image) in arrayImages.enumerated() {
                            if let imageData = image.jpegData(compressionQuality: 0.65) {
                                let imageName = (arrImagesName.count == arrayImages.count) ? arrImagesName[i] : arrImagesName.first ?? "image"
                                multipartFormData.append(imageData, withName: imageName, fileName: "photo\(i+1).jpeg", mimeType: "image/jpeg")
                            }
                        }
                    }

                    if let arrayVideos = videos, let arrVideosName = videosName {
                        for (i, video) in arrayVideos.enumerated() {
//                            multipartFormData.append(video, withName: arrVideosName[i], fileName: "video\(i+1).mp4", mimeType: "video/mp4")
                            multipartFormData.append(video, withName: arrVideosName[i], fileName: videoAssetName, mimeType: "video/mp4")
                        }
                    }

                    if let arrayAudios = audios, let arrAudioNames = audioNames {
                        for (i, audio) in arrayAudios.enumerated() {
                            multipartFormData.append(audio, withName: arrAudioNames[i], fileName: "audio\(i+1).m4a", mimeType: "audio/mp4")
                        }
                    }

                    for (key, value) in params {
                        if let data = "\(value)".data(using: .utf8) {
                            multipartFormData.append(data, withName: key)
                        }
                    }

                },
                to: fullPath,
                method: .post,
                headers: headers
            )

            uploadRequest.uploadProgress(queue: .main) { progress in
                if (/GIFLoader.shared.loaderContainerView?.isHidden ?? true) {
                    GIFLoader.shared.showGIFLoaderXib()
                }
                debugPrint("uploading:", progress)
                self?.uploadProgress?(progress)
            }

            uploadRequest.responseJSON { response in
                switch response.result {
                case .success(let data):
                    success(data)
                case .failure(let error):
                    var str = error.localizedDescription
                    if [-1004, -1005, -1001, 53].contains(error._code) {
                        str = "connectionFailed"
                    }
                    failure(str)
                }
            }
        }
    }
    
    func postRequestWithSynchContacts(withApi api: Router,
                               contactZip: URL?,
                               success: @escaping HttpClientSuccess,
                               failure: @escaping HttpClientFailure) {

        AppCheck.appCheck().token(forcingRefresh: false) { [weak self] token, error in
            guard error == nil else {
                print("Unable to retrieve App Check token: \(error!)")
                failure(error?.localizedDescription ?? "Unknown Error")
                return
            }

            guard let token = token else {
                print("Unable to retrieve App Check token.")
                failure("Internal Error")
                return
            }

            var header = api.header
            header["x-firebase-appcheck"] = token.token
            let headers = (self?.headerNeeded(api: api) == true) ? HTTPHeaders(header) : nil

            guard let params = api.parameters else {
                failure("empty")
                return
            }

            let fullPath = api.baseURL + api.route
            print(fullPath)
            print(params)

            let manager = Alamofire.Session.default
            manager.session.configuration.timeoutIntervalForRequest = 120
            manager.session.configuration.timeoutIntervalForResource = 120
            
            let uploadRequest = manager.upload(
                multipartFormData: { multipartFormData in
                    
                    
                    multipartFormData.append(contactZip ?? URL(fileURLWithPath: ""), withName: "file", fileName: "contacts.zip", mimeType: "application/zip")
                    
                    for (key, value) in params {
                        if let data = "\(value)".data(using: .utf8) {
                            multipartFormData.append(data, withName: key)
                        }
                    }
                    
                },
                to: fullPath,
                method: .post,
                headers: headers
            )

            uploadRequest.uploadProgress(queue: .main) { progress in
                if (/GIFLoader.shared.loaderContainerView?.isHidden ?? true) {
                    GIFLoader.shared.showGIFLoaderXib()
                }
                debugPrint("uploading:", progress)
                self?.uploadProgress?(progress)
            }

            uploadRequest.responseJSON { response in
                switch response.result {
                case .success(let data):
                    success(data)
                case .failure(let error):
                    var str = error.localizedDescription
                    if [-1004, -1005, -1001, 53].contains(error._code) {
                        str = "connectionFailed"
                    }
                    failure(str)
                }
            }
        }
    }

    
    //MARK : - Post with Single Image
  /*  func postRequestWithSingleImage(withApi api : Router ,image : UIImage?, imageName : String?, success : @escaping HttpClientSuccess , failure : @escaping HttpClientFailure){
        
        AppCheck.appCheck().token(forcingRefresh: false) { [weak self] token, error in
            guard error == nil else {
                // Handle any errors if the token was not retrieved.
                print("Unable to retrieve App Check token: \(error!)")
                failure(^error?.localizedDescription)
                
                return
            }
            guard let token = token else {
                print("Unable to retrieve App Check token.")
                failure("Internal Error")
                return
            }
            
            // Get the raw App Check token string.
            let tokenString = token.token
            
            var header = api.header
            header["x-firebase-appcheck"] = tokenString
            
            //guard let params = api.parameters else {failure("empty"); return}
            let fullPath = api.baseURL + api.route
            print(fullPath)
            print(api.parameters ?? [:])
            
            AF.upload(multipartFormData:{ (multipartFormData) in
                
                if let imageData = image?.jpegData(compressionQuality: 0.65) , let name =  imageName{
                    multipartFormData.append(imageData, withName: name, fileName: "image.jpeg", mimeType: "image/jpeg")
                }
                //            guard let imageData = UIImageJPEGRepresentation(image ?? UIImage(), 0.5) else{return}
                //            multipartFormData.append(imageData, withName: "profilePic", fileName: "image.jpeg", mimeType: "image/jpeg")
                /*for (key, value) in params {
                 
                 let tempKey = value as? String ?? ""
                 multipartFormData.append(tempKey.data(using: String.Encoding.utf8)!, withName: key)
                 }*/
                
                for (key, value) in (api.parameters ?? [:]) {
                    let tempKey = value as? String ?? ""
                    multipartFormData.append(tempKey.data(using: String.Encoding.utf8)!, withName: key)
                    
                }
            } , usingThreshold: UInt64(), to: fullPath, method: api.method, headers: ^self?.headerNeeded(api: api) ? header : nil, encodingCompletion:  { (encodingResult) in
                switch encodingResult {
                case .success(let upload,_,_):
                    
                    upload.responseJSON { response in
                        
                        switch response.result {
                            
                        case .success(let data):
                            success(data)
                        case .failure(let error):
                            var str = error.localizedDescription
                            if error._code == -1004 || error._code == -1005 || error._code == -1001 || error._code == 53 {//tcp connection failed
                                str = "connectionFailed"
                            }
                            failure(str)
                        }
                    }
                case .failure(let encodingError):
                    print(encodingError)
                }
            })
            
        }
    }*/
    
    func postRequestWithSingleImage(withApi api: Router,
                                    image: UIImage?,
                                    imageName: String?,
                                    success: @escaping HttpClientSuccess,
                                    failure: @escaping HttpClientFailure) {
        
        AppCheck.appCheck().token(forcingRefresh: false) { [weak self] token, error in
            guard error == nil else {
                print("Unable to retrieve App Check token: \(error!)")
                failure(error?.localizedDescription ?? "Unknown Error")
                return
            }
            
            guard let token = token else {
                print("Unable to retrieve App Check token.")
                failure("Internal Error")
                return
            }
            
            var header = api.header
            header["x-firebase-appcheck"] = token.token
            
            let headers = (self?.headerNeeded(api: api) == true) ? HTTPHeaders(header) : nil
            let fullPath = api.baseURL + api.route
            
            print(fullPath)
            print(api.parameters ?? [:])
            
            let uploadRequest = AF.upload(
                multipartFormData: { multipartFormData in
                    if let imageData = image?.jpegData(compressionQuality: 0.65), let name = imageName {
                        multipartFormData.append(imageData, withName: name, fileName: "image.jpeg", mimeType: "image/jpeg")
                    }
                    
                    for (key, value) in (api.parameters ?? [:]) {
                        let stringValue = "\(value)"
                        if let data = stringValue.data(using: .utf8) {
                            multipartFormData.append(data, withName: key)
                        }
                    }
                },
                to: fullPath,
                method: api.method,
                headers: headers
            )
            
            uploadRequest.responseJSON { response in
                switch response.result {
                case .success(let data):
                    success(data)
                case .failure(let error):
                    var str = error.localizedDescription
                    if [-1004, -1005, -1001, 53].contains(error._code) {
                        str = "connectionFailed"
                    }
                    failure(str)
                }
            }
        }
    }
    
    //MARK : - get Header
    func headerNeeded(api : Router) -> Bool{
        
        switch api.route {
            
        //MARK:- API's that don't need headers
//        case APIConstants.playerLogin , APIConstants.versionCheck , APIConstants.guestLogin:
//            return false
            
//        case APIConstants.checkUniqueUsername , APIConstants.citiesList , APIConstants.statesLists , APIConstants.countryList , APIConstants.playerLogin , APIConstants.register , APIConstants.versionCheck  , APIConstants.guestLogin:
//            return false
//
        default:
            return true
        }
    }
    
    func mimeTypeFor(pathExtension: String) -> String {
        if let uti = UTTypeCreatePreferredIdentifierForTag(kUTTagClassFilenameExtension, pathExtension as NSString, nil)?.takeRetainedValue() {
            if let mimetype = UTTypeCopyPreferredTagWithClass(uti, kUTTagClassMIMEType)?.takeRetainedValue() {
                return mimetype as String
            }
        }
        return "application/octet-stream"
    }

}
