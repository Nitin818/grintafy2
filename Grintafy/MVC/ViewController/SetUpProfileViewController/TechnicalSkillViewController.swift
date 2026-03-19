//
//  TechnicalSkillViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 13/07/17.
//  Copyright © 2017 Code-Brew Labs. All rights reserved.
//

import UIKit
//import RangeSeekSlider
import NotificationCenter
import EZSwiftExtensions
import FirebaseAnalytics

protocol TechnicalSkillViewControllerDelegate:AnyObject {
    func technicalSkillViewControllerSaveData(profile:Profile?)
}

class TechnicalSkillViewController: BaseViewController {
    
    @IBOutlet weak var lblRateSkillMessage: UILabel!
    @IBOutlet var sliderTechSkills: [RangeSeekSlider]!
    @IBOutlet weak var textFieldPrimary: ACFloatingTextfield!
    @IBOutlet weak var textFieldSecondary: ACFloatingTextfield!
    @IBOutlet weak var btnPrimaryPositionDropDown: UIButton!
    @IBOutlet weak var btnSecondaryPositionDropDown: UIButton!
    @IBOutlet var collectionStackViews: [UIStackView]? //Defence and goal keeping
    @IBOutlet weak var labelAverage: UILabel!
    
    //MARK: - Properties
    var arrPostion : PositionListingModal?
    var arrPostionListing = [LanguageHandlerString]()
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    
    var speed : Double = 3
    var shooting  : Double = 3
    var dribbling : Double = 3
    var passing   : Double = 3
    var stamina   : Double = 3
    var attitude  : Double = 3
    var defence  : Double = 3
    var goalKeeping  : Double = 3
    
    var selctedIndex : Int?
    var primaryPositionId   : String?
    var secondaryPositionId : String?
    var primaryPositionCode : String?
    var secondaryPositionCode: String?
    
    var arrPersonal  = [String : String]()
    var primaryPosition   : String?
    var secondaryPosition : String?
    var arrImages = [UIImage]()
    var arrImageNames = [String]()
    var point     : CGPoint?
    var delegate:TechnicalSkillViewControllerDelegate?
    var defaultPrimaryPosition   : String? = "5a0f3b1df782c113ce0cd18d" // default for skip "Center attacking midfield"
    var defaultSecondaryPosition : String? = "5a0a84870830c554e2250332" // default for skip "Center Back"
    
//    var isSkipParam:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        EventsManager.logEvent(withNameString: "TechnicalSkillsProfileScreenAppeared", infoDictionary: nil)
    }
   
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        let height = sliderTechSkills.first?.frame.size.height ?? 30
        sliderTechSkills.forEach { slider in
            
            let lblMin = slider.viewWithTag(68)
            let lblMax = slider.viewWithTag(69)
            
            lblMin?.frame = CGRect(x: 12, y: height - 20, width: 20, height: 20)
            lblMax?.frame = CGRect(x: slider.frame.size.width - (L102Language.isRTL ? 30 : 20), y: height - 20, width: 20, height: 20)
        }
    }
    
    func setupUI() {
        
        lblRateSkillMessage.textAlignment = L102Language.isRTL ? .right : .left
        
        sliderTechSkills.forEach { slider in
            
            if (slider.handleImage != nil){
                
                if (^slider.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    slider.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
            
            slider.delegate = self
            slider.maxLabelFont = UIFont(name: AppFontName.bold.get(), size: 18.0)!
            slider.enableStep = true
            slider.labelPadding = 4.0
            
            let lblMin = UILabel(x: 12, y: slider.frame.size.height - 20, w: 20, h: 20)
            lblMin.text = "0"
            lblMin.tag = 68
            lblMin.textColor = .white
            lblMin.font = UIFont(name: AppFontName.normal.get(), size: 12.0)
            lblMin.alpha = 0.40
            slider.addSubview(lblMin)
            
            let lblMax = UILabel(x: slider.frame.size.width - (L102Language.isRTL ? 30 : 20), y: slider.frame.size.height - 20, w: 20, h: 20)
            lblMax.text = "100"
            lblMax.tag = 69
            lblMax.textColor = .white
            lblMax.font = UIFont(name: AppFontName.normal.get(), size: 12.0)
            lblMax.alpha = 0.40
            slider.addSubview(lblMax)
            
            if L102Language.isRTL {
                slider.transform = CGAffineTransform(scaleX: -1, y: 1)
                lblMax.transform = CGAffineTransform(scaleX: -1, y: 1)
                slider.changeMaxLabelRotation()
            }
        }
        _ = collectionStackViews?.map({ $0.isHidden = true})
        
        //Language Check
        self.changeButtonImageAlignment(btns: [btnPrimaryPositionDropDown ,
                                               btnSecondaryPositionDropDown])
        self.textFieldPrimary.textAlignment   = L102Language.isRTL ? .right : .left
        self.textFieldSecondary.textAlignment = L102Language.isRTL ? .right : .left
        
        apiPositionListing()
        
        autoFillData()
    }
    
    func autoFillData(){
        
        if (self.profile?.primaryPositionTextFieldText == nil){
            return
        }
        
        
        self.textFieldPrimary.text = ^self.profile?.primaryPositionTextFieldText
        self.selctedIndex = 0
        self.setPlayerPositionId(Id: ^self.profile?.primaryPositionId, positionCode: ^self.profile?.primaryPositionCode)
        
        
        
        self.textFieldSecondary.text = ^self.profile?.secondaryPositionTextFieldText
        self.selctedIndex = 1
        self.setPlayerPositionId(Id: ^self.profile?.secondaryPositionId, positionCode: ^self.profile?.secondayPositionCode)
        
        
        
        //these values will always not nil because they set automatic when user land on this screen
        
        self.speed = ^self.profile?.speed
        self.shooting = ^self.profile?.shooting
        self.dribbling = ^self.profile?.dribbling
        self.passing = ^self.profile?.passing
        self.stamina = ^self.profile?.stamina
        self.attitude = ^self.profile?.attitude
        
        if (self.profile?.defence != nil){
            
           // self.defence = ^self.profile?.defence
        }
        if (self.profile?.goalKeeping != nil){
            
          //  self.goalKeeping = ^self.profile?.goalKeeping
        }
        
        sliderTechSkills.first(where: {$0.tag == 0})?.selectedMaxValue = self.speed * 20
        sliderTechSkills.first(where: {$0.tag == 1})?.selectedMaxValue = self.shooting * 20
        sliderTechSkills.first(where: {$0.tag == 2})?.selectedMaxValue = self.dribbling * 20
        sliderTechSkills.first(where: {$0.tag == 3})?.selectedMaxValue = self.passing * 20
        sliderTechSkills.first(where: {$0.tag == 4})?.selectedMaxValue = self.stamina * 20
        sliderTechSkills.first(where: {$0.tag == 5})?.selectedMaxValue = self.attitude * 20
        
        if (self.profile?.defence != nil){
            sliderTechSkills.first(where: {$0.tag == 6})?.selectedMaxValue = self.defence * 20
        }else{
            sliderTechSkills.first(where: {$0.tag == 6})?.selectedMaxValue = 60
        }
        if (self.profile?.goalKeeping != nil){
            sliderTechSkills.first(where: {$0.tag == 7})?.selectedMaxValue = self.goalKeeping * 20
        }else{
            sliderTechSkills.first(where: {$0.tag == 7})?.selectedMaxValue = 60
        }
        
        var total = 0
        for slider in sliderTechSkills{
            total += Int(Double(slider.selectedMaxValue))
        }
        var count = 0
        for stack in collectionStackViews ?? []{
            if stack.isHidden
            {
                count += 1
            }
        }
        labelAverage?.text = "\("position.yourOverAllRating".localized): \(Int(total - (60 * count))/(sliderTechSkills.count - count))"

    }
    
    func getData() {
        
//        guard let dobVal = dob , let desVal =  desc else {return}
        
        // arrPersonal[Keys.fullName.rawValue] = nameVal
//        arrPersonal[Keys.countryId.rawValue] = country
//        arrPersonal[Keys.stateId.rawValue] = state
//        arrPersonal[Keys.city.rawValue] = city
//        arrPersonal[Keys.dob.rawValue] = dobVal
//        arrPersonal[Keys.description.rawValue] = desVal
//        arrPersonal[Keys.referralCode.rawValue] = ^referralCode
//        arrPersonal[Keys.nationalityName.rawValue] = nationalityName
//        arrPersonal[Keys.nationalityCountryCode.rawValue] = nationalityCountryCode
//        arrPersonal[Keys.nationalityCode.rawValue] = nationalityCode
        
        
        //        arrPersonal.append(nameVal)
        //        arrPersonal.append(counVal)
        //        arrPersonal.append(stateVal)
        //        arrPersonal.append(cityVal)
        //        arrPersonal.append(dobVal)
        //        arrPersonal.append(desVal)
        
        if let image = profile?.profileImage {
            arrImages.append(image)
            arrImageNames.append("profilePic")
        }
        
        if let coverImage = profile?.coverImage {
            
            arrImages.append(coverImage)
            arrImageNames.append("coverPic")
        }
    }
    
    //MARK: - Api's Profile SetUp
    func apiProfileSetUp() {
        //           let country = personalProfileVc.nationality
        let router = LoginEndpoint.profilesetUp(
            dob:  profile?.dateOfBirth,
            city: profile?.city,
            state:  profile?.state,
            nationality: profile?.country,
            speed:  String(self.speed),
            shooting:  String(self.shooting),
            dribbling:  String(self.dribbling),
            passing:  String(self.passing),
            stamina:  String(self.stamina),
            attitude:  String(self.attitude),
            primary:  self.primaryPosition,
            secondary:  self.secondaryPosition,
            lat: Locations.lat.getLoc(),
            lng: Locations.longitutde.getLoc(),
            deviceType:HelperNames.deviceType.get(),
            deviceToken: HelperNames.deviceToken.get(),
            defense: ^self.collectionStackViews?[0].isHidden ? nil : String(self.defence),
            goalKeeping: ^self.collectionStackViews?[1].isHidden ? nil : String(self.goalKeeping),
            referralCode: profile?.referralCode,
            nationalityName: profile?.nationalityName,
            nationalityCode: profile?.nationalityCode,
            nationalityCountryCode: profile?.nationalityCountryCode,
            gender:profile?.gender,
            fullName: profile?.fullName,
            userName: profile?.userName,
            password: profile?.password, skip: false, whatsappAgreed: nil)
        
        APIManager.shared.request(withImages: router, images: arrImages, imageNames: arrImageNames, videos: nil, videosName: nil, videoAssetName: "", videoExtentions: nil, audios: nil , audioNames : nil) { (response) in
            
            switch response {
            
            case .success(_):
                let paramForGoogleAnalytic: [String: Any] = ["userName":^self.profile?.userName]
                Analytics.logEvent("registration_complete", parameters: paramForGoogleAnalytic)
//                EventsManager.logEvent(withNameString: "ProfileSetupDone", infoDictionary: nil)
                EventsManager.logEvent(withNameString: "ProfileSetupDone", infoDictionary: nil)
                UserDefaults.standard.set(true, forKey: "newUser")
                UserDefaults.standard.set(false, forKey: "firsttimeEntering")
                
                self.changeWindowRootViewController()
                self.initializeChatListners()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }
        
    }
    
    func setPlayerPositionId (Id : String , positionCode : String? ) {
        guard let index = self.selctedIndex else { return }
        switch index {
        case 0:
            primaryPositionId = Id
            primaryPositionCode = positionCode
        case 1:
            secondaryPositionId = Id
            secondaryPositionCode = positionCode
            
        default:  break
        }
        
        self.collectionStackViews?[0].isHidden = !(primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        self.collectionStackViews?[1].isHidden = !(primaryPositionCode == "GK" || secondaryPositionCode == "GK")
    }
    
    
    // MARK: - Api's Positioning Listing
    func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arr = responses.data else {return}
                
                self?.arrPostionListing = arr
                
                if let count =  self?.arrPostionListing.count  {
                    
                    if count > 2 {
                        
                        if (self?.profile?.primaryPositionCode == nil){ //if not from autofill
                            self?.textFieldPrimary.text   = L102Language.isRTL ?  self?.arrPostionListing[0].ar : self?.arrPostionListing[0].en
                            self?.selctedIndex = 0
                            self?.setPlayerPositionId(Id: ^self?.arrPostionListing[0]._id, positionCode: ^self?.arrPostionListing[0].codeEn)
                        }
                        
                        if (self?.profile?.secondayPositionCode == nil){ //if not from autofill
                            
                            self?.textFieldSecondary.text = L102Language.isRTL ?  self?.arrPostionListing[1].ar : self?.arrPostionListing[1].en
                            self?.selctedIndex = 1
                            self?.setPlayerPositionId(Id: ^self?.arrPostionListing[1]._id, positionCode: ^self?.arrPostionListing[1].codeEn)
                        }
                        
//                        if (self?.profile?.defence == nil){ //if not from autofill
//                            self?.collectionStackViews?[0].isHidden = true
//                        }
//                        if (self?.profile?.goalKeeping == nil){ //if not from autofill
//                            self?.collectionStackViews?[1].isHidden = true
//                        }
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        self.setPlayerPositionId(Id: ^array[0]._id, positionCode: ^array[0].codeEn)
        self.pickerView.selectRow(0, inComponent: 0, animated: false)
        
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            guard let item = item as? LanguageHandlerString else {return}
            textField?.text = L102Language.isRTL ? item.ar : item.en
            self?.setPlayerPositionId(Id: ^item._id, positionCode: ^item.codeEn)
        })
    }
    
    override func btnBack(_ sender: UIButton) {
        
        self.profile?.secondaryPositionTextFieldText = self.textFieldSecondary.text
        self.profile?.primaryPositionTextFieldText = self.textFieldPrimary.text
        self.profile?.primaryPositionId = self.primaryPositionId
        self.profile?.secondaryPositionId = self.secondaryPositionId
        self.profile?.primaryPositionCode = self.primaryPositionCode
        self.profile?.secondayPositionCode = self.secondaryPositionCode
        
        self.profile?.speed = self.speed
        self.profile?.shooting = self.shooting
        self.profile?.dribbling = self.dribbling
        self.profile?.passing = self.passing
        self.profile?.stamina = self.stamina
        self.profile?.attitude = self.attitude
        self.profile?.defence =  ^self.collectionStackViews?[0].isHidden ? nil : self.defence
        self.profile?.goalKeeping = ^self.collectionStackViews?[1].isHidden ? nil : self.goalKeeping
        
        
        delegate?.technicalSkillViewControllerSaveData(profile: self.profile)
        
        super.btnBack(sender)
        
    }
    
    @IBAction func actionNext(_ sender: Any) {
        
        
        switch Validate(primary: ^self.textFieldPrimary.text, secondary: ^self.textFieldSecondary.text) {
        
        case .success:
            
            self.getData()
            
            self.primaryPosition   = ^self.primaryPositionId
            self.secondaryPosition = ^self.secondaryPositionId
            self.apiProfileSetUp()
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
        
        
    }
    
    func Validate(primary: String , secondary: String) -> Valid {
        
        let value : Valid = Validation.sharedInstance.validate(skills : primary , secondary : secondary)
        return value
    }
    
    @IBAction func btnPostionListing(_ sender: UIButton) {
        
        if self.arrPostionListing.count == 0{
            return
        }
        
        let selectedPrimary = textFieldPrimary.text
        let selectedSecondary = textFieldSecondary.text
        var positionArray = self.arrPostionListing
        
        
        selctedIndex = sender.tag
        switch (selctedIndex)  {
        case 0? :
            if L102Language.isRTL{
                
                let secondaryArray = positionArray.filter({$0.ar == selectedSecondary})
                if secondaryArray.count > 0{
                    let secondaryObject = secondaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: secondaryObject!)
                    positionArray.remove(at: index)
                }
                
            }else{
                let secondaryArray = positionArray.filter({$0.en == selectedSecondary})
                if secondaryArray.count > 0{
                    let secondaryObject = secondaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: secondaryObject!)
                    positionArray.remove(at: index)
                }
            }
            self.configurePickerViews(array : positionArray , textField : textFieldPrimary)
        case 1?  :
            
            if L102Language.isRTL{
                let primaryArray = positionArray.filter({$0.ar == selectedPrimary})
                if primaryArray.count > 0{
                    let primaryObject = primaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: primaryObject!)
                    positionArray.remove(at: index)
                }
                
            }else{
                let primaryArray = positionArray.filter({$0.en == selectedPrimary})
                if primaryArray.count > 0{
                    let primaryObject = primaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: primaryObject!)
                    positionArray.remove(at: index)
                }
            }
            self.configurePickerViews(array : positionArray , textField : textFieldSecondary)
        default :break
        }
    }
}

// MARK: - RangeSeekSliderDelegate

extension TechnicalSkillViewController: RangeSeekSliderDelegate {
    
   @objc func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        let value = slider.tag
        
        switch value {
        case 0 : self.speed    =  Double(maxValue)/20
        case 1 :self.shooting  =  Double(maxValue)/20
        case 2 :self.dribbling =  Double(maxValue)/20
        case 3 :self.passing   =  Double(maxValue)/20
        case 4 :self.stamina   =  Double(maxValue)/20
        case 5 :self.attitude  =  Double(maxValue)/20
        case 6 :self.defence   =  Double(maxValue)/20
        case 7 :self.goalKeeping  = Double(maxValue)/20
            
        default :break
        }
        var total = 0
        for slider in sliderTechSkills{
            total += Int(Double(slider.selectedMaxValue)) 
        }
        var count = 0
        for stack in collectionStackViews ?? []{
            if stack.isHidden{
                count += 1
            }
        }
        labelAverage?.text = "\("position.yourOverAllRating".localized): \(Int(total - (60 * count))/(sliderTechSkills.count - count))"
    }
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, stringForMaxValue maxValue: CGFloat) -> String? {
        return "\(Int(Double(maxValue).cleanValue) ?? 0)"
    }
    
    func didStartTouches(in slider: RangeSeekSlider) {
        slider.colorBetweenHandles = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    }
    
    func didEndTouches(in slider: RangeSeekSlider){
        updateSliders()
    }
    
    func updateSliders(){
        for slider in sliderTechSkills{
            slider.colorBetweenHandles = .green
            slider.refresh()
        }
        
    }
}



