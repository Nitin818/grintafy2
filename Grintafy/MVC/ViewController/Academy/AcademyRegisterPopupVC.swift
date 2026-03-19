//
//  AcademyRegisterPopupVC.swift
//  Grintafy
//
//  Created by Interns on 12/11/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import EZSwiftExtensions
import UIKit
import IBAnimatable
import AAPickerView
import ObjectMapper
import NotificationCenter
import FirebaseAnalytics

class AcademyRegisterPopupVC: CustomPopUpViewController {
  
    //Profile Registration outletes
    @IBOutlet weak var lblTitleSubscription: LabelRadioTitle!
    @IBOutlet weak var textFieldSubscriptionPeriodRenewOrExtend: TextFieldDropDown!
    @IBOutlet weak var textFieldPrimary: ACFloatingTextfield!
    @IBOutlet weak var textFieldSecondary: ACFloatingTextfield!
    @IBOutlet weak var btnPrimaryPositionDropDown: UIButton!
    @IBOutlet weak var btnSecondaryPositionDropDown: UIButton!
    @IBOutlet weak var viewRegistrationConfirmDetails: ViewMainBackground!
    @IBOutlet weak var tfCountry: ACFloatingTextfield!
    @IBOutlet weak var btnCityDropDown: UIButton!
    @IBOutlet weak var btnCountryDropDown: UIButton!
    @IBOutlet weak var btnNationalityDropDown: UIButton!
    @IBOutlet weak var textFieldNationality: ACFloatingTextfield!
    @IBOutlet weak var textFieldCity: ACFloatingTextfield!
    var pickerViewDataSource: PickerViewCustomDataSource?
    
    
    @IBOutlet weak var lblSubscriptionAcademyText: UILabel!
    @IBOutlet weak var viewSubscription: UIView!
    @IBOutlet weak var viewDate: UIView!
    @IBOutlet weak var btnSubscription: UIButton!
    @IBOutlet weak var btnJoiningDate: UIButton!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var textFieldSubscription: UITextField!
    @IBOutlet weak var btnClose: UIButton!
    @IBOutlet var lblTitles: [UILabel]!
    @IBOutlet weak var textFieldDate: UITextField!
    @IBOutlet weak var viewAcademy: AnimatableView!
    
    var subcriptionPickerView = UIPickerView()
    var academy:Academy?
    var selectedSubscription:String = "monthly"
    var blockDataUpdate:((Any?)->())?
    
    //Profile Registration Properties
    var pickerViewDataSource2:PickerViewCustomDataSource?
    var pickerView = UIPickerView()
    
    var countryId : String?
    var stateId : String?
    var cityId : String?
    var nationality: Country?
    var allCountryList : [LanguageHandlerString]?
    var arrLocationData : [Any]?
    var arrLocation = [String]()
    
    var arrPostion : PositionListingModal?
    var arrPostionListing = [LanguageHandlerString]()
    var pickerViewDataSource3: PickerViewCustomDataSource?
    var selctedIndex : Int?
    var primaryPositionId   : String?
    var secondaryPositionId : String?

    
    var arraySubscription:[LanguageHandlerString] = []
    var subscriptionPeriodPickerViewDataSource: PickerViewCustomDataSource?
    var subscriptionPickerView = UIPickerView()
    var selectedSubscriptionOnline:SubscriptionPricing?

    var countryPicker: CountryPicker {
        let picker = CountryPicker()
        picker.countryDelegate = self
        return picker
    }
    var index: Int?

    private var datePicker: UIDatePicker {
        let datePicker = UIDatePicker()
        let maxDate = Date()
        datePicker.date = ^maxDate
        datePicker.minimumDate = maxDate
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        } else {
            // Fallback on earlier versions
        }
        datePicker.datePickerMode = .date
        datePicker.locale = Locale(identifier: "en_US")
        datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
        return datePicker
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpTheme()
   
    }
    
    override func dismissVc(tapGestureRecognizer: UITapGestureRecognizer) {
        
        switch popUpType {
        
        case .registrationConfirmDetails:
                        
            break
            
        default:
            
            self.dismissPopUp(view: self.popUpTypeView(type: popUpType))

        }
        
    }
    
    override func setUpTheme() {
        
        themeService.rx
            .bind({ $0.popUpBackgroundColor }, to: (viewAcademy.rx.backgroundColor))
            .bind({ $0.popUpBackgroundColor }, to: (viewSubscription.rx.backgroundColor))
            .bind({ $0.popUpBackgroundColor }, to: (viewRegistrationConfirmDetails.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (textFieldSubscription.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (textFieldDate.rx.textColor))
            .disposed(by: self.disposeBag)
        
        lblTitles.forEach { (labelTitle) in
            
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (labelTitle.rx.textColor))
                .disposed(by: self.disposeBag)
            
        }
        
       
        
    }
    
    override func selectPopType(type: PopType) {
        
        viewAcademy.isHidden = true
        viewSubscription.isHidden = true
        viewRegistrationConfirmDetails.isHidden = true
        
        switch type {
        
        case .academyRegistration:
            
            lblTitles.forEach { (lbl) in
                lbl.textAlignment = L102Language.isRTL ? .right : .left
            }
            
            // Do any additional setup after loading the view.
            let dateString = Date().dateToString(format: "dd MMMM, yyyy")
            self.textFieldDate.text = dateString
            textFieldSubscription.text = "Monthly".localized
            textFieldDate.inputView = datePicker
            if L102Language.isRTL{
                
                textFieldSubscription.textAlignment = .left
                textFieldDate.textAlignment = .left
                textFieldSubscription.contentMode = .left
                textFieldDate.contentMode = .left
                btnJoiningDate.contentMode = .left
                btnSubscription.contentMode = .left
                btnJoiningDate.semanticContentAttribute = .forceLeftToRight
                btnSubscription.semanticContentAttribute = .forceLeftToRight
           
            }else{
                
                textFieldSubscription.textAlignment = .right
                textFieldDate.textAlignment = .right
                textFieldSubscription.contentMode = .right
                textFieldDate.contentMode = .right
                btnJoiningDate.contentMode = .right
                btnSubscription.contentMode = .right
            }
            
            viewAcademy.isHidden = false
            btnSubmit.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnSubmit.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white , for: .normal)
            
            btnClose.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black

        case .academySubscription:
            
            lblTitles.forEach { (lbl) in
                lbl.textAlignment = L102Language.isRTL ? .right : .left
            }
            
            // Do any additional setup after loading the view.
            let dateString = Date().dateToString(format: "dd MMMM, yyyy")
            self.textFieldDate.text = dateString
            textFieldSubscription.text = "Monthly".localized
            textFieldDate.inputView = datePicker
            if L102Language.isRTL{
                
                textFieldSubscription.textAlignment = .left
                textFieldDate.textAlignment = .left
                textFieldSubscription.contentMode = .left
                textFieldDate.contentMode = .left
                btnJoiningDate.contentMode = .left
                btnSubscription.contentMode = .left
                btnJoiningDate.semanticContentAttribute = .forceLeftToRight
                btnSubscription.semanticContentAttribute = .forceLeftToRight
           
            }else{
                
                textFieldSubscription.textAlignment = .right
                textFieldDate.textAlignment = .right
                textFieldSubscription.contentMode = .right
                textFieldDate.contentMode = .right
                btnJoiningDate.contentMode = .right
                btnSubscription.contentMode = .right
            }
            
            viewSubscription.isHidden = false
            
            self.academy?.pricing?.forEach({ (pricing) in
                
                self.arraySubscription.append(LanguageHandlerString.init(ar:^pricing.days?.toString() + " " + "days".localized, en: ^pricing.days?.toString() + " " + "days".localized))
                
            })
            
            self.configurePickerViews(array: arraySubscription, textField: textFieldSubscriptionPeriodRenewOrExtend, pickerView: subscriptionPickerView, dataSource: &(subscriptionPeriodPickerViewDataSource)) { [weak self] (index, item) in
                
                self?.textFieldSubscriptionPeriodRenewOrExtend.text = ^self?.arraySubscription[index].en?.localized
                self?.selectedSubscriptionOnline = self?.academy?.pricing?[index]
                
            }
            
            textFieldSubscriptionPeriodRenewOrExtend.textAlignment = L102Language.isRTL ? .left : .right

            
            textFieldSubscriptionPeriodRenewOrExtend.text = arraySubscription[0].en
            selectedSubscriptionOnline = academy?.pricing?.first
            
            let tillDate = ^academy?.registration?.first?.expiryDate?.stringToFullDateFormat().toString(format: "dd, MMM, yyyy");
            let isExpired = ^academy?.registration?.first?.expired
            let isRenew = ^academy?.registration?.first?.renew
            
            let days = (^academy?.registration?.first?.timeLeft / (60*60*24*1000)).toInt.toString
            
            let renewMessage = "Your current subscription period will expire  in %@ days, it is valid till %@".localizeWithFormat(arguments: days,tillDate)
            let expiredMessage = "Your subscription is expired".localized;
            let extendMessage = "Your current subscription period is valid until %@".localizeWithFormat(arguments: (^tillDate))
            
            let msgRenew = isRenew ? renewMessage : isExpired ? expiredMessage : extendMessage
            
            lblSubscriptionAcademyText.text = msgRenew
            
        case .registrationConfirmDetails:
            
            lblTitles.forEach { (lbl) in
                lbl.textAlignment = L102Language.isRTL ? .right : .left
            }
            
            // Do any additional setup after loading the view.
            let dateString = Date().dateToString(format: "dd MMMM, yyyy")
            self.textFieldDate.text = dateString
            textFieldSubscription.text = "Monthly".localized
            textFieldDate.inputView = datePicker
            if L102Language.isRTL{
                
                textFieldSubscription.textAlignment = .left
                textFieldDate.textAlignment = .left
                textFieldSubscription.contentMode = .left
                textFieldDate.contentMode = .left
                btnJoiningDate.contentMode = .left
                btnSubscription.contentMode = .left
                btnJoiningDate.semanticContentAttribute = .forceLeftToRight
                btnSubscription.semanticContentAttribute = .forceLeftToRight
           
            }else{
                
                textFieldSubscription.textAlignment = .right
                textFieldDate.textAlignment = .right
                textFieldSubscription.contentMode = .right
                textFieldDate.contentMode = .right
                btnJoiningDate.contentMode = .right
                btnSubscription.contentMode = .right
            }
            
            viewRegistrationConfirmDetails.isHidden = false
            
            textFieldNationality?.inputView = countryPicker
            textFieldNationality.delegate = self
            
            self.changeButtonImageAlignment(btns: [btnPrimaryPositionDropDown ,
                                                   btnSecondaryPositionDropDown])
            
            self.changeTextFieldAlignment(textFields: [textFieldCity, textFieldNationality, tfCountry,textFieldPrimary,textFieldSecondary])
            self.changeButtonImageAlignment(btns: [btnCityDropDown, btnNationalityDropDown , btnCountryDropDown])
       
            textFieldCity.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            tfCountry.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            textFieldNationality.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            textFieldSecondary.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            textFieldPrimary.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
            
            let userData = UserSingleton.shared.loggedInUser?.data
            
            self.textFieldCity.text  = L102Language.isRTL ? userData?.city?.ar : userData?.city?.en
            self.tfCountry.text = L102Language.isRTL ? userData?.nationality?.ar : userData?.nationality?.en
            
        
            self.textFieldNationality.text = ^userData?.nationalityNameCustom
            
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
        
        case .academyRegistration:
            return viewAcademy

        case .academySubscription:
            
            return viewSubscription
            
        case .registrationConfirmDetails:
            
            return viewRegistrationConfirmDetails
            
        default:
            break
        }
        
        return viewAcademy
    }
    
    //MARK:- ACademy Subcription
    
    //MARK:- Common functions
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?,pickerView:UIPickerView?, dataSource:inout PickerViewCustomDataSource?,selctorBlock:@escaping SelectedRowBlock){
        
        textField?.inputView = pickerView
        
        dataSource = PickerViewCustomDataSource(textField:textField,picker: pickerView, items: array , columns: 1, aSelectedStringBlock:selctorBlock)
        
        dataSource?.isEnableDoneSelection = true
        
    }
    
    //Renew or Extend
    @IBAction func didTapOkSubscription(_ sender: Any) {
        
        let vc = StoryboardScene.BookAField.academyPaymentViewController.instantiate()
        vc.academy = self.academy
        vc.selectedSubscriptionOnline = self.selectedSubscriptionOnline
        vc.isFromRenewOrExtend = true
        
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType),completion:{ () in
            
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)
            
        })
    }
    
    @IBAction func didTapSelectDate(_ sender: UIButton) {
        
        textFieldDate.becomeFirstResponder()
        
    }
    
    @IBAction func didTapSelectSubscription(_ sender: UIButton) {
        
        configurePickerViews(array: ["Monthly".localized,"Yearly".localized], textField: textFieldSubscription)
    }
    
    @IBAction func didTapSubmit(_ sender: UIButton) {
        
        self.apiRegister()
        
    }
    
    
    //MARK:- Registration missing details
    @IBAction func btnGetLocation(_ sender: UIButton) {
        self.handleButtonAction(tag: sender.tag)
    }
    
    @IBAction func actionGetCountry(_ sender: UIButton) {
        self.handleButtonAction(tag: sender.tag)
        
    }
    
    @IBAction func didTapSubmitConfirmDetails(_ sender: Any) {
        
        saveDataApi()
        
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
    
    func handleButtonAction( tag : Int) {
        
        self.index = tag
        
        switch (tag)  {
        
        case 1 :
            
            let countries =  GetLocation.Country.get() as! Router
            self.setupAPILocation(ApiRouter: countries, array: self.arrLocationData as Any, textField: self.tfCountry)
            
        case 2 :
            break
            
        case 3 : break
            
        case 4 :
            
            if !(^tfCountry.text).isEmpty {
                guard let cities =  GetLocation.City("\(^countryId)").get() as? Router else {return}
                self.setupAPILocation(ApiRouter: cities, array: self.arrLocationData as Any, textField: self.textFieldCity)
                
            }
            else{
                Alerts.shared.show(alert: "Alert", message: "Please Choose Country First", type: .info)
            }
            
        default :
            print("")
            
        }
    }
    
    //MARK:- Configure Picker View - For Match Type, Field Type , No Of Players Needed
    func configurePickerViews(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.subcriptionPickerView
        textField?.becomeFirstResponder()
        
        textField?.text = array[0]
        
        self.subcriptionPickerView.selectRow(0, inComponent: 0, animated: true)
        subcriptionPickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: subcriptionPickerView, items: array , columns: 1, aSelectedStringBlock: {[weak self] (index , item) in
            
            guard let item = item as? String else {return}
            textField?.text = item
            self?.selectedSubscription = index == 0 ? "monthly" : "yearly"
        })
    }
    
    @objc func dateChanged(_ datePicker: UIDatePicker) {
        
        let dateString = datePicker.date.dateToString(format: "dd MMMM, yyyy")
        self.textFieldDate.text = dateString
    }
    
    
    func apiRegister() {
        
        let router = BookAFieldEndPoint.academyRegister(academyId: academy?._id, joinDate: self.textFieldDate.text, subscriptionPeriod: self.selectedSubscription, name: nil, dob: nil, yob: nil, nationalNo: nil, address: nil, schoolName: nil, educationLevel: nil, countryCode: nil, mobileNo: nil, parentCountryCode: nil, parentMobileNo: nil, relativeRelation: nil, chronicDisease:nil, chronicDiseaseDesc: nil, transactionId: nil, price: nil, duration: nil, paymentType: nil, paymentMethod: nil)
        
        
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
               
                self?.dismissPopUp(view:(self?.viewAcademy)!)
                self?.blockDataUpdate?(nil)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    //MARK:- Registration Missing details
    func emptyTextField() {
        
        //self.textFieldState.text = ""
        self.textFieldCity.text = ""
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
//            districtId = Id
            self.textFieldCity.text = nil
            
        case 4:
            cityId = Id
            
        default:
            break
        }
    }
    
    func setPlayerPositionId (Id : String , positionCode : String? ) {
        guard let index = self.selctedIndex else { return }
        
        switch index {
        
        case 0:
            primaryPositionId = Id
            
        case 1:
            secondaryPositionId = Id
            
        default:  break
            
        }
     
    }
    
    // MARK: - Api's Positioning Listing
    func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arr = responses.data else {return}
                
                self?.arrPostionListing = arr

                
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
        
        pickerViewDataSource3 = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            guard let item = item as? LanguageHandlerString else {return}
            textField?.text = L102Language.isRTL ? item.ar : item.en
            self?.setPlayerPositionId(Id: ^item._id, positionCode: ^item.codeEn)
        })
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
                
                
                
                self.pickerViewDataSource2 = PickerViewCustomDataSource(picker: self.pickerView, items: self.arrLocationData, columns: 1, aSelectedStringBlock: { (index, value) in
                    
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
    
    func saveDataApi(){
        
   
        let value = Validation.sharedInstance.validate(confirmDetails: tfCountry.text, city: textFieldCity.text, nationality: textFieldNationality.text, primary: textFieldPrimary.text, secondary: textFieldSecondary.text)
        switch value {
        
        case .success:
            

            let router = LoginEndpoint.updateProfile(email: nil,
                                                     fullname: nil,
                                                     city: cityId == nil ? "" : cityId,
                                                     state: nil,
                                                     nationality: countryId,
                                                     profilePicURL: nil ,
                                                     coverPic: nil,
                                                     description: nil,
                                                     language: nil,
                                                     primary:  primaryPositionId , secondary: secondaryPositionId,
                                                     dob: nil,
                                                     nationalityName: nationality?.name,
                                                     nationalityCode: nationality?.phoneExtension.replacingOccurrences(of: "+", with: ""),
                                                     nationalityCountryCode: nationality?.countryCode,
                                                     foot: nil, height: nil, weight: nil, jersey: nil, favClub: nil, favBrand:nil, userName:nil, tryOut: nil, clubChampions: nil, clubEstablishYear: nil, stcPayNo: nil, gender: nil,skip: false, verifyProfilePopup: nil)
            self.apiConfirmDetails(router: router)
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
    }
    
    func apiConfirmDetails(router : Router) {
        
        APIManager.shared.request(with: router, completion: { (response) in
            switch response {
            
            case .success(let responseValue):
                
                EventsManager.logEvent(withNameString: "Update confirm details", infoDictionary: nil)
                
                guard let response = responseValue  as? PlayerLoginModal else {return}
                let model = response.data
                
                UserSingleton.shared.loggedInUser?.data = model
                
                self.dismissPopUp(view: self.viewRegistrationConfirmDetails) { [weak self] in
                    
                    self?.delegate?.didConfirmedDetails()
                    
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
}

//MARK: - Country Picker Delegates
extension AcademyRegisterPopupVC: CountryPickerDelegate {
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
