//
//  PhoneNumberViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import FirebaseAuth
import DropDown

class PhoneNumberViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var btnSignupEmailPhone: UIButton!
    @IBOutlet weak var btnSkip: UIButton!
    @IBOutlet weak var textFieldPhoneNumber: EnglishOnlyTextFieldForPhone!
    @IBOutlet weak var btnCheck: CheckBox!
    @IBOutlet weak var btnCountryCode: UIButton!
    @IBOutlet weak var btnSendCode: UIButton!
    @IBOutlet weak var viewPhoneNumber: UIStackView!
    @IBOutlet weak var lblAgreement: UILabel!
    @IBOutlet weak var lblTermsAndCondition: UILabel!
    @IBOutlet weak var viewEmail: UIView!
    @IBOutlet weak var textFieldEmail: ACFloatingTextfield!
    @IBOutlet weak var segmentEmailOrPhone: UISegmentedControl!
    @IBOutlet weak var btnLogin: UIButton!
    @IBOutlet weak var buttonChangeLanguage: UIButton!

    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var stackViewPhone: UIStackView!
    
    //MARK:- Properties
    var isSaudiNumber = false
    var unifonicCodes = UserSingleton.shared.saudiCountries ?? ["+966","+971","+20"]
    var lastSigningUpUser:AnyObject?
    
    var isPhoneSelected = true{
        didSet{
            
            btnSignupEmailPhone.setImage(isPhoneSelected ? #imageLiteral(resourceName: "ic_email") : #imageLiteral(resourceName: "ic_phone"), for: .normal)
        }
    }
    
    //MARK:-Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
     
        if UIDevice.current.screenType != .iPhones_5_5s_5c_SE{
            btnSkip?.titleLabel?.font = UIFont(name: AppFontName.meduim.get(), size: 12)
        }
        
        textFieldPhoneNumber.delegate = self
        if(L102Language.isRTL == true) {
            //            viewPhoneNumber.appearance().semanticContentAttribute = .forceRightToLeft
            viewPhoneNumber.semanticContentAttribute = .forceLeftToRight
//            btnSendCode.transform = CGAffineTransform(scaleX: -1, y: 1)
            ///  viewPhoneNumber.transform =  CGAffineTransform(scaleX: -1, y: 1)
            buttonChangeLanguage?.setTitle("عربي ", for: .normal)
            
            stackViewPhone.semanticContentAttribute = .forceLeftToRight

        }else if L102Language.currentAppleLanguageFull().lowercased().contains("en"){
            
            buttonChangeLanguage?.setTitle("English ", for: .normal)

        }else{
            buttonChangeLanguage?.setTitle("Spanish ", for: .normal)
        }
        
        //        lblTermsAndCondition.
        lblTermsAndCondition?.addTapGesture { [weak self] (gesture) in
            
            let termVC = StoryboardScene.SideMenu.termsOfServiceViewController.instantiate()
            termVC.isFromLogin = true
            self?.pushVC(termVC)
        }
        
        //TextFieldAlignMent Change for different language
        textFieldPhoneNumber.textAlignment = L102Language.isRTL ? .right : .left
     //   textFieldPhoneNumber.placeholderTextAlignment = L102Language.isRTL ? .right : .left
        lblAgreement?.textAlignment = L102Language.isRTL ? .right : .left
        lblHeader.textAlignment = L102Language.isRTL ? .right : .left
        
        textFieldEmail.keyboardType = .default
        textFieldEmail.textAlignment = L102Language.isRTL ? .right : .left
       // textFieldEmail.placeholderTextAlignment = L102Language.isRTL ? .right : .left
        
        viewEmail.isHidden = true
        let segmentSelectedText = [NSAttributedString.Key.foregroundColor: UIColor.white]
        segmentEmailOrPhone.setTitleTextAttributes(segmentSelectedText, for: .selected)
        
        let segmentUnselectedText = [NSAttributedString.Key.foregroundColor: UIColor.white]
        segmentEmailOrPhone.setTitleTextAttributes(segmentUnselectedText, for: .normal)
        
        
        if #available(iOS 13, *){
            segmentEmailOrPhone.ensureiOS12Style()
        }
        
        self.setCurrentCountryImage()
        
        segmentEmailOrPhone.selectedSegmentIndex = 0
        segmentModeChanged(segmentEmailOrPhone)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        EventsManager.logEvent(withNameString: "RegisterMobileScreenAppeared", infoDictionary: nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        DispatchQueue.main.async {
//            let _ =  self.textFieldPhoneNumber.becomeFirstResponder()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
//        btnSendCode.layer.cornerRadius = btnSendCode.frame.size.height/2
//        btnSendCode.layer.masksToBounds = true
//
//        btnLogin.layer.cornerRadius = btnLogin.frame.size.height/2
//        btnLogin.layer.masksToBounds = true
    }
    
    @IBAction func didTapEmailOrPhone(_ sender: UIButton) {
        
        isPhoneSelected = !isPhoneSelected
        
        segmentEmailOrPhone.selectedSegmentIndex = isPhoneSelected ? 0 : 1
        segmentModeChanged(segmentEmailOrPhone)
        
    }
    
    @IBAction func segmentModeChanged(_ sender: Any) {
        switch (sender as! UISegmentedControl).selectedSegmentIndex{
        case 0:
            viewPhoneNumber.isHidden = false
            viewEmail.isHidden = true
            lblHeader.text = "An OTP will be sent to the entered mobile number for verification".localized
        case 1:
            viewPhoneNumber.isHidden = true
            viewEmail.isHidden = false
            lblHeader.text = "An OTP will be sent to the entered email address for verification".localized
        default:
            break
        }
    }
    
    //MARK: - UItextField Delegate
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        
        let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
        let compSepByCharInSet = string.components(separatedBy: aSet)
        let numberFiltered = compSepByCharInSet.joined(separator: "")
        
        if string == numberFiltered {
            
            if text == "" && string == "0" {
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "startWithZero".localized, type: .info)
                return false
            }
            
            let newLength = text.count + string.count - range.length
            
            if btnCountryCode.title(for: .normal) == "+966" {
                return newLength <= 9
            } else {
                return newLength <= 12
            }
            
        } else {
            
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "alertTitle.PhoneNoEnglish".localized , type: .info)
            return false
        }
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == textFieldPhoneNumber {
            textFieldPhoneNumber.textAlignment = .left
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == textFieldPhoneNumber {
            textFieldPhoneNumber.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : .left
        }
    }
    
    //MARK: - Functions
    func Validate() -> Valid {
        
        switch segmentEmailOrPhone.selectedSegmentIndex{
            
        case 0:
            
            let value:Valid = Validation.sharedInstance.validate(registerPhone: textFieldPhoneNumber.text, btnCountryCode: btnCountryCode.title(for: .normal))
            return value
            
        case 1:
            
            let value:Valid = Validation.sharedInstance.validateEmail(email: textFieldEmail.text?.lowercased() ?? "")
            return value
            
        default:
            
            return Valid.failure("error");
        }
        
    }
    
    //MARK: - API Register Phone
    
    func registerPhone(btn : UIButton) {
        
        APIManager.shared.request(with: LoginEndpoint.register(countryCode: btnCountryCode.title(for: .normal), mobileNo: textFieldPhoneNumber.text, language:  L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN" , deviceToken: HelperNames.deviceToken.get(), deviceType: HelperNames.deviceType.get()), completion: {[weak self] (response) in
            
            switch response { 

            case .success(let responseValue):
                self?.handleResponse(response: responseValue)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func registerEmail(btn : UIButton) {
        APIManager.shared.request(with: LoginEndpoint.registerWithEmail(email: textFieldEmail.text?.lowercased(), language:  L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN" , deviceToken: HelperNames.deviceToken.get(), deviceType: HelperNames.deviceType.get()), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                self?.handleResponse(response: responseValue)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    
    @IBAction override func actionLanguageChange(_ sender: UISegmentedControl) {
        Utility.shared.shouldShowPhoneregistrationScreenAfterLanguageChange = true
        super.actionLanguageChange(sender)
    }
    
    
    func handleResponse(response:AnyObject?){
        guard let responses = response  as? PlayerLoginModal else {return}
        
        EventsManager.logEvent(withNameString: "PhoneRegistered", infoDictionary: nil)
        
        lastSigningUpUser = response
        
        (lastSigningUpUser as? PlayerLoginModal)?.data?.email = textFieldEmail.text?.trimmed().lowercased()
        (lastSigningUpUser as? PlayerLoginModal)?.data?.countryCode = self.btnCountryCode.currentTitle
        
        let step = responses.data?.profileSetUpStep
        
        switch step {
            
        case "0"? :
            
            if segmentEmailOrPhone.selectedSegmentIndex == 0{
                
                let phoneNo = "(\(^self.btnCountryCode.title(for: .normal))\(^self.textFieldPhoneNumber.text))"
                print(^self.btnCountryCode.title(for: .normal))
                
                if (unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.saudi != "firebase") || (!unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.outsideSaudi != "firebase"){
                    
                    let vc = StoryboardScene.LoginAndSignup.verifyViewController.instantiate()
                    vc.phoneNumber = phoneNo
                    vc.isSaudiNumber = true
                    self.pushVC(vc)
                    
                }else{
                    
                    GIFLoader.shared.showGIFLoaderXib()
                    
                    PhoneAuthProvider.provider().verifyPhoneNumber(phoneNo, uiDelegate: nil) { (verificationID, error) in
                        
                        GIFLoader.shared.hideGIFLoaderXib()

                        if let error = error {
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                            return
                        }
                        
                        UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                        let vc = StoryboardScene.LoginAndSignup.verifyViewController.instantiate()
                        vc.phoneNumber = phoneNo
                        self.pushVC(vc)
                    }
                    
                }
                
            }else{
                
                let vc = StoryboardScene.LoginAndSignup.verifyViewController.instantiate()
                vc.email = "\(^textFieldEmail.text)"
                self.pushVC(vc)
                
            }
            
        case "1"? :
            let vc = StoryboardScene.LoginAndSignup.createLoginViewController.instantiate()
            self.pushVC(vc)
            
        case "2"? :
            let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
            self.pushVC(vc)
            
        case "3"? :
            self.initializeChatListners()
            self.changeWindowRootViewController()
            
        default : break
        }
    }
    
    
    @IBAction func buttonActionlanguageChange(_ sender: Any) {
        let dropDown = DropDown()
        dropDown.dataSource = ["English","عربي","Spanish"]
        dropDown.anchorView = buttonChangeLanguage
        dropDown.show()
        dropDown.selectionAction = {
            [unowned self](index:Int,item:String) in
            self.buttonChangeLanguage.setTitle(item, for: .normal)
            self.changeLanguage(index:index)
        }
    }

    @IBAction func actionSkip(_ sender: UIButton) {
        
        self.apiGuestLogin()
    }

    func apiGuestLogin() {
        
        APIManager.shared.request(with: LoginEndpoint.guestLogin, completion: {[weak self] (response) in
            switch response {
                
            case .success(_):
                EventsManager.logEvent(withNameString: "GuestLogin", infoDictionary: nil)
                UserDefaults.standard.set(false, forKey: "newUser")
                UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed
                self?.changeWindowRootViewController()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }
}

//MARK: - Actions
extension PhoneNumberViewController{
    
    @IBAction func btnCountryCode(_ sender: Any) {
        
        self.view.endEditing(true)
        
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
        
    }
    
    //MARK: - Login Button Action
    @IBAction func btnMoveToLogin(_ sender: UIButton) {
        
        
        if UserDefaults.standard.object(forKey: "firsttimeEntering") != nil {
            if UserDefaults.standard.object(forKey: "firsttimeEntering") as! Bool == true && !(^navigationController?.viewControllers.contains(where: {$0.isKind(of: LoginViewController.self)})) {
                
                let vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
                pushVC(vc)
            }else{
                popVC()
            }
        }else{
            let vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
            pushVC(vc)
        }

    }
    
    //MARK: - Open URL
    @IBAction func btnWebsiteURL(_ sender: Any) {
    }
    
    //MARK: -  SendCode button action
    @IBAction func btnSendCode(_ sender: UIButton) {
        self.view.endEditing(true)
        let value = Validate()
        switch value {
        case .success:
            
            //            if !(/btnCheck?.isChecked){
            //                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.agreeTermsConditions".localized , type: .info)
            //                return
            //            }else {
            switch segmentEmailOrPhone.selectedSegmentIndex{
            case 0:
                
                let lastSignupUser = (lastSigningUpUser as? PlayerLoginModal)?.data
                let isResendTimeGone = (UserSingleton.resendTimerValueLeftInSeconds() <= 0)
                
                if lastSignupUser?.mobileNo == ^textFieldPhoneNumber.text && ^lastSignupUser?.countryCode == ^btnCountryCode.currentTitle && !isResendTimeGone {
                    
                    self.handleResponse(response: lastSigningUpUser)
                    
                }else{
                    
                    UserSingleton.shared.resendTimerLastTimeStamp = nil
                    self.registerPhone(btn : sender)
                    
                }
                
            case 1:
                
                let lastSignupUser = (lastSigningUpUser as? PlayerLoginModal)?.data
                let isResendTimeGone = (UserSingleton.resendTimerValueLeftInSeconds() <= 0)
                
                if lastSignupUser?.email == ^textFieldEmail.text?.trimmed().lowercased() && !(isResendTimeGone) {
                    
                    self.handleResponse(response: lastSigningUpUser)
                    
                }else{
                    
                    UserSingleton.shared.resendTimerLastTimeStamp = nil
                    self.registerEmail(btn: sender)
                    
                }
                
            default:
                break
            }
        //            }
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func setCurrentCountryImage(countryCode:String? = nil){// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            
            let (dialCode,_) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            self.btnCountryCode.setTitle("+" + dialCode, for: .normal)
            
        }
    }
}

//MARK: - Country Picker Delegates
extension PhoneNumberViewController: CountryCodeSearchDelegate {
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        self.btnCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
        
    }
    
}
 





    
