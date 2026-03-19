//
//  BioMetricPopUpVC.swift
//  Grintafy
//
//  Created by admin on 14/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class BioMetricPopUpVC: UIViewController {
    
    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
//    @IBOutlet weak var switchTouchId: UISwitchCustom!
//    @IBOutlet weak var switchFaceId: UISwitchCustom!
    
    @IBOutlet weak var switchFaceId: UISwitchCustomNew!
    @IBOutlet weak var imgBg: UIImageView!
    @IBOutlet weak var viewAnimateee: AnimatableView!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var switchTouchId: UISwitchCustomNew!
    @IBOutlet weak var lblFaceIDText: LabelTitle!
    @IBOutlet weak var lblTouchIdTxt: LabelTitle!
    @IBOutlet weak var btnSave: UIButton!
        
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL{
            btnBack?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        lblTitle.textAlignment = L102Language.isRTL ? .right : .left
        
        lblSubtitle.textAlignment = L102Language.isRTL ? .right : .left
        
        lblFaceIDText.textAlignment = L102Language.isRTL ? .right : .left
        
        lblTouchIdTxt.textAlignment = L102Language.isRTL ? .right : .left
        
        lblHeaderTitle?.text = "Enable Biometrics".localized
        lblTitle?.text = "Use your device biometrics next time you log in".localized
        lblSubtitle?.text = "Once biometrics is set up, you will always be able to use it for log-in".localized
        lblFaceIDText?.text = "Face ID".localized
        lblTouchIdTxt?.text = "Touch ID".localized
        btnSave?.setTitle("Save".localized, for: .normal)
        
        switchFaceId.superview?.isHidden = !(BioMetricAuthenticator.shared.faceIDAvailable())
        switchTouchId.superview?.isHidden = !(BioMetricAuthenticator.shared.touchIDAvailable())
        
        imgBg.addTapGesture { [weak self] (gesture) in
            self?.dismiss(animated: true)
        }
        
        viewAnimateee.addTapGesture { [weak self] (gesture) in
           // self?.dismiss(animated: true)
        }
        
    }
    
    @IBAction func didTapBackNew(_ sender: Any) {
        
//        self.navigationController?.popToRootViewController(animated: false)
        self.dismiss(animated: true)
        
    }
    
    @IBAction func biometricAuthenticationClicked(_ sender: Any) {
        
        if !(switchFaceId.isOn || switchTouchId.isOn){
            
            landToHomePage()
            return
        }
        
        // start authentication

        BioMetricAuthenticator.authenticateWithBioMetrics(reason: "") { [weak self] (result) in
                
            switch result {
            case .success( _):
                
                self?.biometricSuccess()
                debugPrint("Success")
                break
                
            case .failure(let error):
                
                switch error {
                    
                // device does not support biometric (face id or touch id) authentication
                case .biometryNotAvailable:
                    
                    UtilityFunctions.showWithOk(alert: "Alert".localized, message: error.message(), buttonTitle: "Ok") {
                        
                    }
                    
                // No biometry enrolled in this device, ask user to register fingerprint or face
                case .biometryNotEnrolled:
                    
                    UtilityFunctions.showWithOk(alert: "Settings".localized, message: error.message(), buttonTitle: "Go To Settings") {
                        
                    }
                    
                // show alternatives on fallback button clicked
                case .fallback:

                    break
                    // Biometry is locked out now, because there were too many failed attempts.
                // Need to enter device passcode to unlock.
                case .biometryLockedout:
                    self?.showPasscodeAuthentication(message: error.message())
                    
                // do nothing on canceled by system or user
                case .canceledBySystem, .canceledByUser:
                    break
                    
                // show error for any other reason
                default:
                    UtilityFunctions.showWithOk(alert: "Alert".localized, message: error.message(), buttonTitle: "Ok") {
                        
                    }
                }
            }
        }
    }
    
    // show passcode authentication
    func showPasscodeAuthentication(message: String) {
        
        BioMetricAuthenticator.authenticateWithPasscode(reason: message) { [weak self] (result) in
            switch result {
            case .success( _):
                self?.biometricSuccess()
                debugPrint("Success")
                break
            case .failure(let error):
                print(error.message())
            }
        }
    }
    
    func biometricSuccess(){
        
        APIManager.shared.request(with: LoginEndpoint.biometricLink, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                if let data = responseValue as? BiometricLink{
                 
                    data.email = UserSingleton.shared.loggedInUser?.data?.email
                    data.phonenumber = UserSingleton.shared.loggedInUser?.data?.mobileNo
                    data.countryCode = UserSingleton.shared.loggedInUser?.data?.countryCode
                    
                    UserSingleton.shared.biometricData = data
                    
                    self?.landToHomePage()
                }
                
                break
                
            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    func landToHomePage(){
        
//        self.changeWindowRootViewController()
//        self.initializeChatListners()
    }

}
