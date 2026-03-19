////
////  OTPVerificationPopup.swift
////  Grintafy
////
////  Created by Apple on 04/02/20.
////  Copyright © 2020 com.example. All rights reserved.
////
//
import UIKit
import FirebaseAuth

protocol OTPVerificationPopupDelegate {
    func otpVerified(countryCode:String,phoneNum:String)
    func otpVerifiedSTC(countryCode:String,phoneNum:String)
    func otpVerifiedForEmail(email:String)
}
extension OTPVerificationPopupDelegate {

    func otpVerifiedSTC(countryCode:String,phoneNum:String) {
        //this is a empty implementation to allow this method to be optional
    }

    func otpVerifiedForEmail(email:String) {

    }
}
//
//class OTPVerificationPopup: UIViewController {
//
//    //MARK: - IBOutlets
//    @IBOutlet weak var lblHeader: UILabel!
//
//    @IBOutlet weak var textFieldOTP: PinCodeTextField!
//    @IBOutlet weak var btnSubmit: UIButton!
//    var delegate:OTPVerificationPopupDelegate?
//    var phoneNumber : String?
//    var countryCode:String?
//    var isSaudiNumber = false
//    var email:String?
//    var unifonicCodes = UserSingleton.shared.saudiCountries ?? ["+966","+971"]
//    private var isFromEmail:Bool{
//        return email != nil
//    }
//    var isSTCPay:Bool = false
//    //MARK: - Life Cycle Methods
//    override func viewDidLoad() {
//        super.viewDidLoad()
//
//
//        if isFromEmail{
//
//            lblHeader.text = "lbl.enterOTPEmail".localized
//
//        }else{
//
//            if isSTCPay{
//
//                if L102Language.isRTL{
//                    lblHeader.text = " الرجاء ادخال رمز التفعيل المرسل الى رقم الجوال \u{200E}\(^countryCode)\(phoneNumber ?? "")";
//                }else{
//                    lblHeader.text =  "Please enter the Verification code sent to the STC mobile number".localized + "\(^countryCode)\(phoneNumber ?? "")";
//                }
//            }else{
//                if L102Language.isRTL{
//                    lblHeader.text = " الرجاء ادخال رمز التفعيل المرسل الى رقم الجوال \u{200E}\(^countryCode)\(phoneNumber ?? "")";
//                }else{
//                    lblHeader.text =  "string.otpSentTo".localized + "\(^countryCode)\(phoneNumber ?? "")";
//                }
//
//            }
//
//
//        }
//    }
//
//    override func viewDidAppear(_ animated: Bool) {
//        super.viewDidAppear(true)
//
//
//    }
//
//    //MARK: - IBAction Methods
//    @IBAction func btnActionResend(_ sender: Any) {
//        resendCode()
//    }
//
//    @IBAction func btnActionSend(_ sender: UIButton) {
//        if ^(textFieldOTP.text?.count) < 6 {
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.enter5DigitCode".localized, type: .info)
//        }else{
//            verifyMobileNo(btn: sender)
//        }
//
//    }
//
//    @IBAction func btnActionClose(_ sender: Any) {
//        self.dismiss(animated: false, completion: nil)
//    }
//
//    func resendCode() {
//        GIFLoader.shared.showGIFLoaderXib()
//
//        if isFromEmail{
//
//            self.sendOTPForEmail(email: email)
//
//        }else{
//
//            if isSaudiNumber{
//
//                if isSTCPay{
//
//                    APIManager.shared.request(with: LoginEndpoint.linkSTCMobile(countryCode:^countryCode , mobileNo:^phoneNumber), completion: {[weak self] (response) in
//
//                        switch response {
//
//                        case .success(let responseValue):
//                            Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
//
//                        case.failure(let str, let msg):
//                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                        }
//                    }, loader: true)
//
//                }else{
//
//                    APIManager.shared.request(with: LoginEndpoint.linkMobile(countryCode:^countryCode , mobileNo:^phoneNumber ), completion: {[weak self] (response) in
//
//                        switch response {
//
//                        case .success(let responseValue):
//                            Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
//
//                        case.failure(let str, let msg):
//                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                        }
//                    }, loader: true)
//                }
//            }else{
//                PhoneAuthProvider.provider().verifyPhoneNumber("\(^countryCode)\(^phoneNumber)", uiDelegate: nil) { (verificationID, error) in
//                    GIFLoader.shared.hideGIFLoaderXib()
//                    if let error = error {
//                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
//                        return
//                    }
//                    UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
//                    Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
//                }
//            }
//        }
//    }
//
//    func sendOTPForEmail(email:String?){
//
//        APIManager.shared.request(with: LoginEndpoint.changeEmail(email: email), completion: {[weak self] (response) in
//
//            switch response {
//
//            case .success(let responseValue):
//                    break
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//            }
//            }, loader: true)
//
//    }
//
//    func verifyMobileNo(btn : UIButton) {
//
//        let otpText = UtilityFunctions.toEnglishNumber(number: ^textFieldOTP.text)
//
//        if isFromEmail{
//
//            self.verifyOTP(otp: ^otpText, btn: btn)
//
//        }else{
//
//            if isSaudiNumber{
//                verifyOTP(otp: ^otpText, btn: btn)
//            }else{
//                let verificationID = UserDefaults.standard.string(forKey: "authVerificationID")
//                let credential = PhoneAuthProvider.provider().credential(
//                    withVerificationID: ^verificationID,
//                    verificationCode: otpText)
//
//                Auth.auth().signIn(with: credential) { (authResult, error) in
//                    if let error = error {
//                        btn.isUserInteractionEnabled = true
//                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
//                        return
//                    }
//                    UserDefaults.standard.set(nil, forKey: "authVerificationID")
//                    self.verifyOTP(otp: ^otpText,btn:btn)
//                }
//            }
//        }
//    }
//
//    func verifyOTP(otp:String,btn:UIButton){
//
//        APIManager.shared.request(with: LoginEndpoint.verifyMobileWithNumber(verificationCode: otp,mobileNo:phoneNumber,countryCode:countryCode, email: email, stcPay: isSTCPay == false ? nil : isSTCPay), completion:  { [weak self] (response) in
//            switch response {
//
//            case .success(let responseValue):
//                guard let responses = responseValue  as? VerifyMobileNoModal else {return}
//
//                EventsManager.logEvent(withNameString: ^self?.isFromEmail ? "EmailVerified" : "MobileVerified", infoDictionary: nil)
////                let step = responses.data?.profileSetUpStep
//                btn.isUserInteractionEnabled = true
//                self?.dismiss(animated: false, completion: nil)
//
//                if ^self?.isFromEmail{
//
//                    self?.delegate?.otpVerifiedForEmail(email: (self?.email)!)
//
//                }else{
//
//                    if ^self?.isSTCPay{
//
//                        self?.delegate?.otpVerifiedSTC(countryCode:^self?.countryCode,phoneNum:^self?.phoneNumber)
//
//                    }else{
//
//                        self?.delegate?.otpVerified(countryCode:^self?.countryCode,phoneNum:^self?.phoneNumber)
//                    }
//
//                }
//
//            case.failure(let str, let msg):
//                btn.isUserInteractionEnabled = true
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//            }
//        }, loader: true)
//    }
//}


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

class OTPVerificationPopup: VerifyViewController {

    @IBOutlet weak var lblSubtitleDetail: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblReceiveCode: UILabel!
    @IBOutlet weak var viewEmail: UIView!
    @IBOutlet weak var textFieldEmail: ACFloatingTextfield!
    @IBOutlet weak var viewResend: UIView!
    @IBOutlet weak var btnConfirmBottomConstraint: NSLayoutConstraint! //24
    
    var delegate:OTPVerificationPopupDelegate?
    var isFromForgot:Bool = false
    var countryCode:String?
    var isSTCPay:Bool = false
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    private var isFromEmail:Bool{
        return email != nil
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        hideError()
        btnResendCode?.setTitle("Resend".localized, for: .normal)
        btnCreateAccount?.setTitle("ConfirmAccount".localized, for: .normal)
        lblReceiveCode?.text = "Didn’t receive the code?".localized
        textFieldEmail.placeholder = "Email Address".localized
        // Do any additional setup after loading the view.
        if L102Language.isRTL {
            
            lblTimeLeft?.textAlignment = L102Language.isRTL ? .right : .left
         //   textFieldEmail?.labelPlaceholder?.textAlignment = .right
            textFieldEmail?.textAlignment = .right
        }
        textFieldEmail?.textAlignment = L102Language.isRTL ? .right : .left
        textFieldEmail?.disableFloatingLabel = true
        
        if emailScreen == true{
            viewEmail.isHidden = false
            otpFieldView.isHidden = true
            viewResend.isHidden = true
        }else{
            viewEmail.isHidden = true
            textFieldEmail.isHidden = true
            otpFieldView.isHidden = false
            viewResend.isHidden = false
            let leftTime = UserSingleton.resendTimerValueLeftInSeconds()
            startTimer(from: 60 - leftTime)
            setupOtpView()
        }
        
        // Keyboard observers
           NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
           NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if self.view.frame.origin.y == 0 {
            if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
                self.view.frame.origin.y -= keyboardSize.height / 2 // Or fixed value
            }
        }
    }

    @objc func keyboardWillHide(_ notification: Notification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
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
        
        if emailScreen == true{
            viewEmail.isHidden = false
            viewPinCode.isHidden = true
            viewResend.isHidden = true
            btnConfirmBottomConstraint.constant = 50
        }else{
            viewEmail.isHidden = true
            viewResend.isHidden = false
            let leftTime = UserSingleton.resendTimerValueLeftInSeconds()
            startTimer(from: 60 - leftTime)
            setupOtpView()
        }
        
        if isFromEmail{
            if emailScreen == true{
                lblHeader.text = "Your email is required, please enter your email.".localized
            }else{
                lblHeader.text = "lbl.enterOTPEmail".localized
            }
        }else{
            
            if isSTCPay{
                
                if L102Language.isRTL{
                    lblHeader.text = " الرجاء ادخال رمز التفعيل المرسل الى رقم الجوال \u{200E}\(^countryCode)\(phoneNumber ?? "")";
                }else{
                    lblHeader.text =  "Please enter the Verification code sent to the STC mobile number".localized + "\(^countryCode)\(phoneNumber ?? "")";
                }
            }else{
                if L102Language.isRTL{
                    lblHeader.text = " الرجاء ادخال رمز التفعيل المرسل الى رقم الجوال \u{200E}\(^countryCode)\(phoneNumber ?? "")";
                }else{
                    lblHeader.text =  "string.otpSentTo".localized + "\(^countryCode)\(phoneNumber ?? "")";
                }
                
            }
            
            
        }
    }

    func isValidateEmail(email: String) -> Bool{
        
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,6}"
        let status = NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
        
        return status ? true : false
    }
   
    override func resendCode() {
        
        for _ in 0...5{
            
            viewPinCode.deleteBackward()
        }
        
        otpFieldView.clearField()
        
        GIFLoader.shared.showGIFLoaderXib()
        
        if isFromEmail{
            
            self.sendOTPForEmail(email: email, emailScreen: false)
            
        }else{
            
            if isSaudiNumber{
                
                if isSTCPay{
                    
                    APIManager.shared.request(with: LoginEndpoint.linkSTCMobile(countryCode:^countryCode , mobileNo:^phoneNumber), completion: {[weak self] (response) in
                        
                        switch response {
                            
                        case .success(let responseValue):
                            Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
                            
                        case.failure(let str, let msg):
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                        }
                    }, loader: true)
                    
                }else{
                    
                    APIManager.shared.request(with: LoginEndpoint.linkMobile(countryCode:^countryCode , mobileNo:^phoneNumber ), completion: {[weak self] (response) in
                        
                        switch response {
                            
                        case .success(let responseValue):
                            Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
                            GIFLoader.shared.hideGIFLoaderXib()

                        case.failure(let str, let msg):
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                        }
                    }, loader: true)
                }
            }else{
                PhoneAuthProvider.provider().verifyPhoneNumber("\(^countryCode)\(^phoneNumber)", uiDelegate: nil) { (verificationID, error) in
                    GIFLoader.shared.hideGIFLoaderXib()
                    if let error = error {
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                        return
                    }
                    UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                    Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
                }
            }
        }
    }
    
    func sendOTPForEmail(email:String?,emailScreen:Bool){
        
        APIManager.shared.request(with: LoginEndpoint.changeEmail(email: email), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                if emailScreen == true{
                    self?.emailScreen = false
                    self?.viewEmail.isHidden = true
                    self?.otpFieldView.isHidden = false
                    self?.viewResend.isHidden = false
                    self?.lblHeader?.text = "Please enter the code".localized
                    let leftTime = UserSingleton.resendTimerValueLeftInSeconds()
                    self?.startTimer(from: 60 - leftTime)
                    self?.btnConfirmBottomConstraint.constant = 24
                    self?.setupOtpView()
                   
                }
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
   override func verifyMobileNo(btn : UIButton) {
        
        let otpText = UtilityFunctions.toEnglishNumber(number: self.otpString)
        
        if isFromEmail{
            
            self.verifyOTP(otp: ^otpText, btn: btn)
            
        }else{
            
            if isSaudiNumber{
                verifyOTP(otp: ^otpText, btn: btn)
            }else{
                let verificationID = UserDefaults.standard.string(forKey: "authVerificationID")
                let credential = PhoneAuthProvider.provider().credential(
                    withVerificationID: ^verificationID,
                    verificationCode: otpText)
                
                Auth.auth().signIn(with: credential) { (authResult, error) in
                    if let error = error {
                        btn.isUserInteractionEnabled = true
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                        return
                    }
                    UserDefaults.standard.set(nil, forKey: "authVerificationID")
                    self.verifyOTP(otp: ^otpText,btn:btn)
                }
            }
        }
    }
    
    override func verifyOTP(otp:String,btn:UIButton){
        
        APIManager.shared.request(with: LoginEndpoint.verifyMobileWithNumber(verificationCode: otp,mobileNo:phoneNumber,countryCode:countryCode, email: email, stcPay: isSTCPay == false ? nil : isSTCPay), completion:  { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? VerifyMobileNoModal else {return}
                
                EventsManager.logEvent(withNameString: ^self?.isFromEmail ? "EmailVerified" : "MobileVerified", infoDictionary: nil)
                //                let step = responses.data?.profileSetUpStep
                btn.isUserInteractionEnabled = true
                self?.dismiss(animated: false, completion: nil)
                
                if ^self?.isFromEmail{
                    
                    self?.delegate?.otpVerifiedForEmail(email: (self?.email)!)
                    
                }else{
                    
                    if ^self?.isSTCPay{
                        
                        self?.delegate?.otpVerifiedSTC(countryCode:^self?.countryCode,phoneNum:^self?.phoneNumber)
                        
                    }else{
                        
                        self?.delegate?.otpVerified(countryCode:^self?.countryCode,phoneNum:^self?.phoneNumber)
                    }
                    
                }
                
            case.failure(let str, let msg):
                btn.isUserInteractionEnabled = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: - Create Account button action
    @IBAction override func btnCreateAccount(_ sender: UIButton) {
        
        if emailScreen == true{
            let email = ^textFieldEmail.text?.trimmed()
            
            
            if textFieldEmail.text?.lowercased() == "" {
                
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "alert.enterEmail".localized, type: .info)
                
            } else if !isValidateEmail(email: ^textFieldEmail.text?.lowercased()) {
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.enterValidEmail".localized, type: .info)
                
            } else {
                self.email = email
                self.sendOTPForEmail(email: email, emailScreen: true)
            }
        }else{
        
        if ^(otpString.count) < 6 {
            if (isShowErrorOnTyping){
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.enter5DigitCode".localized, type: .info)
            }else{
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.enter5DigitCode".localized, type: .info)
            }
        }else{
            self.view.endEditing(true)
            
            sender.isUserInteractionEnabled = false
            self.verifyMobileNo(btn : sender)
        }
    }
    }
    
    @IBAction func closeClicked(_ sender: UIButton) {
        view.endEditing(true)
        self.dismiss(animated: false, completion: nil)
    }
    
}
