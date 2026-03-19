//
//  DeleteAccountVerificationPopup.swift
//  Grintafy
//
//  Created by admin on 14/01/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import FirebaseAuth
import EZSwiftExtensions

class DeleteAccountVerificationPopup: VerifyViewController {

    @IBOutlet weak var lblSubtitleDetail: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewBG: UIView!
    
    var delegate:OTPVerificationPopupDelegate?
    var isFromForgot:Bool = false
    var countryCode:String?
    var firebase = false
    var isSTCPay:Bool = false
    var type = ""
    var confirmClouser :((String,String)->())?
    
    private var isFromEmail:Bool{
        return email != nil
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        hideError()
        // Do any additional setup after loading the view.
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
        
        let leftTime = UserSingleton.resendTimerValueLeftInSeconds()
        
        startTimer(from: 60 - leftTime)
        
        if L102Language.isRTL {
            
            lblTimeLeft?.textAlignment = L102Language.isRTL ? .right : .left
        }
        
        if type == "mobile"{

            if isSTCPay{
                
                if L102Language.isRTL{
                    lblHeader.text = "lbl.enterOTPMobile".localized//" الرجاء ادخال رمز التفعيل المرسل الى رقم الجوال \u{200E}\(^countryCode)\(phoneNumber ?? "")";
                }else{
                    lblHeader.text =  "lbl.enterOTPMobile".localized//"Please enter the Verification code sent to the STC mobile number".localized + "\(^countryCode)\(phoneNumber ?? "")";
                }
            }else{
                if L102Language.isRTL{
                    lblHeader.text = "lbl.enterOTPMobile".localized//" الرجاء ادخال رمز التفعيل المرسل الى رقم الجوال \u{200E}\(^countryCode)\(phoneNumber ?? "")";
                }else{
                    lblHeader.text =  "lbl.enterOTPMobile".localized//"string.otpSentTo".localized + "\(^countryCode)\(phoneNumber ?? "")";
                }
                
            }
            
            
        }else{
            lblHeader.text = "lbl.enterOTPEmail".localized//"lbl.enterOTPEmail".localized

        }
    }
    

   
    override func resendCode() {
        
        for _ in 0...5{
            
            viewPinCode.deleteBackward()
        }
        
        otpFieldView.clearField()
        
        GIFLoader.shared.showGIFLoaderXib()
        
        if firebase == true{
            PhoneAuthProvider.provider().verifyPhoneNumber("\(^countryCode)\(^phoneNumber)", uiDelegate: nil) { (verificationID, error) in
                GIFLoader.shared.hideGIFLoaderXib()
                if let error = error {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                    return
                }
                self.startTimer()
                UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
            }
        }else{
            
            if type == "mobile" || type == "email"{
                let otpText = UtilityFunctions.toEnglishNumber(number: self.otpString)
                confirmClouser?(^otpText,"resend")
                self.startTimer()
                //  self.verifyOTP(otp: ^otpText, btn: btn)
                
            }
            
        }
            
            
        
    }
    
    func sendOTPForEmail(email:String?){
        
        APIManager.shared.request(with: LoginEndpoint.changeEmail(email: email), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                break
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
    override func verifyMobileNo(btn : UIButton) {
        
        let otpText = UtilityFunctions.toEnglishNumber(number: self.otpString)
        
        if firebase == true{
            let verificationID = UserDefaults.standard.string(forKey: "authVerificationID")
            let credential = PhoneAuthProvider.provider().credential(
                withVerificationID: ^verificationID,
                verificationCode: otpText)
            
            Auth.auth().signIn(with: credential) { [self] (authResult, error) in
                if let error = error {
                    btn.isUserInteractionEnabled = true
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                    return
                }
                UserDefaults.standard.set(nil, forKey: "authVerificationID")
                confirmClouser?(^otpText,"")
                //  self.verifyOTP(otp: ^otpText,btn:btn)
            }
        }else{
            if type == "mobile" || type == "email"{
                confirmClouser?(^otpText,"")
                btn.isUserInteractionEnabled = true
                //  self.verifyOTP(otp: ^otpText, btn: btn)
                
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
    
    @IBAction func btnCloseClicked(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
}
