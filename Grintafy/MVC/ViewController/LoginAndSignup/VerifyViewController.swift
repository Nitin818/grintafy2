//
//  VerifyViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import FirebaseAuth

class VerifyViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var otpFieldView: OTPFieldView!
    @IBOutlet weak var lblTimeLeft: UILabel!
    @IBOutlet weak var viewPinCode: PinCodeTextField!
    @IBOutlet weak var lblJunkEmail: UILabel!
    
    @IBOutlet weak var lblEnterOtp: UILabel!
    @IBOutlet weak var btnCreateAccount: UIButton!
    
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var lblSubHeader: UILabel!
    @IBOutlet weak var btnResendCode:UIButton!
    
    //MARK:- Properties
    var accessToken : String?
    var phoneNumber : String?
    var email:String?
    var isSaudiNumber = false
    var timer:Timer?
    var emailScreen = false
    var timeLeft:Int = 0{
        didSet{
            
            self.btnResendCode.isUserInteractionEnabled = (timeLeft <= 0)
            self.lblTimeLeft.isHidden = (timeLeft <= 0)
            
            let min = "00:"//String((timeLeft / 60) % 60)
            let sec = String(format: "%02d", timeLeft)
            
            lblTimeLeft.text = "(\(min + sec))"
            
            if timeLeft <= 0 {
                self.timer?.invalidate()
            }
            
            btnResendCode.setTitleColor(self.btnResendCode.isUserInteractionEnabled ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor(hexString: "#B3B3B3"), for: .normal)
            lblTimeLeft.textColor = self.btnResendCode.isUserInteractionEnabled ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor(hexString: "#B3B3B3")
            
//            btnResendCode.alpha = self.btnResendCode.isUserInteractionEnabled ? 1 : 0.5
//            lblTimeLeft.alpha = self.btnResendCode.isUserInteractionEnabled ? 1 : 0.5
        }
    }
    var otpString:String = ""
    
    var isTimerRunning:Bool{
        return (timeLeft > 0)
    }
    
    deinit {
        timer?.invalidate()
    }
    
    //MARK: - Life Cycle Method
    override func viewDidLoad() {
        super.viewDidLoad()
        if emailScreen == false{
            setupOtpView()
        }
        
        initialSetup()
    }
    
    func initialSetup(){
        
        let leftTime = UserSingleton.resendTimerValueLeftInSeconds()
        
        startTimer(from: 60 - leftTime)
        
        if L102Language.isRTL {
            //            viewPinCode.isRTL = true
            // viewPinCode.transform = CGAffineTransform(scaleX: -1, y: 1)
//            btnCreateAccount.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblTimeLeft.textAlignment = L102Language.isRTL ? .right : .left
        }
        
        if let mail = email{
            lblEnterOtp.text = "lbl.enterOTPEmail".localized
            btnResendCode.setTitle("ResendEmail".localized, for: .normal)
            lblJunkEmail.isHidden = false
            // btnResendCode.setTitle("", for: .normal)
            
        }else{
            //btnResendCode.setTitle("", for: .normal)
            lblEnterOtp.text = "lbl.enterOTPMobile".localized
            btnResendCode.setTitle("ResendSMS".localized, for: .normal)
            lblJunkEmail.isHidden = true
        }
        
        
        
        lblHeader.textAlignment = L102Language.isRTL ? .right : .left
        lblSubHeader.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    func setupOtpView(){
        self.otpFieldView.fieldsCount = 6
        self.otpFieldView.fieldBorderWidth = 1.5
        self.otpFieldView.defaultBorderColor = UIColor.lightGray
        self.otpFieldView.filledBorderColor = UIColor.colorLightGreen
        self.otpFieldView.tintColor = UIColor.colorLightGreen
        self.otpFieldView.cursorColor = UIColor.colorLightGreen
        self.otpFieldView.displayType = .underlinedBottom
        self.otpFieldView.fieldSize = (UIScreen.main.bounds.width - 32 - (8 * 5))/6
        self.otpFieldView.separatorSpace = 8
        self.otpFieldView.shouldAllowIntermediateEditing = true
        self.otpFieldView.delegate = self
        
        self.otpFieldView.initializeUI()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        viewPinCode.pasteButton.removeFromSuperview()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        EventsManager.logEvent(withNameString: "OTPScreenAppeared", infoDictionary: nil)
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if isTimerRunning{
            
//            UserDefaults.standard.setValue(Date(), forKeyPath: "resend_timer")
            UserDefaults.standard.setValue(timeLeft, forKeyPath: "resend_timer_last_value")
            
        }
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        btnCreateAccount.layer.cornerRadius = 4//btnCreateAccount.frame.size.height/2
        btnCreateAccount.layer.masksToBounds = true
    }
    
  
    func startTimer(from:Int = 60){
        
        if from == 60 {
            
            UserSingleton.shared.resendTimerLastTimeStamp = Date()
            
        }
                
        self.btnResendCode.isUserInteractionEnabled = false
        self.timeLeft = from
        
        self.timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: { [weak self] (timer) in
            
            self?.timeLeft -= 1
            
        })
        
    }
    
    func resendApi(){
        
        APIManager.shared.request(with: LoginEndpoint.reSendVerificationcode, completion: { [weak self] (response) in
            GIFLoader.shared.hideGIFLoaderXib()
            switch response {
                
            case .success(let responseValue):
                
                if (responseValue != nil) {
                    Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
                    self?.startTimer()
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func resendCode() {
        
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
            PhoneAuthProvider.provider().verifyPhoneNumber(^phoneNumber, uiDelegate: nil) { [weak self] (verificationID, error) in
                GIFLoader.shared.hideGIFLoaderXib()
                if let error = error {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                    return
                }
                self?.startTimer()
                UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                Alerts.shared.show(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
            }
        }
    }
    
    func verifyMobileNo(btn : UIButton) {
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
            
            Auth.auth().signIn(with: credential) { (authResult, error) in
                if let error = error {
                    GIFLoader.shared.hideGIFLoaderXib()

                    btn.isUserInteractionEnabled = true
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                    
                    return
                }
                UserDefaults.standard.set(nil, forKey: "authVerificationID")
                
                self.verifyOTP(otp: ^otpText,btn:btn)
            }
        }
    }
    
    func verifyOTP(otp:String,btn:UIButton){
        APIManager.shared.request(with: LoginEndpoint.verifyMobileNo(verificationCode: otp), completion:  { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? VerifyMobileNoModal else {return}
                
                EventsManager.logEvent(withNameString: "MobileVerified", infoDictionary: nil)
                let step = responses.data?.profileSetUpStep
                btn.isUserInteractionEnabled = true
                
                switch step {
                case "0"? :
                    let vc = StoryboardScene.LoginAndSignup.verifyViewController.instantiate()
                    self.pushVC(vc)
                case "1"? :
                    let vc = StoryboardScene.LoginAndSignup.createLoginViewController.instantiate()
                    vc.isfromOtp = true
                    self.pushVC(vc)
                case "2"? :
                    let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
                    self.pushVC(vc)
                case "3"? :
                    let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
                    self.pushVC(vc)
                    
                default : break
                }
                
            case.failure(let str, let msg):
                btn.isUserInteractionEnabled = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
}

//MARK: - Actions
extension VerifyViewController{
    
    //MARK: - Create Account button action
    @IBAction func btnCreateAccount(_ sender: UIButton) {
        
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
    
    @IBAction func ResendCode(_ sender: Any) {
        resendCode()
    }
    
}

extension VerifyViewController: OTPFieldViewDelegate {
    
    func hasEnteredAllOTP(hasEnteredAll hasEntered: Bool) -> Bool {
        print("Has entered all OTP? \(hasEntered)")
        
        if hasEntered{
            btnCreateAccount(btnCreateAccount)
        }
        
        return false
    }
    
    func shouldBecomeFirstResponderForOTP(otpTextFieldIndex index: Int) -> Bool {
        return true
    }
    
    func enteredOTP(otp otpString: String) {
        print("OTPString: \(otpString)")
        self.otpString = otpString
    }
}
