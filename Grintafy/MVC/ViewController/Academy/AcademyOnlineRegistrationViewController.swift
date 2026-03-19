//
//  AcademyOnlineRegistrationViewController.swift
//  Grintafy
//
//  Created by admin on 19/07/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions

struct AcademyOnlineFormData {
    var playerName:String?
    var nationalNo:String?
    var dob:String?
    var yob:Double?
    var address:String?
    var schoolName:String?
    var educationLevel:String?
    var countryCode:String?
    var mobileNo:String?
    var parentCountryCode:String?
    var parentMobileNo:String?
    var relativeRelation:String?
    var chronicDisease:Bool?
    var chronicDiseaseDesc:String?
    var transactionId:String?
    var price:Double?
    var duration:Int?
    var paymentType:String?
    var paymentMethod:String?
    var selectedSubscription:SubscriptionPricing?
}

class AcademyOnlineRegistrationViewController: BaseViewController {

    @IBOutlet weak var heightConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewParentPhoneNumber: ViewBottomUnderline!
    @IBOutlet weak var viewPhoneNumber: ViewBottomUnderline!
    @IBOutlet weak var viewChronicDescription: UIView!
    @IBOutlet weak var textFieldSubscriptionPeriod: UITextField!
    @IBOutlet weak var btnCheckBoxAgree: UIButton!
    @IBOutlet weak var textViewChronicDisease: AnimatableTextView!
    @IBOutlet weak var btnNoChronicDisease: UIButton!
    @IBOutlet weak var btnYesChronicDisease: UIButton!
    @IBOutlet weak var textViewRelation: AnimatableTextView!
    @IBOutlet weak var textFieldRelation: UITextField!
    @IBOutlet weak var textFieldParentPhoneNumber: UITextField!
    @IBOutlet weak var textFieldPhoneNumber: UITextField!
    @IBOutlet weak var btnCountryCodeParentPhoneNumber: UIButton!
    @IBOutlet weak var btnCountryCodePhoneNumber: UIButton!
    @IBOutlet weak var textFieldEducationLevel: UITextField!
    @IBOutlet weak var textFieldSchoolName: UITextField!
    @IBOutlet weak var textFieldAddress: UITextField!
    @IBOutlet weak var textFieldNationality: UITextField!
    @IBOutlet weak var textFieldYearOfBirth: UITextField!
    @IBOutlet weak var textFieldIqamaIdNumber: UITextField!
    @IBOutlet weak var textFieldPlayerName: UITextField!
    
    var academy:Academy?
    
    var selectedSubscription:SubscriptionPricing?
    var countryCodeSelectionbtn:UIButton?
    
    var latitudeAddress:Double?
    var longitudeAddress:Double?
    
    var pickedNationality: Country?
    var countryPicker: CountryPicker {
        let picker = CountryPicker()
        picker.countryDelegate = self
        return picker
    }
    var relationPickerViewDataSource: PickerViewCustomDataSource? = nil
    var educationLevelPickerViewDataSource: PickerViewCustomDataSource?
    var subscriptionPeriodPickerViewDataSource: PickerViewCustomDataSource?
    
    var relationPickerView = UIPickerView()
    var educationPickerView = UIPickerView()
    var subscriptionPickerView = UIPickerView()

    var arrayRelation:[LanguageHandlerString] = [LanguageHandlerString.init(en: "Family"),LanguageHandlerString.init(en: "Others")]
    var arrayEducation:[LanguageHandlerString] = [LanguageHandlerString.init(en: "Level1"),LanguageHandlerString.init(en: "Level2")]
    var arraySubscription:[LanguageHandlerString] = []
    var selectedChronicDisease:Bool = false
    var selectedDOBInMillisecond:Double?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        initialSetup()
        setPrefillData()
    }
    
    func initialSetup(){
        
        self.academy?.pricing?.forEach({ (pricing) in
            
            self.arraySubscription.append(LanguageHandlerString.init(ar:^pricing.days?.toString() + " " + "days".localized,en: ^pricing.days?.toString() + " " + "days".localized))
            
        })
        
        self.textFieldNationality.inputView = self.countryPicker
        
//        self.configurePickerViews(array: arrayRelation, textField: textFieldRelation, pickerView: relationPickerView, dataSource: &(relationPickerViewDataSource)) { [weak self] (index, item) in
//
//            self?.textFieldRelation.text = /self?.arrayRelation[index].en?.localized
//
//        }
//
//        self.configurePickerViews(array: arrayEducation, textField: textFieldEducationLevel, pickerView: educationPickerView, dataSource: &(educationLevelPickerViewDataSource)) { [weak self] (index, item) in
//
//            self?.textFieldEducationLevel.text = /self?.arrayEducation[index].en?.localized
//
//        }
        
        self.configurePickerViews(array: arraySubscription, textField: textFieldSubscriptionPeriod, pickerView: subscriptionPickerView, dataSource: &(subscriptionPeriodPickerViewDataSource)) { [weak self] (index, item) in
            
            self?.textFieldSubscriptionPeriod.text = /self?.arraySubscription[index].en?.localized
            self?.selectedSubscription = self?.academy?.pricing?[index]
            
        }
        
        textFieldSubscriptionPeriod.text = arraySubscription[0].en
        selectedSubscription = academy?.pricing?.first
        
        btnCountryCodePhoneNumber.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        btnCountryCodeParentPhoneNumber.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        
        textFieldSubscriptionPeriod.textAlignment = L102Language.isRTL ? .left : .right
        
        textFieldPhoneNumber.delegate = self
        textFieldParentPhoneNumber.delegate = self
        
        textViewChronicDisease.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        textViewChronicDisease.placeholderColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        textViewChronicDisease.placeholderText = "Write here".localized
        
        btnNoChronicDisease.isSelected = true
        heightConstraint.constant = 0
        viewChronicDescription.alpha = 0
        
        if L102Language.isRTL {
            viewParentPhoneNumber.semanticContentAttribute = .forceLeftToRight
            viewPhoneNumber.semanticContentAttribute = .forceLeftToRight
        }
    }
    
    func setPrefillData(){
        

        let userData = UserSingleton.shared.loggedInUser?.data
        
        textFieldPhoneNumber.text = ^userData?.mobileNo
        textFieldParentPhoneNumber.text = ^userData?.tryOut?.parentMobileNo
        textFieldPlayerName.text = ^userData?.fullName
        textFieldIqamaIdNumber.text = ^userData?.tryOut?.iqamaNumber
        textFieldYearOfBirth.text = userData?.dob?.stringToFullDateFormat().dateToString(format: "dd MMMM, yyyy")
        
        selectedDOBInMillisecond = userData?.dob?.stringToDate(format: "dd MMMM, yyyy").millisecondsSince1970
        
        self.textFieldNationality.text = userData?.nationalityName
        
        //Country code
        self.btnCountryCodePhoneNumber.setTitle((userData?.countryCode ?? setCurrentCountryImage()), for: .normal)
        self.btnCountryCodeParentPhoneNumber.setTitle((userData?.tryOut?.parentCountryCode ?? setCurrentCountryImage()), for: .normal)
        
    }
    
    
    //MARK:- Button actions
    
    @IBAction func didTapAgreeTerms(_ sender: Any) {
        
        btnCheckBoxAgree.isSelected = !btnCheckBoxAgree.isSelected
        
    }
    
    @IBAction func didTapDiseaseYesOrNo(_ sender: UIButton) {
        
        btnYesChronicDisease.isSelected = sender == btnYesChronicDisease
        btnNoChronicDisease.isSelected = sender == btnNoChronicDisease
        
        selectedChronicDisease = btnYesChronicDisease.isSelected && !btnNoChronicDisease.isSelected
        
        self.viewChronicDescription.alpha = sender == self.btnNoChronicDisease ? 0 : 1
        
        UIView.animate(withDuration: 0.5) {
            
            self.heightConstraint.constant = (sender == self.btnNoChronicDisease) ? 0 : 92
            self.view.layoutIfNeeded()
            
        }
    }
    
    @IBAction func didTapCountryCodeParentNumber(_ sender: UIButton) {
        
        self.view.endEditing(true)
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
        
        countryCodeSelectionbtn = sender
    }
    
    @IBAction func didTapCountryCodePhoneNumber(_ sender: UIButton) {
        
        self.view.endEditing(true)
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
        
        countryCodeSelectionbtn = sender
    }
    
    @IBAction func didTapSelectAddress(_ sender: Any) {
        
        self.view.endEditing(true)
        
        ez.runThisInMainThread {
            
            guard let vc = R.storyboard.pickupGame.checkInPlacePickerViewController() else{return}
            vc.delegate = self
            ez.topMostVC?.presentVC(vc)
            
        }
        
    }
    
    @IBAction func didTapSelectYearOfBirth(_ sender: Any) {
        
        showBirthPicker()
        
    }
    
    @IBAction func didTapSubmit(_ sender: Any) {
        
        let valid = Validation.sharedInstance.validateAcademyOnlineForm(playerName: ^textFieldPlayerName.text?.trimmed(), iqamaNumber: ^textFieldIqamaIdNumber.text?.trimmed(), yearOfBirth: textFieldYearOfBirth.text, nationality: textFieldNationality.text, address: textFieldAddress.text, schoolName: ^textFieldSchoolName.text?.trimmed(), educationLevel: textFieldEducationLevel.text, mobileNumber: ^textFieldPhoneNumber.text?.trimmed(), parentMobileNumber: ^textFieldParentPhoneNumber.text?.trimmed(), relation: textFieldRelation.text, chronicDisease: btnYesChronicDisease.isSelected, agreeTerm: btnCheckBoxAgree.isSelected, chronicDescription: textViewChronicDisease.text)
        
        switch valid {
        
        case .success:
            
            let formData = AcademyOnlineFormData(playerName: textFieldPlayerName.text?.trimmed(), nationalNo: ^textFieldIqamaIdNumber.text?.trimmed(), dob: textFieldYearOfBirth.text, yob: selectedDOBInMillisecond, address: textFieldAddress.text, schoolName: ^textFieldSchoolName.text?.trimmed(), educationLevel: textFieldEducationLevel.text, countryCode: ^btnCountryCodePhoneNumber.currentTitle?.replacingOccurrences(of: "+", with: ""), mobileNo: ^textFieldPhoneNumber.text?.trimmed(), parentCountryCode: ^btnCountryCodeParentPhoneNumber.currentTitle?.replacingOccurrences(of: "+", with: ""), parentMobileNo: ^textFieldParentPhoneNumber.text?.trimmed(), relativeRelation: textFieldRelation.text, chronicDisease: selectedChronicDisease, chronicDiseaseDesc: textViewChronicDisease.text.trimmed(), transactionId: nil, price: selectedSubscription?.totalPrice, duration: selectedSubscription?.days, paymentType: "online", paymentMethod: nil,selectedSubscription:self.selectedSubscription)
            
            let vc = StoryboardScene.BookAField.academyPaymentViewController.instantiate()
            vc.academy = self.academy
            vc.academyFormData = formData
            self.navigationController?.pushViewController(vc, animated: true)
            
            
            break
            
        case .failure(let msg):
            
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^msg , type: .info)
            
        }
        
    }
    
    //MARK:- Common functions
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?,pickerView:UIPickerView?, dataSource:inout PickerViewCustomDataSource?,selctorBlock:@escaping SelectedRowBlock){
        
        textField?.inputView = pickerView
        
        dataSource = PickerViewCustomDataSource(textField:textField,picker: pickerView, items: array , columns: 1, aSelectedStringBlock:selctorBlock)
        
        dataSource?.isEnableDoneSelection = true
        
    }
    
    //Birth Picker
    func showBirthPicker() {
        
        let calendar = NSCalendar.current
        let maxDate =  calendar.date(byAdding: .year, value: -8 , to: Date())
        let minDate = calendar.date(byAdding: .year, value: -60 , to: Date())
        
        DatePickerDialog(showCancelButton: true).show("pickerTitle.selectDOB".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: minDate, maximumDate: maxDate, datePickerMode: .date , lastText: self.textFieldYearOfBirth.text) { (date) in
            if date == nil {
                self.textFieldYearOfBirth.text = self.textFieldYearOfBirth.text
                
            } else{
                let dateString = date?.dateToString(format: "dd MMMM, yyyy")
                self.textFieldYearOfBirth.text = dateString
                self.selectedDOBInMillisecond = date?.millisecondsSince1970
            }
        }
    }
    
    func setCurrentCountryImage(countryCode:String? = nil)-> String{// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            
            let (dialCode,_) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            
            return "+" + dialCode
            
            
        }
        
        return "+966"
    }
 
}

extension AcademyOnlineRegistrationViewController:CountryPickerDelegate{
    
    func countryPicker(_ picker: CountryPicker, didSelectCountry country: CountryObj) {
        
        textFieldNationality.text = country.name
        let country = Country.countryBy(countryCode: country.iso)
        pickedNationality = country
        
    }
}

extension AcademyOnlineRegistrationViewController:CheckInPlacePickerViewControllerDelegate{
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        
        var locationName : String?
        var locationAddress : String?
        
        locationName = "\(^address)"
        locationAddress =  "\(^address)"
        
        guard let location = locationName , let address = locationAddress else {return}
        self.textFieldAddress?.text = "\(location + address)"
        self.latitudeAddress = coordinates.latitude
        self.longitudeAddress = coordinates.longitude
      
    }
}

extension AcademyOnlineRegistrationViewController:CountryCodeSearchDelegate{
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        
        if (countryCodeSelectionbtn == btnCountryCodePhoneNumber) && btnCountryCodePhoneNumber.currentTitle != detail["dial_code"] as! String{
            
            textFieldPhoneNumber.text = ""
            
        }else if (countryCodeSelectionbtn == btnCountryCodeParentPhoneNumber && btnCountryCodeParentPhoneNumber.currentTitle != detail["dial_code"] as! String){
            
            textFieldParentPhoneNumber.text = ""
        }
        
       self.countryCodeSelectionbtn?.setTitle((detail["dial_code"] as! String), for: .normal)
        
    }
}

extension AcademyOnlineRegistrationViewController{
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        if textField == textFieldPhoneNumber || textField == textFieldParentPhoneNumber{
            let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
            let compSepByCharInSet = string.components(separatedBy: aSet)
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if  string == numberFiltered {
                
                if text == "" && string == "0" {
                    return false
                }
                
                let newLength = text.count + string.count - range.length
                
                if textField == textFieldPhoneNumber {
                    
                    if btnCountryCodePhoneNumber.title(for: .normal) == "+966" {
                        return newLength <= 9
                    } else {
                        return newLength <= 12
                    }
                    
                }else if textField == textFieldParentPhoneNumber{
                    
                    if btnCountryCodeParentPhoneNumber.title(for: .normal) == "+966" {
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
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        //        if textField == txtFieldPhone {
        //            txtFieldPhone.textAlignment = .left
        //        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == textFieldPhoneNumber {
            
            textFieldPhoneNumber.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : (L102Language.isRTL ? .right : .left)
            
        }else if textField == textFieldParentPhoneNumber{
            
            textFieldParentPhoneNumber.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : (L102Language.isRTL ? .right : .left)
            
        }
    }
}
