//
//  BiometricViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 19/02/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class BiometricViewController: BaseViewController {

    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var switchTouchId: UISwitchCustom!
    @IBOutlet weak var switchFaceId: UISwitchCustom!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        lblTitle.textAlignment = L102Language.isRTL ? .right : .left
        
        lblSubtitle.textAlignment = L102Language.isRTL ? .right : .left
        
        switchFaceId.superview?.isHidden = !(BioMetricAuthenticator.shared.faceIDAvailable())
        switchTouchId.superview?.isHidden = !(BioMetricAuthenticator.shared.touchIDAvailable())
        
    }
    
    @IBAction func didTapBackNew(_ sender: Any) {
        
        self.navigationController?.popToRootViewController(animated: false)
        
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
        
        self.changeWindowRootViewController()
        self.initializeChatListners()
    }

}
