//
//  CreateLoginViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import FirebaseAnalytics

class CreateLoginViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var lblAgreeTerms: UILabel!
    @IBOutlet weak var btnSwitchAgreeWhatsapp: CheckBox!
    @IBOutlet weak var btnFemale: UIButton!
    @IBOutlet weak var btnMale: UIButton!
    @IBOutlet weak var textFeildDOB: ACFloatingTextfield!

    @IBOutlet weak var textFieldReenterPassword: UITextField!
    @IBOutlet weak var btnSuggestion: UIButton!
    @IBOutlet weak var imgViewCover: UIImageView!
    @IBOutlet weak var btnProfilePic: UIButton!
    @IBOutlet weak var imgViewProfile: UIImageView!
    
    @IBOutlet weak var stackViewSuggestions: UIStackView!
    @IBOutlet weak var textFieldFullName: ACFloatingTextfield!
    @IBOutlet weak var textFieldUserName: ACFloatingTextfield!
    //@IBOutlet weak var textFieldEmail: ACFloatingTextfield!
    @IBOutlet weak var textFieldPassword: ACFloatingTextfield!
    @IBOutlet weak var btnShowReEnterShowPassowrd: CheckBox!
    @IBOutlet weak var btnshowPaswd: CheckBox!
    
    @IBOutlet weak var lblUsernameTip:UILabel!
    
    @IBOutlet weak var btnRegister: UIButton!
    
    var pickerProfile = UIImagePickerController()
    var pickerCover = UIImagePickerController()
    var pickerProfileDataSource : ImagePickerDataSource?
    var pickerCoverDataSource: ImagePickerDataSource?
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
    var gender:String?
    var arrImages = [UIImage]()
    var arrImageNames = [String]()

    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        textFieldPassword.textContentType = .password
        textFieldReenterPassword.textContentType = .password
        
        lblAgreeTerms.textAlignment = L102Language.isRTL ? .right : .left
        profile = getEmptyProfile()
        
        UserSingleton.shared.resendTimerLastTimeStamp = nil
        
        print("latitude long" , latitude , long)
        textFieldUserName.delegate = self
        //TextFieldAlignMent Change for different language
        self.changeTextFieldAlignment(textFields: [textFieldFullName,textFieldUserName, textFieldPassword, textFieldReenterPassword,textFeildDOB])
        // lblUsernameTip.isHidden = true
        if L102Language.isRTL{
//            btnRegister.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        fillSocialData()
        
        btnBack.isHidden = isfromOtp
//        textFieldFullName.addTarget(self, action: #selector(self.textFieldDidChange(textField:)), for: .valueChanged)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        EventsManager.logEvent(withNameString: "FillLoginDetailsScreenAppeared", infoDictionary: nil)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        //        btnRegister.layer.cornerRadius = btnRegister.frame.size.width/2
        btnRegister.layer.masksToBounds = true
    }
    
    func fillSocialData(){
        
        if (appleLoginData != nil){
            
            textFieldFullName.text = ^appleLoginData?.fullName
            
        }else if (fbData != nil){
            
            textFieldFullName.text = ^fbData?.fullName
//            profile?.socialImageUrl = /fbData?.imageUrl
//            imgViewProfile?.loadImageWithUrl(with: URL(string: /fbData?.imageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
//            if /fbData?.imageUrl != ""{
//                btnProfilePic.setImage(nil, for: .normal)
//            }
            
        }else if (googleData != nil){
            
            textFieldFullName.text = googleData?.profile?.givenName
//            profile?.socialImageUrl = /googleData?.profile.imageURL(withDimension: 120)?.absoluteString
//            imgViewProfile?.loadImageWithUrl(with: URL(string: /profile?.socialImageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
//            if /profile?.socialImageUrl != ""{
//                btnProfilePic.setImage(nil, for: .normal)
//            }
        }
        
        if ^textFieldFullName.text?.trimmed() != ""{
            
            self.apiGetSuggestions(fullName: ^textFieldFullName.text?.trimmed())
            
        }
        
        
    }
    
    //MARK: - Functions Validate
    func Validate() -> Valid {
        
        let value : Valid = Validation.sharedInstance.validate(createLogin: textFieldUserName.text?.trim(),fullName: textFieldFullName.text?.trim(), password: textFieldPassword.text?.trim(), reenterPassword: ^textFieldReenterPassword.text?.trimmed(),gender: gender, dob: textFeildDOB.text?.trimmed())
        
        return value
    }
    
    //MARK: - api LOGIN DETAIL
    func fillLoginDetails(router : Router?,isSkip:Bool = false) {
        
        guard let route = router else {return}
        
        APIManager.shared.request(with: route, completion: { [weak self] (response) in
            
            switch response {
            
            case .success( _):
                
                if (self?.profile == nil){
                    self?.profile = self?.getEmptyProfile()
                }
                
                self?.profile?.fullName = self?.textFieldFullName.text?.trimmed()
                self?.profile?.userName = self?.textFieldUserName.text?.trimmed()
                self?.profile?.password = self?.textFieldPassword.text?.trimmed()
                self?.profile?.gender = self?.gender
                self?.profile?.dateOfBirth = self?.textFeildDOB.text?.trimmed()
                
                EventsManager.logEvent(withNameString: "FilledLoginDetails", infoDictionary: nil)
                
                if (isSkip){
                    
                    self?.apiProfileSetUp()
                    
                }else{
                    
                    let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
                    vc.profile = self?.profile
                    vc.appleLoginData = self?.appleLoginData
                    vc.fbData = self?.fbData
                    vc.googleData = self?.googleData
                    vc.delegate = self
                    self?.pushVC(vc)
                    
                }
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: true)
        
        
    }
    
    @IBAction func didTapSkip(_ sender: Any) {
        
        self.view.endEditing(true)
        
        let value = Validate()
        
        switch value {
            
        case .success:

            UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "Your profile information is not completed, are you sure you want to skip information and skills steps? if you skip skills step, you cannot edit it.".localized, buttonText: "Yes".localized) { [unowned self] in
                
                self.fillLoginDetails(router: LoginEndpoint.checkUniqueUsername(userName: textFieldUserName.text?.trim()),isSkip: true)
                
            }
            
        case .failure(let str):
            
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
            
        }
  
    }
    
    @IBAction func didTapSuggestion(_ sender: UIButton) {
        
        suggestion = ""
        textFieldUserName.text = ^btnSuggestion.titleLabel?.text
        
    }
    
    @IBAction func didTapSelectGender(_ sender: UIButton) {
        
        btnMale.isSelected = btnMale == sender
        btnFemale.isSelected = btnFemale == sender
        
        gender = btnMale.isSelected ? "male" : "female"
    }
    
    @IBAction func btnDOB(_ sender: Any) {
        
        self.showDatePicker()
        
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
}

//MARK: - Actions

extension CreateLoginViewController{
    
    //MARK: - Login Button Action
    @IBAction func btnLogIn(_ sender: UIButton) {
        
        let value = Validate()
        
        switch value {
            
        case .success:

            self.fillLoginDetails(router: LoginEndpoint.checkUniqueUsername(userName: textFieldUserName.text?.trim()))
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
        
    }
    
    
    @IBAction func btnShowPassword(_ sender: UIButton) {
        
        if sender == btnShowReEnterShowPassowrd{
        btnShowReEnterShowPassowrd.isChecked ? (self.textFieldReenterPassword.isSecureTextEntry = true) : (self.textFieldReenterPassword.isSecureTextEntry = false)
        }else{
        
        btnshowPaswd.isChecked ? (self.textFieldPassword.isSecureTextEntry = true) : (self.textFieldPassword.isSecureTextEntry = false)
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
            
//            sender.setTitle("", for: .normal)
            self.imgViewCover.image = img
            
        }) {}
        
        //        chooseImage(picker: pickerCover) { (alertController) in
        //
        //        }
    }
    
    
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
            }
        }, loader: false)
    }
}

//MARK: - UItextField Delegate
extension CreateLoginViewController {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        
        
        if textField == textFieldUserName{
            
            //  lblUsernameTip.isHidden = true
            
        }
        
    }
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        print("String is ",string)
        guard let text = textField.text else { return true }
        
        if textField == textFieldFullName{
            
            count = 0
            timer.invalidate()
            timer = Timer.scheduledTimer(timeInterval: 0.1, target: self, selector: #selector(self.timerFunc), userInfo: nil, repeats: true)
            
            if let mText = textField.text,
                let textRange = Range(range, in: mText) {
                let updatedText = text.replacingCharacters(in: textRange,
                                                           with: string)
                
                
                let charset: Set<Character> = ["a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z","0","1","2","3","4","5","6","7","8","9","_"]
                
                /*
                 if !charset.isSuperset(of: updatedText){
                 
                 textFieldUserName.text = ""
                 
                 }else{
                 
                 textFieldUserName.text = updatedText.replacingOccurrences(of: " ", with: "")
                 
                 }
                 */
            }
        }
        
        if (textField == textFieldUserName) {
            //lblUsernameTip.isHidden = false
            let aSet = NSCharacterSet(charactersIn:"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_").inverted
            
            let compSepByCharInSet = string.components(separatedBy: aSet)
            
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if  string == numberFiltered {
                
                if text == "" && string == "0" {
                    return false
                }
                
            } else {
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "OnlyAlphabetsAndEnglishNumberAreAllowed".localized , type: .info)
                return false
            }
        }
        
        let newLength = text.count + string.count - range.length
        
        if(textField == textFieldPassword) {
            
            return newLength <= 15
            
        } else if (textField == textFieldUserName) {
            
            return newLength <= 25
            
        }else if (textField == textFieldFullName) {
            
            return newLength <= 25
            
        } else {
            
            return true
            
        }
        
    }
    
    @objc func textFieldDidChange(textField: UITextField){
//         timer.invalidate()
//         timer = Timer.scheduledTimer(timeInterval: 0.1, target: self, selector: #selector(self.timerFunc), userInfo: nil, repeats: true)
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
    
}


//Skip Login
extension CreateLoginViewController{
    
    func apiProfileSetUp() {
        
        var primaryPosition   : String? = "5a0f3b1df782c113ce0cd18d" // default for skip "Center attacking midfield"
        var secondaryPosition : String? = "5a0a84870830c554e2250332" // default for skip "Center Back"
        let country = Country.countryBy(countryCode: "SA")
        let defaultCountryId = "5a096264c1cdc21f628eee48" //Saudi arabia
        let defaultCityId = "5a09722ac1cdc21f628eee56" //Jeddah
        let nationalityName = country.name //Jeddah
        let nationalityCountryCode = country.countryCode //Jeddah
        let nationalityCode = country.phoneExtension.replacingOccurrences(of: "+", with: "") //Jeddah
        
        //           let country = personalProfileVc.nationality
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
            password: profile?.password, skip: true,whatsappAgreed: btnSwitchAgreeWhatsapp.isChecked)
        
        APIManager.shared.request(withImages: router, images: arrImages, imageNames: arrImageNames, videos: nil, videosName: nil, videoAssetName: "", videoExtentions: nil, audios: nil , audioNames : nil) { (response) in
            
            switch response {
                
            case .success(_):
                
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

extension CreateLoginViewController:PersonalProfileViewControllerDelegate{
    
    func personalProfileViewControllerSaveData(profile: Profile?) {
    
        self.profile = profile
        
    }
    
}
