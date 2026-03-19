//
//  ProfilePicPopupViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/17/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

protocol ProfilePicPopupDelegate{
    func popParent()
}

class ProfilePicPopupViewController: BaseViewController {

    @IBOutlet var btnProfilePic: UIButton?
    @IBOutlet var imgViewProfile: UIImageView?
    var delegate:ProfilePicPopupDelegate!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func selectProfilePic(_ sender: UIButton) {
        ez.runThisInMainThread {
            //CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = true
            
            CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { [weak self] (img , _ , _, videoUrl) in
                
                sender.setImage(nil, for: .normal)
                self?.imgViewProfile?.image = img
            }) {}
        }
    }
    
    @IBAction func dismissBtnAction(_ sender: Any) {
        
        self.delegate.popParent()
        self.dismiss(animated: false, completion: nil)
        Alerts.shared.popUp(with: "gameRequest".localized,
                            message: "bookingConfirmPopUp".localized,
                            btnTitle: nil)
        
    }
    
    @IBAction func uploadBtnAction(_ sender: Any) {
        
        if (imgViewProfile?.image == nil){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select profile picture to upload".localized, type: .info)

            return
        }
        
        guard let image = imgViewProfile?.image else { return }
        
        APIManager.shared.request(withImage: HomeEndPoint.updateProfilePic, image: image, imageName: "profilePic") { [weak self] (response) in
            self?.handleProfileImageResponse(response: response)
        }
        
    }
    
    func handleProfileImageResponse(response: Response) {
        switch response {
            
        case .success(_):
            
            Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Profile pic updated.".localized, type: .info)
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            self.delegate.popParent()
            self.dismiss(animated: false, completion: nil)
            
            Alerts.shared.popUp(with: "gameRequest".localized,
                                message: "bookingConfirmPopUp".localized,
                                btnTitle: nil)
            
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            
        }
    }
}
