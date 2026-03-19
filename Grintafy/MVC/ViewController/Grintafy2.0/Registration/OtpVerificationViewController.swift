//
//  OtpVerificationViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 03/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import FirebaseAuth
import EZSwiftExtensions

class OtpVerificationViewController: VerifyViewController {

    @IBOutlet weak var lblSubtitleDetail: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewOtpSuccess: UIView!
    var registrationModal:RegistrationModalData?
    var isFromForgot:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        hideError()
        UserSingleton.shared.lastLoggingUser = registrationModal
        // Do any additional setup after loading the view.
    }
    
    @IBAction func didTapChange(_ sender: Any) {
        
        navigationController?.viewControllers.forEach({ vc in
            if (vc.isKind(of: RegisterLandingPageViewController.self)){
                self.navigationController?.popToViewController(vc, animated: true)
            }
        })
        
    }
    
    override func setupOtpView() {
        
        self.otpFieldView.fieldsCount = 6
        self.otpFieldView.fieldBorderWidth = 1.5
        self.otpFieldView.defaultBorderColor = UIColor(hexString: "#4D4D4D")
        self.otpFieldView.filledBorderColor = UIColor.colorLightGreen
        self.otpFieldView.tintColor = UIColor.colorLightGreen
        self.otpFieldView.cursorColor = UIColor.colorLightGreen
        self.otpFieldView.displayType = .underlinedBottom
        self.otpFieldView.fieldSize = (UIScreen.main.bounds.width - 48 - (8 * 5))/6
        self.otpFieldView.separatorSpace = 8
        self.otpFieldView.shouldAllowIntermediateEditing = true
        self.otpFieldView.delegate = self
        self.otpFieldView.initializeUI()
        
    }
    
    override func initialSetup() {
        
        let leftTime = UserSingleton.resendTimerValueLeftInSeconds()
        
        startTimer(from: 60 - leftTime)
        
        if L102Language.isRTL {

            lblTimeLeft.textAlignment = L102Language.isRTL ? .right : .left
        }
        
        if let mail = email{
            
            lblHeader.text = "Verify your email".localized
            lblTitle.text = "Verify Email Address".localized
            
            let textEmail = "Email will be sent to".localized
            
            let localizedFormat = NSLocalizedString(textEmail + " %@", comment: "")

            // Provide the value to replace the placeholder
            let value = ^mail

            // Format the string using localized string interpolation
            let formattedString = String.localizedStringWithFormat(localizedFormat, String(value))
            
            let fullText = formattedString//L102Language.isRTL ? "\(String(describing: ^mail)) \("Email will be sent to".localized)" :  "\("Email will be sent to".localized) \(String(describing: ^mail))"
            
            let attributedString = NSMutableAttributedString(string: fullText)
            
            // Find the range of <phone number> in the text
            if let range = fullText.range(of: "\(String(describing: ^mail))") {
                // Set the green color attribute for <phone number>
                attributedString.addAttribute(.foregroundColor, value: UIColor.green, range: NSRange(range, in: fullText))
            }
            
            // Set the attributed text to the UILabel
            lblSubtitleDetail.attributedText = attributedString
            
//            lblEnterOtp.text = "\("OTP sent to".localized) \(^email)"
            btnResendCode.setTitle("Resend email".localized, for: .normal)
            lblJunkEmail.isHidden = false
            
        }else{
            
            lblHeader.text = "Verify your phone number".localized
            lblTitle.text = "Verify phone number".localized
            
            let textSms = "SMS will be sent to".localized
            
//            let localizedFormat = NSLocalizedString("SMS will be sent to %@", comment: "")
            let localizedFormat = NSLocalizedString(textSms + " %@", comment: "")


            // Provide the value to replace the placeholder
            let value = ^registrationModal?.dialingCode + ^phoneNumber

            // Format the string using localized string interpolation
            let formattedString = String.localizedStringWithFormat(localizedFormat, String(value))
            
            let fullText = formattedString
            
            let attributedString = NSMutableAttributedString(string: fullText)
            
            // Find the range of <phone number> in the text
            if let range = fullText.range(of: "\(String(describing:^registrationModal?.dialingCode + ^phoneNumber))") {
                // Set the green color attribute for <phone number>
                attributedString.addAttribute(.foregroundColor, value: UIColor.green, range: NSRange(range, in: fullText))
            }
            
            // Set the attributed text to the UILabel
            lblSubtitleDetail.attributedText = attributedString
            
//            lblEnterOtp.text = "\("OTP sent to".localized) \(^phoneNumber)"
            btnResendCode.setTitle("Resend SMS".localized, for: .normal)
            lblJunkEmail.isHidden = true
        }
        
        
        lblHeader.textAlignment = L102Language.isRTL ? .right : .left
        lblSubHeader.textAlignment = L102Language.isRTL ? .right : .left
    }

    override func verifyMobileNo(btn : UIButton) {
        let otpText = UtilityFunctions.toEnglishNumber(number: self.otpString)
        if let mail = email {
            verifyOTP(otp: ^otpText, btn: btn)
        }else if isSaudiNumber{
            verifyOTP(otp: ^otpText, btn: btn)
        }else{
            GIFLoader.shared.showGIFLoaderXib()
            
            let verificationID = UserDefaults.standard.string(forKey: "authVerificationID")
            let credential = PhoneAuthProvider.provider().credential(
                withVerificationID: ^verificationID,
                verificationCode: otpText)
            
            Auth.auth().signIn(with: credential) { [weak self] (authResult, error) in
                
                if let error = error {
                    GIFLoader.shared.hideGIFLoaderXib()

                    btn.isUserInteractionEnabled = true
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
//                    self?.showError(message: ^error.localizedDescription)

                    return
                }
                
                UserDefaults.standard.set(nil, forKey: "authVerificationID")
                
                self?.verifyOTP(otp: ^otpText,btn:btn)
            }
        }
    }
    
    override func verifyOTP(otp:String,btn:UIButton){
        
        APIManager.shared.request(with: LoginEndpoint.otpVerify(userId: registrationModal?.userId, otp: otp, firebase: ^registrationModal?.firebase,forgot: isFromForgot,deviceToken: HelperNames.deviceToken.get(), deviceType: HelperNames.deviceType.get()), completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                GIFLoader.shared.hideGIFLoaderXib()
//                self?.viewOtpSuccess.isHidden = false
//                ez.runThisAfterDelay(seconds: 1.5) {
//
                    self?.handleResponse(response: responseValue)
//                }
                
            case.failure(let str, let msg):
                btn.isUserInteractionEnabled = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                self?.showError(message: ^str)
            }
            
        }, loader: true)
    }
    
    func handleResponse(response:AnyObject?){
        guard let responses = response  as? PlayerLoginModal else {return}

        let status = ^responses.data?.status
        
        switch ENUM_REGISTRATION_STATUS.init(rawValue: status) ?? .otp {
        
        case .details:
            UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
//            let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
//            if tutorialMenu == false{
//                 UserDefaults.standard.set(true, forKey: "checkChildTab")
//            }
            UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.Registration.registrationSetupProfileViewController.instantiate()
            vc.registrationModal = registrationModal
            self.pushVC(vc)
            
            break
            
        case .forgotPass:
            
            let vc = StoryboardScene.Registration.forgotPasswordViewController.instantiate()
            vc.registrationModal = registrationModal
            self.pushVC(vc)
            break
            
        case .home:
            UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
//            let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
//            if tutorialMenu == false{
//                 UserDefaults.standard.set(true, forKey: "checkChildTab")
//            }
            UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
            UserDefaults.standard.synchronize()
            self.initializeChatListners()
            self.changeWindowRootViewController()
            
           break
            
        default : break
        }
    }
    
    override func resendApi() {
            
        APIManager.shared.request(with: LoginEndpoint.resendOtp(userId: registrationModal?.userId, countryCode: registrationModal?.dialingCode, mobileNo: phoneNumber, email: email), completion: { [weak self] (response) in
            GIFLoader.shared.hideGIFLoaderXib()
            switch response {
                
            case .success(let responseValue):
                
                if (responseValue != nil) {
//                    self?.showError(message: "alert.newVerificationCodeSent".localized,isSuccess: true)
                    Alerts.shared.showOnTop(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
                    self?.startTimer()
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                self?.showError(message: ^str)
            }
        }, loader: true)
    }
    
    override func resendCode() {
        
        for _ in 0...5{
            
            viewPinCode.deleteBackward()
        }
        
        otpFieldView.clearField()
        
        GIFLoader.shared.showGIFLoaderXib()
        
        if let mail = email {
           
            resendApi()
            
        }else if isSaudiNumber{
            
            resendApi()
            
        }else{
            
            PhoneAuthProvider.provider().verifyPhoneNumber(^registrationModal?.dialingCode + ^phoneNumber, uiDelegate: nil) { [weak self] (verificationID, error) in
                
                GIFLoader.shared.hideGIFLoaderXib()
                if let error = error {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
//                    self?.showError(message: ^error.localizedDescription)
                    return
                }
                self?.startTimer()
                UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
//                self?.showError(message: "alert.newVerificationCodeSent".localized,isSuccess: true)
            }
            
        }
    }
}


