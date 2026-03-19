//
//  ImagePicker.swift
//  Grintafy
//
//  Created by Sierra 4 on 16/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import MobileCoreServices
import AVKit
import AVFoundation
import Photos


typealias onPicked = (UIImage? , Data? , String?, URL?) -> ()

class CameraGalleryPickerBlock: NSObject , UIImagePickerControllerDelegate , UINavigationControllerDelegate {
    
    typealias videoThumbnailBlock = (_ thumbnail: UIImage?) -> ()
    typealias onCanceled = () -> ()
    
    var isForProfilePic: Bool = false
    var pickedListner : onPicked?
    var canceledListner : onCanceled?
    var isRectangularCropingEnable = false
    var isCropRequiredForMessage = true
    
    static let sharedInstance = CameraGalleryPickerBlock()
    
    override init() {
        super.init()
    }
    
    deinit{
        
    }
    
    func pickerCameraVideoImagePostFeed(type:MediaType = .camera,pickedListner : @escaping onPicked , canceledListner : @escaping onCanceled){
        
        if !UtilityFunctions.isCameraPermission(){
            
            UtilityFunctions.show(alert: "alertTitle.enableCameraAccess".localized, message: "alert.TurnOnCameraPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                
                self.openSettings()
            })
            
            
            
            if !UtilityFunctions.isMicroPhonePermission(){
                
                UtilityFunctions.show(alert: "MicroPhoneAccess".localized, message: "AllowMicrophoneAccess".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                    
                    self.openSettings()
                })
                
            }
            
            return
        }
        
        self.pickedListner = pickedListner
        self.canceledListner = canceledListner
        
        self.showCameraOrGallery(type: type.get().localized)
    }
    
    func pickerCameraVideoImage(pickedListner : @escaping onPicked , canceledListner : @escaping onCanceled){
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: [MediaType.camera.get().localized], success: {[unowned self] (str) in

            if str ==  MediaType.camera.get().localized{

                if !UtilityFunctions.isCameraPermission(){

                    UtilityFunctions.show(alert: "alertTitle.enableCameraAccess".localized, message: "alert.TurnOnCameraPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {

                        self.openSettings()
                    })

                    return
                }
                
                if !UtilityFunctions.isMicroPhonePermission(){
                    
                    UtilityFunctions.show(alert: "MicroPhoneAccess".localized, message: "AllowMicrophoneAccess".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                        
                        self.openSettings()
                    })
                    
                }

                return
            }
            self.pickedListner   = pickedListner
            self.canceledListner = canceledListner

            self.showCameraOrGallery(type: str)
        })
    }
    
    func pickerImageVideo(pickedListner : @escaping onPicked , canceledListner : @escaping onCanceled){
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: [MediaType.camera.get().localized, MediaType.photoLibrary.get().localized, MediaType.videoGallery.get().localized], success: {[unowned self] (str) in
            
            if str ==  MediaType.camera.get().localized{
                
                if !UtilityFunctions.isCameraPermission(){
                    
                    UtilityFunctions.show(alert: "alertTitle.enableCameraAccess".localized, message: "alert.TurnOnCameraPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                        
                        self.openSettings()
                    })
                    
                    
                    
                    if !UtilityFunctions.isMicroPhonePermission(){
                        
                        UtilityFunctions.show(alert: "MicroPhoneAccess".localized, message: "AllowMicrophoneAccess".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                            
                            self.openSettings()
                        })
                        
                    }
                    
                    return
                }
                
            }else {
                
                if !UtilityFunctions.accessToPhotos(){
                    
                    UtilityFunctions.show(alert: "alertTitle.enablePhotosAccess".localized, message: "alert.photoPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                        
                        self.openSettings()
                    })
                    
                    return
                }
            }
            
            self.pickedListner   = pickedListner
            self.canceledListner = canceledListner
            
            self.showCameraOrGallery(type: str)
        })
    }
    
    func pickerImage(isForProfilePic: Bool = false, pickedListner : @escaping onPicked , canceledListner : @escaping onCanceled){
        
        self.isForProfilePic = isForProfilePic
        UtilityFunctions.showActionSheetWithStringButtons(buttons: [ MediaType.takeAPhoto.get().localized ,  MediaType.photoLibrary.get().localized], success: {[unowned self] (str) in
            
            if str ==  MediaType.takeAPhoto.get().localized{
                
                if !UtilityFunctions.isCameraPermission(){
                    
                    UtilityFunctions.show(alert: "alertTitle.enableCameraAccess".localized, message: "alert.TurnOnCameraPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                        
                        self.openSettings()
                        
                    })
                    
                    return
                }
                
            }else {
                
                if !UtilityFunctions.accessToPhotos(){
                    
                    UtilityFunctions.show(alert: "alertTitle.enablePhotosAccess".localized, message: "alert.photoPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                        
                        self.openSettings()
                        
                    })
                    
                    return
                }
            }
            
            self.pickedListner   = pickedListner
            self.canceledListner = canceledListner
            
            self.showCameraOrGallery(type: str)
        })
        
    }
    
    func pickerImage2(isForProfilePic: Bool = false, pickedListner : @escaping onPicked , canceledListner : @escaping onCanceled){
        
        self.isForProfilePic = isForProfilePic
        UtilityFunctions.showActionSheetWithStringButtons(buttons: [ MediaType.takeAPhoto.get().localized ,  MediaType.photoLibrary.get().localized,MediaType.remove.get().localized], success: {[unowned self] (str) in
            
            if str ==  MediaType.takeAPhoto.get().localized{
                
                if !UtilityFunctions.isCameraPermission(){
                    
                    UtilityFunctions.show(alert: "alertTitle.enableCameraAccess".localized, message: "alert.TurnOnCameraPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                        
                        self.openSettings()
                        
                    })
                    
                    return
                }
                
            }else if str ==  MediaType.photoLibrary.get().localized{
                
                if !UtilityFunctions.accessToPhotos(){
                    
                    UtilityFunctions.show(alert: "alertTitle.enablePhotosAccess".localized, message: "alert.photoPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                        
                        self.openSettings()
                        
                    })
                    
                    return
                }
            }else {
                
                pickedListner(nil,nil,nil,nil)
                return
            }
            
            self.pickedListner   = pickedListner
            self.canceledListner = canceledListner
            
            self.showCameraOrGallery(type: str)
        })
        
    }
    
    func showCameraOrGallery(type : String){
        
        let picker : UIImagePickerController = UIImagePickerController()
        
        switch /type {
            
        case MediaType.camera.get().localized:
            
            picker.sourceType = UIImagePickerController.SourceType.camera
            picker.mediaTypes = [kUTTypeImage as String, kUTTypeMovie as String]
            picker.cameraCaptureMode = .video
            picker.videoQuality = .typeIFrame1280x720 //UIImagePickerController.QualityType(rawValue: 1)!
            picker.videoMaximumDuration = 60
            picker.allowsEditing = false

            
        case MediaType.takeAPhoto.get().localized:
            
            picker.sourceType = UIImagePickerController.SourceType.camera
            picker.mediaTypes = [kUTTypeImage as String]
            picker.cameraCaptureMode = .photo
            picker.allowsEditing = false
            
        case MediaType.video.get().localized:
            
            picker.sourceType = UIImagePickerController.SourceType.camera
            picker.mediaTypes = [kUTTypeMovie as String]
            picker.cameraCaptureMode = .video
            picker.videoQuality = .typeIFrame1280x720 //UIImagePickerController.QualityType(rawValue: 1)!
            picker.videoMaximumDuration = 60
            picker.allowsEditing = false

            
        case MediaType.photoLibrary.get().localized:
            picker.sourceType = UIImagePickerController.SourceType.photoLibrary
            picker.allowsEditing = false

            
        case MediaType.videoGallery.get().localized:
            
            picker.sourceType = UIImagePickerController.SourceType.photoLibrary
            picker.mediaTypes = [kUTTypeMovie as String , kUTTypeMPEG4 as String , kUTTypeVideo as String , kUTTypeAVIMovie as String]
            picker.videoQuality = .typeIFrame1280x720 //UIImagePickerController.QualityType(rawValue: 4)!
            picker.videoMaximumDuration = 60
            picker.allowsEditing = true
        default:
            break
        }
        
        picker.delegate = self
        ez.topMostVC?.present(picker, animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        
        picker.dismiss(animated: true, completion: nil)
        if let listener = canceledListner {
            listener()
        }
    }
    
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if let image : UIImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            if !isCropRequiredForMessage{
                
                if let listener = pickedListner{
                    let data = Data()
                    listener(image, data , "image", nil)
                }
            }
            else{
                self.cropImage(image: image)
            }
        }
        
        if let  videoUrl = info[UIImagePickerController.InfoKey.mediaURL] as? URL {
            
            var thumbnail = UIImage()
            getVideoThumbanil(video: videoUrl.absoluteURL, responseBlock: { (img) in
                
                guard let thumb = img else {return}
                thumbnail = thumb
                
                do{
                    let videoData = try Data(contentsOf: videoUrl)
                    if let listener = self.pickedListner {
                        
//                        PHPhotoLibrary.shared().performChanges({
//
//                            PHAssetChangeRequest.creationRequestForAssetFromVideo(atFileURL: videoUrl)
//
//                        }) { saved, error in
//
//                            if saved {
//
//                            }
//
//                        }
                        
                        listener(thumbnail , videoData , "video", videoUrl)
                    }
                }
                catch let error {
                    print("*** Error generating thumbnail: \(error.localizedDescription)")
                }
            })
        }
        
        ez.runThisInMainThread {
            picker.dismiss(animated: true, completion: nil)
        }
        
    }
    
    func openSettings(){
        
        let settingsUrl = NSURL(string:UIApplication.openSettingsURLString)! as URL
        if #available(iOS 10.0, *) {
            UIApplication.shared.open(settingsUrl, options: [:], completionHandler: nil)
        } else {
            // Fallback on earlier versions
            
            let settingsUrl = URL(string: UIApplication.openSettingsURLString)
            if let url = settingsUrl {
                UIApplication.shared.openURL(url)
            }
        }
    }
    
    //Mark: - Generate thumbnail of video
    
    func getVideoThumbanil(video : URL , responseBlock : @escaping videoThumbnailBlock) {
        
        var thumbnail : UIImage?
        DispatchQueue.main.async(execute: { () in
            
            let asset = AVAsset.init(url: video)
            let assetImageGenerator = AVAssetImageGenerator(asset: asset)
            assetImageGenerator.appliesPreferredTrackTransform = true
            
            var time = asset.duration
            time.value = min(time.value, 2)
            
            do {
                let imageRef = try assetImageGenerator.copyCGImage(at: time, actualTime: nil)
                thumbnail =  UIImage(cgImage: imageRef)
                
            } catch {
                print("error")
            }
            responseBlock(thumbnail)
        })
    }
    
    func cropImage(image : UIImage){
        
        let vc = TOCropViewController(image:image)
        vc.delegate = self
        
        if(isRectangularCropingEnable == true) {
            
            vc.cropView.aspectRatio = CGSize.init(width: Screen.WIDTH, height: Screen.HEIGHT/3.2)
            vc.cropView.cropBoxResizeEnabled = false
            vc.aspectRatioPickerButtonHidden = true
            vc.resetAspectRatioEnabled = false
            vc.rotateButtonsHidden = true
        } else {
            vc.cropView.aspectRatio = CGSize.init(width: Screen.WIDTH, height: Screen.HEIGHT - 60.0)
    
            vc.cropView.cropBoxResizeEnabled = true
            vc.aspectRatioPickerButtonHidden = false
            vc.resetAspectRatioEnabled = true
            vc.rotateButtonsHidden = false
        }
        if isForProfilePic {
            vc.aspectRatioPreset = TOCropViewControllerAspectRatioPreset.presetSquare
        }
        else {
            vc.aspectRatioPreset = TOCropViewControllerAspectRatioPreset.presetOriginal
        }
        
        ez.runThisAfterDelay(seconds: 0.9) {
            
            guard let topVC = ez.topMostVC else {return}
            topVC.presentVC(vc)
            //        UIApplication.topViewController()?.presentVC(vc)
            //            ez.topMostVC?.presentVC(vc)
        }
    }
}


extension CameraGalleryPickerBlock : TOCropViewControllerDelegate{
    
    func cropViewController(_ cropViewController: TOCropViewController, didCropTo image: UIImage, with cropRect: CGRect, angle: Int) {
        let data = Data()
        
        if let listener = pickedListner{
            
//            UIImageWriteToSavedPhotosAlbum(image, self, #selector(image(_:didFinishSavingWithError:contextInfo:)), nil)
            
            listener(image, data , "image", nil)
            
            cropViewController.dismiss(animated: false, completion: nil)
            
            cropViewController.dismissVC(completion: nil)
        }
    }
    
    
    @objc func image(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
        
       
        
    }
    
    func topMostController() -> UIViewController? {
        
        guard let window = UIApplication.shared.keyWindow else {return nil}
        var topController: UIViewController = window.rootViewController!
        while (topController.presentedViewController != nil) {
            topController = topController.presentedViewController!
        }
        return topController
    }
}



