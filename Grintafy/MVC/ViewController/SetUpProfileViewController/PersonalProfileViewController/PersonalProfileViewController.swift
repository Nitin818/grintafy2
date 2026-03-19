//
//  PersonalProfileViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 13/07/17.
//  Copyright © 2017 Code-Brew Labs. All rights reserved.
//

import UIKit
import AAPickerView
import ObjectMapper
import NotificationCenter
import FirebaseAnalytics

protocol PersonalProfileViewControllerDelegate:AnyObject {
    func personalProfileViewControllerSaveData(profile:Profile?)
}

typealias actionSheet = (UIAlertController) -> ()
class PersonalProfileViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var btnNext: UIButton!
//    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var btnFemale: UIButton!
    @IBOutlet weak var btnMale: UIButton!
    @IBOutlet weak var textFieldName: ACFloatingTextfield!
    @IBOutlet weak var textFieldNationality: ACFloatingTextfield!
    @IBOutlet weak var textFieldCity: ACFloatingTextfield!
    @IBOutlet weak var textFieldDescription: ACFloatingTextfield!
    @IBOutlet weak var textFeildDOB: ACFloatingTextfield!
    @IBOutlet weak var imgViewCover: UIImageView!
    @IBOutlet weak var imgViewProfile: UIImageView!
    @IBOutlet weak var btnProfilePic: UIButton!
    @IBOutlet weak var btnCityDropDown: UIButton!
    @IBOutlet weak var btnCountryDropDown: UIButton!
    @IBOutlet weak var btnNationalityDropDown: UIButton!
    @IBOutlet weak var textfieldReferral: ACFloatingTextfield!
    @IBOutlet weak var tfCountry: ACFloatingTextfield!
    

    //MARK: - Variables
    var arrPersonal  = [String : String]()
    var arrImages = [UIImage]()
    var arrImageNames = [String]()
    var arrLocationData : [Any]?
    var pickerProfile = UIImagePickerController()
    var pickerCover = UIImagePickerController()
    var pickerProfileDataSource : ImagePickerDataSource?
    var pickerCoverDataSource: ImagePickerDataSource?
    var pickerViewDataSource: PickerViewCustomDataSource?
    var arrLocation = [String]()
    var index: Int?
    var pickerView = UIPickerView()
    var countryId : String?
    var stateId : String?
    var districtId : String?
    var cityId : String?
    var nationality: Country?
    var allCountryList : [LanguageHandlerString]?
    var gender:String?
    var delegate:PersonalProfileViewControllerDelegate?
   
    var countryPicker: CountryPicker {
        let picker = CountryPicker()
        picker.countryDelegate = self
        return picker
    }

    override func viewDidLoad () {
        
        super.viewDidLoad ()
        
        //        imgViewProfile.layer.cornerRadius = imgViewProfile.frame.width / 2.0
      //  textFeildDOB.delegate = self
        textFieldNationality.inputView = countryPicker
        textFieldNationality.delegate = self
        textFieldDescription.text = "BIOText".localized
        
        //TextFieldAlignMent Change for different language
        self.changeTextFieldAlignment(textFields: [textFieldName , textFieldCity, textFieldNationality, textFieldDescription ,textFeildDOB, textfieldReferral , tfCountry])
        self.changeButtonImageAlignment(btns: [btnCityDropDown, btnNationalityDropDown , btnCountryDropDown])
        self.getCountry()
        
        fillSocialData()
        
        fillDataFromAutoSave()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        EventsManager.logEvent(withNameString: "PersonalProfileScreenAppeared", infoDictionary: nil)
        
    }
    
    
    func fillSocialData(){
        
        if (fbData != nil){
            
            profile?.socialImageUrl = ^fbData?.imageUrl
            imgViewProfile?.loadImageWithUrl(with: URL(string: ^fbData?.imageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            if ^fbData?.imageUrl != ""{
                btnProfilePic.setImage(nil, for: .normal)
            }
            
        }else if (googleData != nil){
            
            profile?.socialImageUrl = ^googleData?.profile?.imageURL(withDimension: 120)?.absoluteString
            imgViewProfile?.loadImageWithUrl(with: URL(string: ^profile?.socialImageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            if ^profile?.socialImageUrl != ""{
                btnProfilePic.setImage(nil, for: .normal)
            }
        }
   
    }
    
    func fillDataFromAutoSave(){
        
        textFieldCity.text = ^profile?.cityTextFieldText
        textFieldNationality.text = ^profile?.nationalityTextFieldText
        tfCountry.text = ^profile?.countryTextFieldText
//        imgViewCover.image = profile?.coverImage //todo uncomment this code to run upload cover image
        
        if (profile?.profileImage != nil){
            self.btnProfilePic.setImage(nil, for: .normal)
            self.imgViewProfile.image = profile?.profileImage
            self.profile?.socialImageUrl = nil
        }
        
    }
    
    //MARK: - Validation
    func ValidatePersonalData (isCheckForSubmit:Bool = false) -> (Bool) {
        
        let value = Validate(isCheckForSubmit: isCheckForSubmit)
        
        switch value {
            
        case .success:
            return true
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            return false
        }
    }
    
    //MARK: - Func for notification
    func notificationReceived(_ notification: Notification) {
        
        
        
    }
    
    func Validate(isCheckForSubmit:Bool = false) -> Valid{
        
        let value : Valid = Validation.sharedInstance.validate(gender: gender, dob: textFeildDOB.text?.trimmed(),country: tfCountry.text?.trimmed() ,city: textFieldCity.text?.trimmed(), desc: textFieldDescription.text?.trimmed(),nationality: ^textFieldNationality.text?.trimmed(),isCheckForSubmit: isCheckForSubmit)
        
        return value
    }
    
    func emptyTextField() {
        
        //self.textFieldState.text = ""
        self.textFieldCity.text = ""
    }
    
    func setLocationId(Id : String) {
        
        guard let index = self.index else {
            return
        }
        
        switch index {
            
        case 1:
            countryId = Id;
            // self.emptyTextField()
            
        case 2:
            stateId = Id
            self.textFieldCity.text = nil
            
        case 3:
            districtId = Id
            self.textFieldCity.text = nil
            
        case 4:
            cityId = Id
            
        default:
            break
        }
    }
    
    func getCountry(){
        APIManager.shared.request(with: LoginEndpoint.countryList, completion: { [weak self](response) in
            switch response{
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                self?.allCountryList = responses.data
                
            case .failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
        
    }
    
    @IBAction func didTapSkip(_ sender: Any) {
        
        UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "Your profile information is not completed, are you sure you want to skip information and skills steps? if you skip skills step, you cannot edit it.".localized, buttonText: "Yes".localized) { [unowned self] in
            

            self.apiProfileSetUp()
            
        }
        
    }
    
    @IBAction func actionGetCountry(_ sender: UIButton) {
        self.handleButtonAction(tag: sender.tag)
        
    }
    
    @IBAction func didTapSelectGender(_ sender: UIButton) {
        
        btnMale.isSelected = btnMale == sender
        btnFemale.isSelected = btnFemale == sender
        
        gender = btnMale.isSelected ? "male" : "female"
    }
    
    //MARK: - UItextField Delegate
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        let newLength = text.count + string.count - range.length
        
        if(textField == textFieldName) {
            return newLength <= 25
        } else if (textField == textFieldDescription) {
            return newLength <= 250
        }
        return true
    }
    
    
    //MARK : - API Location  - Country , state ,District , cities
    func setupAPILocation(ApiRouter : Router, array : Any , textField: ACFloatingTextfield?){
        
        APIManager.shared.request(with: ApiRouter, completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? LocationModal else {return}
                
                if( (responses.data?.count) == 0 ){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.noDataAvailable".localized, type: .info)
                    return
                }
                
                self.arrLocationData = []
                self.arrLocationData = responses.data
                
                textField?.inputView = self.pickerView
                textField?.text = L102Language.isRTL ?  responses.data?[0].ar : responses.data?[0].en
                self.pickerView.selectRow(0, inComponent: 0, animated: false)
                
                if textField == self.tfCountry && self.countryId != ^responses.data?[0]._id{
                    self.textFieldCity.text = ""
                    self.cityId = nil
                }
                
                self.setLocationId(Id: ^responses.data?[0]._id)
                _ = textField?.becomeFirstResponder()
                self.pickerView.addKeyboardToolBar()
                
                self.pickerViewDataSource = PickerViewCustomDataSource(picker: self.pickerView, items: self.arrLocationData, columns: 1, aSelectedStringBlock: { (index, value) in
                    
                    guard let model : LanguageHandlerString = value as? LanguageHandlerString else{ return }
                    
                    textField?.text = L102Language.isRTL ? ^model.ar  : ^model.en
                    
                    if textField == self.tfCountry && self.countryId != model._id{
                        
                        self.textFieldCity.text = ""
                        self.cityId = nil
                        
                    }
                    
                    
                    self.setLocationId(Id: ^model._id)
                })
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    @IBAction func didTapNext(_ sender: UIButton) {
    
        
        if ValidatePersonalData(isCheckForSubmit: false){

            saveProfile()
            
            let vc = StoryboardScene.LoginAndSignup.technicalSkillViewController.instantiate()
            vc.profile = self.profile
            vc.delegate = self
//            vc.isSkipParam = (^countryId).isBlank || (^cityId).isBlank || nationality == nil
            self.pushVC(vc)
            
        }
    }
    
    func saveProfile(){
        
        let country = Country.countryBy(countryCode: "SA")
        let defaultCountryId = "5a096264c1cdc21f628eee48" //Saudi arabia
        let defaultCityId = "5a09722ac1cdc21f628eee56" //Jeddah
        let defaultNationalityName = country.name //Jeddah
        let defaultNationalityCountryCode = country.countryCode //Jeddah
        let defaultNationalityCode = country.phoneExtension.replacingOccurrences(of: "+", with: "") //Jeddah
        
        if (self.profile == nil){
            self.profile = getEmptyProfile()
        }
        
        profile?.countryTextFieldText = tfCountry?.text
        profile?.cityTextFieldText = textFieldCity?.text
        profile?.nationalityTextFieldText = textFieldNationality?.text
        profile?.country = (^countryId).isBlank ? defaultCountryId : countryId
        profile?.city = (^cityId).isBlank ? defaultCityId : cityId
        profile?.state = stateId
        profile?.nationalityName = (^nationality?.name).isBlank ? defaultNationalityName : nationality?.name
        profile?.nationalityCountryCode = (^nationality?.countryCode).isBlank ? defaultNationalityCountryCode : nationality?.countryCode
        profile?.nationalityCode = (^nationality?.phoneExtension).isEmpty ? defaultNationalityCode :  nationality?.phoneExtension.replacingOccurrences(of: "+", with: "")
        profile?.desc = description
        profile?.referralCode = textfieldReferral.text?.trimmed()
//        self.profile?.coverImage = self.imgViewCover.image //todo uncomment this code to run upload cover image
        self.profile?.profileImage = self.imgViewProfile.image
        
    }
    
    override func btnBack(_ sender: UIButton) {
        
        saveProfile()
        delegate?.personalProfileViewControllerSaveData(profile: self.profile)
        
        super.btnBack(sender)
        
    }
}

//MARK: - Actions
extension PersonalProfileViewController{
    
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
                Alerts.shared.show(alert: "Alert", message: "Please Choose Country First", type: .info)
            }
            
        default :
            print("")
            
        }
    }
    
    //MARK: - Profile Button Action
    @IBAction func btnAddProfilePic(_ sender: UIButton) {
        
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        
        CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { (img , _ , _, videoUrl) in
            
            self.btnProfilePic.setImage(nil, for: .normal)
            self.imgViewProfile.image = img
            self.profile?.socialImageUrl = nil
            
        }) {}
        
        //        chooseImage(picker: pickerProfile) { (alertController) in
        //        }
    }
    
    //MARK: - Cover Button Action
    @IBAction func btnAddCover(_ sender: UIButton) {
        
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = true
        CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { (img , _ , _, videoUrl) in
            
            self.imgViewCover.image = img
            
        }) {}

    }
    
    @IBAction func btnGetLocation(_ sender: UIButton) {
        self.handleButtonAction(tag: sender.tag)
    }
    
    @IBAction func btnNationalityAction() {
        self.view.endEditing(true)
        
        let vc = StoryboardScene.New.searchCountryViewController.instantiate()
        vc.selectionType = .nationality
        vc.delegate = self
        self.present(vc, animated: true, completion: nil)

    }
    
    @IBAction func btnDOB(_ sender: Any) {
        self.showDatePicker()
    }
    
    func setCurrentCountryImage(countryCode:String? = nil)-> String{// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            
            let (dialCode,countryName) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            
            return "+" + dialCode
            
        }
        
        return "+966"
    }
    
    func getData(country: String?, state: String?, city: String?, dob: String?, desc: String? , img : UIImage? , imgCover : UIImage?, referralCode: String?, nationalityName:String?,nationalityCountryCode:String?,nationalityCode:String?) {

           arrPersonal[Keys.countryId.rawValue] = country
           arrPersonal[Keys.stateId.rawValue] = state
           arrPersonal[Keys.city.rawValue] = city
           arrPersonal[Keys.dob.rawValue] = ^dob
           arrPersonal[Keys.description.rawValue] = ^desc
           arrPersonal[Keys.referralCode.rawValue] = ^referralCode
           arrPersonal[Keys.nationalityName.rawValue] = nationalityName
           arrPersonal[Keys.nationalityCountryCode.rawValue] = nationalityCountryCode
           arrPersonal[Keys.nationalityCode.rawValue] = nationalityCode

       }
    
    func apiProfileSetUp() {
        
        let primaryPosition   : String? = "5a0f3b1df782c113ce0cd18d" // default for skip "Center attacking midfield"
        let secondaryPosition : String? = "5a0a84870830c554e2250332" // default for skip "Center Back"
        let country = Country.countryBy(countryCode: "SA")
        let defaultCountryId = "5a096264c1cdc21f628eee48" //Saudi arabia
        let defaultCityId = "5a09722ac1cdc21f628eee56" //Jeddah
        let nationalityName = country.name //Jeddah
        let nationalityCountryCode = country.countryCode //Jeddah
        let nationalityCode = country.phoneExtension.replacingOccurrences(of: "+", with: "") //Jeddah
        
        let router = LoginEndpoint.profilesetUp(
            dob:  ^profile?.dateOfBirth,
            city: defaultCityId,
            state:  nil,
            nationality: defaultCountryId,
            speed:  "3",
            shooting:  "3",
            dribbling:  "3",
            passing:  "3",
            stamina:  "3",
            attitude:  "3",
            primary: primaryPosition, secondary: secondaryPosition,
            lat: Locations.lat.getLoc(),
            lng: Locations.longitutde.getLoc(),
            deviceType:HelperNames.deviceType.get(),
            deviceToken: HelperNames.deviceToken.get(),
            defense: "3" ,
            goalKeeping: nil,
            referralCode: nil,
            nationalityName: nationalityName,
            nationalityCode: nationalityCode,
            nationalityCountryCode: nationalityCountryCode,
            gender:profile?.gender,
            fullName: profile?.fullName,
            userName: profile?.userName,
            password: profile?.password, skip: true, whatsappAgreed: nil)
        
        APIManager.shared.request(withImages: router, images: arrImages, imageNames: arrImageNames, videos: nil, videosName: nil, videoAssetName: "", videoExtentions: nil, audios: nil , audioNames : nil) { (response) in
            
            switch response {
            
            case .success(_):
                let paramForGoogleAnalytic: [String: Any] = ["userId": ^self.arrPersonal[Keys.userId.rawValue],
                                                             "userName": ^self.arrPersonal[Keys.userName.rawValue]]
                Analytics.logEvent("registration_complete", parameters: paramForGoogleAnalytic)
                EventsManager.logEvent(withNameString: "ProfileSetupDoneInPersonalProfile Skip", infoDictionary: nil)
                UserDefaults.standard.set(true, forKey: "newUser")
                UserDefaults.standard.set(false, forKey: "firsttimeEntering")
                
                self.changeWindowRootViewController()
                self.initializeChatListners()
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }
        
    }
}


//MARK: - Country Picker Delegates
extension PersonalProfileViewController: CountryPickerDelegate {
    func countryPicker(_ picker: CountryPicker, didSelectCountry country: CountryObj) {
        if L102Language.isRTL{
            textFieldNationality.text = country.nameArabic
        }else{
            textFieldNationality.text = country.name
        }
        
        let country = Country.countryBy(countryCode: country.iso)
        nationality = country
    }
}

extension PersonalProfileViewController:SearchCountryViewControllerDelegate{
    
    func didSelectedItem(item: LanguageHandlerString?, selectionType: SelectionType?) {
        
        switch selectionType{
            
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

extension PersonalProfileViewController:TechnicalSkillViewControllerDelegate{
    
    func technicalSkillViewControllerSaveData(profile: Profile?) {
        self.profile = profile
    }
    
}
