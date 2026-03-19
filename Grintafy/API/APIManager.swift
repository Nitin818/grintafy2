//
//  APIManager.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 04/01/17.
//  Copyright © 2017 Taran. All rights reserved.
//


import Foundation
import ObjectMapper
import Alamofire
import SwiftyJSON
import EZSwiftExtensions

class APIManager : NSObject {
    
    typealias Completion = (Response) -> ()
    static let shared = APIManager()
    var object:AnyObject?
    lazy var httpClient : HTTPClient = HTTPClient()
    
    
    func request(with api : Router , completion : @escaping Completion , loader:Bool )  {
        
        if !Alamofire.NetworkReachabilityManager()!.isReachable {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
            return completion(Response.failure("NoInternetConnection".localized, ""))
        }
        
        if loader{
              
            DispatchQueue.main.async {
                GIFLoader.shared.showGIFLoaderXib()
            }
            
        }
        
        if let theJSONData = try?  JSONSerialization.data(
            withJSONObject: api.parameters ?? [:],
            options: .prettyPrinted
            ),
            let theJSONText = String(data: theJSONData,
                                     encoding: String.Encoding.ascii) {
            print("JSON string = \n\(theJSONText)")
        }
        
        httpClient.postRequest(withApi: api, success: {[weak self] (data) in
            
            if loader{
                GIFLoader.shared.hideGIFLoaderXib()
            }
            
            guard let response = data else {
                completion(Response.failure(.none, .none))
                return
            }
            let json = JSON(response)
            
            print("Json response : \(api.route)" , json)
            
            if json[APIConstants.statusCode].stringValue == Validate.adminBlock.rawValue {
                
                self?.tokenExpiredAndAdminBlocked(message: "adminBlock".localized)
                return
            }
            else if json[APIConstants.statusCode].stringValue == Validate.invalidAccessToken.rawValue{
                
                 self?.tokenExpiredAndAdminBlocked(message: "alert.sessionExpired".localized)
                return
            }
            else if json[APIConstants.statusCode].stringValue == Validate.invalidAccessToken.rawValue{
                
                 self?.tokenExpiredAndAdminBlocked(message: "alert.sessionExpired".localized)
                return
            }
            else if json[APIConstants.message].stringValue == "Token should not be empty!"{
                return
                
            } else if  json[APIConstants.statusCode].stringValue == Validate.standBy.rawValue  || json[APIConstants.statusCode].stringValue == Validate.Block.rawValue || json[APIConstants.statusCode].stringValue == Validate.failure.rawValue  {
                
                completion(Response.failure(json[APIConstants.message].stringValue, json[APIConstants.statusCode].stringValue))
            }
                
            else {
                
                let responseType = Validate(rawValue: json[APIConstants.statusCode].stringValue) ?? .failure
                
                if responseType == Validate.success{
                    
                    let object1 : AnyObject?
                    object1 = api.handle(data : data)
                    completion(Response.success(object1))
                    
                    return
                }
                else{  completion(Response.failure(json[APIConstants.message].stringValue, json[APIConstants.statusCode].stringValue)) }
                
            }}, failure: { (message) in
                
                GIFLoader.shared.hideGIFLoaderXib()
                completion(Response.failure(message, ""))
        })
    }

    func request (loaderNeeded:Bool = true,withImages api : Router , images : [UIImage]? , imageNames : [String] , videos : [Data]? , videosName : [String]?,videoAssetName:String, videoExtentions: [String]?, audios : [Data]? , audioNames : [String]?, completion : @escaping Completion )  {
        
        if isLoaderNeeded(api: api) && loaderNeeded{
            
            DispatchQueue.main.async {
                    GIFLoader.shared.showGIFLoaderXib()
            }
        }
        
        httpClient.postRequestWithImages(withApi: api, images: images, imageNames: imageNames, videos: videos, videoExtentions: videoExtentions, videosName: videosName, audios : audios , audioNames : audioNames, videoAssetName: videoAssetName, success: {[weak self] (data) in
            
            if loaderNeeded{
                GIFLoader.shared.hideGIFLoaderXib()
            }
            
            guard let response = data else {
                completion(Response.failure(.none, .none))
                return
            }
            let json = JSON(response)
            
            print("Json response : " , json)
            
            if json[APIConstants.statusCode].stringValue == Validate.adminBlock.rawValue {
                
                self?.tokenExpiredAndAdminBlocked(message: "adminBlock".localized)
                return
            }
            else if json[APIConstants.statusCode].stringValue == Validate.invalidAccessToken.rawValue{

                 self?.tokenExpiredAndAdminBlocked(message: "alert.sessionExpired".localized)
                return
            }
            else if json[APIConstants.message].stringValue == "Token should not be empty!"{
                return
            }
            
            else {
                
                
                let responseType = Validate(rawValue: json[APIConstants.statusCode].stringValue) ?? .failure
                if responseType == Validate.success{
                    
                    switch(api.route){
                        
                    case APIConstants.accountDetails,APIConstants.biometricLogin :
                        self?.object = Mapper<PlayerLoginModal>().map(JSONObject: data)
                        UserSingleton.shared.loggedInUser = self?.object as? PlayerLoginModal
                        
                    case APIConstants.profilesetUp :
                        
                        self?.object = Mapper<PlayerLoginModal>().map(JSONObject: data)
                        UserSingleton.shared.loggedInUser = self?.object as? PlayerLoginModal
                        
                    case APIConstants.uploadImageOrVideo,APIConstants.uploadVideo :
                        self?.object = Mapper<UploadImageOrVideoModel>().map(JSONObject: data)
                        
                    case APIConstants.uploadMultipleImages :
                        self?.object = Mapper<UploadMultipleImagesModel>().map(JSONObject: data)
                        
                    default:
                        print("error")
                    }
                    
                    completion(Response.success(self?.object))
                    
                    return
                }
                else{
                    GIFLoader.shared.hideGIFLoaderXib()
                    completion(Response.failure(json[APIConstants.message].stringValue, json[APIConstants.statusCode].stringValue)) }
                
            }}, failure:{ [weak self](message) in
                
                if loaderNeeded{
                    GIFLoader.shared.hideGIFLoaderXib()
                }
                completion(Response.failure(message, ""))
        })
    }
    
    
    func requestContactSynch(loaderNeeded:Bool = false,withContact api : Router , contactZip : URL?, completion : @escaping Completion )  {
        
        if isLoaderNeeded(api: api) && loaderNeeded{
            
            DispatchQueue.main.async {
                    GIFLoader.shared.showGIFLoaderXib()
            }
        }
        
        httpClient.postRequestWithSynchContacts(withApi: api, contactZip: contactZip, success: {[weak self] (data) in
            
            if loaderNeeded{
                GIFLoader.shared.hideGIFLoaderXib()
            }
            
            guard let response = data else {
                completion(Response.failure(.none, .none))
                return
            }
            let json = JSON(response)
            
            print("Json response : " , json)
            
            if json[APIConstants.statusCode].stringValue == Validate.adminBlock.rawValue {
                
                self?.tokenExpiredAndAdminBlocked(message: "adminBlock".localized)
                return
            }
            else if json[APIConstants.statusCode].stringValue == Validate.invalidAccessToken.rawValue{

                 self?.tokenExpiredAndAdminBlocked(message: "alert.sessionExpired".localized)
                return
            }
            else if json[APIConstants.message].stringValue == "Token should not be empty!"{
                return
            }
            
            else {
                
                
                let responseType = Validate(rawValue: json[APIConstants.statusCode].stringValue) ?? .failure
                if responseType == Validate.success{
                    
                    switch(api.route){
                        
                    case APIConstants.accountDetails,APIConstants.biometricLogin :
                        self?.object = Mapper<PlayerLoginModal>().map(JSONObject: data)
                        UserSingleton.shared.loggedInUser = self?.object as? PlayerLoginModal
                        
                    case APIConstants.profilesetUp :
                        
                        self?.object = Mapper<PlayerLoginModal>().map(JSONObject: data)
                        UserSingleton.shared.loggedInUser = self?.object as? PlayerLoginModal
                        
                    case APIConstants.uploadImageOrVideo,APIConstants.uploadVideo :
                        self?.object = Mapper<UploadImageOrVideoModel>().map(JSONObject: data)
                        
                    case APIConstants.uploadMultipleImages :
                        self?.object = Mapper<UploadMultipleImagesModel>().map(JSONObject: data)
                        
                    case APIConstants.syncV2Contacts:
                        self?.object = Mapper<UploadImageOrVideoModel>().map(JSONObject: data)
                        
                    default:
                        print("error")
                    }
                    
                    completion(Response.success(self?.object))
                    
                    return
                }
                else{  completion(Response.failure(json[APIConstants.message].stringValue, json[APIConstants.statusCode].stringValue)) }
                
            }}, failure:{ [weak self](message) in
                
                if loaderNeeded{
                    GIFLoader.shared.hideGIFLoaderXib()
                }
                completion(Response.failure(message, ""))
        })
    }

    
    
    func request(withImage api : Router , image : UIImage? , imageName : String? , completion: @escaping Completion){
        if isLoaderNeeded(api: api) {
            
            DispatchQueue.main.async {
                    GIFLoader.shared.showGIFLoaderXib()
            }

        }
        httpClient.postRequestWithSingleImage(withApi: api, image: image, imageName : imageName , success: {[weak self] (data) in
            
            GIFLoader.shared.hideGIFLoaderXib()
            
            guard let response = data else {
                completion(Response.failure(.none, .none))
                return
            }
            let json = JSON(response)
            
            print("Json response : " , json)
            
            if json[APIConstants.statusCode].stringValue == Validate.adminBlock.rawValue {
                
                 self?.tokenExpiredAndAdminBlocked(message: "adminBlock".localized)
                return
            }
            else if json[APIConstants.statusCode].stringValue == Validate.invalidAccessToken.rawValue{
               
                self?.tokenExpiredAndAdminBlocked(message: "alert.sessionExpired".localized)
                return
            }
            else if json[APIConstants.message].stringValue == "Token should not be empty!"{
                return
            }
            
            else {
                
                let responseType = Validate(rawValue: json[APIConstants.statusCode].stringValue) ?? .failure
                
                if responseType == Validate.success{
                    
                    switch(api.route){
                        
                    case APIConstants.accountDetails :
                        self?.object = Mapper<PlayerLoginModal>().map(JSONObject: data)
                        UserSingleton.shared.loggedInUser = self?.object as? PlayerLoginModal
                        
                    case APIConstants.profilesetUp :
                        self?.object = Mapper<PlayerLoginModal>().map(JSONObject: data)
                        UserSingleton.shared.loggedInUser = self?.object as? PlayerLoginModal
                        
                    case APIConstants.uploadImageOrVideo,APIConstants.uploadVideo:
                        self?.object = Mapper<UploadImageOrVideoModel>().map(JSONObject: data)
                        
                    case APIConstants.editGroupInfo:
                        self?.object = api.handle(data : data)
                        
                    default:
                            print("error")
                    }
                    completion(Response.success(self?.object))
                    
                    return
                }
                else{  completion(Response.failure(json[APIConstants.message].stringValue, json[APIConstants.statusCode].stringValue))
                    
                }
                
            }}, failure:{ [weak self](message) in
                
                GIFLoader.shared.hideGIFLoaderXib()
                completion(Response.failure(message, ""))
        })
    }
    
    func tokenExpiredAndAdminBlocked(message:String) {
        
        if (ez.topMostVC is LoginViewController) {
            
            
            
        } else {
            
            if let data = UserDefaults.standard.value(forKey: "GrintafyUser"){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message:message, type: .info)
                
                SocketIOManager.sharedInstance.disconnectSocketOnLogout()
                
                UserDefaults.standard.removeObject(forKey: "GrintafyUser")
                let delegate = UIApplication.shared.delegate as? AppDelegate
                resetMenu()
                delegate?.logout()
            }else{
                return
            }
            
        }
    }
    
    func resetMenu(){
        UserDefaults.standard.set(false, forKey: Keys.isGuestLogin.rawValue)
        UserDefaults.standard.set(false, forKey: "profileUpdatePopUp")
        UserDefaults.standard.set(true, forKey: "checkMiddleTab")
        UserDefaults.standard.removeObject(forKey: "GrintafyUser")
        UserDefaults.standard.removeObject(forKey: "Contacts")
        UserDefaults.standard.removeObject(forKey: "setCenterTabButton")
        UserDefaults.standard.removeObject(forKey: "checkChildTab")
     //   UserDefaults.standard.removeObject(forKey: "TutorialMenu")
        UserDefaults.standard.removeObject(forKey: "MenuButtonSelected")
        UserDefaults.standard.removeObject(forKey: "MenuButtonFirstSelected")
        UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
        UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
        UserDefaults.standard.removeObject(forKey: "showAnimationOneTime")
        UserDefaults.standard.removeObject(forKey: "PurchaseDataGrintafyy")
        UserDefaults.standard.removeObject(forKey: "ChangeCardDataGrintafyy")
        UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
        UserDefaults.standard.removeObject(forKey:  "checkIndexx")
        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
        UserDefaults.standard.removeObject(forKey: "SelectedForYouAll")
        UserDefaults.standard.removeObject(forKey: "selectedUpcoming")
        UserDefaults.standard.removeObject(forKey: "selectedChallengeUpcoming")
        UserDefaults.standard.removeObject(forKey: "SaveotherUserId")
        UserDefaults.standard.synchronize()
    }
    
    func isLoaderNeeded(api : Router) -> Bool{
        switch api.route {
        case APIConstants.home : return false
            
        default: return true
        }
    }
}
