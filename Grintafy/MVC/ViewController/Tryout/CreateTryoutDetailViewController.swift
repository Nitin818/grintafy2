//
//  CreateTryoutDetailViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 17/03/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

enum ENUM_TARGET_AUDIENCE:Int{
    case age = 0
    case year
    case dob
    
    var type:String{
        switch self {
        case .age:
            return "range"
        case .dob:
            return "dob"
        case .year:
            return "yob"
        }
    }
   
}
enum ENUM_PAYMENT_METHOD:Int{
    case cash = 0
    case online = 1
    case free = 2
}

class CreateTryoutDetailViewController: CreatePickupGameViewController {
    
    func getPaymentType(type:String)-> ENUM_PAYMENT_METHOD{
        
        if (type == "cash"){
            return .cash
        }
        if (type == "free"){
            return .free
        }
        if (type == "stcPay"){
            return .online
        }
        return .cash
    }
    
    func getAudienceType(type:String)-> ENUM_TARGET_AUDIENCE{
        
        if (type == "range"){
            return .age
        }
        if (type == "dob"){
            return .dob
        }
        if (type == "yob"){
            return .year
        }
        return .age
    }
    
   
    

    // MARK: - Outlets
    @IBOutlet weak var viewSelectDOB: UIView!
    @IBOutlet weak var viewAgeRange: UIStackView!
    @IBOutlet weak var btnRadioDOB: UIButton!
    @IBOutlet weak var btnRadioYear: UIButton!
    @IBOutlet weak var btnRadioAge: UIButton!
    @IBOutlet weak var btnSelectDateOfBirth: UIButton!
    
    @IBOutlet var buttonGenderCollection: [UIButton]!
    
    @IBOutlet weak var lblTargetAudience: UILabel!
    @IBOutlet weak var lblGenderTxt: UILabel!
    @IBOutlet weak var labelStepTryoutTitle: UILabel!
    @IBOutlet var btnCollectionTargetAudience: [UIButton]!
    @IBOutlet weak var textFieldGender: TextFieldDropDown!
    @IBOutlet weak var textFieldNationality: TextFieldDropDown!
    @IBOutlet weak var lblGenderError: UILabel!
    
    // MARK: - Properties
    var genderPickerViewDataSource: PickerViewCustomDataSource?
    var genderPickerView = UIPickerView()
    var arrayGender = [LanguageHandlerString(ar: "Both".localized, en: "Both".localized),LanguageHandlerString(ar: "Male".localized, en: "Male".localized),LanguageHandlerString(ar: "Female".localized, en: "Female".localized)]
    
    var pickedNationality: Country?
    
    lazy var countryPicker: CountryPicker = {
        let picker = CountryPicker()
        
        picker.isAllowAll = true
        picker.countryDelegate = self
        return picker
    }()
    
    
    var selectedDOB:Date?{
        didSet{
            self.btnSelectDateOfBirth.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new, for: .normal)
            
            if selectedDOB == nil {
                
                self.btnSelectDateOfBirth.setTitle(self.btnSelectDateOfBirth.currentTitle, for: .normal)
                                
            } else{
                let dateString = selectedDOB?.dateToString(format: "dd MMMM, yyyy")
                self.btnSelectDateOfBirth.setTitle(dateString, for: .normal)
                
            }
        }
    }
    
    private var selectedAudienceType:ENUM_TARGET_AUDIENCE = ENUM_TARGET_AUDIENCE.age{
        didSet{
            
            switch selectedAudienceType {
            
            case .age:
                
                viewAgeRange.isHidden = false
                viewSelectYear.isHidden = true
                viewSelectDOB.isHidden = true
                
                break
            case .year:
                
                viewAgeRange.isHidden = true
                viewSelectYear.isHidden = false
                viewSelectDOB.isHidden = true
                
                break
            case .dob:
                
                viewAgeRange.isHidden = true
                viewSelectYear.isHidden = true
                viewSelectDOB.isHidden = false
                
                break
                
            }
            
//            UIView.animate(withDuration: 0.1) {
//                self.view.layoutIfNeeded()
//            }
            
        }
    }
    
    var isDefaultOnlineTryout = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        UserDefaults.standard.setValue(true, forKey: "screenBackCancel")
//        UserDefaults.standard.synchronize()
        setUpTheme()
        // Do any additional setup after loading the view.
    }
    
    override func resetEachField() {
        super.resetEachField()
        
        self.btnSelectLocation.setTitle("Add Location".localized, for: .normal)
        self.btnSelectLocation.setTitleColor(UIColor.appColorB3E8BD, for: .normal)
        self.fieldId = nil
        self.selectedTags = self.arrTags.filter({$0._id != "all_static"})
        self.gameDetailModel = nil
        
    }
    
    override func preFillGameData() {
        
        self.isAnyPlayerJoined = ^gameDetailModel?.data?.joinedCount > 0 || ^self.gameDetailModel?.data?.pendingPaymentCount > 0

        if let btnSelected = self.btnCollectionsPaymentMethod.filter({$0.tag == getPaymentType(type: ^gameDetailModel?.data?.paymentType ?? "cash").rawValue}).first {
            self.didTapPaymentType(btnSelected)

        }
        
        super.preFillGameData()
        
        if isGameEdit{
            
            self.lcHieghtConstraintBottomBtn?.constant = 0
            self.btnSubmitAndInvitePeople.isHidden = false
            self.btnSubmitAndInvitePeople.setTitle("Save".localized, for: .normal)
            
        }
        
      // self.btnSubmitAndInvitePeople.setTitle("SubmitTryout".localized, for: .normal)

        
        //nationality
        pickedNationality = Country.countryBy(countryCode: gameDetailModel?.data?.settings?.nationality ?? "All".localized)
        
        let countryObj = CountryPicker.shared.getCountryObj(pickedNationality)
        
        textFieldNationality.text = ^pickedNationality?.name == "" || ^pickedNationality?.name == "all"  ? "All".localized : (L102Language.isRTL ? ^countryObj?.nameArabic : ^countryObj?.name)
        
        //gender
        textFieldGender.text = ^gameDetailModel?.data?.settings?.gender?.lowercased() == "mixed" ? "Both".localized :  ^gameDetailModel?.data?.settings?.gender?.capitalizedFirst().localized
        let buttonGender = ^gameDetailModel?.data?.settings?.gender?.lowercased() == "mixed" ? buttonGenderCollection[2] : ^gameDetailModel?.data?.settings?.gender?.lowercased() == "male" ? buttonGenderCollection[0] : buttonGenderCollection[1]
        actionGender(buttonGender)
            
        if gameDetailModel?.data?.settings?.dob != nil {
            self.selectedDOB = gameDetailModel?.data?.settings?.dob?.stringToFullDateFormatForChat()
        }
        
        //Target audience
        //set selection target audience
        if let btnSelectedAudience = self.btnCollectionTargetAudience.filter({$0.tag == getAudienceType(type: ^gameDetailModel?.data?.settings?.ageType).rawValue}).first{
            self.didTapTargetAudience(btnSelectedAudience)
        }
        
        btnSelectDateOfBirth.isUserInteractionEnabled = !isAnyPlayerJoined
        sliderAge?.isUserInteractionEnabled = !isAnyPlayerJoined
        btnSelectYear?.isUserInteractionEnabled = !isAnyPlayerJoined
        textFieldYear?.isUserInteractionEnabled = !isAnyPlayerJoined
        viewSelectYear?.alpha = !isAnyPlayerJoined ? 1 : 0.5
        collectionViewYears?.alpha = !isAnyPlayerJoined ? 1 : 0.5
        sliderAge?.alpha = isAnyPlayerJoined ? 0.3 : 1
        lblJoinedErrorMessage?.isHidden = !isAnyPlayerJoined
//        txtFieldNoOfPlayer.isUserInteractionEnabled = !isAnyPlayerJoined
//        txtFieldNoOfPlayer.alpha = isAnyPlayerJoined ? 0.5 : 1.0
        
        if (^pickedNationality?.name == "" || ^pickedNationality?.name == "all"){
            textFieldNationality.isUserInteractionEnabled = !isAnyPlayerJoined
            textFieldNationality.alpha = isAnyPlayerJoined ? 0.5 : 1.0
        }
        
        btnCollectionTargetAudience.forEach { (btn) in
            btn.isUserInteractionEnabled = !isAnyPlayerJoined
            btn.alpha = isAnyPlayerJoined ? 0.5 : 1
        }
       
//        //set selected position tags
//        setTagViewValues(arr: self.arrTags)
        
      
        //enable disable permission to edit online payment
        let isPermissionToEdit = !canSelectSTCPay
        
        if (isStcGameEdit && isPermissionToEdit) || (isAnyPlayerJoined){
            
            setStcPaySelection(isDisabled: true)
            
        }
        
            
    }
    
    
    override func initialSetup(shouldLoad: Bool) {
        
//        self.addBottomView()
        
        collectionViewYears.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        
        self.configurePickerViews(array: arrayGender, textField: textFieldGender, pickerView: genderPickerView, dataSource: &(genderPickerViewDataSource)) { [weak self] (index, item) in
            
            
            let selectedRow = index
            
            let selectedGender = self?.arrayGender[selectedRow]
            
            //self?.textFieldGender.resignFirstResponder()
            
            if selectedRow == 1 && ((^self?.gameDetailModel?.data?.isFemaleJoined)) {
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Players already joined, you cannot edit game gender".localized, type: .info)

//                self?.lblGenderError.isHidden = false
                
                return
                
            }else if selectedRow == 2 && ^self?.gameDetailModel?.data?.isMaleJoined {
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Players already joined, you cannot edit game gender".localized, type: .info)

//                self?.lblGenderError.isHidden = false
                
                return
            }
            
            self?.lblGenderError.isHidden = true
            self?.textFieldGender.text = ^selectedGender?.en
            
        }
        
        self.textFieldNationality.inputView = self.countryPicker
        self.textFieldNationality.addDoneOnKeyboardWithTarget(self, action: #selector(self.onDoneSelection(sender:)))
        
        self.didTapTargetAudience(self.btnCollectionTargetAudience.first!)
        
//        didTapPaymentType(btnCollectionsPaymentMethod.first!)
        if (isDefaultOnlineTryout){
            
            didTapPaymentType(btnCollectionsPaymentMethod[1])
            
        }else{
            
            didTapPaymentType(btnCollectionsPaymentMethod.first!)
            
        }
        
        txtFieldGameTitle?.delegate = self
        
        //Uncomment to hide online payment option on tryout
        viewPaymentOption?.isHidden = false //UserSingleton.isClubAccount;
        
        lblEnterTheGameDetailsBelow?.text = "Enter the Tryout details below".localized
        
        
        
        lblPrivateGame?.text = "Private Tryout".localized
        
        lblEnterTheGameSheduleTitle?.text = "Enter the Tryout schedule and type".localized
        
        txtFieldDuration?.placeholder = "Enter Tryout duration(hrs)".localized
        
        txtFieldGameTitle?.placeholder = "Enter Tryout title".localized
        
        lblInfoCopyPrevoiusData?.text = "Copy previous Tryout data".localized
        if isGameEdit{
            lblTitle.text = "Edit Tryout".localized
        }else{
            lblTitle.text = "Create pickup Tryout".localized
        }
        
        lblGenderTxt?.text = "Gender".localized
        textFieldGender.text = "Both".localized
        actionGender(buttonGenderCollection[2])
        
        switchIsCallsEnabled?.isOn = true
        isStandBy?.isOn = true
        
        if shouldLoad{
            
            self.apiPositionListing()
            self.apiGetMatchAndFieldType()
            
        }
        
        txtFieldNoOfPlayer?.text =  ^(Arrays.noOfPlayers.get()[14] )
        showFieldName(from: "")
        //        self.constHeightFieldName.constant = 0
        
        
        if (sliderAge?.handleImage != nil){
            
            if (^sliderAge?.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                
                sliderAge?.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                
            }
            
        }
        
        sliderAge?.delegate = self
        
        txtFieldDuration.delegate = self
        
        lblSelectedAgeRange?.text =  L102Language.isRTL == true ? "\(self.maxAge) - \(self.minAge)": "\(self.minAge) - \(self.maxAge)"
        
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .bookAFieldNotificationKey, object: nil)
        
        self.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
        //        gameDateEnglish = Date().dateToString(format: Keys.dateFormatWithDay.rawValue)
        
        
        self.btnTime?.setTitle(Date().dateToString(format: "h:mm a").lowercased(), for: .normal)
        
        self.selectedTime = Date().dateToString(format: "h:mm a").lowercased()
        self.choosenDate = Date().dateToString(format: "yyyy-MM-dd").lowercased()
        
        
        if isFromMyBooking {
            
            self.btnSelectLocation?.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , for: .normal)
            self.btnSelectLocation?.setTitle(bookingData?.fieldAddress, for: .normal)
            self.txtFieldType?.text = L102Language.isRTL ?  bookingData?.fieldType?.ar : bookingData?.fieldType?.en
            self.fieldTypeId = bookingData?.fieldType?._id
            showFieldName(from: ^bookingData?.fieldName)
            self.btnDate.setTitle(bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue), for: .normal)
            
            imgCoverPhoto?.loadImageWithUrl(with: URL.init(string: ^bookingData?.fieldImage?.original), placeholderImage: nil, options: []) { (image, erro, valueType, ur) in
            }
            setGameImageDict(original: ^bookingData?.fieldImage?.original, thumbnail: ^bookingData?.fieldImage?.thumbnail)
            self.btnTime?.setTitle(bookingData?.time?.lowercased(), for: .normal)
            
            self.selectedTime = ^bookingData?.time
            
            let gDate = ^bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue , locale:Keys.localeEN.rawValue).stringToDate(format: "dd/MM/yyyy, EEE")
            self.choosenDate = gDate.dateToString(format: "yyyy-MM-dd").lowercased()
            //  self.choosenDate = /bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : Keys.localeEN.rawValue)
            
            self.longitude  = bookingData?.fieldLocation?[0]
            self.latitude   = bookingData?.fieldLocation?[1]
            self.fieldId    = bookingData?.fieldId
            self.txtFieldDuration.text = bookingData?.duration?.replacingOccurrences(of: "string.hrs".localized , with: "")
            
            self.toggleUserInteraction([btnDate , btnTime  ,btnSelectLocation , btnFieldDuration], [txtFieldDuration , txtFieldType], isEnable: false)
            
            self.lblInfoCopyPrevoiusData?.isHidden = true
            self.switchGetPrevoiusData?.isHidden = true
            self.heightFromAbove?.constant = 16.0
            self.isGliveSelectedInOrderSummary = ^bookingData?.gliveEnabled
            self.isGlivePageActionDone = false
        }
        
        if isGameEdit {
            
            self.preFillGameData()
            self.lblInfoCopyPrevoiusData?.isHidden = true
            self.switchGetPrevoiusData?.isHidden = true
            self.heightFromAbove?.constant = 16.0
        }
        
        // Semantic check for App on Language basic
        if L102Language.isRTL {
            
            textFieldYear.textAlignment = .right
            lblJoinedErrorMessage?.textAlignment = .right
            lblPaymentAlert?.textAlignment = .right
            btnSelectYear?.semanticContentAttribute = .forceRightToLeft
            switchIsPrivate?.semanticContentAttribute = .forceRightToLeft
            switchIsCallsEnabled?.semanticContentAttribute = .forceRightToLeft
            switchGetPrevoiusData?.semanticContentAttribute = .forceRightToLeft
            switchIsPrivate?.semanticContentAttribute = .forceRightToLeft
            isStandBy?.semanticContentAttribute = .forceRightToLeft
            txtFieldType?.textAlignment = .right
            txtFieldDuration.textAlignment = .right
            txtMatchType?.textAlignment = .right
            txtFieldNoOfPlayer?.textAlignment = .right
            txtViewAboutGame?.textAlignment = .right
            txtFieldName?.textAlignment = .right
            lblAgeGroup?.textAlignment = .right
            lblSelectRequirements?.textAlignment = .right
            lblPrivateGame?.textAlignment = .right
            lblEnableCalls?.textAlignment = .right
            lblShowStandby?.textAlignment = .right
            textFieldGender.textAlignment = .left
            textFieldNationality.textAlignment = .right
            lblSelectedAgeRange.textAlignment = .right
            self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice])
            btnSelectLocation?.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
            self.lblGenderTxt?.textAlignment = .right
            self.lblTargetAudience?.textAlignment = .right
            self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration])
                        
            self.btnSelectDateOfBirth.contentHorizontalAlignment = .right
        } else {
            self.lblGenderTxt?.textAlignment = .left
            self.lblTargetAudience?.textAlignment = .left
            textFieldYear?.textAlignment = .left
            lblJoinedErrorMessage?.textAlignment = .left
            lblPaymentAlert?.textAlignment = .left
            btnSelectYear?.semanticContentAttribute = .forceLeftToRight
            switchIsPrivate?.semanticContentAttribute = .forceLeftToRight
            switchIsPrivate?.semanticContentAttribute = .forceLeftToRight
            switchIsCallsEnabled?.semanticContentAttribute = .forceLeftToRight
            switchGetPrevoiusData?.semanticContentAttribute = .forceLeftToRight
            isStandBy?.semanticContentAttribute = .forceLeftToRight
            lblPrivateGame?.textAlignment = .left
            lblEnableCalls?.textAlignment = .left
            lblShowStandby?.textAlignment = .left
            txtViewAboutGame?.textAlignment = .left
            txtFieldNoOfPlayer?.textAlignment = .left
            txtFieldType?.textAlignment = .left
            txtMatchType?.textAlignment = .left
            txtFieldDuration?.textAlignment = .left
            textFieldGender.textAlignment = .right
            textFieldNationality.textAlignment = .left
            lblSelectedAgeRange.textAlignment = .left
            self.btnSelectDateOfBirth.contentHorizontalAlignment = .left
            self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice])
            
            self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration])
            
        }
        
        //        btnDate.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        //        btnDate.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
        //
        //        btnTime.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        //        btnTime.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
        
        self.txtViewAboutGame?.placeholder = "Enter Tryout description...".localized
        
        txtFieldNoOfPlayer.placeholder = "tryout.noOfPlayerNeeded".localized
       
        
        if collectionViewYears != nil{
            configureYearsCollectionView(arr: self.arraySelectedYear)
        }
        
        txtFieldDuration?.placeholder =  "Select duration".localized
        textFieldNationality?.placeholder =  "Select Nationality".localized
        
        txtFieldNoOfPlayer.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        textFieldNationality.tintColor = UIColor.clear
        txtFieldDuration?.placeHolderColor2 = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        textFieldNationality?.placeHolderColor2 = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        txtFieldNoOfPlayer.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.white
        
        txtFieldPrice.placeHolderColor2 = AppMode.isDarkMode ? UIColor.appColorB3B3B3 : UIColor.appColorB3B3B3
        self.txtFieldPrice.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        imgCoverPhoto?.backgroundColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
       
        buttonGenderCollection[0].setTitle("tryout.male".localized, for: .normal)
        buttonGenderCollection[1].setTitle("tryout.female".localized, for: .normal)
        buttonGenderCollection[2].setTitle("tryout.mix".localized, for: .normal)
        
        btnCollectionTargetAudience[0].setTitle("Age".localized, for: .normal)
        btnCollectionTargetAudience[1].setTitle("year".localized.capitalized.capitalized, for: .normal)
        btnCollectionTargetAudience[2].setTitle("tryout.dateofbirth".localized, for: .normal)
        labelStepTryoutTitle.text = "Tryout details".localized
        
    }
    
    
    override func setUpTheme() {
        
        btnSelectYear.borderColor = AppMode.isDarkMode ? UIColor(hexString: "#E0E0E0").withAlphaComponent(0.08) : UIColor.lightGray.withAlphaComponent(0.2)
        btnSelectDateOfBirth.borderColor = AppMode.isDarkMode ? UIColor(hexString: "#E0E0E0").withAlphaComponent(0.08) : UIColor.lightGray.withAlphaComponent(0.2)
        //         btnDropDownArrow?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //         colorDropDownArrow = btnDropDownArrow?.tintColor
        colorPaymentType = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        
        btnDropDownArrow.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_dd_small__dark") : #imageLiteral(resourceName: "greenDropDown"), for: .normal)
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        lblCurrency?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnPayInfo?.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.lightGray
        viewPlayerPositions?.tagTextColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions?.tagStrokeColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions?.tagSelectedBackgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.black
        viewPlayerPositions?.tagSelectedTextColor = AppMode.isDarkMode ? UIColor.black : UIColor.white
        //        viewPlayerPositions.tagSelectedBackgroundColor =
        
        //        txtFieldGameTitle.pl
        
        //        btnSelectLocation.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
        //        btnDate.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
        //        btnTime.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
        btnSelectAllTags?.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
        
        switchGetPrevoiusData?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        switchIsPrivate?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        isStandBy?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        switchIsCallsEnabled?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        switchGetPrevoiusData?.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        switchIsPrivate?.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        isStandBy?.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        switchIsCallsEnabled?.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        btnPaymentSelection?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblCurrency?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnSelectLocation?.borderColor = AppMode.isDarkMode ? UIColor(hexString: "#E0E0E0").withAlphaComponent(0.08) : UIColor.lightGray.withAlphaComponent(0.2)
        
        switchGetPrevoiusData?.backgroundColor = UIColor.appColorB3B3B3//AppMode.isDarkMode ? .lightGray : .clear
        switchGetPrevoiusData?.layer.cornerRadius = 16
        isStandBy?.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        isStandBy?.layer.cornerRadius = 16
        switchIsPrivate?.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        switchIsPrivate?.layer.cornerRadius = 16
        switchIsCallsEnabled?.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        switchIsCallsEnabled?.layer.cornerRadius = 16
        txtViewAboutGame.placeholderColor = AppMode.isDarkMode ? UIColor.appColorB3B3B3 : UIColor.appColorB3B3B3
        txtViewAboutGame.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        //        txtFieldGameTitle.placeHolderColor = UIColor.lightGray
        txtFieldPrice.placeHolderColor2 = AppMode.isDarkMode ? UIColor.appColorB3B3B3 : UIColor.appColorB3B3B3
        self.txtFieldPrice.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        //         themeService.rx
        //             .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
        //             .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
        // //            .bind({ $0.editProfileTextColor }, to: (txtFieldGameTitle.rx.textColor))
        //             .bind({ $0.editProfileTextColor }, to: (txtViewAboutGame.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (lblPaymentType.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (txtFieldPrice.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (lblFieldName.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (txtFieldName.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (txtFieldDuration.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (txtFieldType.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (txtMatchType.rx.textColor))
        //             .bind({ $0.editProfileTextColor }, to: (txtFieldNoOfPlayer.rx.textColor))
        ////             .bind({ $0.editProfileTextColor }, to: (lblSelectedAgeRange.rx.textColor))
        // //            .bind({ $0.editProfileTextColor }, to: (lblInfoCopyPrevoiusData.rx.textColor))
        //             .bind({ $0.editProfileTextColor }, to: (txfCurrency.rx.textColor))
        //             .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSubmitAndInvitePeople.rx.backgroundColor))
        //             .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwEnterGameScheduleAndTypeTitle.rx.backgroundColor))
        // //            .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwPlayerJoiningReqtitle.rx.backgroundColor))
        //             .disposed(by: self.disposeBag)
        
        //
        //         if vwEnterGameDetailsTitle != nil{
        //             themeService.rx
        //                 .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwEnterGameDetailsTitle.rx.backgroundColor))
        //                 .disposed(by: self.disposeBag)
        //         }
        //
        //         if vwPlayerJoiningReqtitle != nil{
        //             themeService.rx
        //                 .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwPlayerJoiningReqtitle.rx.backgroundColor))
        //                 .disposed(by: self.disposeBag)
        //         }
        //
        //         if vwAgeGroupTitle != nil{
        //             themeService.rx
        //                 .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwAgeGroupTitle.rx.backgroundColor))
        //                 .disposed(by: self.disposeBag)
        //         }
        
        imgCoverPhoto?.backgroundColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        btnCollectionsPaymentMethod?[0].setTitle("Cash".localized, for: .normal)
        if L102Language.isRTL{
            btnCollectionsPaymentMethod?[2].setTitle("دفع الكتروني".localized, for: .normal)
            btnCollectionsPaymentMethod?[1].setTitle("مجانا".localized, for: .normal)
        }
    }
    
    
    //MARK:- Configure Picker View - For Match Type, Field Type , No Of Players Needed
    //MARK:- Common functions
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?,pickerView:UIPickerView?, dataSource:inout PickerViewCustomDataSource?,selctorBlock:@escaping SelectedRowBlock){
        
        textField?.tintColor = UIColor.clear
        textField?.inputView = pickerView
        
        dataSource = PickerViewCustomDataSource(textField:textField,picker: pickerView, items: array , columns: 1, aSelectedStringBlock:selctorBlock)
        
        dataSource?.isEnableDoneSelection = true
        
    }
    
    @IBAction func didTapTargetAudience(_ sender: UIButton) {
        
        btnCollectionTargetAudience.forEach { (button) in
            button.backgroundColor = UIColor(hexString: "#333333")
            button.isSelected = false
            if sender == button {
                button.isSelected = true
                button.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            }
        }
        
        selectedAudienceType = ENUM_TARGET_AUDIENCE.init(rawValue: sender.tag) ?? .age
        
    }
    
    @IBAction func didTapGoToSettings(_ sender: UIButton) {
        
        invitePeople = false
        validateGameData(isGoToSettings: true)
    }
    
    @objc func onDoneSelection(sender:UITextField){
        
        self.countryPicker.onDoneSelection()
        self.view.endEditing(true)
    }
    
    override func actionSubmit(_ sender: UIButton) {
        invitePeople = false
        validateGameData(isGoToSettings: false)
        
    }
    
    @IBAction func didTapPaymentType(_ sender: UIButton) {

        if ^self.isGameEdit{
            if isAnyPlayerJoined{
                return
            }
        }
        
        if sender.tag != 1 || sender.tag == 1 && canSelectSTCPay {
            
            btnCollectionsPaymentMethod.forEach { (senderl) in
                senderl.backgroundColor = UIColor(hexString: "#333333")
                senderl.isSelected = false
                if sender == senderl {
                    senderl.isSelected = true
                    senderl.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
                }
                
            }
        }

        var index = sender.tag
        
        switch (ENUM_PAYMENT_METHOD.init(rawValue: index)) ?? .cash {
        
        case .cash:
            
            txtFieldPrice.alpha = 1
            txtFieldPrice.isUserInteractionEnabled = true
            
        case .free:
            
            txtFieldPrice.text = "0"
            txtFieldPrice.alpha = 0.5
            txtFieldPrice.isUserInteractionEnabled = false
            
        case .online:
            txtFieldPrice.alpha = 1
            txtFieldPrice.isUserInteractionEnabled = true
            

        }
        
        
        lblPaymentAlert?.isHidden = !(sender.tag == 1 && !canSelectSTCPay)
        
        if (!(^lblPaymentAlert?.isHidden)){
            setPaymentAlertText()
            
        }
        
        index = !canSelectSTCPay && index == 1 ? 0 : index
        
        self.isSTCPaySelected = index == 1
        self.viewPaymentMethods.isHidden = self.isSTCPaySelected == false

        
        self.view.endEditing(true)
        
    }
    
    override func onChoosenDate() {
        
        if (isStcGameEdit && isAnyPlayerJoined) || (isStcGameEdit && !canSelectSTCPay && isSTCPaySelected){
            
            if canSelectSTCPay{ // can select
                
                
                
            }else{ //cannot change
                
                
            }
            
        }else{
            
            if canSelectSTCPay{ // can select
                
                lblPaymentAlert?.isHidden = canSelectSTCPay
                
                //btnDropDownArrow?.alpha = 1.0
                lblPaymentType?.textColor = colorPaymentType
                btnCollectionsPaymentMethod[1].alpha = 1
                
            }else{ //cannot select
                
                //btnDropDownArrow?.alpha = 0.5
                lblPaymentType?.textColor = colorPaymentType?.withAlphaComponent(0.5)
                
                btnCollectionsPaymentMethod[1].alpha = 0.5
                
                if isSTCPaySelected{
                    lblPaymentAlert?.isHidden = false
                    
                    setPaymentAlertText()
                }
                isSTCPaySelected = false
                
            }
            
        }
    }
    
    override func onIsStcPayEnabled() {
        
        viewPaymentMethods.isHidden = isSTCPaySelected == false

        
        if isSTCPaySelected{
            
            btnCollectionsPaymentMethod.forEach { (sender) in
                sender.isSelected = sender.tag == 1
            }
            
            //            btnCollectionsPaymentMethod[0].isSelected = false
            //            btnCollectionsPaymentMethod[1].isSelected = true
            
        }else{
            
            btnCollectionsPaymentMethod[1].isSelected = false
            btnCollectionsPaymentMethod[0].isSelected = btnCollectionsPaymentMethod[0].isSelected
            btnCollectionsPaymentMethod[2].isSelected = btnCollectionsPaymentMethod[2].isSelected
            
            if /((btnCollectionsPaymentMethod.filter({$0.isSelected})).isEmpty){
                btnCollectionsPaymentMethod.forEach { (sender) in
                    sender.isSelected = sender.tag == 0
                }
            }
            
        }
        
        lblPaymentType?.text = isSTCPaySelected ? (L102Language.isRTL ? "الدفع الاكتروني" : "Online Payment".localized) : "Cash".localized
        
        standbyView?.isHidden = isSTCPaySelected
        isStandBy?.isOn = !isSTCPaySelected
        isStandBy?.isUserInteractionEnabled = !isSTCPaySelected
        isStandBy?.backgroundColor = isSTCPaySelected ? UIColor.lightGray : UIColor(hexString: "F03030")
        
        btnDropDownArrow?.isHidden = isSTCPaySelected
        
        if isSTCPaySelected{
            
            if sarString != "string.SAR".localized{
                lblPaymentAlert?.isHidden = false
                setPaymentAlertText()
            }
            
            self.currencyId = ^self.arrCurrencies?.first?._id
            
            if  L102Language.isRTL {
               // self.lblCurrency.text = ^self.arrCurrencies?.first?.nameAr
                if ^self.arrCurrencies?.first?.nameEn == "SAR"{
                    sarString = ^self.arrCurrencies?.first?.nameEn
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    self.lblCurrency?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: UIColor(hexString: "42C55A"),
                      textLast: ""
                    )
                }else{
                    self.lblCurrency.text = ^self.arrCurrencies?.first?.nameAr
                }
            }
            else{
               // self.lblCurrency.text = ^self.arrCurrencies?.first?.nameEn
                
                if ^self.arrCurrencies?.first?.nameEn == "SAR"{
                    sarString = ^self.arrCurrencies?.first?.nameEn
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    self.lblCurrency?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: UIColor(hexString: "42C55A"),
                      textLast: ""
                    )
                }else{
                    self.lblCurrency.text = ^self.arrCurrencies?.first?.nameEn
                }
            }
        }
    }
    
  
    override func setStcPaySelection(isDisabled: Bool) {
        
        txtfieldPaymentType?.isUserInteractionEnabled = !isDisabled
        txtFieldPrice?.isUserInteractionEnabled = !(isStcGameEdit && isDisabled && ^gameDetailModel?.data?.joined > 0)
        txfCurrency.isUserInteractionEnabled = !(isStcGameEdit && isDisabled)
        btnPaymentSelection?.isUserInteractionEnabled = !(isStcGameEdit && isDisabled)
        btnPaymentType?.isUserInteractionEnabled = !isDisabled
        
        setPaymentTypeEnabled(isEnable: !isDisabled)
        
        if isDisabled{
            
            btnPaymentSelection?.borderColor = btnPaymentSelection?.borderColor?.withAlphaComponent(0.5)
            btnDropDownArrow?.alpha = 0.5
            
            lblPaymentType?.textColor = lblPaymentType?.textColor.withAlphaComponent(0.5)
            
        }
        
        if isDisabled && isStcGameEdit && ^gameDetailModel?.data?.joined > 0{
            
            lblCurrency.textColor = lblCurrency.textColor.withAlphaComponent(0.5)
            txtFieldPrice?.textColor = txtFieldPrice.textColor?.withAlphaComponent(0.5)
            
        }
        
    }
    
    func setPaymentTypeEnabled(isEnable:Bool){
        
        btnCollectionsPaymentMethod.forEach { (btn) in
            btn.isUserInteractionEnabled = isEnable
        }
        
        containerPaymentType.alpha = isEnable ? 1.0 : 0.5
        lblPaymentAlert.isHidden = isEnable == false

    }
    
    override func showFieldName(from fieldName: String?) {
        
        if(^fieldName == "" ) {
            self.vwFirstName?.isHidden = true
            //            self.constVwNameHeight?.constant = 0
        }else {
            self.vwFirstName?.isHidden = false
            //            self.constVwNameHeight?.constant = 79
            self.txtFieldName?.text = ^fieldName
        }
        
    }
    
    override func Validate() -> Valid {
        
        let location = self.btnSelectLocation.title(for: .normal)?.trim() == "Add Location".localized ? nil : self.btnSelectLocation.title(for: .normal)?.trim()
        
        let value : Valid = Validation.sharedInstance.validate(createPickupTryoutDetail: ^txtFieldGameTitle?.text?.trim(), price: txtFieldPrice.text?.trim() , playersNeeded: self.txtFieldNoOfPlayer.text?.trim() , location : location , fieldType : txtFieldType.text?.trim(), matchType : ^txtMatchType?.text?.trim() , gameDuration : txtFieldDuration.text?.trim() , gameDescr: self.txtViewAboutGame.text,stcGame: isSTCPaySelected,nationality: ^self.pickedNationality?.countryCode,gender: nil,year: self.arraySelectedYear,dob: self.selectedDOB,targetAudienceType: self.selectedAudienceType)
        
        return value
        
    }
    
    func validateGameData(isGoToSettings:Bool = false) {
        
        print("\(^choosenDate) \(^selectedTime)")
        
        let date = "\(^choosenDate) \(^selectedTime)".stringToDate(format:"yyyy-MM-dd h:mm a")
        let value = Validate()
        
        switch value {
            
        case .success:
            
            if (^self.isStcGameEdit) || ^self.isGameEdit{
                UserDefaults.standard.setValue(true, forKey: "screenBackCancel")
                UserDefaults.standard.synchronize()
            }
            
            if ^selectedDate?.isTimeLessThan12Noon {
                
                let stringWithTime = "timeLimitAlert".localizeWithFormat(arguments: (^self.btnTime.titleLabel?.text))
                stringWithTime.alert(title: nil, options: "No".localized, "Yes".localized, completion: { [weak self] (selectedOption) in
                    if selectedOption == "Yes".localized {
                        if UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true{
                            self?.showPhonePopup()
                        }else{
                            
                            if ^self?.isSTCPaySelected && !(^self?.isStcGameEdit){
                                
                                self?.showSTCPayPopup(data: nil, completion: { (data) in
                                    
                                    self?.apiCreatePickupGames(isGoToSettings)
                                    
                                })
                                
                            }else{
                                
                                self?.apiCreatePickupGames(isGoToSettings)
                                
                            }
                        }
                    }
                    
                })
                
            } else if date < Date() {
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "timeIssue".localized, type: .info)
                
            }
            else {
                
                if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true){
                    
                    showPhonePopup()
                    
                }else{
                    
                    if ^self.isSTCPaySelected && !(^self.isStcGameEdit){
                        
                        self.showSTCPayPopup(data: nil, completion: { (data) in
                            
                            self.apiCreatePickupGames(isGoToSettings)
                            
                        })
                        
                    }else{
                        
                        self.apiCreatePickupGames(isGoToSettings)
                        
                    }
                }
                
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            
        }
        
    }
    
    func payForGLive(fieldData: CreatePickupGamesModal, invitePeople: Bool, isFromMyGamePlaceHolder: Bool, isFromMyBooking: Bool,isGoToSettings:Bool) {
        guard let vc = R.storyboard.gLive.gliveOptionViewController() else { return }
        vc.fieldId = fieldData.data?.fieldId
        vc.invitePeople = invitePeople
        vc.isFromMyGamePlaceHolder = isFromMyGamePlaceHolder
        vc.isFromMyBooking = isFromMyBooking
        vc.pickupGameModel = fieldData
        vc.fromNewGameDesign = { [weak self] in
            
            self?.isGlivePageActionDone = true
            
            if isGoToSettings{
                
                self?.GoToSettings(model: fieldData)
                
            }else{
                
                self?.GoToBackAfterPost(gameData: nil)
            }
            
            
        }
        vc.modalPresentationStyle = .fullScreen
        vc.isFromNewGameDesign = true
        self.present(vc, animated: true, completion: nil)
    }
    
    func GoToSettings(model:CreatePickupGamesModal){
        
        let vc = StoryboardScene.Tryout.tryoutSettingsViewController.instantiate()
        vc.choosenDate = self.choosenDate
        vc.choosenTime = self.selectedTime
        vc.gameDetailModel = model.data2
        vc.isSTCPaySelected = self.isSTCPaySelected
        vc.createPickupGamesModal = model
        vc.isFromDiscover = self.isFromDiscover
        vc.isFromMyGamePlaceHolder = self.isFromMyGamePlaceHolder
        vc.isFromMyBooking = self.isFromMyBooking
        vc.isGameEdit = self.isGameEdit
        vc.isAnyPlayerJoined = self.isAnyPlayerJoined
        vc.countryCodeSelectedOfField = self.fieldCountryCodeSelected
       // self.pushVC(vc)
        self.presentVC(vc)
    }
    
    func GoToBackAfterPost(gameData:GameDetailData?){
        
     /*   if self.isFromMyGamePlaceHolder == false {
            
            let viewControllers: [UIViewController] = (self.navigationController!.viewControllers) as [UIViewController];
            
            _ = self.navigationController!.popToViewController(viewControllers[viewControllers.count - (isFromMyBooking ? 3 : 2)], animated: true);
            
        } else {
            
            if self.navigationController?.isModal == true {
                self.navigationController?.dismiss(animated: false, completion: nil)
            }
            self.popVC(to: LMRootViewController.self)
        }*/
        
        if let nav = navigationController {

            let viewControllers = nav.viewControllers
            let popIndex = viewControllers.count - (isFromMyBooking ? 3 : 2)

            if popIndex >= 0 && popIndex < viewControllers.count {
                nav.popToViewController(viewControllers[popIndex], animated: true)
            } else {
                nav.popViewController(animated: true)
            }

        } else {

            // Presented VC
            dismiss(animated: true)
        }
        
        ez.runThisAfterDelay(seconds: 1.5 , after: {
            //            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            //            vc.popUpType = .CreateGamePopUp
            //            ez.topMostVC?.presentVC(vc)
            let vc = StoryboardScene.CreateGame.gameCreationSuccessViewController.instantiate()
            vc.gameDetailData = gameData
            vc.comeFrom = .addTryout
            ez.topMostVC?.presentVC(vc)
        })
        
    }
    
    @IBAction func didTapSelectYOB(_ sender: UIButton) {
        
        self.showDatePicker()
        
    }
    
    func showDatePicker() {
        
        let calendar = NSCalendar.current
        let maxDate =  calendar.date(byAdding: .year, value: -8 , to: Date())
        let minDate = calendar.date(byAdding: .year, value: -60 , to: Date())
        
        DatePickerDialog(showCancelButton: true).show("pickerTitle.selectDOB".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: minDate, maximumDate: maxDate, datePickerMode: .date , lastText: self.btnSelectDateOfBirth.currentTitle) { (date) in
            
            self.selectedDOB = date
        }
    }
    
    override func setTagViewValues(arr : [LanguageHandlerString]?) {
        
        guard let arrayTags = arr else {return}
        let arrForHieght = arrayTags.map{return $0.ar!}
        
        self.viewPlayerPositions?.tags = NSMutableArray(array : arrayTags)
        self.viewPlayerPositions?.selectedTags = NSMutableArray(array : [arrayTags[0]])
        self.viewPlayerPositions.isRTL = L102Language.isRTL
        self.viewPlayerPositions?.tagTextFont = UIFont(name: HelperNames.fontBoldName.get(), size: 12)
        
        guard let arrTemp : [Float] = self.layout.calculateContentHeight(arrForHieght) as? Array else{return}
        
        ez.runThisInMainThread {
            
            self.constraintViewPlayerPositionHeight.constant = CGFloat(arrTemp[0]) + 50.0
            //            self.viewPlayerPositions.layoutIfNeeded()
            self.view.layoutIfNeeded()
        }
        
        // for Game Edit
        if gameDetailModel != nil {

            var selectedPositionList:[LanguageHandlerString] = []
            arr?.forEach({ (position) in

                if ^self.gameDetailModel?.data?.position?.contains(where: {$0._id == ^position._id}){
                    selectedPositionList.append(position)
                }

            })
            self.viewPlayerPositions?.selectedTags = NSMutableArray(array: selectedPositionList ?? [])

            self.selectedTags =  selectedPositionList//self.gameDetailModel?.data?.position ?? []

            self.viewPlayerPositions?.collectionView.reloadData()

            if (self.selectedTags.count == ^arr?.count - 1){

                actionPositionsAllClick()

            }
        }
        
        
        self.viewPlayerPositions.delegate = self
        self.viewPlayerPositions.collectionView.reloadData()
        
        self.viewPlayerPositions.setCompletionBlockWithSelected { [weak self] selectedPosition in
            let isAllButtonClick = selectedPosition == 0
            
            if isAllButtonClick{
                
                self?.actionPositionsAllClick()
                
            }else{
                
                self?.doLogicOnPositionTagsClick()
                
            }
        }
        
        
        
    }
    
    func actionPositionsAllClick(){
        
        self.viewPlayerPositions.selectedTags = NSMutableArray.init(array: [self.arrTags[0]])
        self.selectedTags = [(self.arrTags)[0]]
        self.viewPlayerPositions.collectionView.reloadData()
        
    }
    
    func doLogicOnPositionTagsClick(){
        
        self.selectedTags = viewPlayerPositions.selectedTags as? [LanguageHandlerString] ?? []
        
        let isNeedToSelectAll = selectedTags.filter({$0._id != "all_static"}).count == arrTags.count - 1
        
        if isNeedToSelectAll{
            
            self.viewPlayerPositions.selectedTags = NSMutableArray.init(array: [self.arrTags[0]])
            
        }else{
            
            self.viewPlayerPositions.selectedTags.remove(self.arrTags[0])
            
        }
        
        self.viewPlayerPositions.collectionView.reloadData()
        
    }
    
    override func getPrevoiusGameData() {
        
        APIManager.shared.request(with: GameEndPoint.getPreviousGameData, completion: { [weak self](response) in
            switch response{
            
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                if response.data == nil
                {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoPreviousGame".localized , type: .info)
                    self?.switchGetPrevoiusData?.setOn(false, animated: true)
                    
                    return
                }
                self?.fieldCountryCodeSelected = response.data?.countryCode
                self?.gameDetailModel = response
                self?.preFillGameData()
                
                //                self?.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
                
                self?.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
                
                self?.btnTime?.setTitle(^self?.gameDetailModel?.data?.time, for: .normal)
                
                var selectedPositionList:[LanguageHandlerString] = []
                self?.arrTags.forEach({ (position) in
                    
                    if ^self?.gameDetailModel?.data?.position?.contains(where: {$0._id == ^position._id}){
                        selectedPositionList.append(position)
                    }
                    
                })
                
//                self?.viewPlayerPositions?.selectedTags = NSMutableArray(array: selectedPositionList ?? [])
//                self?.selectedTags = selectedPositionList
//                self?.viewPlayerPositions?.collectionView.reloadData()
                
                self?.toggleUserInteraction([^self?.btnDate , ^self?.btnTime , ^self?.btnFieldDuration ], [^self?.txtFieldDuration , ^self?.txtFieldType], isEnable: true)
                
                if self?.gameDetailModel?.data?.fieldId != nil{
                    
                    self?.btnSelectLocation.setTitle("Add Location".localized, for: .normal)
                    self?.btnSelectLocation.setTitleColor(UIColor.appColorB3B3B3, for: .normal)
                    self?.fieldId = nil
                    
                }
                
                
                self?.vwFirstName.isHidden = true
                
            case .failure(let err):
                print(err)
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^err.0 , type: .info)
                
            }
        }, loader: true)
        
        
    }
    
    override func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arrTags = responses.data  else {return}
                
                self?.arrTags = arrTags
                
                self?.selectedTags = self?.arrTags ?? []
                self?.arrTags.insertFirst(LanguageHandlerString(_id:"all_static",ar: "All".localized, en: "All".localized))
                self?.setTagViewValues(arr : self?.arrTags)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
    func apiCreatePickupGames(_ isGoToSettings:Bool = false) {
        
        btnPost.isUserInteractionEnabled = false
        var dictOfImageJson : String?
        
        if dictCoverImage.count != 0 {
            dictOfImageJson = self.toJSON(dict: self.dictCoverImage)
        }
        
        //        guard let date = (self.btnDate.titleLabel?.text)?.stringToDateWithFormat(format : Keys.dateFormatWithDay.rawValue).millisecondsSince1970 else {return}
        
        guard let date = (self.btnDate.titleLabel?.text)?.stringToDateWithFormatWithLocale(format: Keys.dateFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue).millisecondsSince1970 else {
            btnPost.isUserInteractionEnabled = true
            return} // change
        
        let finalDate = date //+ Double(NSTimeZone.local.secondsFromGMT() * 1000)
        let gameDate = finalDate.abs.toString
        
        var arrTagsId = self.selectedTags.map{return $0._id}
        arrTagsId.removeAll(where: {$0 == "all_static"})
        
        var allTagsId = self.arrTags.map{return $0._id}
        allTagsId.removeAll(where: {$0 == "all_static"})
        
        let arrTagsJson = convertArrayIntoJson(array: arrTagsId as? [String])
        let finalArrTags = arrTagsJson == "[]" ? convertArrayIntoJson(array: allTagsId as? [String]) : arrTagsJson
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        let privateGame:String = ((self.gameDetailModel?.data?.isPrivate ?? false) ? "true" : "false")
        
        let standBy = ((self.gameDetailModel?.data?.standByEnable ?? (isSTCPaySelected ? false : true)) ? true : false)
        let switchIsCallsEnabled = ((self.gameDetailModel?.data?.showContact ?? true) ? "true" : "false")
        
        //Target audience
        
        let minAge1 = ^btnCollectionTargetAudience.filter({$0.tag == ENUM_TARGET_AUDIENCE.age.rawValue}).first?.isSelected ? Double(self.minAge) : nil
        let maxAge1 = ^btnCollectionTargetAudience.filter({$0.tag == ENUM_TARGET_AUDIENCE.age.rawValue}).first?.isSelected ? Double(self.maxAge) : nil
        
//        let genderSelected = ^textFieldGender.text?.localized == "Both".localized ? "mixed" : ^textFieldGender.text?.localized == "Male".localized ? "male" : "female"
        let genderSelected = buttonGenderCollection[2].isSelected ? "mixed" : buttonGenderCollection[0].isSelected ? "male" : "female"
        
        let yob = ^btnCollectionTargetAudience.filter({$0.tag == ENUM_TARGET_AUDIENCE.year.rawValue}).first?.isSelected ? self.arraySelectedYear : []
        let dob = ^btnCollectionTargetAudience.filter({$0.tag == ENUM_TARGET_AUDIENCE.dob.rawValue}).first?.isSelected ? btnSelectDateOfBirth.currentTitle : nil
        
        //Join duration
        let joinEndDateMillis = (^self.choosenDate + " " + ^self.selectedTime).stringToDateWithFormat(format: "yyyy-MM-dd h:mm a").millisecondsSince1970
        
        let joinStartDate =  gameDetailModel?.data?.settings?.joinStartDate?.stringToFullDateFormatForChat().millisecondsSince1970 ?? 0 > joinEndDateMillis ? Date().millisecondsSince1970 : gameDetailModel?.data?.settings?.joinStartDate?.stringToFullDateFormatForChat().millisecondsSince1970 ?? Date().millisecondsSince1970
        
            
        let freeSelected = btnCollectionsPaymentMethod.filter({$0.tag == ENUM_PAYMENT_METHOD.free.rawValue}).first?.isSelected
        
        let autoJoin = !isSTCPaySelected ? false : self.gameDetailModel?.data?.settings?.autoJoin ?? false
        let premium = gameDetailModel?.data?.premium == nil ? true : ^gameDetailModel?.data?.premium
        
        let settings = TryoutSetting(ageType: selectedAudienceType.type, yob: yob, disableChat: self.gameDetailModel?.data?.settings?.disableChat ?? false, dob:dob, nationality: textFieldNationality.text == "All".localized ? "all" : ^pickedNationality?.countryCode, location: nil, height: self.gameDetailModel?.data?.settings?.height ?? true, weight: self.gameDetailModel?.data?.settings?.weight ?? true, profilePic: self.gameDetailModel?.data?.settings?.profilePic ?? true, idCard: self.gameDetailModel?.data?.settings?.idCard ?? true, autoJoin: autoJoin, showPlayers: self.gameDetailModel?.data?.settings?.showPlayers ??  true, chatWithClub: self.gameDetailModel?.data?.settings?.chatWithClub ?? true, chatWithSupport: self.gameDetailModel?.data?.settings?.chatWithSupport ?? false, joinStartDate: joinStartDate, joinEndDate: joinEndDateMillis, joinMessage: self.gameDetailModel?.data?.settings?.joinMessage, gender: genderSelected,teams:self.gameDetailModel?.data?.settings?.playedFor ?? true)
        
        var jsonSettings:String?
        
        do {
            
            let encodedData = try JSONEncoder().encode(settings)
            jsonSettings = String(data: encodedData,encoding: .utf8)
            
        }catch let error{
            debugPrint(error)
            
        }
        
        APIManager.shared.request(with: GameEndPoint.createPickupGames(title: ^txtFieldGameTitle?.text, date: gameDate, time: self.btnTime?.titleLabel?.text , lat: self.latitude, lng: self.longitude, address: self.btnSelectLocation.title(for: .normal), fieldId: self.fieldId ?? "", isPrivate: privateGame, description: self.txtViewAboutGame.text, price: txtFieldPrice.text, minAge: minAge1, maxAge: maxAge1, fieldType: fieldTypeId , matchType: matchTypeId, playersNeeded: txtFieldNoOfPlayer.text, position: nil , coverPic: dictOfImageJson , duration : slotDuration == "" ? txtFieldDuration.text : slotDuration , _id : gameId == "" ? (isGameEdit ? self.gameDetailModel?.data?._id : nil) : gameId , offset: dateOffset.toString, standByEnabled: false, currencyId: self.currencyId, showContact: switchIsCallsEnabled, paymentType: isSTCPaySelected ? "stcPay" : ^freeSelected ? "free" : "cash", enableGLive: self.enableGlive == nil ? nil : ^self.enableGlive ? "true" : "false", disableGLive: isGliveSelectedInOrderSummary, settings: jsonSettings, pinned: nil,premium: premium,fieldSize: nil,gameType: nil, captainVsCaptain: "false"), completion:  { [weak self] (response) in
            
            self?.btnPost.isUserInteractionEnabled = true
            
            switch response {
            
            case .success(let responseValue):
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                guard let response = responseValue  as? CreatePickupGamesModal else {return}
                guard let model = response.data else {return}
                
                guard let isGameEdit = self?.isGameEdit else {return}
                guard let isFromMyBooking = self?.isFromMyBooking else {return}
                guard let invitePeople = self?.invitePeople else {return}
                
                // Post Notification to refresh MyGame Screen
                NotificationCenter.default.post(name: .refreshMyGameScreen , object: nil , userInfo: nil)
                
                self?.gameId = ^model._id
                
                if isGameEdit {
                    
                    if isGoToSettings{
                        
                        self?.GoToSettings(model: response)
                        
                    }else{
                        
                      /*  if self?.isFromDiscover == true {
                            guard let vcs = self?.navigationController?.viewControllers else {
                                self?.navigationController?.popViewController(animated: true)
                                return
                            }
                            for v in vcs {
                                if v is DiscoverFieldsGamesViewController {
                                    
                                    if let vc = v as? DiscoverFieldsGamesViewController {
                                        vc.gamesVc.apiGameListCallWithRouter()
                                    }
                                    
                                    self?.navigationController?.popToViewController(v, animated: true)
                                    self?.openSuccessOfEdit()
                                }
                            }
                        } else {
                            self?.popVC(to: LMRootViewController.self)
                            self?.openSuccessOfEdit()
                        }*/
                        
                        if self?.isFromDiscover == true {

                            if let nav = self?.navigationController {

                                // 🔹 PUSH FLOW
                                if let targetVC = nav.viewControllers.first(
                                    where: { $0 is DiscoverFieldsGamesViewController }
                                ) as? DiscoverFieldsGamesViewController {

                                    targetVC.gamesVc.apiGameListCallWithRouter()

                                    self?.dismissAllPresented {
                                        nav.popToViewController(targetVC, animated: true)
                                        self?.openSuccessOfEdit()
                                    }

                                } else {

                                    self?.dismissAllPresented {
                                        nav.popViewController(animated: true)
                                        self?.openSuccessOfEdit()
                                    }
                                }

                            } else {

                                // 🔹 PRESENT FLOW
                                self?.dismissAllPresented {
                                    self?.openSuccessOfEdit()
                                }
                            }

                        } else {

                            if let nav = self?.navigationController {

                                // 🔹 PUSH FLOW → ROOT
                                self?.dismissAllPresented {
                                    nav.popToRootViewController(animated: true)
                                    self?.openSuccessOfEdit()
                                }

                            } else {

                                // 🔹 PRESENT FLOW
                                self?.dismissAllPresented {
                                    self?.openSuccessOfEdit()
                                }
                            }
                        }

                        
                    }
                    
                } else {
                    
                    if isFromMyBooking {
                        self?.delegate?.updatedBookingFieldData(createPickupModal : response.data)
                    } //update My Booking Home Data
                    //Add Glive Payment Flow
                    if model.enableGLive && ^self?.isGliveSelectedInOrderSummary && !(^self?.isGlivePageActionDone){
                        
                        self?.payForGLive(fieldData: response, invitePeople: invitePeople, isFromMyGamePlaceHolder: self?.isFromMyGamePlaceHolder ?? false, isFromMyBooking: isFromMyBooking,isGoToSettings: isGoToSettings)
                        
                    } else {
                        
                        if isGoToSettings{
                            
                            self?.GoToSettings(model: response)
                            
                        }else{
                            
                            self?.GoToBackAfterPost(gameData: response.data2)
                        }
                        
                        //                        self?.invitePeopleFlow(fieldData: response, invitePeople: invitePeople)
                    }
                }
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
    func dismissAllPresented(_ completion: @escaping () -> Void) {
        if let rootVC = getRootViewController() {
            rootVC.dismiss(animated: true, completion: completion)
        } else {
            completion()
        }
    }
    
    func getRootViewController() -> UIViewController? {
        if #available(iOS 13.0, *) {
            return UIApplication.shared
                .connectedScenes
                .compactMap { $0 as? UIWindowScene }
                .flatMap { $0.windows }
                .first { $0.isKeyWindow }?
                .rootViewController
        } else {
            return UIApplication.shared.keyWindow?.rootViewController
        }
    }
    
    @IBAction func actionGender(_ sender: UIButton) {
        if ^self.isGameEdit{
            if isAnyPlayerJoined{
                return
            }
        }
        buttonGenderCollection.forEach { (senderl) in
            senderl.backgroundColor = UIColor(hexString: "#333333")
            senderl.isSelected = false
            if sender == senderl {
                senderl.isSelected = true
                senderl.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            }
            
        }
    }
    
}

//MARK:- Delegates
extension CreateTryoutDetailViewController{
    
    override func getSelectedArr(_ selectedArr: [Any]!) {
        
        selectedTags = selectedArr as? [LanguageHandlerString] ?? []
     
    }

}

extension CreateTryoutDetailViewController:CountryPickerDelegate{
    
    func countryPicker(_ picker: CountryPicker, didSelectCountry country: CountryObj) {
        
        
        if (country.name == "All".localized){
            
            let allCountryObject = Country(countryCode: "all", phoneExtension: "all")
            pickedNationality = allCountryObject
            textFieldNationality.text = L102Language.isRTL ? country.nameArabic : country.name

            
        }else{
            
            if (isAnyPlayerJoined && gameDetailModel?.data?.settings?.nationality != country.iso){
                // we are not allowing player to change another country
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "There are joined players, cannot edit the nationality".localized, type: .info)

                return
            }
            
            let country1 = Country.countryBy(countryCode: country.iso)
            pickedNationality = country1
            textFieldNationality.text = L102Language.isRTL ? country.nameArabic : country.name

        }
        
    }
}
