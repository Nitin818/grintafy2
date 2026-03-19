//
//  CampRegisterConfirmDetailViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 26/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import EZSwiftExtensions
import UIKit
import IBAnimatable
import AAPickerView
import ObjectMapper
import NotificationCenter
import FirebaseAnalytics
import FirebaseAuth


class CampRegisterConfirmDetailViewController: AcademyRegisterPopupVC {

    // MARK: - Outlets
    @IBOutlet weak var viewCampConfirmDetails: UIView!
    @IBOutlet weak var btnSubmitDetails: UIButtonGreenColor!
    @IBOutlet weak var btnCountryCode: UIButton!
    @IBOutlet weak var textFieldMobileNumber: TextFieldCustom!
    @IBOutlet weak var lblFullName: ACFloatingTextfield!
    @IBOutlet weak var textFieldDOB: ACFloatingTextfield!
    @IBOutlet weak var btnDOB: UIButton!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    
    // MARK: - Properties
    var unifonicCodes = UserSingleton.shared.saudiCountries ?? ["+966","+971","+20"]
    var dispatchSemaphore = DispatchSemaphore(value: 0)
    var campData:CampDetailData?
    var selectedDOB:Date?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        labelHeaderTitle.text = "settings.editProfile".localized
    }
    
    override func setUpTheme() {
        
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        dismissVC(completion: nil)
    }
    
    @IBAction func didTapConfirmDetails(_ sender: UIButton) {
        
        let valid : Valid = Validation.sharedInstance.validate(confirmCampDetails: ^lblFullName.text?.trimmed(), dob: textFieldDOB.text?.trimmed(), country: tfCountry.text, city: textFieldCity.text, nationality: textFieldNationality.text, primary: textFieldPrimary.text, secondary: textFieldSecondary.text,mobileNum:textFieldMobileNumber.text,countryCode: btnCountryCode.currentTitle)
        
        switch valid {
            
        case .success:
            
            let valid = validateCamp()
            
            if (valid == false){
                return
            }
            
            let isPhoneChanged = UserSingleton.shared.loggedInUser?.data?.mobileNo ?? "" != ^textFieldMobileNumber.text
            
            self.dispatchSemaphore = DispatchSemaphore(value: 0)
            DispatchQueue.global(qos: .userInteractive).async { [weak self] in
           
                if isPhoneChanged{
                    
                    DispatchQueue.main.async {
                        self?.linkMobile()
                    }
                    
                    self?.dispatchSemaphore.wait()
                }
                
                DispatchQueue.main.async {
                    
                    self?.saveDataApi2()
                    
                }
                
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
        
    }
    
    @IBAction func didTapDOB(_ sender: Any) {
        showDatePicker()
    }
    
    @IBAction func didTapSelectCountryCodeOfPhoneNumber(_ sender: Any) {
        
        self.view.endEditing(true)
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
                
    }
    
    override func selectPopType(type: PopType) {

        
        switch type {
         
        case .campRegisterConfirmDetails:
            
            lblFullName.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            textFieldDOB.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            
            viewCampConfirmDetails.isHidden = false

            
            btnCountryCode.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
            
            
            textFieldMobileNumber.delegate = self
            textFieldNationality.delegate = self
            
            
            self.changeButtonImageAlignment(btns: [btnPrimaryPositionDropDown ,
                                                   btnSecondaryPositionDropDown])
            
            self.changeTextFieldAlignment(textFields: [textFieldCity, textFieldNationality, tfCountry,textFieldPrimary,textFieldSecondary,textFieldDOB,lblFullName,textFieldMobileNumber])
            self.changeButtonImageAlignment(btns: [btnCityDropDown, btnNationalityDropDown , btnCountryDropDown])
            
            textFieldCity.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            tfCountry.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            textFieldNationality.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            textFieldSecondary.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            textFieldPrimary.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            
            
            let userData = UserSingleton.shared.loggedInUser?.data

            
            textFieldMobileNumber.text = ^userData?.mobileNo
            
            lblFullName.text = ^userData?.fullName
            
            self.textFieldDOB.text = userData?.dob?.stringToFullDateFormat().dateToString(format: "dd MMMM, yyyy")
            selectedDOB = userData?.dob?.stringToFullDateFormat()
            
            textFieldNationality.inputView = countryPicker
       

            
            self.textFieldCity.text  = L102Language.isRTL ? userData?.city?.ar : userData?.city?.en
            self.tfCountry.text = L102Language.isRTL ? userData?.nationality?.ar : userData?.nationality?.en
          
            
            self.textFieldNationality.text = ^userData?.nationalityNameCustom
//            self.textFieldNationality.text = userData?.nationalityName
            
            self.textFieldSecondary.text = L102Language.isRTL ? userData?.position?.secondary?.ar : userData?.position?.secondary?.en
            self.textFieldPrimary.text =   L102Language.isRTL ? userData?.position?.primary?.ar : userData?.position?.primary?.en
            
            primaryPositionId = userData?.position?.primary?._id
            secondaryPositionId = userData?.position?.secondary?._id
            
            countryId = userData?.nationality?._id
            stateId   = userData?.state?._id
            cityId    = userData?.city?._id
            
            let country = Country.countryBy(phoneExtension: userData?.nationalityCode ?? "966")
            nationality = country
            
            apiPositionListing()
            
            self.getCountry()
            
        default:
            
          
            break
        }
        
        
    }
    
    override func popUpTypeView(type: PopType) -> UIView {
        
        switch type {
        
        case .campRegisterConfirmDetails:
            
            return viewCampConfirmDetails
            
        default:
            break
        }
        
        return viewCampConfirmDetails
    }
    
    func validateCamp() -> Bool{
        
        
        let myAge = ^selectedDOB?.yearDifference
        let ageGroup = checkAgeGroup2(age: myAge)
        
        if (campData?.filters?.ageGroups ?? []).contains(^ageGroup) == false {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don't meet the Age restriction".localized, type: .info)
            
            return false
        }
        
        let isAvailableForMyCountry = (campData?.hyperpayCountries?.contains(^countryId))
        
        if (isAvailableForMyCountry == false) {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This service is currently not available in your country".localized, type: .info)
            
            return false
        }
        
      
        return true
    }
}

//Camp Register Details
extension CampRegisterConfirmDetailViewController{
    
    func showDatePicker() {
        
        let calendar = NSCalendar.current
        let maxDate =  calendar.date(byAdding: .year, value: -8 , to: Date())
        let minDate = calendar.date(byAdding: .year, value: -60 , to: Date())
        
        DatePickerDialog(showCancelButton: true).show("pickerTitle.selectDOB".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: minDate, maximumDate: maxDate, datePickerMode: .date , lastText: self.textFieldDOB.text) { (date) in
            if date == nil {
                self.textFieldDOB.text = self.textFieldDOB.text
            } else {
                let dateString = date?.dateToString(format: "dd MMMM, yyyy")
                self.textFieldDOB.text = dateString
                self.selectedDOB = date
            }
        }
    }
    
}

extension CampRegisterConfirmDetailViewController:CountryCodeSearchDelegate{
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        
        if (btnCountryCode.currentTitle != ^(detail["dial_code"] as? String)){
            
            textFieldMobileNumber.text = ""
            
        }
        
       self.btnCountryCode?.setTitle((detail["dial_code"] as! String), for: .normal)
        
    }
}

extension CampRegisterConfirmDetailViewController{
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        if textField == textFieldMobileNumber{
            let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
            let compSepByCharInSet = string.components(separatedBy: aSet)
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if  string == numberFiltered {
                
                if text == "" && string == "0" {
                    return false
                }
                
                let newLength = text.count + string.count - range.length
                
                if textField == textFieldMobileNumber {
                    
                    if btnCountryCode.title(for: .normal) == "+966" {
                        return newLength <= 9
                    } else {
                        return newLength <= 12
                    }
                    
                }
                
            } else {
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "alertTitle.PhoneNoEnglish".localized , type: .info)
                return false
            }
        }
     
        return true
        
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == textFieldMobileNumber {
            
            textFieldMobileNumber.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : (L102Language.isRTL ? .right : .left)
            
        }
    }
}

//Phone number verification
extension CampRegisterConfirmDetailViewController:OTPVerificationPopupDelegate{

    
    func linkMobile() {
        
        let value = PhoneValidate()
        
        switch value{
            
        case .success:
            
            if UserSingleton.shared.loggedInUser?.data?.mobileNo ?? "" != ^textFieldMobileNumber.text{
                
                APIManager.shared.request(with: LoginEndpoint.linkMobile(countryCode: btnCountryCode.title(for: .normal), mobileNo: textFieldMobileNumber.text), completion: {[weak self] (response) in
                    
                    switch response {
                    
                    case .success(let responseValue):
                        
                        self?.handleLinkMobileResponse(response: responseValue)
                        
                    case.failure(let str, let msg):
                        
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                        
                    }
                }, loader: true)
                
            }else{
                
                dispatchSemaphore.signal()
                
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
        
    }
    
    //MARK: - Functions
    func PhoneValidate() -> Valid {
        
        let value:Valid = Validation.sharedInstance.validate(registerPhone: textFieldMobileNumber.text, btnCountryCode: btnCountryCode.title(for: .normal))
        return value
        
    }
    
    
    
    func handleLinkMobileResponse(response:AnyObject?){
        // guard let responses = response  as? PlayerLoginModal else {return}
        
        EventsManager.logEvent(withNameString: "PhoneRegistered", infoDictionary: nil)
        
        //   let step = responses.data?.profileSetUpStep
        
        let phoneNo = "(\(^self.btnCountryCode.title(for: .normal))\(^self.textFieldMobileNumber.text))"
        
        if (unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.saudi != "firebase") || (!unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.outsideSaudi != "firebase"){
            
            self.otpSent(countryCode:^self.btnCountryCode.title(for: .normal),phoneNum:^self.textFieldMobileNumber.text,isSaudi: true)
            
        }else{
            
            PhoneAuthProvider.provider().verifyPhoneNumber(phoneNo, uiDelegate: nil) { (verificationID, error) in
                
                if let error = error {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                    return
                }
                
                UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                self.otpSent(countryCode:^self.btnCountryCode.title(for: .normal),phoneNum:^self.textFieldMobileNumber.text,isSaudi: false)
                
            }
            
        }
    }
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool,isSTC:Bool = false) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi,isSTC:isSTC)
    }
    
    func showOTPPopup(countryCode:String,phoneNum:String,isSaudi:Bool,isSTC:Bool){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        vc.countryCode = countryCode
        vc.phoneNumber = phoneNum
        vc.isSaudiNumber = isSaudi
        vc.isSTCPay = isSTC
        self.present(vc, animated: false, completion: nil)
    }
    
    
    func otpVerified(countryCode: String, phoneNum: String) {

        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
        
        dispatchSemaphore.signal()
    }
    
    @objc func saveDataApi2() {
        
        let router = LoginEndpoint.updateProfile(email: nil,
                                                 fullname: ^lblFullName.text?.trimmed(),
                                                 city: cityId == nil ? "" : cityId,
                                                 state: nil,
                                                 nationality: countryId,
                                                 profilePicURL: nil ,
                                                 coverPic: nil,
                                                 description: nil,
                                                 language: nil,
                                                 primary:  primaryPositionId , secondary: secondaryPositionId,
                                                 dob: textFieldDOB.text,
                                                 nationalityName: nationality?.name,
                                                 nationalityCode: nationality?.phoneExtension.replacingOccurrences(of: "+", with: ""),
                                                 nationalityCountryCode: nationality?.countryCode,
                                                 foot: nil, height: nil, weight: nil, jersey: nil, favClub: nil, favBrand:nil, userName:nil, tryOut: nil, clubChampions: nil, clubEstablishYear: nil, stcPayNo: nil, gender: nil,skip: false, verifyProfilePopup: nil)
        self.apiConfirmDetails2(router: router)
    }
    
    func apiConfirmDetails2(router: Router) {
        
        APIManager.shared.request(with: router, completion: { (response) in
            switch response {
            
            case .success(let responseValue):
                                
                guard let response = responseValue  as? PlayerLoginModal else {return}
                let model = response.data
                UserSingleton.shared.loggedInUser?.data = model
                
                self.dismissPopUp(view: self.viewCampConfirmDetails) { [weak self] in
                    
                    self?.delegate?.didConfirmedDetails()
                    
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
}
