//
//  RegistrationSetupProfileViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 04/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import FirebaseAnalytics

class RegistrationSetupProfileViewController: BaseViewController {

    //MARK: - Outlets
    
    @IBOutlet weak var stackViewAddPicture: UIStackView!
    @IBOutlet weak var imageViewProfile: GrintafyPlayerCardImageView!
    @IBOutlet weak var textFieldIDNumber: ACFloatingTextfield!
    @IBOutlet weak var lblPrivacyPolicy: UILabel!
    @IBOutlet weak var lblTermsAndConditions: UILabel!
    @IBOutlet weak var viewAccountSuccess: UIView!
    @IBOutlet weak var imageViewIconFemale: UIImageView!
    @IBOutlet weak var imageViewIconMale: UIImageView!
    @IBOutlet weak var lblAgreeTerms: UILabel!
    @IBOutlet weak var btnSwitchAgreeWhatsapp: CheckBox!
    @IBOutlet weak var btnFemale: UIButton!
    @IBOutlet weak var btnMale: UIButton!
    @IBOutlet weak var textFeildDOB: ACFloatingTextfield!
    @IBOutlet weak var textFieldReenterPassword: ACFloatingTextfield!
    @IBOutlet weak var btnSuggestion: UIButton!
    @IBOutlet weak var stackViewSuggestions: UIStackView!
    @IBOutlet weak var textFieldFullName: ACFloatingTextfield!
    @IBOutlet weak var textFieldUserName: ACFloatingTextfield!
    @IBOutlet weak var textFieldPassword: ACFloatingTextfield!
    @IBOutlet weak var btnShowReEnterShowPassowrd: CheckBox!
    @IBOutlet weak var btnshowPaswd: CheckBox!
    @IBOutlet weak var btnRegister: UIButton!
    @IBOutlet weak var textFieldNationality: ACFloatingTextfield!
    @IBOutlet weak var textFieldCity: ACFloatingTextfield!
    @IBOutlet weak var btnCityDropDown: UIButton!
    @IBOutlet weak var btnCountryDropDown: UIButton!
    @IBOutlet weak var btnNationalityDropDown: UIButton!
    @IBOutlet weak var tfCountry: ACFloatingTextfield!
    
    var arrayListToShowIDNumber = ["AO", "BW", "KM", "LS", "MG", "MW", "MU", "MZ", "NA", "SC", "ZA", "SZ", "ZM", "ZW"]
    var latitude = 0.0, long =  0.0
    var timer = Timer()
    var count = 0
    var suggestion:String = ""{
        didSet{
            stackViewSuggestions.isHidden = suggestion == ""
            btnSuggestion.setTitle(suggestion, for: .normal)
        }
    }
    var isfromOtp:Bool = false
    var gender:String? = "male"
    var pickerView = UIPickerView()
    var countryId : String?
    var stateId : String?
    var districtId : String?
    var cityId : String?
    var nationality: Country?
    var allCountryList : [LanguageHandlerString]?{
        didSet{
            
            if let countryCode = registrationModal?.countryCode{
                
                let findCountry = allCountryList?.first(where: {^$0.code == countryCode})
                countryId = findCountry?._id
                tfCountry.text = L102Language.isRTL ? findCountry?.ar : findCountry?.en
                
            }else{
                
                if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
                    
                    debugPrint("currentCountryCode "+currentCountryCode)
                    let (_,code) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
                    
                    let findCountry = allCountryList?.first(where: {^$0.code == code})
                    countryId = findCountry?._id
                    tfCountry.text = L102Language.isRTL ? findCountry?.ar : findCountry?.en
                }
                
            }
            
        }
    }
    var index: Int?
    var registrationModal:RegistrationModalData?
    var socialPic:String? = nil
    var isFromSocial = false
    var arrImages = [UIImage]()
    var arrImageNames = [String]()
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        
        
        imageViewProfile.data = UIImage(named: "shieldPlaceholder")
        
        didTapSelectGender(btnMale)
        hideError()
        
        lblTermsAndConditions.underlineText()
        lblPrivacyPolicy.underlineText()
        
        lblTermsAndConditions.addTapGesture { _ in
            self.openTerms()
        }
        
        lblPrivacyPolicy.addTapGesture { _ in
            self.openPrivacy()
        }
        
        lblAgreeTerms.textAlignment = L102Language.isRTL ? .right : .left
        
        UserSingleton.shared.resendTimerLastTimeStamp = nil
        
        textFieldUserName.delegate = self
        textFieldFullName.delegate = self
        textFieldPassword.delegate = self
        tfCountry.delegate = self
        textFieldCity.delegate = self
        textFieldNationality.delegate = self
        textFieldReenterPassword.delegate = self
        textFeildDOB.delegate = self
        
        ez.runThisAfterDelay(seconds: 0.5) {
            self.fillSocialData()
            self.apiGetCountry()
        }
        
        self.changeTextFieldAlignment(textFields: [textFieldFullName,textFieldUserName, textFieldPassword, textFieldReenterPassword,textFeildDOB,textFieldIDNumber])
           
        textFieldFullName.leftPadding = 8
        textFieldUserName.leftPadding = 8
        textFeildDOB.leftPadding = 8
        textFieldIDNumber.leftPadding = 8
        textFieldNationality.leftPadding = 8
        tfCountry.leftPadding = 8
        textFieldCity.leftPadding = 8
        
        self.changeTextFieldAlignment(textFields: [textFieldCity, textFieldNationality ,textFeildDOB , tfCountry])
        self.changeButtonImageAlignment(btns: [btnCityDropDown, btnNationalityDropDown , btnCountryDropDown])
        
        textFieldPassword.superview?.isHidden = isFromSocial
        textFieldReenterPassword.superview?.isHidden = isFromSocial
        
//        let codeToCheck =  ^registrationModal?.countryCode
//        textFieldIDNumber.isHidden = !(arrayListToShowIDNumber.contains(codeToCheck))

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        EventsManager.logEvent(withNameString: "FillLoginDetailsScreenAppeared", infoDictionary: nil)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        btnRegister.layer.masksToBounds = true
    }
    
    func formatString(_ input: String) -> String {
        let pattern = "^([a-zA-Z]+)(\\d{0,3})"
        
        if let regex = try? NSRegularExpression(pattern: pattern),
           let match = regex.firstMatch(in: input, range: NSRange(input.startIndex..., in: input)) {
            
            if let range = Range(match.range, in: input) {
                return String(input[range])
            }
        }
        
        return input
    }
    
    func fillSocialData(){
        
        if (appleLoginData != nil){
            
            let name = formatString(^appleLoginData?.fullName)
          //  print(formatString("rohan974789"))
            textFieldFullName.text = name//^appleLoginData?.fullName
            
        }else if (fbData != nil){
            
            textFieldFullName.text = ^fbData?.fullName
            socialPic = ^fbData?.imageUrl
            
        }else if (googleData != nil){
            
            textFieldFullName.text = googleData?.profile?.givenName
            socialPic = ^googleData?.profile?.imageURL(withDimension: 120)?.absoluteString
            imageViewProfile.data = socialPic
            stackViewAddPicture.isHidden = true
        }
        
        if ^textFieldFullName.text?.trimmed() != ""{
            
            self.apiGetSuggestions(fullName: ^textFieldFullName.text?.trimmed())
            
        }
   
        
        
    }
    
    func resetMenu(){
        UserDefaults.standard.set(false, forKey: Keys.isGuestLogin.rawValue)
        UserDefaults.standard.set(false, forKey: "profileUpdatePopUp")
        UserDefaults.standard.set(true, forKey: "checkMiddleTab")
        UserDefaults.standard.removeObject(forKey: "GrintafyUser")
        UserDefaults.standard.removeObject(forKey: "Contacts")
        UserDefaults.standard.removeObject(forKey: "setCenterTabButton")
        UserDefaults.standard.removeObject(forKey: "checkChildTab")
     //   UserDefaults.standard.removeObject(forKey: "TutorialMenu")
        UserDefaults.standard.removeObject(forKey: "MenuButtonSelected")
        UserDefaults.standard.removeObject(forKey: "MenuButtonFirstSelected")
        UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
        UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
        UserDefaults.standard.removeObject(forKey: "showAnimationOneTime")
        UserDefaults.standard.removeObject(forKey: "PurchaseDataGrintafyy")
        UserDefaults.standard.removeObject(forKey: "ChangeCardDataGrintafyy")
        UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
        UserDefaults.standard.removeObject(forKey:  "checkIndexx")
        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
        UserDefaults.standard.removeObject(forKey: "SelectedForYouAll")
        UserDefaults.standard.removeObject(forKey: "selectedUpcoming")
        UserDefaults.standard.removeObject(forKey: "selectedChallengeUpcoming")
        UserDefaults.standard.removeObject(forKey: "SaveotherUserId")
        UserDefaults.standard.synchronize()
    }
    
    //MARK: - Functions Validate
    func Validate() -> Valid {
        
        let value : Valid = Validation.sharedInstance.validate(createLogin: textFieldUserName.text?.trim(),fullName: textFieldFullName.text?.trim(), password: textFieldPassword.text?.trim(), reenterPassword: ^textFieldReenterPassword.text?.trimmed(),gender: gender, dob: textFeildDOB.text?.trimmed())
        
        return value
    }
        
    @IBAction func didTapSuggestion(_ sender: UIButton) {
        
        suggestion = ""
        textFieldUserName.text = ^btnSuggestion.titleLabel?.text
        
    }
    
    override func btnBack(_ sender: UIButton) {
        
        self.navigationController?.popToRootViewController(animated: true)
        
    }
    
    @IBAction func didTapSelectGender(_ sender: UIButton) {
        
        btnMale.isSelected = btnMale == sender
        btnFemale.isSelected = btnFemale == sender
        
        btnMale.backgroundColor = btnMale.isSelected ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor(hexString: "#333333")
        btnFemale.backgroundColor = btnFemale.isSelected ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor(hexString: "#333333")
        
//        lblMale.textColor = btnMale.isSelected ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor(hexString: "#FFFFFF", alpha: 0.75)
//        lblFemale.textColor = btnFemale.isSelected ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor(hexString: "#FFFFFF", alpha: 0.75)
//
//        imageViewIconMale.image = btnMale.isSelected ? UIImage(named: "male_selected") : UIImage(named: "male_unselected")
//        imageViewIconFemale.image = btnFemale.isSelected ? UIImage(named: "female_selected") : UIImage(named: "female_unselected")
        
        gender = btnMale.isSelected ? "male" : "female"
    }
    
    @IBAction func btnDOB(_ sender: Any) {
        
        self.showDatePicker()
        
    }
    
    //MARK: - Login Button Action
    
    @IBAction func actionSelectCountryCityNationality(_ sender: UIButton) {
        self.handleButtonAction(tag: sender.tag)
        
    }
     
    @IBAction func btnRegister(_ sender: UIButton) {
        
        let username = textFieldUserName.text?.trimmed()
        let fullName = textFieldFullName.text?.trimmed()
        let password = textFieldPassword.text?.trimmed()
        let reenterPassword = textFieldReenterPassword.text?.trimmed()
        let dob = textFeildDOB.text?.trimmed()
        let country = tfCountry.text?.trimmed()
        let city = textFieldCity.text?.trimmed()
        let nationality = textFieldNationality.text?.trimmed()
        
        if validatePage(registerProfile: username, fullName: fullName, password: password, reenterPassword: reenterPassword, gender: gender, dob: dob, country: country, city: city, nationality: nationality){
            resetMenu()
            apiRegisterDetails()
        }
    }
    
    //MARK: - Profile Button Action
    @IBAction func didTapAddProfilePic(_ sender: UIButton) {
        
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        
        CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { (img , _ , _, videoUrl) in
            
            self.imageViewProfile.data = img
            self.profile?.socialImageUrl = nil
            self.stackViewAddPicture.isHidden = true
            self.socialPic = nil
            self.arrImages = []
            self.arrImageNames = []
            
            self.arrImages.append(img!)
            self.arrImageNames.append("profilePicURL")
            
        }) {}
        
        //        chooseImage(picker: pickerProfile) { (alertController) in
        //        }
    }
    
    @IBAction func btnShowPassword(_ sender: UIButton) {
        
        if sender == btnShowReEnterShowPassowrd{
        btnShowReEnterShowPassowrd.isChecked ? (self.textFieldReenterPassword.isSecureTextEntry = true) : (self.textFieldReenterPassword.isSecureTextEntry = false)
        }else{
        
        btnshowPaswd.isChecked ? (self.textFieldPassword.isSecureTextEntry = true) : (self.textFieldPassword.isSecureTextEntry = false)
        }
    }
    
    func showDatePicker() {
        
        let calendar = NSCalendar.current
        let maxDate =  calendar.date(byAdding: .year, value: -8 , to: Date())
        let minDate = calendar.date(byAdding: .year, value: -60 , to: Date())
        
        DatePickerDialog(showCancelButton: true).show("pickerTitle.selectDOB".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: minDate, maximumDate: maxDate, datePickerMode: .date , lastText: self.textFeildDOB.text) { (date) in
            if date == nil {
                self.textFeildDOB.text = self.textFeildDOB.text
            } else {
                let dateString = date?.dateToString(format: "dd MMMM, yyyy")
                self.textFeildDOB.text = dateString
            }
        }
    }
    
    //MARK: API
    
    func apiRegisterDetails() {
        
        self.view.endEditing(true)
        
        let router = LoginEndpoint.registerDetails(deviceType: HelperNames.deviceType.get(), deviceToken: HelperNames.deviceToken.get(), userId: registrationModal?.userId, gender: gender, userName: ^textFieldUserName.text?.trimmed(), fullname: ^textFieldFullName.text?.trimmed(), dob: self.textFeildDOB.text?.trimmed(), country: countryId, city: cityId, nationalityCountryCode: nationality?.countryCode, password: nil, whatsappAgreed: btnSwitchAgreeWhatsapp.isChecked,nationalityCode: nationality?.phoneExtension.replacingOccurrences(of: "+", with: ""),nationalityName: nationality?.name, socialPic: socialPic,idNo: nil)
        
                
        APIManager.shared.request(withImage: router, image: arrImages.first , imageName: arrImageNames.first) { [weak self] (response) in

            switch response {

            case .success(_):

                GIFLoader.shared.hideGIFLoaderXib()
                self?.viewAccountSuccess.isHidden = false

                ez.runThisAfterDelay(seconds: 1.5) {
                    
                    UserDefaults.standard.set(true, forKey: "newUser")
                    UserDefaults.standard.set(false, forKey: "firsttimeEntering")

                    if (BioMetricAuthenticator.shared.faceIDAvailable() || BioMetricAuthenticator.shared.touchIDAvailable()){
                        
                        let vc = StoryboardScene.Registration.biometricViewController.instantiate()
                        self?.pushVC(vc)
                        
                    }else{
                        
                        self?.changeWindowRootViewController()
                        self?.initializeChatListners()
                        
                    }
                }

                break
            case.failure(let str, let msg):
                GIFLoader.shared.hideGIFLoaderXib()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                self?.showError(message: ^str)
                    break
            }

        }
        
//        APIManager.shared.request(with:router, completion: { [weak self] (response) in
//
//            switch response {
//
//            case .success(_):
//
//                GIFLoader.shared.hideGIFLoaderXib()
//                self?.viewAccountSuccess.isHidden = false
//
//                ez.runThisAfterDelay(seconds: 1.5) {
//                    UserDefaults.standard.set(true, forKey: "newUser")
//                    UserDefaults.standard.set(false, forKey: "firsttimeEntering")
//
//                    self?.changeWindowRootViewController()
//                    self?.initializeChatListners()
//                }
//
//                break
//
//            case.failure(let str, let msg):
//
//                GIFLoader.shared.hideGIFLoaderXib()
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
////                self?.showError(message: ^str)
//            }
//
//        }, loader: true)
    }

}


//MARK: - Actions

extension RegistrationSetupProfileViewController{
    
    func apiGetSuggestions(fullName:String?){
        
        let route = LoginEndpoint.getSuggestions(fullName: fullName)
        
        APIManager.shared.request(with: route, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let data):
                
                if let suggestion = data as? Suggestion{
                    
                    self?.suggestion = ^suggestion.data
                    
                }
                
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                self?.showError(message: ^str)
            }
        }, loader: false)
    }
    
    func apiGetCountry(){
                
        APIManager.shared.request(with:  GetLocation.Country.get() as! Router , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                self?.allCountryList = responses.data ?? []
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                self?.showError(message: ^str)

            }
            
        }, loader: true)
        
    }
}

//MARK: - UItextField Delegate
extension RegistrationSetupProfileViewController {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textFieldCity.hideError()
        textFeildDOB.hideError()
        textFieldFullName.hideError()
        textFieldPassword.hideError()
        textFieldNationality.hideError()
        textFieldReenterPassword.hideError()
        tfCountry.hideError()
        textFieldUserName.hideError()
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        print("String is ",string)
        
        let updatedText = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? ""

        guard let text = textField.text else { return true }
        
        if textField == textFieldFullName{
            
            let maxLength = 25
            let currentText = textField.text ?? ""

            guard let stringRange = Range(range, in: currentText) else { return false }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)

            // Digit count check
            let digitCount = updatedText.filter { $0.isNumber }.count

            // Alert if digits exceed 3
            if digitCount > 3 {
             //  showDigitLimitAlert()
                textFieldFullName.showErrorWithText(errorText: "You can not enter more than 3 numbers in fullname".localized)
                return false
            }
            textFieldFullName.hideError()
            // Length limit check
            return updatedText.count <= maxLength
            
            count = 0
            timer.invalidate()
            timer = Timer.scheduledTimer(timeInterval: 0.1, target: self, selector: #selector(self.timerFunc), userInfo: nil, repeats: true)
        }
        
        if (textField == textFieldUserName) {
            
            
            let maxLength = 25
            let currentText = textField.text ?? ""

            guard let stringRange = Range(range, in: currentText) else { return false }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)

            // Digit count check
            let digitCount = updatedText.filter { $0.isNumber }.count

            // Alert if digits exceed 3
            if digitCount > 3 {
             //  showDigitLimitAlert()
                textFieldUserName.showErrorWithText(errorText: "You can not enter more than 3 numbers in username".localized)
                return false
            }
            textFieldUserName.hideError()
            // Length limit check
            return updatedText.count <= maxLength

            let aSet = NSCharacterSet(charactersIn:"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_").inverted
            
            let compSepByCharInSet = string.components(separatedBy: aSet)
            
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if string == numberFiltered {
                
                if text == "" && string == "0" {
                    return false
                }
                
            } else {
                
//                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "OnlyAlphabetsAndEnglishNumberAreAllowed".localized , type: .info)
                showError(message: "OnlyAlphabetsAndEnglishNumberAreAllowed".localized)
                return false
            }
        }
        if (isShowErrorOnTyping){
            checkForError(string: updatedText, textField: textField)
        }
        let newLength = text.count + string.count - range.length
        
        if(textField == textFieldPassword) {
            
            return newLength <= 15
            
        } else if (textField == textFieldUserName) {
            
            return newLength <= 15
            
        }else if (textField == textFieldFullName) {
            
            return newLength <= 30
            
        } else {
            
            return true
            
        }
        
    }

    @objc func timerFunc(){
        count += 1
        if count == 5{
            timer.invalidate()
            // do your things here down here, I assumed that your method is called autocomplete
            
            
            if !(^textFieldFullName.text?.trimmed().isBlank){
                
                apiGetSuggestions(fullName: ^textFieldFullName.text)
                
            }else{
                
                suggestion = ^textFieldFullName.text?.trimmed()

            }
        }
    }
    
    func checkForError(string:String,textField:UITextField){
        
        var valid = true
        if (textField == textFieldFullName){
            validateName(string: string, &valid)
        }else if (textField == textFieldUserName){
            validateUserName(string: string, &valid)
        }else if (textField == textFeildDOB){
            validateDOB(string: string, &valid)
        }else if (textField == tfCountry){
            validateCountry(string: string, &valid)
        }else if (textField == textFieldCity){
            validateCity(string: string, &valid)
        }else if (textField == textFieldNationality){
            validateNationality(string: string, &valid)
        }else if (textField == textFieldPassword){
            validatePassword(string: string, &valid)
        }else if (textField == textFieldReenterPassword){
            validateReenterPassword(string: string, &valid)
        }
        
    }
    
    func validateName(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty{
            textFieldFullName.showErrorWithText(errorText: "Please enter the full name".localized)
//            textFieldFullName.showError()
            showError(message: "Please enter the full name".localized)
            isValid = false
        }else{
            textFieldFullName.hideError()
        }
        
    }
    
    func validateUserName(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty{
            textFieldUserName.showErrorWithText(errorText: "Please enter the username".localized)
            textFieldUserName.showError()
//            showError(message: "Please enter the username".localized)
            isValid = false
        }else{
            if !Validation.sharedInstance.isValidUserName(name: ^string) {
                isValid = false
                textFieldUserName.showErrorWithText(errorText: "errorArabicUsername".localized)
                textFieldUserName.showError()
//                showError(message: "errorArabicUsername".localized)
            }else{
                textFieldUserName.hideError()
            }
        }
        
    }
    
    func validatePassword(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty {
            isValid = false
            textFieldPassword.showErrorWithText(errorText: "Please enter the password".localized)
            textFieldPassword.showError()
//            showError(message: "Please enter the password".localized)
        }else{
            textFieldPassword.hideError()
        }
        
    }
    
    func validateReenterPassword(string:String,_ isValid:inout Bool){
        
        let password = ^textFieldPassword.text

        if(^string).isEmpty{
//            textFieldReenterPassword.showErrorWithText(errorText: "Please enter Re-Enter Password".localized)
            textFieldReenterPassword.showError()
            showError(message: "Please enter Re-Enter Password".localized)
            isValid = false
            return
        }else{
            textFieldReenterPassword.hideError()
        }
        
        if !(^password).isEmpty {
            
            switch Validation.sharedInstance.validateUpdatePassword(pswd: ^password, textFieldName : "Password".localized) {
                
            case .success:
                
                if (^string) != ^password {
                    isValid = false
                    textFieldReenterPassword.showErrorWithText(errorText: "Re-Enter password does not match with the password".localized)
                    textFieldReenterPassword.showError()
//                    showError(message: "Re-Enter password does not match with the password".localized)

                }else{
                    textFieldReenterPassword.hideError()
                    
                }
                
            case .failure(let str):
                isValid = false
                textFieldPassword.showError()
                showError(message: str)
//                textFieldPassword.showErrorWithText(errorText: str)

            }
            
        }
        
    }
    
    func validateDOB(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty {
            isValid = false
            textFeildDOB.showErrorWithText(errorText: "Please enter the date of birth".localized)
            textFeildDOB.showError()
//            showError(message: "Please enter the date of birth".localized)
        }else{
            textFeildDOB.hideError()
        }
        
    }
    
    func validateCountry(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty {
            isValid = false
            tfCountry.showErrorWithText(errorText: "Please select a country".localized)
            tfCountry.showError()
//            showError(message: "Please select a country".localized)
        }else{
            tfCountry.hideError()
        }
        
    }
    
    func validateCity(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty {
            isValid = false
            textFieldCity.showErrorWithText(errorText: "Please select a city".localized)
            textFieldCity.showError()
//            showError(message: "Please select a city".localized)
        }else{
            textFieldCity.hideError()
        }
        
    }
    
    func validateNationality(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty {
            isValid = false
            textFieldNationality.showErrorWithText(errorText: "Please select a nationality".localized)
            textFieldNationality.showError()
//            showError(message: "Please select a nationality".localized)
        }else{
            textFieldNationality.hideError()
        }
        
    }
    
    func validatePage(registerProfile user : String?,fullName:String? , password : String?,reenterPassword:String?,gender:String?,dob : String?,country: String? ,city : String?,nationality:String?) -> Bool {
        
        var isValid = true
        
        validateName(string: ^fullName, &isValid)
        
        if (isValid == false){
            return false
        }
        
        validateDOB(string: ^dob, &isValid)
        if (isValid == false){
            return false
        }
        
        validateNationality(string: ^nationality, &isValid)
        
        if (isValid == false){
            return false
        }
        
        validateUserName(string: ^user, &isValid)
        if (isValid == false){
            return false
        }
        
        validateCountry(string: ^country, &isValid)
        
        if (isValid == false){
            return false
        }
        
        validateCity(string: ^city, &isValid)
        
//        if (textFieldIDNumber.isHidden == false){
//            validateIdNumber(string: ^textFieldIDNumber.text, &isValid)
//        }
        
        if (isValid == false){
            return false
        }
        
//        if (!isFromSocial){
//            
//            validatePassword(string: ^password, &isValid)
//            if (isValid == false){
//                return false
//            }
//            validateReenterPassword(string: ^reenterPassword, &isValid)
//            if (isValid == false){
//                return false
//            }
//        }
        
        return isValid
    }
    
    func validateIdNumber(string:String,_ isValid:inout Bool){
        
        if (^string.trimmed().isEmpty){
            
            isValid = false
            textFieldIDNumber.showError()
            showError(message: "National Id number can't be empty.".localized.localized)
            return
        }
        
        if !(^textFieldIDNumber.text?.count >= 10 && ^textFieldIDNumber.text?.count <= 15){
            
            isValid = false
            textFieldIDNumber.showError()
            showError(message: "National ID should be between 10 -15 digits".localized)
            
        }

    }
    
}

extension RegistrationSetupProfileViewController:PersonalProfileViewControllerDelegate{
    
    func personalProfileViewControllerSaveData(profile: Profile?) {
    
        self.profile = profile
        
    }
   
    
    func handleButtonAction( tag : Int) {
        
        self.index = tag
        
        switch (tag)  {
            
        case 1 :

            let vc = StoryboardScene.New.searchCountryViewController.instantiate()
            vc.selectionType = .country
            vc.delegate = self
            self.present(vc, animated: true, completion: nil)
            
        case 2 :
            
            let vc = StoryboardScene.New.searchCountryViewController.instantiate()
            vc.selectionType = .nationality
            vc.delegate = self
            self.present(vc, animated: true, completion: nil)
            
        case 3 : break

        case 4 :
            
            if !(/tfCountry.text).isEmpty {

                let vc = StoryboardScene.New.searchCountryViewController.instantiate()
                vc.selectionType = .city
                vc.selectedCountryId = countryId
                vc.delegate = self
                self.present(vc, animated: true, completion: nil)
                
            }
            else{
//                Alerts.shared.show(alert: "Alert", message: "Please choose country first".localized, type: .info)
                self.showError(message: "Please choose country first".localized)
            }
            
        default :
            print("")
            
        }
    }
}

extension RegistrationSetupProfileViewController:SearchCountryViewControllerDelegate{
    
    func didSelectedItem(item: LanguageHandlerString?, selectionType: SelectionType?) {
        
        switch selectionType {
            
        case .country:
            
            if self.countryId != ^item?._id{
                
                self.textFieldCity.text = ""
                self.cityId = nil
                
            }
            
            tfCountry.text = L102Language.isRTL ? ^item?.ar : ^item?.en
            self.countryId = item?._id
            
            break
        case .city:
            
            self.cityId = item?._id
            self.textFieldCity.text = L102Language.isRTL ? ^item?.ar : ^item?.en
            
            
            break
            
        case .nationality:
            
            if L102Language.isRTL{
                textFieldNationality.text = item?.ar
            }else{
                textFieldNationality.text = item?.en
            }
            
            let country = Country.countryBy(countryCode: ^item?.iso)
            nationality = country
         
        default:
            break
        }
        
    }
    
}

extension RegistrationSetupProfileViewController{
    
    func openTerms() {
        
        let termVC = StoryboardScene.SideMenu.termsOfServiceViewController.instantiate()
        termVC.isFromLogin = true
        self.pushVC(termVC)

    }
    
    func openPrivacy() {
        
        let vc = StoryboardScene.SideMenu.privacyPolicyViewController.instantiate()
        self.pushVC(vc)
    }
    
}
