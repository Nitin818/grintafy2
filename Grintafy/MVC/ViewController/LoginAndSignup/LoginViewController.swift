//
//  LoginViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//


import UIKit
import EZSwiftExtensions
import DropDown
import IQKeyboardManagerSwift

class LoginViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var btnEmailUserName: UIButton!
    @IBOutlet weak var btnPhoneNumber: UIButton!
    @IBOutlet weak var btnSkip: UIButton!
    @IBOutlet weak var textFieldUserName: ACFloatingTextfield!
    @IBOutlet weak var textFieldPassword: ACFloatingTextfield!
    @IBOutlet weak var btnShowPassword: CheckBox!
    @IBOutlet weak var btnRemeberMe: CheckBox!
    @IBOutlet weak var btnForgotPass: UIButton!
    @IBOutlet weak var buttonChangeLanguage: UIButton!
    
    @IBOutlet weak var btnLogin: UIButton!
    @IBOutlet weak var btnCreateAccount: UIButton!
    @IBOutlet weak var stackViewSkipAndForNow: UIStackView!
    
    @IBOutlet weak var constraintButtonHeight: NSLayoutConstraint!
    
    @IBOutlet weak var lineUsername: UIView!
    @IBOutlet weak var linePassword: UIView!
    @IBOutlet weak var segmentLoginMethod: UISegmentedControl!
    @IBOutlet weak var viewPhoneNumberFields: UIStackView!
    @IBOutlet weak var viewUsernameFields: UIView!
    @IBOutlet weak var buttonCountryCode: UIButton!
    @IBOutlet weak var textFieldPhone: EnglishOnlyTextFieldForPhone!
    @IBOutlet weak var constraintTopMargin: NSLayoutConstraint!
    
    private var revealingLoaded = false
    
    var isUsernameSelected = false
    
    override var shouldAutorotate: Bool {
        return revealingLoaded
    }
    
    var isShowAnimation = false
    var isFromGuestLogin = false
    
    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        textFieldPassword.keyboardType = .asciiCapable

        if UIDevice.current.screenType != .iPhones_5_5s_5c_SE{
            btnSkip?.titleLabel?.font = UIFont(name: AppFontName.meduim.get(), size: 12)
        }
        
        if L102Language.isRTL {
            btnLogin.titleLabel?.font = UIFont.init(name: AppFontName.bold.get(), size: 15)
            btnCreateAccount.titleLabel?.font = UIFont.init(name: AppFontName.bold.get(), size: 15)
            stackViewSkipAndForNow?.semanticContentAttribute = .forceLeftToRight
//            btnLogin.transform = CGAffineTransform(scaleX: -1, y: 1)
            viewPhoneNumberFields.semanticContentAttribute = .forceLeftToRight
            buttonChangeLanguage?.setTitle("عربي ", for: .normal)
            
            viewPhoneNumberFields.subviews.forEach { (view) in
                view.semanticContentAttribute = .forceLeftToRight
            }
            
        }else if L102Language.currentAppleLanguageFull().lowercased().contains("en"){
            buttonChangeLanguage?.setTitle("English ", for: .normal)
        }else{
            buttonChangeLanguage?.setTitle("Spanish ", for: .normal)
        }
        
        if UIScreen.main.bounds.size.height <= 667{
            constraintTopMargin?.constant = 30
        }
        
        textFieldUserName.textAlignment = L102Language.isRTL ? .right : .left
        textFieldPassword.textAlignment = L102Language.isRTL ? .right : .left
        textFieldPhone.textAlignment = L102Language.isRTL ? .right : .left
        textFieldUserName.keyboardType = .emailAddress
        self.changeTextFieldAlignment(textFields: [textFieldUserName , textFieldPassword])
        
        
        if Utility.shared.shouldShowPhoneregistrationScreenAfterLanguageChange {
            Utility.shared.shouldShowPhoneregistrationScreenAfterLanguageChange = false
            let vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
            self.navigationController?.pushViewController(vc, animated: false)
        }
        let segmentSelectedText = [NSAttributedString.Key.foregroundColor: UIColor.white]
        segmentControlLanguage?.setTitleTextAttributes(segmentSelectedText, for: .selected)
        
        segmentLoginMethod?.setTitleTextAttributes(segmentSelectedText, for: .selected)
        
        
        let segmentUnselectedText = [NSAttributedString.Key.foregroundColor: UIColor.white]
        segmentControlLanguage?.setTitleTextAttributes(segmentUnselectedText, for: .normal)
        
        segmentLoginMethod?.setTitleTextAttributes(segmentUnselectedText, for: .normal)
        textFieldUserName.delegate = self
        textFieldPassword.delegate = self
        textFieldPhone.delegate = self
        viewUsernameFields.isHidden = true
        
        ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
            
            if UserDefaults.standard.value(forKey: "loginType") as? String == "0" || UserDefaults.standard.value(forKey: "loginType") as? String == nil{
                
                self?.segmentLoginMethod?.selectedSegmentIndex = 0
                self?.viewPhoneNumberFields.isHidden = true
                self?.viewUsernameFields.isHidden = false
                self?.actionSegmentType(self?.btnEmailUserName ?? UIButton())
                
            }else{
                
                self?.viewPhoneNumberFields.isHidden = false
                self?.viewUsernameFields.isHidden = true
                self?.segmentLoginMethod?.selectedSegmentIndex = 1
                self?.actionSegmentType(self?.btnPhoneNumber ?? UIButton())
                
            }
        }
        
        
        if defaults.value(forKey: "countryCode") as? String == nil || defaults.value(forKey: "countryCode") as? String == "" {
            buttonCountryCode.setTitle("+966", for: .normal)
        }else{
            buttonCountryCode.setTitle(defaults.value(forKey:"countryCode") as? String, for: .normal)
        }
        
        if #available(iOS 13, *) { 
            segmentLoginMethod?.ensureiOS12Style()
        }
        
        btnForgotPass.contentMode = L102Language.isRTL ? .left : .right
        btnForgotPass.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        
        
        self.setCurrentCountryImage()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        textFieldUserName.text = defaults.value(forKey: "userName") as? String
        textFieldPassword.text = defaults.value(forKey: "password") as? String
        textFieldPhone.text = defaults.value(forKey:"phone") as? String
        btnRemeberMe.isChecked = defaults.value(forKey: "userName") as? String != nil ? true:false
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        btnCreateAccount.layer.cornerRadius = btnCreateAccount.frame.size.height/2
        btnCreateAccount.layer.masksToBounds = true
        //        btnLogin.layer.cornerRadius = btnLogin.frame.size.width/2
        //        btnLogin.layer.masksToBounds = true
    }
    
    //MARK: - UItextField Delegate
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == textFieldUserName{
            lineUsername.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            linePassword.backgroundColor = .lightGray
        }else if textField == textFieldPassword{
            lineUsername.backgroundColor = .lightGray
            linePassword.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        }else if textField == textFieldPhone {
            textFieldPhone.textAlignment = .left
            lineUsername.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            linePassword.backgroundColor = .lightGray
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        lineUsername.backgroundColor = .lightGray
        linePassword.backgroundColor = .lightGray
        
        if textField == textFieldPhone {
            textFieldPhone.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : .left
        }
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        let newLength = text.count + string.count - range.length
        
        if(textField == textFieldPassword) {
            return newLength <= 15
            
        } else if (textField == textFieldUserName) {
            return newLength <= 45
        }else if (textField == textFieldPhone){
            let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
            let compSepByCharInSet = string.components(separatedBy: aSet)
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if  string == numberFiltered {
                
                if text == "" && string == "0" {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "startWithZero".localized, type: .info)
                    return false
                }
                
                let newLength = text.count + string.count - range.length
                
                if buttonCountryCode.title(for: .normal) == "+966" {
                    return newLength <= 9
                } else {
                    return newLength <= 12
                }
                
            } else {
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "alertTitle.PhoneNoEnglish".localized , type: .info)
                return false
            }
        }
        
        return true
    }
    
    
    override func btnBack(_ sender: UIButton) {
        if (isFromGuestLogin){
            self.dismiss(animated: true)
        }else{
            super.btnBack(sender)
        }
    }
    
    //MARK: -  Api's Functions
    func playerLoginWithPhone(){
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        APIManager.shared.request(with: LoginEndpoint.playerLoginWithPhone(mobileNo: textFieldPhone.text, countryCode: buttonCountryCode.title(for: .normal), password: textFieldPassword.text, lat: lat, lng: lng, deviceToken: HelperNames.deviceToken.get(), deviceType: HelperNames.deviceType.get(), language: L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN" ), completion: {[weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PlayerLoginModal else {return}
                
                EventsManager.logEvent(withNameString: "PlayerLogin", infoDictionary: nil)
                
                let step = responses.data?.profileSetUpStep
                switch step {
                    
                case "1"? :
                    let vc = StoryboardScene.LoginAndSignup.createLoginViewController.instantiate()
                    self?.pushVC(vc)
                    
                case "2"? :
                    let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
                    self?.pushVC(vc)
                    
                case "3"? :
                    UserDefaults.standard.set(false, forKey: "firsttimeEntering")
                    
                    self?.changeWindowRootViewController()
                    self?.initializeChatListners()
                    
                default : break
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    
    func playerLogin() {
        
        APIManager.shared.request(with: LoginEndpoint.playerLogin(userName: textFieldUserName.text, password: textFieldPassword.text, lat: 0.0, lng: 0.0, deviceToken: HelperNames.deviceToken.get(), deviceType: HelperNames.deviceType.get(), language: L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN" ), completion: {[weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PlayerLoginModal else {return}
                
                EventsManager.logEvent(withNameString: "PlayerLogin", infoDictionary: nil)
                
                let step = responses.data?.profileSetUpStep
                switch step {
                    
                case "1"? :
                    let vc = StoryboardScene.LoginAndSignup.createLoginViewController.instantiate()
                    self?.pushVC(vc)
                    
                case "2"? :
                    let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
                    self?.pushVC(vc)
                    
                case "3"? :
                    UserDefaults.standard.set(false, forKey: "firsttimeEntering")
                    
                    self?.changeWindowRootViewController()
                    self?.initializeChatListners()
                    
                default : break
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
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
    
    func Validate() -> Valid {
        switch segmentLoginMethod?.selectedSegmentIndex{
        case 1:
            let value:Valid = Validation.sharedInstance.validate(registerPhone: textFieldPhone.text, btnCountryCode: buttonCountryCode.title(for: .normal))
            return value
        case 0:
            let value : Valid = Validation.sharedInstance.validate(login: textFieldUserName.text, passwrd: self.textFieldPassword.text)
            return value
            
        default:
            return Valid.failure("error");
        }
    }
    
    @IBAction func actionSkip(_ sender: UIButton) {
        
        self.apiGuestLogin()
    }
    
    @IBAction func actionSegmentType(_ sender: UIButton) {
        
        segmentLoginMethod.selectedSegmentIndex = sender == btnEmailUserName ? 0 : 1
        
        actionLoginMethodChange(segmentLoginMethod)
        
        btnPhoneNumber.setTitleColor(sender == btnPhoneNumber ? UIColor.colorLightGreen : UIColor.lightGray, for: .normal)
        btnEmailUserName.setTitleColor(sender == btnEmailUserName ? UIColor.colorLightGreen : UIColor.lightGray, for: .normal)
        
        self.view.viewWithTag(10)?.isHidden = sender == btnEmailUserName
        self.view.viewWithTag(20)?.isHidden = sender == btnPhoneNumber
    }
    
    @IBAction override func actionLanguageChange(_ sender: UISegmentedControl) {
        Utility.shared.shouldShowPhoneregistrationScreenAfterLanguageChange = false
        super.actionLanguageChange(sender)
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
    
    
    @IBAction func actionLoginMethodChange(_ sender: Any) {
        switch (sender as! UISegmentedControl).selectedSegmentIndex{
        case 1:
            viewPhoneNumberFields.isHidden = false
            viewUsernameFields.isHidden = true
        case 0:
            viewPhoneNumberFields.isHidden = true
            viewUsernameFields.isHidden = false
        default:
            break
        }
        
    }
    
    @IBAction func buttonActionCountryCode(_ sender: Any) {
        self.view.endEditing(true)
        
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
    }
    
    
}

//MARK: - Actions
extension LoginViewController{
    
    //MARK: - SignUp button action
    @IBAction func btnMoveToSignup(_ sender: UIButton) {
        
        
        if UserDefaults.standard.object(forKey: "firsttimeEntering") != nil {
            if UserDefaults.standard.object(forKey: "firsttimeEntering") as! Bool == true && ^navigationController?.viewControllers.contains(where: {$0.isKind(of: PhoneNumberViewController.self)}){
                popVC()
            }else{
                let vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
                pushVC(vc)
            }
        }else{
            popVC()
        }
        
    }
    
    //MARK: - Login Button Action
    @IBAction func btnLogin(_ sender: UIButton) {
        
        view.endEditing(true)
        if btnRemeberMe.isChecked {
            defaults.set(self.textFieldUserName.text, forKey: "userName")
            defaults.set(self.textFieldPassword.text, forKey: "password")
            defaults.set(self.textFieldPhone.text,forKey:"phone")
            defaults.set(self.buttonCountryCode.title(for: .normal),forKey:"countryCode")
        } else{
            defaults.removeObject(forKey: "userName")
            defaults.removeObject(forKey: "password")
            defaults.removeObject(forKey:"phone")
            defaults.removeObject(forKey:"countryCode")
        }
        
        let value = Validate()
        switch value {
            
        case .success:
            switch segmentLoginMethod?.selectedSegmentIndex{
            case 1:
                UserDefaults.standard.setValue("1", forKey: "loginType")
                self.playerLoginWithPhone()
            case 0:
                UserDefaults.standard.setValue("0", forKey: "loginType")
                self.playerLogin()
            default:
                break
            }
            
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
    }
    
    //MARK: - Remember Me Button Action
    @IBAction func btnRemeberMe(_ sender: Any) {
        
        if !btnRemeberMe.isChecked {
            
            defaults.set(self.textFieldUserName.text, forKey: "userName")
            defaults.set(self.textFieldPassword.text, forKey: "password")
            
        } else {
            
            defaults.removeObject(forKey: "userName")
            defaults.removeObject(forKey: "password")
        }
    }
    
    //MARK: - Remember Show Password Action
    @IBAction func btnshowPswd(_ sender: Any) {
        
        btnShowPassword.isChecked ? (self.textFieldPassword.isSecureTextEntry = true) : (self.textFieldPassword.isSecureTextEntry = false)
    }
    
    @IBAction func actionForgotPassword(_ sender: UIButton) {
        
        guard let vc = R.storyboard.loginAndSignup.forgetPswdInitialViewController() else {return}
        pushVC(vc)
    }
    
    
}
//MARK: - Country Picker Delegates
extension LoginViewController: CountryCodeSearchDelegate {
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        self.buttonCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
        
    }
    
    func setCurrentCountryImage(countryCode:String? = nil){// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            
            let (dialCode,countryName) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            self.buttonCountryCode.setTitle("+" + dialCode, for: .normal)
            
        }
    }
}


//720
//420
//420
//
//1560
//
//720
//420
//20


