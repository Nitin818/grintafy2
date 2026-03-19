//
//  RegisterLandingPageViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 01/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import PhoneNumberKit
import DropDown
import EZSwiftExtensions
import FirebaseAuth
import GoogleSignIn

enum ENUM_REGISTRATION_STATUS:String{
    case otp = "otp"
    case password = "password"
    case details = "details"
    case home = "home"
    case forgotPass = "forgotPass"
    case reset = "reset"
}


class RegisterLandingPageViewController: BaseViewController {
    
    //MARK:- Outlets
    @IBOutlet weak var dropDownLanguage: UIImageView!
    @IBOutlet weak var imageViewSelectedLanguage: UIImageView!
    @IBOutlet weak var lblSelectedLanguage: UILabel!
    @IBOutlet weak var heightConstraintHeaderBackground: NSLayoutConstraint!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet var collectionTable: UICollectionView!
    @IBOutlet weak var buttonChangeLanguage: UIButton!
    @IBOutlet weak var btnCross: UIButton!
    @IBOutlet weak var btnCountryCode: UIButton!
    @IBOutlet weak var textFieldPhoneOrEmail: PaddedTextField!
    @IBOutlet weak var viewBlackFirst: UIView!
    
    //MARK:- Properties
    
    // Auto-scrolling timer
    var autoScrollTimer: Timer?
    
    // Auto-scrolling interval in seconds
    let autoScrollInterval: TimeInterval = 5.5
    
    var isPhoneNumberField = false{
        didSet{
            
            self.btnCountryCode.superview?.isHidden = self.isPhoneNumberField == false
            
            UIView.animate(withDuration: 0.4) {
                self.btnCountryCode.superview?.isHidden = self.isPhoneNumberField == false
                //                self.view.layoutIfNeeded()
            }
            
            self.textFieldPhoneOrEmail.leftPadding = self.isPhoneNumberField ? 64 : 8
            self.textFieldPhoneOrEmail.rightPadding = ^textFieldPhoneOrEmail.text?.trimmed().isEmpty ? 32 : 32
        }
    }
    var isEmpty = true{
        didSet{
            btnCross?.isHidden = isEmpty
        }
    }
    
    var isSaudiNumber = false
    var unifonicCodes = UserSingleton.shared.saudiCountries ?? ["+966","+971","+20"]
    var countryCode:String? = ""
    var currentIndex:Int = 0
    
    var HeadingCollectionViewDataSource:CollectionViewDataSource?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        initialSetup()
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
        if tutorialMenu == nil{
          //  apiGuestLogin()
            UserDefaults.standard.set(false, forKey: "TutorialMenu")
            UserDefaults.standard.synchronize()
            viewBlackFirst.isHidden = true
        }else{
            viewBlackFirst.isHidden = true
        }
    }
    
    func initialSetup(){
        
//        isPhoneNumberField = false
        hideError()
        setupBackgroundImage()
        setCurrentCountryCode()
        setLanguage()
        self.setupPhoneEmailField()
        ez.runThisAfterDelay(seconds: 0.1) {
        
            self.setAutoFillBiometricData()
            
        }
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        autoScrollTimer?.invalidate()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if HeadingCollectionViewDataSource != nil{
            startAutoScrolling()
        }
    }
    
    func setAutoFillBiometricData(){
        
        let phoneNumber = UserSingleton.shared.biometricData?.phonenumber
        let countryCode = UserSingleton.shared.biometricData?.countryCode
        let email = UserSingleton.shared.biometricData?.email
        
        
        if (phoneNumber != nil) {
            
            textFieldPhoneOrEmail.text = phoneNumber ?? email
            btnCountryCode.setTitle(countryCode, for: .normal)
            textFieldPhoneOrEmail.textAlignment = .left
            isPhoneNumberField = true
            
        }else{
            
            textFieldPhoneOrEmail.text = email
            isPhoneNumberField = false
        }
        
    }
    
    func setLanguage(){
        
        if(L102Language.isRTL == true) {
            
            lblSelectedLanguage.text = "عربي "
            imageViewSelectedLanguage.image = UIImage(named: "arabic")
            //            buttonChangeLanguage?.setTitle("عربي ", for: .normal)
            
        }else if L102Language.currentAppleLanguageFull().lowercased().contains("en"){
            
            lblSelectedLanguage.text = "English "
            imageViewSelectedLanguage.image = UIImage(named: "english")
            //            buttonChangeLanguage?.setTitle("English ", for: .normal)
            
        }else{
            
            lblSelectedLanguage.text = "Spanish "
            imageViewSelectedLanguage.image = UIImage(named: "spanish")
            //            buttonChangeLanguage?.setTitle("Spanish ", for: .normal)
            
        }
    }
    
    func setupPhoneEmailField(){
        
        self.btnCountryCode.superview?.isHidden = true
        if (^textFieldPhoneOrEmail.text?.trimmed().isEmpty){
            textFieldPhoneOrEmail.textAlignment = L102Language.isRTL ? .right : .left
        }
        textFieldPhoneOrEmail.superview?.semanticContentAttribute = .forceLeftToRight
        btnCross.isHidden = true
        textFieldPhoneOrEmail.delegate = self
    }
    
    func setupBackgroundImage(){
        
        if (UserSingleton.shared.isLanguageChangedInAppSession){
            self.pageControl.transform = CGAffineTransform(scaleX: -1, y: 1)
        }else{
            self.pageControl.transform = CGAffineTransform(scaleX: 1, y: 1)
        }
        
        self.pageControl?.numberOfPages = UserSingleton.shared.onboardingBanners.count
        self.pageControl?.currentPage = 0
        
        heightConstraintHeaderBackground.constant = ^UserSingleton.shared.splashData?.aspectRatio * Screen.WIDTH
        
        ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
            self?.configureCollectionView()
        }
        
    }
    
    //MARK:- Functions
    
    @IBAction func didTapChangeLanguage(_ sender: Any) {
        
        self.view.endEditing(true)
        
        if let haveView = self.view.viewWithTag(456){
            dropDownLanguage.image = UIImage(named: "ic_drop_down")
            haveView.removeFromSuperview()
            return
        }
        
        dropDownLanguage.image = UIImage(named: "ic_up")
        
        let nibView = LanguageSelectionView.instanceFromNib()
        nibView.tag = 456
        nibView.setLanguages()
        nibView.selectionAction = { [weak self] (index,item) in
            
            self?.buttonChangeLanguage.setTitle(item, for: .normal)
            self?.changeLanguage(index:index)
            nibView.removeFromSuperview()
            
        }
        
        let anchorViewFrame = buttonChangeLanguage.superview?.frame ?? CGRectZero
        let anchorViewPosition = anchorViewFrame.origin
        
        // Calculate the desired position of the nib view relative to the anchor view
        let xOffset: CGFloat = 0 // Example offset
        let yOffset: CGFloat = anchorViewFrame.size.height + 8 // Example offset
        let desiredXPosition = anchorViewPosition.x + xOffset
        let desiredYPosition = anchorViewPosition.y + yOffset
        
        // Set the frame of the nib view
        nibView.frame = CGRect(x: desiredXPosition, y: desiredYPosition, width: 101, height: 88)
        
        self.view.addSubview(nibView)
        
        //        let dropDown = DropDown()
        //        if L102Language.isRTL{
        //            dropDown.semanticContentAttribute = .forceLeftToRight
        //        }
        //        dropDown.dataSource = ["English","عربي","Spanish"]
        //        dropDown.anchorView = buttonChangeLanguage
        //        dropDown.backgroundColor = UIColor.clear
        //        dropDown.shadowColor = UIColor.clear
        //        dropDown.show()
        //        dropDown.selectionAction = {
        //            [unowned self](index:Int,item:String) in
        //            self.buttonChangeLanguage.setTitle(item, for: .normal)
        //            self.changeLanguage(index:index)
        //        }
    }
    
    @IBAction func didTapCountryCode(_ sender: Any) {
        
        self.view.endEditing(true)
//        let vc = StoryboardScene.Coins.CoinsProfileDetails.instantiate()
//       pushVC(vc)
       
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
        
        
    }
    
    @IBAction func didTapCross(_ sender: Any) {
        textFieldPhoneOrEmail.text = ""
        isPhoneNumberField = false
        isEmpty = true
        
        if (!textFieldPhoneOrEmail.isFirstResponder){
            textFieldPhoneOrEmail.textAlignment = L102Language.isRTL ? .right : .left
        }
    }
    
    @IBAction func didTapGo(_ sender: UIButton) {
        
        if (isValidPage(string: ^textFieldPhoneOrEmail.text?.trimmed())){
            
            //            let lastLoggingUser = UserSingleton.shared.lastLoggingUser
            //            let isResendTimeGone = (UserSingleton.resendTimerValueLeftInSeconds() <= 0)
            //
            //            if lastLoggingUser?.phoneNo == ^textFieldPhoneOrEmail.text && ^lastLoggingUser?.dialingCode == ^btnCountryCode.currentTitle && !isResendTimeGone {
            //
            //
            //
            //            }else{
            //
            //            }
            
            if ((textFieldPhoneOrEmail.text == ^UserSingleton.shared.biometricData?.phonenumber && ^btnCountryCode.currentTitle == ^UserSingleton.shared.biometricData?.countryCode) || (textFieldPhoneOrEmail.text == ^UserSingleton.shared.biometricData?.email)){
                
                authenticateBiometric()
                
            }else{
                
                apiRegister()
                
            }
            
        }
        
    }
    
    override func didTapFbLogin(_ sender: UIButton) {
        
        super.didTapFbLogin(sender)
    }
    
    override func didTapAppleLogin(_ sender: Any) {
        
        super.didTapAppleLogin(sender)
    }
    
    override func didTapGoogleLogin(_ sender: Any) {
        
        super.didTapGoogleLogin(sender)
        
    }
    
    @IBAction func didTapContinueAsGuest(_ sender: Any) {
        
        apiGuestLogin()
    }
    
    func setCurrentCountryCode(countryCode:String? = nil){// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            debugPrint("currentCountryCode "+currentCountryCode)
            let (dialCode,code) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            self.countryCode = code
            self.btnCountryCode.setTitle("+" + dialCode, for: .normal)
            
        }
    }
    
    func isValidPage(string:String)-> Bool{
        
        switch Validation.sharedInstance.validatePhoneAndEmail(string: string, countryCode: ^btnCountryCode.titleLabel?.text,isPhoneNumberField:isPhoneNumberField){
            
        case .failure(let error):
            
            //            if isShowErrorOnTyping{
            textFieldPhoneOrEmail.showErrorWithText(errorText: error)
            //            }else{
            //                textFieldPhoneOrEmail.showError()
            //                self.showError(message: error)
            //            }
            
            return false
            
        default:
            
            textFieldPhoneOrEmail.hideError()
            return true
            
        }
        
    }
    
    func apiGuestLogin() {
        
        APIManager.shared.request(with: LoginEndpoint.guestLogin, completion: {[weak self] (response) in
            switch response {
                
            case .success(_):
                EventsManager.logEvent(withNameString: "GuestLogin", infoDictionary: nil)
                UserDefaults.standard.set(false, forKey: "newUser")
                
                UserDefaults.standard.set(false, forKey: "TutorialMenu")
                UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed
                self?.changeWindowRootViewController()
                
               // DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self?.viewBlackFirst.isHidden = true
               // }

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                //                self?.showError(message: ^str)
            }
        }, loader: false)
    }
    
    func authenticateBiometric(){
        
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
                    
                    self?.showPasscodeAuthentication(message: error.message())
//                    UtilityFunctions.showWithOk(alert: "Settings".localized, message: error.message(), buttonTitle: "Go To Settings") {
//
//                    }
                    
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
        
        apiBiometricLogin()
        
    }
    
    
    func apiBiometricLogin() {
        
        self.view.endEditing(true)
        GIFLoader.shared.showGIFLoaderXib()
        
        let router = LoginEndpoint.biometricLogin(biometricID: UserSingleton.shared.biometricData?.biometricId)
        
        APIManager.shared.request(with:router, completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                self?.initializeChatListners()
                self?.changeWindowRootViewController()
                
            case.failure(let str, let msg):
                
                GIFLoader.shared.hideGIFLoaderXib()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                //                self?.showError(message: ^str)
            }
            
        }, loader: false)
    }
    
    func apiRegister() {
        
        self.view.endEditing(true)
        GIFLoader.shared.showGIFLoaderXib()
        let uniqueDeviceId = UIDevice.current.getUUID()
        
        var router = LoginEndpoint.loginV2(countryCode: isPhoneNumberField ? btnCountryCode.title(for: .normal) : nil, mobileNo: isPhoneNumberField ? textFieldPhoneOrEmail.text?.trimmed() : nil, deviceToken: HelperNames.deviceToken.get(), deviceType: HelperNames.deviceType.get(), email: isPhoneNumberField ? nil : textFieldPhoneOrEmail.text?.trimmed(),deviceId: uniqueDeviceId)
        
        APIManager.shared.request(with:router, completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                self?.handleResponse(response: responseValue)
                
            case.failure(let str, let msg):
                
                GIFLoader.shared.hideGIFLoaderXib()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                //                self?.showError(message: ^str)
            }
        }, loader: false)
    }
    
    override func apiSocialLogin(fbData: Facebook?, appleLoginData: AppleLoginData?, googleData: GIDGoogleUser?) {
        
        let email = fbData?.email ?? appleLoginData?.email ?? googleData?.profile?.email
        let phoneNumber = fbData?.phone ?? ""
        
        if (email == nil || (^email).isEmpty) && (^phoneNumber.isEmpty) && appleLoginData == nil{
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                
                let title = "Not Found".localized
                
                UtilityFunctions.showWithOk(alert: title, message: "Please Try to access with your registered Email address.".localized, buttonTitle: "Ok".localized, buttonOk: {
                    
                })
            }
            
            return
        }
        
        let uniqueDeviceId = UIDevice.current.getUUID()
        
        let socialEndpoint = LoginEndpoint.socialLoginSignup(googleId: googleData?.userID, facebookId: fbData?.fbId, appleId: appleLoginData?.userId, mobileNo: fbData?.phone, email: email, countryCode: nil, deviceType: HelperNames.deviceType.get(), deviceToken: HelperNames.deviceToken.get(),deviceId: uniqueDeviceId)
        
        APIManager.shared.request(with: socialEndpoint, completion: { [weak self]  (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue as? PlayerLoginModal else {return}
                
                let step = responses.data?.status
                let status = ENUM_REGISTRATION_STATUS(rawValue: ^step) ?? .otp
                
                switch status {
                    
                case .details:
                    
//                    if (appleLoginData != nil && appleLoginData?.email == nil){
//                        
//                        self?.errorInLogin()
//                        
//                    }else{
                        
                        let vc = StoryboardScene.Registration.registrationSetupProfileViewController.instantiate()
                        vc.appleLoginData = appleLoginData
                        vc.googleData = googleData
                        vc.fbData = fbData
                        var modal = RegistrationModalData(userId: ^responses.data?._id)
                        modal.countryCode = ^self?.countryCode
                        vc.registrationModal = modal
                        vc.isFromSocial = true
                        self?.pushVC(vc)
                        
                  //  }
                    
                    break
                    
                case .reset: //apple
                    
                    self?.errorInLogin()
                    break
                    
                default :
                    
                    GIFLoader.shared.hideGIFLoaderXib()
                    
                    self?.initializeChatListners()
                    self?.changeWindowRootViewController()
                }
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                //                self?.showError(message: ^str)
            }
            
        }, loader: true)
        
    }
    
    func handleResponse(response:AnyObject?){
        
        guard let responses = response  as? RegistrationModal else {return}
        
        let status = ^responses.data?.status
        
        switch ENUM_REGISTRATION_STATUS.init(rawValue: status) ?? .otp {
            
        case .otp :
            
            if (isPhoneNumberField){
                
                let phoneNoWithCountryCode = "\(^self.btnCountryCode.titleLabel?.text)\(^self.textFieldPhoneOrEmail.text?.trimmed())"
                
                if (^responses.data?.firebase){
                    
                    PhoneAuthProvider.provider().verifyPhoneNumber(phoneNoWithCountryCode, uiDelegate: nil) { (verificationID, error) in
                        
                        GIFLoader.shared.hideGIFLoaderXib()
                        
                        if let error = error {
                            
                            var errorMessage = ^error.localizedDescription
                            
                            if (errorMessage.contains("print and inspect the error details for more information", compareOption: .caseInsensitive)){
                                errorMessage = "Too many requests from this number, please try again later".localized//"The Maximum number of login attempts has been exceeded. Please try again after 15 minutes".localized
                            }
                            
                            //                            self.showError(message: ^errorMessage)
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: errorMessage, type: .info)
                            return
                        }
                        
                        UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                        let vc = StoryboardScene.Registration.otpVerificationViewController.instantiate()
                        var data = responses.data
                        data?.phoneNo = ^self.textFieldPhoneOrEmail.text?.trimmed()
                        data?.email = ^self.textFieldPhoneOrEmail.text?.trimmed()
                        data?.dialingCode = ^self.btnCountryCode.titleLabel?.text
                        data?.countryCode = ^self.countryCode
                        vc.registrationModal = responses.data
                        vc.phoneNumber = ^self.textFieldPhoneOrEmail.text?.trimmed()
                        self.pushVC(vc)
                        
                    }
                    
                }else{
                    
                    GIFLoader.shared.hideGIFLoaderXib()
                    let vc = StoryboardScene.Registration.otpVerificationViewController.instantiate()
                    
                    var data = responses.data
                    data?.phoneNo = ^self.textFieldPhoneOrEmail.text?.trimmed()
                    data?.email = ^self.textFieldPhoneOrEmail.text?.trimmed()
                    data?.dialingCode = ^self.btnCountryCode.titleLabel?.text
                    data?.countryCode = ^self.countryCode
                    vc.registrationModal = responses.data
                    vc.phoneNumber = ^self.textFieldPhoneOrEmail.text?.trimmed()
                    vc.isSaudiNumber = true
                    self.pushVC(vc)
                }
                
            }else{
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                let vc = StoryboardScene.Registration.otpVerificationViewController.instantiate()
                var data = responses.data
                data?.email = ^self.textFieldPhoneOrEmail.text?.trimmed()
                vc.registrationModal = responses.data
                vc.email = "\(^textFieldPhoneOrEmail.text)"
                self.pushVC(vc)
                
            }
            
            
        case .password :
            
            GIFLoader.shared.hideGIFLoaderXib()
            
            let vc = StoryboardScene.Registration.registrationLandingPasswordViewController.instantiate()
            let data = responses.data
            data?.dialingCode = btnCountryCode.titleLabel?.text
            data?.countryCode = countryCode
            data?.phoneNo = ^textFieldPhoneOrEmail.text
            data?.email = ^textFieldPhoneOrEmail.text
            
            vc.registrationModal = data
            vc.isPhone = isPhoneNumberField
            
            self.pushVC(vc)
            
        case .home:
            
            GIFLoader.shared.hideGIFLoaderXib()
            
            self.initializeChatListners()
            self.changeWindowRootViewController()
            
        default : break
        }
    }
    
    func startAutoScrolling() {
        autoScrollTimer = Timer.scheduledTimer(timeInterval: autoScrollInterval, target: self, selector: #selector(scrollToNextItem), userInfo: nil, repeats: true)
    }
    
    @objc func scrollToNextItem() {
        if let currentIndexPath = collectionTable.indexPathsForVisibleItems.first {
            var nextItem = L102Language.isRTL ? currentIndexPath.item - 1 : currentIndexPath.item + 1
            
            if nextItem > 9999 {
                nextItem = 0
            }
            
            collectionTable.scrollToItem(at: IndexPath(item: nextItem, section: 0), at: .left, animated: true)
        }
    }
    
    //MARK:-Configuring Table View
    func configureCollectionView(){ //Configuring collection View cell
        
        if (autoScrollTimer == nil){
            startAutoScrolling()
        }
        collectionTable.contentInsetAdjustmentBehavior = .never
        let identifier = String(describing: WalkthroughCollectionViewCell.self)
        var dataItems = Array(repeating: UserSingleton.shared.getOnBoardings(), count: 10000).flatMap { $0 }
        
        if (L102Language.isRTL){
            dataItems.reverse()
        }
        
        HeadingCollectionViewDataSource = CollectionViewDataSource(items: dataItems, collectionView: collectionTable, cellIdentifier: identifier, headerIdentifier: nil, cellHeight: collectionTable.bounds.height, cellWidth: UIScreen.main.bounds.width, configureCellBlock: { (cell, item, indexPath) in
            
            let _cell = cell as? WalkthroughCollectionViewCell
            let data = dataItems[^indexPath?.item % UserSingleton.shared.onboardingBanners.count]
            _cell?.model = data
            
        }, aRowSelectedListener: nil, willDisplayCell: nil, didDisplay: nil, scrollViewDelegate: { (scrollView) in
            
            guard let indexPath = self.collectionTable.getVisibleIndexOnScroll() else {return}
            
            self.pageControl.currentPage = ^indexPath.item % UserSingleton.shared.onboardingBanners.count
            
        }, footerIdentifier: nil, headerSize: CGSize.zero, footerSize: CGSize.zero)
        
        collectionTable.dataSource = HeadingCollectionViewDataSource
        collectionTable.delegate = HeadingCollectionViewDataSource
        collectionTable.reloadData()
    }
}

extension RegisterLandingPageViewController{
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // This method is called whenever the user enters or deletes a character in the text field.
        // We can use it to check the input and set the boolean accordingly.
        
        // Combine the current text with the replacement string to get the updated text.
        let updatedText = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? ""
        
        // Check if the updated text is empty.
        if updatedText.isEmpty {
            // If the field is empty, consider it as "not a phone number."
            isPhoneNumberField = false
            isEmpty = true
        } else {
            
            // Check if the updated text contains only digits (numbers) or spaces by using a character set.
            let digitAndSpaceSet = CharacterSet.decimalDigits.union(CharacterSet.whitespaces)
            let containsOnlyDigitsAndSpaces = updatedText.rangeOfCharacter(from: digitAndSpaceSet.inverted) == nil
            
            // Update the boolean flag based on whether the text contains only digits and spaces or not.
            isPhoneNumberField = containsOnlyDigitsAndSpaces
            isEmpty = false
            
        }
        
        if (isShowErrorOnTyping){
            _ = isValidPage(string: updatedText)
        }
        // Return true to allow the text change to occur.
        return true
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
        if (isShowErrorOnTyping){
            if (textField.text?.trimmed() != ""){
                isValidPage(string: ^textField.text)
            }else{
                textFieldPhoneOrEmail.hideError()
            }
        }else{
            textFieldPhoneOrEmail.hideError()
        }
        
        textFieldPhoneOrEmail.textAlignment = .left
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        
        if (textField.text?.trimmed() != ""){
            if (isShowErrorOnTyping){
                isValidPage(string: ^textField.text)
            }
            textFieldPhoneOrEmail.textAlignment = .left
        }else{
            textFieldPhoneOrEmail.hideError()
            textFieldPhoneOrEmail.textAlignment = L102Language.isRTL ? .right : .left
            isPhoneNumberField = false
        }
        
    }
    
}

//MARK: - Country Picker Delegates
extension RegisterLandingPageViewController: CountryCodeSearchDelegate {
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        
        self.btnCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
        self.countryCode = detail["code"] as! String
        //        textFieldPhoneOrEmail.text = ""
        //        textFieldPhoneOrEmail.hideError()
        if (isShowErrorOnTyping){
            isValidPage(string: ^textFieldPhoneOrEmail.text)
        }
    }
    
}
