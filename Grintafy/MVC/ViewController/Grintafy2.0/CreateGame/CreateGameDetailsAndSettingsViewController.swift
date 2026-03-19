//
//  CreateGameDetailsAndSettingsViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 28/02/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import IBAnimatable
import IQKeyboardManagerSwift

enum ENUM_GENDER_TYPE_FROM_SERVER:String{
    case both = "mixed"
    case male = "male"
    case female = "female"
    
    var getTextToDisplay:String{
        
        switch self {
        case .both:
            return "Mix".localized
        case .male:
            return "Male".localized
        case .female:
            return "Female".localized
        }
        
    }
    
    var getTag:Int{
        
        switch self {
        case .male:
            return 0
        case .female:
            return 1
        case .both:
            return 2
        }
        
    }
    
    
    var getIconToDisplay:UIImage?{
        
        switch self {
        case .both:
            return AppMode.isDarkMode ? UIImage(named: "ic_both_light") : UIImage(named: "ic_both_dark")
        case .male:
            return AppMode.isDarkMode ? UIImage(named: "ic_male_light") : UIImage(named: "ic_male_dark")
        case .female:
            return AppMode.isDarkMode ? UIImage(named: "ic_female_light") : UIImage(named: "ic_female_dark")
        }
        
    }
}

enum ENUM_GAME_TYPE_FROM_SERVER:String{
    case amateur = "amateur"
    case intermediate = "intermediate"
    case pro = "pro"
 
    var getTag:Int{
        
        switch self {
        case .amateur:
            return 0
        case .intermediate:
            return 1
        case .pro:
            return 2
        }
        
    }

}

class CreateGameDetailsAndSettingsViewController: CreateGameViewController {
    
  /*  func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        
        // Construct a regular expression pattern to match WhatsApp links and whatsapp.com links
        let pattern = "(?i)https?://(?:[wW]{3}\\.)?whatsapp\\.com/|https?://wa\\.me/\\d+|https?://api\\.whatsapp\\.com/send/\\?phone"
        let regex = try! NSRegularExpression(pattern: pattern, options: [])
        let pattern1 = "(?i)https://chat.whatsapp.com/[a-zA-Z0-9]+%7C(?i)https://wa.me/[a-zA-Z0-9]+"
        let regex1 = try! NSRegularExpression(pattern: pattern1, options: [])

        
        
        let newText = (textView.text as NSString).replacingCharacters(in: range, with: text)
   
        if newText.contains("whatsapp"){
            //   lblDescriptionError?.text = "".localized
            lblDescriptionError?.isHidden = false
            lblDescriptionError?.text = "Whatsapp link is not allowed to be added in the description.".localized
            return false
        }else{
            lblDescriptionError?.isHidden = true
        }
                
        if textView == txtViewAboutGame{
            let numberOfChars = newText.count
            return numberOfChars < 280
        }
        
        // Check if the new text matches the WhatsApp link pattern
        if regex.firstMatch(in: newText, options: [], range: NSMakeRange(0, newText.count)) != nil || regex1.firstMatch(in: newText, options: [], range: NSMakeRange(0, newText.count)) != nil  {
            // Reject the input by returning false
            return false
        }
        
        return true
        
    }*/
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        
        let pattern = "(?i)https?://(?:[wW]{3}\\.)?whatsapp\\.com/|https?://wa\\.me/\\d+|https?://api\\.whatsapp\\.com/send/\\?phone"
        let regex = try! NSRegularExpression(pattern: pattern, options: [])
        let pattern1 = "(?i)https://chat.whatsapp.com/[a-zA-Z0-9]+%7C(?i)https://wa.me/[a-zA-Z0-9]+"
        let regex1 = try! NSRegularExpression(pattern: pattern1, options: [])

        let currentText = textView.text ?? ""
        guard let stringRange = Range(range, in: currentText) else { return false }
        let newText = currentText.replacingCharacters(in: stringRange, with: text)

        // Block "whatsapp" keyword
        if newText.lowercased().contains("whatsapp") {
            lblDescriptionError?.isHidden = false
            lblDescriptionError?.text = "Whatsapp link is not allowed to be added in the description.".localized
            return false
        } else {
            lblDescriptionError?.isHidden = true
        }

        // Check digit count (max 5 allowed)
        let digitCount = newText.filter { $0.isNumber }.count
        if digitCount > 5 {
            //showDigitLimitAlertForTextView()
            lblDescriptionError?.isHidden = false
            lblDescriptionError?.text = "You can not enter more than 5 numbers in game description".localized

            return false
        }else{
            lblDescriptionError?.isHidden = true
        }

        // Character limit for specific textView
        if textView == txtViewAboutGame {
            let numberOfChars = newText.count
            return numberOfChars < 280
        }

        // Block matching WhatsApp link patterns
        if regex.firstMatch(in: newText, options: [], range: NSMakeRange(0, newText.count)) != nil ||
            regex1.firstMatch(in: newText, options: [], range: NSMakeRange(0, newText.count)) != nil {
            return false
        }

        return true
    }
    
    //MARK: - Outlets

    @IBOutlet weak var switchCaptainVsCaptain: UISwitchCustom!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var lblDescriptionError: UILabel!
    @IBOutlet weak var lblConditions: AnimatableLabel!
    @IBOutlet weak var lblTerm: AnimatableLabel!
    @IBOutlet weak var btnCancelGame: UIButton!
    @IBOutlet weak var parentAgreeTerms: UIView!
    @IBOutlet weak var lblGrintafyPlusPinGame: UILabel!
    @IBOutlet var lblGrintafyPlusCoverPhoto: UILabel!
    @IBOutlet weak var textFieldFieldSize: ACFloatingTextfield!
    @IBOutlet weak var textFieldLocation: ACFloatingTextfield!
    @IBOutlet weak var btnContinue: UIButton!
    @IBOutlet weak var switchStandBy: UISwitchCustom!
    @IBOutlet weak var imageViewPremiumPinGame: UIImageView!
    @IBOutlet weak var lblTermsLabel: UILabel!
    @IBOutlet weak var btnAgreeTerms: CheckBox!
    @IBOutlet weak var btnDelete: UIButton!
    @IBOutlet weak var btnEdit: UIButton!
    @IBOutlet weak var lblUploadedImageName: LabelTitle!
    @IBOutlet weak var stackViewUploadImage: UIStackView!
    @IBOutlet weak var btnChangeImage: UIButton!
    @IBOutlet weak var btnUploadImage: UIButton!
    @IBOutlet weak var parentGenderTypeButtons: UIStackView!
    @IBOutlet weak var parentGameTypeButtons: UIStackView!
    @IBOutlet weak var parentPaymentTypeButtons: UIStackView!
    @IBOutlet weak var textFieldTime: ACFloatingTextfield!
    @IBOutlet weak var textFieldDate: ACFloatingTextfield!
    @IBOutlet weak var lblSubTitleCaptainVSCaptain: UILabel!
    @IBOutlet weak var lblGrantifyPlus: UILabel!
    @IBOutlet weak var btnFieldSize: UIButton!
    @IBOutlet weak var btnTypeField: UIButton!
    @IBOutlet weak var btnTypeMatch: UIButton!
    
    @IBOutlet weak var lblAgeGroupp: UILabel!
    @IBOutlet weak var lblGameGenderr: UILabel!
    @IBOutlet weak var lblSelectGameLevell: UILabel!
    @IBOutlet weak var lblPaymenttypee: UILabel!
    @IBOutlet weak var lblGameCreateTitle: UILabel!
    @IBOutlet weak var switchNewPinGame: UISwitchCustom!
    
    @IBOutlet weak var stackViewTermsEnglish: UIStackView!
    @IBOutlet weak var stackViewTermsArabic: UIStackView!
    @IBOutlet weak var lblArabicTerms: AnimatableLabel!
    
    @IBOutlet weak var btnCash: AnimatableButton!
    @IBOutlet weak var btnOnline: AnimatableButton!
    
    @IBOutlet weak var viewPaymentSection: UIView!
    
    var coverImageCurrentIterateIndex = 0
    var selectedGameType:String?
    var selectedGender:String?
    var payOnlineVlaue = true
    var nearByInviteCreate = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        UserDefaults.standard.removeObject(forKey: "backScrenn")
        UserDefaults.standard.synchronize()
        scrollView.isHidden = true
        setCoverImageUI(isUploaded: false)
        lblGrintafyPlusPinGame?.text = "Subscribe to Grintafy+ to pin your games".localized
//        lblDescriptionError?.text = "".localized
//        initialSetup(shouldLoad: true)
        lblDescriptionError?.textAlignment = L102Language.isRTL ? .right : .left
        
        if L102Language.isRTL{
            stackViewTermsEnglish?.isHidden = true
            stackViewTermsArabic?.isHidden = false
        }else{
            stackViewTermsEnglish?.isHidden = false
            stackViewTermsArabic?.isHidden = true
        }
        
        IQKeyboardManager.shared.enable = true
        let userData = UserSingleton.shared.loggedInUser?.data
        if let city = gamePlayData?.citiesForHidePaymentOptions{
            if gamePlayData?.showPaymentOptions == false && city.contains(userData?.city?._id ?? ""){
                viewPaymentSection?.isHidden = true
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        let backScrenn = UserDefaults.standard.value(forKey: "backScrenn") as? Bool
        if backScrenn == true{
            UserDefaults.standard.removeObject(forKey: "backScrenn")
            UserDefaults.standard.synchronize()
            UserDefaults.standard.set(true, forKey: "changeFixtureTab")
            UserDefaults.standard.synchronize()
            self.popVC()
        }
        print("test")
    }
    
    override func setUpTheme() {
        
        
    }
    
    func setCoverImageUI(isUploaded:Bool){
        
        if UserSingleton.shared.isGrintafyPlus{
                        
            stackViewUploadImage.isHidden = isUploaded
            lblGrintafyPlusCoverPhoto.isHidden = true
            //uploaded image name and edit section
            lblUploadedImageName.superview?.isHidden = !isUploaded
            btnEdit.superview?.superview?.isHidden = !isUploaded
            
        }else{
            
            stackViewUploadImage.isHidden = isUploaded
            lblGrintafyPlusCoverPhoto.isHidden = false
            //uploaded image name and edit section
            lblUploadedImageName.superview?.isHidden = !isUploaded
            btnEdit.superview?.superview?.isHidden = !isUploaded
            
        }

    }
   
    func openTerms() {
        
        let termVC = StoryboardScene.SideMenu.termsOfServiceViewController.instantiate()
        termVC.isFromLogin = true
        self.pushVC(termVC)

    }
    
    override func initialSetup(shouldLoad: Bool) {
        
        lblTerm.addTapGesture { _ in
            self.openTerms()
            
        }
        
        lblArabicTerms.addTapGesture { _ in
            self.openTerms()
            
        }
        
        lblConditions.addTapGesture { _ in
            
            self.openTerms()
        }

        txtViewAboutGame?.delegate = self
        self.setPinGameUI()
        
        ez.runThisAfterDelay(seconds: 0.5) {
            
            self.scrollView.isHidden = false
            setup()
            
        }
        
        func setup(){
            
            
            btnAgreeTerms.isChecked = isStcGameEdit
            
            switchNewPinGame?.isHidden = !UserSingleton.shared.canPinGame
            imageViewPremiumPinGame.isHidden = !switchNewPinGame.isHidden
            
            imageViewPremiumPinGame.addTapGesture { _ in
                if ((UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .dreamer) && UserSingleton.shared.isGrintafyPlusAvail){
//                    sender.isOn = false
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.pinGame
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
            }

            lblGrintafyPlusPinGame?.isHidden = UserSingleton.shared.canPinGame
            lblGrintafyPlusCoverPhoto?.isHidden = UserSingleton.shared.isGrintafyPlus
            
            didTapGenderType(parentGenderTypeButtons.subviews.first as! UIButton)
            didTapSelectGameType(parentGameTypeButtons.subviews.first as! UIButton)
            
            
            self.selectedGameType = "amateur"
            self.selectedGender = "male"
            
            if (isDefaultOnlineGame){
                
                didTapPaymentSelectionType(parentPaymentTypeButtons.subviews.first as! UIButton) //online
                
            }else{
                
                didTapPaymentSelectionType(parentPaymentTypeButtons.subviews.last as! UIButton) //cash
                
            }
            
            
            //        lblTitle?.text = isGameEdit ? "Edit Game".localized : "Create Game".localized
            txtFieldGameTitle?.delegate = self
            self.isAnyPlayerJoined = ^gameDetailModel?.data?.joinedPositionNew?.count > 0 || ^self.gameDetailModel?.data?.paymentPending?.count > 0
            parentGameTypeButtons?.isUserInteractionEnabled = !isAnyPlayerJoined
            //Uncomment to hide online payment option on tryout
            viewPaymentOption?.isHidden = false //UserSingleton.isClubAccount;
            
            switchIsCallsEnabled?.isOn = true
            switchStandBy?.isOn = false
            if shouldLoad{
                //                self.apiPositionListing()
                self.apiGetMatchAndFieldType()
            }
            txtFieldNoOfPlayer?.text =  ^(Arrays.noOfPlayers.get()[14] )
            showFieldName(from: "")
            
            
            if (sliderAge?.handleImage != nil){
                
                if (^sliderAge?.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    sliderAge?.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
            sliderAge?.delegate = self
            sliderAge?.isUserInteractionEnabled = !isAnyPlayerJoined
            sliderAge?.alpha = isAnyPlayerJoined ? 0.3 : 1
            lblJoinedErrorMessage?.isHidden = !isAnyPlayerJoined
            txtFieldDuration?.delegate = self
            
            
            lblSelectedAgeRange?.text =  L102Language.isRTL == true ? "\(self.maxAge) - \(self.minAge)": "\(self.minAge) - \(self.maxAge)"
            
            NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .bookAFieldNotificationKey, object: nil)
            
            self.textFieldDate?.text = L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormat.rawValue) : Date().dateToString(format: Keys.dateFormat.rawValue)
            //        self.btnDate?.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
            //        gameDateEnglish = Date().dateToString(format: Keys.dateFormatWithDay.rawValue)
            
            textFieldTime.text = Date().dateToString(format: "h:mm a").lowercased()
            //        self.btnTime?.setTitle(Date().dateToString(format: "h:mm a").lowercased(), for: .normal)
            
            self.selectedTime = Date().dateToString(format: "h:mm a").lowercased()
            self.choosenDate = Date().dateToString(format: "yyyy-MM-dd").lowercased()
            
            
            if isFromMyBooking {
                
                textFieldLocation.text = ^bookingData?.fieldAddress
                
                
                self.txtFieldType?.text = L102Language.isRTL ?  bookingData?.fieldType?.ar : bookingData?.fieldType?.en
                self.fieldTypeId = bookingData?.fieldType?._id
                showFieldName(from: ^bookingData?.fieldName)
                
                self.textFieldDate.text = bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormat.rawValue, locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                //            self.btnDate?.setTitle(bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue), for: .normal)
                
                textFieldTime.text = bookingData?.time?.lowercased()
                //            self.btnTime?.setTitle(bookingData?.time?.lowercased(), for: .normal)
                
                self.selectedTime = ^bookingData?.time
                
                let gDate = ^bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormat.rawValue , locale:Keys.localeEN.rawValue).stringToDate(format: "dd/MM/yyyy, EEE")
                self.choosenDate = gDate.dateToString(format: "yyyy-MM-dd").lowercased()
                
                self.longitude  = bookingData?.fieldLocation?[0]
                self.latitude   = bookingData?.fieldLocation?[1]
                self.fieldId    = bookingData?.fieldId
                self.txtFieldDuration.text = bookingData?.duration?.replacingOccurrences(of: "string.hrs".localized , with: "")
                
                self.toggleUserInteraction([btnDate , btnTime  ,btnSelectLocation , btnFieldDuration], [txtFieldDuration , txtFieldType,textFieldFieldSize], isEnable: false)
                
                self.lblInfoCopyPrevoiusData?.isHidden = true
                self.switchGetPrevoiusData?.isHidden = true
                self.switchGetPrevoiusData.superview?.isHidden = true
                self.heightFromAbove?.constant = 16.0
                self.isGliveSelectedInOrderSummary = ^bookingData?.gliveEnabled
                self.isGlivePageActionDone = false
            }
            
            self.btnContinue.setTitle("Next Step".localized, for: .normal)
            
            
            let switchCaptainVSCaptainEnabled = switchCaptainVsCaptain.isOn ? "true" : "false"
            
            if switchCaptainVSCaptainEnabled == "true"{
                txtFieldNoOfPlayer?.text =  ^(Arrays.noOfCaptainPlayers.get()[2])
                txtFieldNoOfPlayer?.placeholder = "Number of Players per Team".localized
            }else{
                txtFieldNoOfPlayer?.text =  ^(Arrays.noOfPlayers.get()[14])
                txtFieldNoOfPlayer?.placeholder = "Number of Players Needed".localized
            }
            
            if isGameEdit {
                
                self.btnCancelGame.isHidden = false
                self.btnContinue.setTitle("Save".localized, for: .normal)
                self.preFillGameData()
                self.lblInfoCopyPrevoiusData?.isHidden = true
                self.switchGetPrevoiusData?.isHidden = true
                self.switchGetPrevoiusData.superview?.isHidden = true
                self.heightFromAbove?.constant = 16.0
                self.lblGameCreateTitle?.text = "Edit Game".localized
                self.switchCaptainVsCaptain?.isUserInteractionEnabled = !isAnyPlayerJoined
            }
            
            
            
            // Semantic check for App on Language basic
            if L102Language.isRTL {
                lblJoinedErrorMessage?.textAlignment = .right
                lblPaymentAlert?.textAlignment = .right
                switchIsPrivate?.semanticContentAttribute = .forceRightToLeft
                switchIsCallsEnabled?.semanticContentAttribute = .forceRightToLeft
                switchGetPrevoiusData?.semanticContentAttribute = .forceRightToLeft
                switchIsPrivate?.semanticContentAttribute = .forceRightToLeft
                switchStandBy?.semanticContentAttribute = .forceRightToLeft
                txtFieldDuration.textAlignment = .left
                txtViewAboutGame?.textAlignment = .right
                txtFieldName?.textAlignment = .right
                lblAgeGroup?.textAlignment = .right
                lblSelectRequirements?.textAlignment = .right
                lblPrivateGame?.textAlignment = .right
                lblEnableCalls?.textAlignment = .right
                lblShowStandby?.textAlignment = .right
                textFieldDate?.textAlignment = .right
                textFieldTime?.textAlignment = .right
                btnDate?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                btnTime?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                btnTypeField?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                btnTypeMatch?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                txtFieldDuration?.textAlignment = .right
                txtFieldNoOfPlayer?.textAlignment = .right
                self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice])
                btnSelectLocation?.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
                textFieldLocation.textAlignment = L102Language.isRTL ? .right : .left
                btnFieldSize.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration])
                lblGrintafyPlusPinGame?.textAlignment = .right
//                txtMatchType?.textAlignment = .right
//                txtFieldType?.textAlignment = .right
                txtMatchType.textAlignment = L102Language.isRTL ? .right : .left
                txtFieldType.textAlignment = L102Language.isRTL ? .right : .left
                txtMatchType.labelPlaceholder?.textAlignment = L102Language.isRTL ? .right : .left
                txtFieldType.labelPlaceholder?.textAlignment = L102Language.isRTL ? .right : .left
                lblSubTitleCaptainVSCaptain?.textAlignment = .right
                textFieldFieldSize?.textAlignment = .right
                lblGameGenderr.textAlignment = .right
                lblSelectGameLevell.textAlignment = .right
                lblAgeGroupp.textAlignment = .right
                lblPaymenttypee.textAlignment = .right
                textFieldAgeGroupTo.textAlignment = .right
                textFieldAgeGroupFrom.textAlignment = .right
                lblConditions.textAlignment = .right
            } else {
                lblConditions.textAlignment = .left
                textFieldAgeGroupTo.textAlignment = .left
                textFieldAgeGroupFrom.textAlignment = .left
                lblGameGenderr.textAlignment = .left
                lblSelectGameLevell.textAlignment = .left
                lblAgeGroupp.textAlignment = .left
                lblPaymenttypee.textAlignment = .left
                btnFieldSize.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                btnTypeMatch?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                btnDate?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                btnTime?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
                txtFieldDuration?.textAlignment = .left
                txtFieldNoOfPlayer?.textAlignment = .left
                textFieldFieldSize?.textAlignment = .left
                textFieldDate?.textAlignment = .left
                textFieldTime?.textAlignment = .left
                btnDate?.titleLabel?.textAlignment = .left
                btnTime?.titleLabel?.textAlignment = .left
                lblGrintafyPlusPinGame?.textAlignment = .left
                lblSubTitleCaptainVSCaptain?.textAlignment = .left
                lblJoinedErrorMessage?.textAlignment = .left
                lblPaymentAlert?.textAlignment = .left
                switchIsPrivate?.semanticContentAttribute = .forceLeftToRight
                switchIsPrivate?.semanticContentAttribute = .forceLeftToRight
                switchIsCallsEnabled?.semanticContentAttribute = .forceLeftToRight
                switchGetPrevoiusData?.semanticContentAttribute = .forceLeftToRight
                switchStandBy?.semanticContentAttribute = .forceLeftToRight
                lblPrivateGame?.textAlignment = .left
                lblEnableCalls?.textAlignment = .left
                lblShowStandby?.textAlignment = .left
                txtViewAboutGame?.textAlignment = .left
                txtFieldDuration?.textAlignment = .left
                textFieldLocation.textAlignment = .left
//                txtFieldType?.textAlignment = .left
//                txtMatchType?.textAlignment = .left
                txtMatchType.textAlignment = L102Language.isRTL ? .right : .left
                txtFieldType.textAlignment = L102Language.isRTL ? .right : .left
                
                txtMatchType.labelPlaceholder?.textAlignment = L102Language.isRTL ? .right : .left
                txtFieldType.labelPlaceholder?.textAlignment = L102Language.isRTL ? .right : .left

                self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice])
                
                self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration])
                
            }
            
            let isPermissionToEdit = !canSelectSTCPay
            
            if (isStcGameEdit && isPermissionToEdit) || (isAnyPlayerJoined){
                
                setStcPaySelection(isDisabled: true)
                
            }
            
        }
        
    }
    
    override func setStcPaySelection(isDisabled: Bool) {
        
        txtfieldPaymentType?.isUserInteractionEnabled = !isDisabled
        txtFieldPrice?.isUserInteractionEnabled = !(isStcGameEdit && isDisabled && ^gameDetailModel?.data?.joinedPositionNew?.count > 0)
        txfCurrency?.isUserInteractionEnabled = !(isStcGameEdit && isDisabled)
        btnPaymentSelection?.isUserInteractionEnabled = !(isStcGameEdit && isDisabled)
        btnPaymentType?.isUserInteractionEnabled = !isDisabled
        
        setPaymentTypeEnabled(isEnable: !isDisabled)
        
        if isDisabled{
            
            btnPaymentSelection?.borderColor = btnPaymentSelection?.borderColor?.withAlphaComponent(0.5)
            btnDropDownArrow?.alpha = 0.5
            
            lblPaymentType?.textColor = lblPaymentType?.textColor.withAlphaComponent(0.5)
            
        }
        
        
        let tag = ^btnCollectionsPaymentMethod?.first(where: {^$0.isSelected})?.tag
        
        switch (ENUM_PAYMENT_METHOD.init(rawValue:tag) ?? .cash){
            
        case .free:
            
            txtFieldPrice?.alpha = 0.5
            txtFieldPrice?.isUserInteractionEnabled = false
            
        default:
            
            if isDisabled && isStcGameEdit && ^gameDetailModel?.data?.joinedPositionNew?.count > 0{
                
                lblCurrency?.textColor = lblCurrency.textColor.withAlphaComponent(0.5)
                txtFieldPrice?.textColor = txtFieldPrice.textColor?.withAlphaComponent(0.5)
                txtFieldPrice?.isUserInteractionEnabled = false
            }
            
        }
    }
    
    override func setPaymentTypeEnabled(isEnable:Bool){
        
        parentPaymentTypeButtons.subviews.forEach { view in
            view.isUserInteractionEnabled = isEnable ? true : false
            view.alpha = isEnable ? 1 : 0.5
        }

        lblPaymentAlert?.isHidden = isEnable == false
    }
    
    override func preFillGameData() {
        
        //calls enabled switch
        self.switchIsCallsEnabled?.isOn = ^self.gameDetailModel?.data?.showContact
        self.switchCaptainVsCaptain?.isOn = ^self.gameDetailModel?.data?.captainVsCaptain

        
        //private switch
        if let value = self.gameDetailModel?.data?.isPrivate {
            self.isPrivate = value ? "true" : "false"
            self.switchIsPrivate?.setOn(value, animated: false)
        }
        
        //standby switch
        self.switchStandBy?.isOn = ^gameDetailModel?.data?.standByEnable
        
        if (UserSingleton.shared.canPinGame){
            self.switchNewPinGame.isOn = ^gameDetailModel?.data?.pinned
        }
        
        //cover image
        if let original = self.gameDetailModel?.data?.coverPic?.original {
            if original != ""{
                self.imgCoverPhoto?.loadImageWithUrl(with: URL(string: original) , completed: nil)
//                imgCamera.image = nil
//                btnUploadCoverImg.setTitle("", for: .normal)
                self.setGameImageDict(original: ^gameDetailModel?.data?.coverPic?.original, thumbnail: ^gameDetailModel?.data?.coverPic?.thumbnail)
            }
            
        }
        
        setCoverImageUI(isUploaded: false)
        
        //game title
        self.txtFieldGameTitle?.text = self.gameDetailModel?.data?.title
        
        //description
        self.txtViewAboutGame.text = self.gameDetailModel?.data?.description
        
        //location and field
        self.fieldId = self.gameDetailModel?.data?.fieldId
        showFieldName(from: ^gameDetailModel?.data?.fieldName)
        self.textFieldLocation.text = ^self.gameDetailModel?.data?.address
        self.latitude  = gameDetailModel?.data?.location?[1]
        self.longitude = gameDetailModel?.data?.location?[0]
        
        
        //date and time

        if (isGameEdit){
            
            if self.gameDetailModel?.data?.date == nil{
                self.choosenDate = Date().dateToString(format: "yyyy-MM-dd").lowercased()
            }
            
            let gDate = ^self.gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormat.rawValue , locale:Keys.localeEN.rawValue).stringToDate(format: Keys.dateFormat.rawValue)
            self.choosenDate = gDate.dateToString(format: "yyyy-MM-dd").lowercased()
            
            self.textFieldDate.text = ^self.gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormat.rawValue, locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            if self.gameDetailModel?.data?.captainVsCaptain == true{
                
                let playerNeededCount = (self.gameDetailModel?.data?.playersNeeded ?? 0) / 2
                
                self.txtFieldNoOfPlayer?.text = playerNeededCount.toString//self.gameDetailModel?.data?.teamSize?.toString
                txtFieldNoOfPlayer?.placeholder = "Number of Players per Team".localized
            }else{
                self.txtFieldNoOfPlayer?.text = self.gameDetailModel?.data?.playersNeeded?.toString
                self.txtFieldNoOfPlayer?.placeholder = "Number of Players Needed".localized
            }
        }else{
            
            self.textFieldDate.text = L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormat.rawValue) : Date().dateToString(format: Keys.dateFormat.rawValue)
            
            if self.gameDetailModel?.data?.captainVsCaptain == true{
                
                let playerNeededCount = (self.gameDetailModel?.data?.playersNeeded ?? 0) / 2
                
                self.txtFieldNoOfPlayer?.text = playerNeededCount.toString//self.gameDetailModel?.data?.teamSize?.toString
                txtFieldNoOfPlayer?.placeholder = "Number of Players per Team".localized
            }else{
                self.txtFieldNoOfPlayer?.text = self.gameDetailModel?.data?.playersNeeded?.toString
                self.txtFieldNoOfPlayer?.placeholder = "Number of Players Needed".localized
            }
            
            
//            self.txtFieldNoOfPlayer?.text = self.gameDetailModel?.data?.playersNeeded?.toString
//            self.txtFieldNoOfPlayer?.placeholder = "Number of Players Needed".localized
            
//            let switchCaptainVSCaptainEnabled = switchCaptainVsCaptain.isOn ? "true" : "false"
//            
//            if switchCaptainVSCaptainEnabled == "true"{
//                txtFieldNoOfPlayer?.text =  ^(Arrays.noOfCaptainPlayers.get()[14])
//                txtFieldNoOfPlayer?.placeholder = "Number of Players per Team".localized
//            }else{
//                txtFieldNoOfPlayer?.text =  ^(Arrays.noOfPlayers.get()[14])
//                txtFieldNoOfPlayer?.placeholder = "Number of Players Needed".localized
//            }


        }
        
        self.textFieldTime.text = ^self.gameDetailModel?.data?.time?.lowercased()
        
        let time = self.gameDetailModel?.data?.time?.stringToDate(format: "h:mm a")
        self.selectedTime = time?.dateToString(format: "h:mm a").lowercased()
        


        
        //duration
        self.txtFieldDuration.text = ^gameDetailModel?.data?.duration?.replacingOccurrences(of: "string.hrs".localized , with: "")
        
        //players needed
        
        //field type
        self.fieldTypeId = self.gameDetailModel?.data?.fieldType?._id
        self.txtFieldType?.text =  L102Language.isRTL ? self.gameDetailModel?.data?.fieldType?.ar : self.gameDetailModel?.data?.fieldType?.en
        
        //match type
        self.matchTypeId = self.gameDetailModel?.data?.matchType?._id
        self.txtMatchType?.text = L102Language.isRTL ? self.gameDetailModel?.data?.matchType?.ar : self.gameDetailModel?.data?.matchType?.en
                
        //field size
        self.fieldSizeId = self.gameDetailModel?.data?.fieldSize?._id
        self.textFieldFieldSize.text = L102Language.isRTL ? self.gameDetailModel?.data?.fieldSize?.ar : self.gameDetailModel?.data?.fieldSize?.en
        
        //age group
        self.setPreFilledAge(minAge: self.gameDetailModel?.data?.minAge ?? 8 , maxAge: self.gameDetailModel?.data?.maxAge ?? 60)
        
        //gender
        var tagOfSelectedGender = ^ENUM_GENDER_TYPE_FROM_SERVER(rawValue: ^self.gameDetailModel?.data?.settings?.gender)?.getTag
        if let foundedGender = parentGenderTypeButtons.subviews.first(where: {$0.tag == tagOfSelectedGender}){
            didTapGenderType(foundedGender as! UIButton)
        }
        
        //gametype
        var tagOfSelectedGameType = ^ENUM_GAME_TYPE_FROM_SERVER(rawValue: ^self.gameDetailModel?.data?.gameType)?.getTag
        if let foundedGender = parentGameTypeButtons.subviews.first(where: {$0.tag == tagOfSelectedGameType}){
            didTapSelectGameType(foundedGender as! UIButton)
        }
        
        //payment type
        var isOnline = self.gameDetailModel?.data?.paymentType == "stcPay"
        if (isOnline){
            btnAgreeTerms.isSelected = true
            self.didTapPaymentSelectionType(parentPaymentTypeButtons.subviews.first as! UIButton)
        }else{
            self.didTapPaymentSelectionType(parentPaymentTypeButtons.subviews.last as! UIButton)
        }
        
       // self.switchCaptainVsCaptain?.isOn = ((txtFieldNoOfPlayer?.text =  ^(Arrays.noOfCaptainPlayers.get()[14])) != nil)
        
 
        
        //price and currency
      //  self.lblCurrency.text =  L102Language.isRTL ? (self.gameDetailModel?.data?.currencyId?.nameAr) : (self.gameDetailModel?.data?.currencyId?.nameEn)
        
        
        if self.gameDetailModel?.data?.currencyId?.nameEn == "SAR"{
            let textFont = UIFont(name: "CircularStd-Book", size: 14) ?? UIFont.systemFont(ofSize: 14)
            self.lblCurrency?.attributedText = NSAttributedString.withTextAndIcon(
              text: "",
              icon: "\u{e900}",
              textFont: textFont,
              iconSize: 14,
              textColor: UIColor(hexString: "42C55A"),
              textLast: ""
            )
        }else{
            self.lblCurrency.text =  L102Language.isRTL ? (self.gameDetailModel?.data?.currencyId?.nameAr) : (self.gameDetailModel?.data?.currencyId?.nameEn)
        }
        
        
        
        self.currencyId = self.gameDetailModel?.data?.currencyId?._id
        self.txtFieldPrice.text = self.gameDetailModel?.data?.price?.toString
        

        self.toggleUserInteraction([btnTime , btnDate, self.btnFieldDuration], [txtFieldType , txtFieldDuration], isEnable: true)

        if ^gameDetailModel?.data?.isField {
            self.toggleUserInteraction([btnDate , btnTime , btnFieldDuration ], [txtFieldDuration , txtFieldType], isEnable: false)
        }

        
    }
    
     override func setPreFilledAge (minAge : Int , maxAge : Int) {
        
        self.minAge = minAge
        self.maxAge = maxAge
        
//        lblSelectedAgeRange?.text = L102Language.isRTL ? "\(maxAge) - \(minAge)" : "\(minAge) - \(maxAge)"
         self.textFieldAgeGroupTo.text = maxAge.toString()
         self.textFieldAgeGroupFrom.text = minAge.toString()
        
//        sliderAge?.selectedMinValue = CGFloat(minAge)
//        sliderAge?.selectedMaxValue = CGFloat(maxAge)
//        sliderAge?.refresh()
    }
    
    override func onIsStcPayEnabled() {
        super.onIsStcPayEnabled()
        
        parentAgreeTerms.isHidden = !isSTCPaySelected
        
    }
    
    // setGameImageDict
   override func setGameImageDict(original : String? , thumbnail : String?) {
       
       self.dictCoverImage["original"]  = ^original
       self.dictCoverImage["thumbnail"] = ^thumbnail
       var isSelfUploaded = ^(self.arrCoverPics?.contains(where: {$0.original == ^original}))
       self.setCoverImageUI(isUploaded: !isSelfUploaded)
    }
    
    //MARK: - Delegate from Already Book A Field For This Game
   override func actionMyBookingsData(myBookingFieldData : GetMyBookingsData? ){
        
        guard let latitude = myBookingFieldData?.fieldLocation?[1] , let longitude = myBookingFieldData?.fieldLocation?[0] else {return}
        
        self.toggleUserInteraction([btnTime , btnDate  ,btnFieldType], [txtFieldType , txtFieldDuration], isEnable: false)

        self.textFieldLocation.text = ^myBookingFieldData?.fieldAddress
         
        self.textFieldDate.text = myBookingFieldData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if let slot = myBookingFieldData?.duration {
            self.slotDuration = slot
        }
        
        imgCoverPhoto?.loadImageWithUrl(with: URL.init(string: ^myBookingFieldData?.fieldImage?.original), placeholderImage: nil, options: []) { (image, erro, valueType, ur) in
        }
        
        setGameImageDict(original: ^myBookingFieldData?.fieldImage?.original, thumbnail: ^myBookingFieldData?.fieldImage?.thumbnail)
        
        showFieldName(from: ^myBookingFieldData?.fieldName)
        
        //        if /myBookingFieldData?.fieldName != "" {
        //
        //            self.constHeightFieldName.constant = 72
        //            self.txtFieldName.text = /myBookingFieldData?.fieldName
        //        }else {
        //            self.constHeightFieldName.constant = 0
        //        }
//        self.btnTime?.setTitle(myBookingFieldData?.time?.lowercased(), for: .normal)
        self.textFieldTime.text = myBookingFieldData?.time?.lowercased()
        
        self.selectedTime = myBookingFieldData?.time?.lowercased()
        
        let gDate = myBookingFieldData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue , locale:Keys.localeEN.rawValue).stringToDate(format: "dd/MM/yyyy, EEE")
        self.choosenDate = gDate?.dateToString(format: "yyyy-MM-dd").lowercased()
        
        self.txtFieldType?.text = L102Language.isRTL ?  myBookingFieldData?.fieldType?.ar?.capitalized :  myBookingFieldData?.fieldType?.en?.capitalized
        self.fieldTypeId = myBookingFieldData?.fieldType?._id
        self.txtFieldDuration.text = myBookingFieldData?.duration?.replacingOccurrences(of: "string.hrs".localized , with: "")
        
        self.fieldId = myBookingFieldData?.fieldId
        
        if isGameEdit{
            self.enableGlive = ^myBookingFieldData?.gLiveExists && ^myBookingFieldData?.enableGLive
        }else{
            self.enableGlive = nil
        }
        
        self.isGliveSelectedInOrderSummary = ^myBookingFieldData?.gLiveExists && ^myBookingFieldData?.enableGLive
        self.isGlivePageActionDone = false
        self.latitude  = Double(latitude)
        self.longitude = Double(longitude)
        self.lblInfoCopyPrevoiusData?.isHidden = true
        self.switchGetPrevoiusData?.isHidden = true
        self.switchGetPrevoiusData?.superview?.isHidden = true
        self.heightFromAbove?.constant = 16.0
        
        
    }
    
    override func Validate() -> Valid {
        
        let location = self.textFieldLocation.text?.trimmed() == "" ? nil : self.textFieldLocation.text
        
        if (^txtFieldGameTitle?.text?.trim()).isEmpty{
            txtFieldGameTitle.showErrorWithText(errorText: "alert.enterTitle".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtFieldGameTitle.superview?.frame.origin.y)!), animated: true)

            return .failure("")
        }
        else if (^txtViewAboutGame?.text?.trimmed()).isEmpty {
            lblDescriptionError.isHidden = false
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtViewAboutGame.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
            
        else if (^location).isEmpty{
            lblDescriptionError.isHidden = true
            txtFieldGameTitle.hideError()

            self.textFieldLocation.showErrorWithText(errorText: "PleaseEnterLocation".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (textFieldLocation.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        
        else if (^textFieldDate.text?.trimmed().isEmpty){
            lblDescriptionError.isHidden = true
            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()

            
            self.textFieldDate.showErrorWithText(errorText: "Please select date".localized)
            if (^textFieldTime.text?.trimmed().isEmpty){
                self.textFieldDate.showErrorWithText(errorText: "Please select time".localized)
            }
            scrollView.setContentOffset(CGPoint(x: 0, y: (textFieldDate.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        
        
        else if (^txtFieldDuration.text?.trimmed()).isEmpty {
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            
            self.txtFieldDuration.showErrorWithText(errorText: ^UserSingleton.isClubAccount ? "Tryout duration can't be empty".localized : L102Language.isRTL ? "الرجاء إدخال المدة" : "Please enter game duration".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtFieldDuration.superview?.frame.origin.y)!), animated: true)

            return .failure("")
        }
        else if ^(txtFieldNoOfPlayer.text?.trimmed())?.isEmpty{
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()

            
            txtFieldNoOfPlayer.showErrorWithText(errorText: "alert.choosePlayersNeeded".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtFieldNoOfPlayer.superview?.frame.origin.y)!), animated: true)

            return .failure("")
        }
        else if (^txtFieldType.text?.trimmed().isEmpty){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            
            txtFieldType.showErrorWithText(errorText: "PleaseEnterFieldType".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtFieldType.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if (^txtMatchType.text?.trimmed().isEmpty){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            txtFieldType.hideError()
            
            txtMatchType.showErrorWithText(errorText: "PleaseEnterMatchType".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtMatchType.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if (^textFieldFieldSize.text?.trimmed().isEmpty){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            txtFieldType.hideError()
            txtMatchType.hideError()
            
            textFieldFieldSize.showErrorWithText(errorText: "Please select field size".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (textFieldFieldSize.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if (^textFieldAgeGroupFrom.text?.trimmed().isEmpty){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            txtFieldType.hideError()
            txtMatchType.hideError()
            textFieldFieldSize.hideError()
            
            textFieldAgeGroupFrom.showErrorWithText(errorText: "Age cannot be less than 8".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (textFieldAgeGroupFrom.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if !(^textFieldAgeGroupFrom.text?.trimmed().toInt() >= 8 && ^textFieldAgeGroupFrom.text?.trimmed().toInt() <= 60){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            txtFieldType.hideError()
            txtMatchType.hideError()
            textFieldFieldSize.hideError()
            
            textFieldAgeGroupFrom.showErrorWithText(errorText: "Age cannot be less than 8".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (textFieldAgeGroupFrom.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if (^textFieldAgeGroupTo.text?.trimmed().isEmpty){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            txtFieldType.hideError()
            txtMatchType.hideError()
            textFieldFieldSize.hideError()
            textFieldAgeGroupFrom.hideError()
            
            textFieldAgeGroupTo.showErrorWithText(errorText: "Age cannot be more than 60".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (textFieldAgeGroupTo.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if !(^textFieldAgeGroupTo.text?.trimmed().toInt() > ^textFieldAgeGroupFrom.text?.trimmed().toInt() && ^textFieldAgeGroupTo.text?.trimmed().toInt() <= 60){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            txtFieldType.hideError()
            txtMatchType.hideError()
            textFieldFieldSize.hideError()
            textFieldAgeGroupFrom.hideError()
            
            textFieldAgeGroupTo.showErrorWithText(errorText: "Age group is not valid".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (textFieldAgeGroupTo.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if (^txtFieldPrice.text?.trimmed().isEmpty){
            lblDescriptionError.isHidden = true

            textFieldLocation.hideError()
            txtFieldGameTitle.hideError()
            textFieldDate.hideError()
            textFieldTime.hideError()
            txtFieldDuration.hideError()
            txtFieldNoOfPlayer.hideError()
            txtFieldType.hideError()
            txtMatchType.hideError()
            textFieldFieldSize.hideError()
            textFieldAgeGroupFrom.hideError()
            textFieldAgeGroupTo.hideError()

            
            txtFieldPrice.showErrorWithText(errorText: "alert.enterPrice".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtFieldPrice.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        else if (^txtFieldPrice.text?.trimmed().toDouble() == 0.0 && isSTCPaySelected){
            
            
            txtFieldPrice.showErrorWithText(errorText: L102Language.isRTL ? "لا يمكن ان يكون مبلغ التمرين 0  ريال" : "STC Game price cannot be 0 , please enter price again".localized)
            scrollView.setContentOffset(CGPoint(x: 0, y: (txtFieldPrice.superview?.frame.origin.y)!), animated: true)
            return .failure("")
        }
        lblDescriptionError.isHidden = true

        textFieldLocation.hideError()
        txtFieldGameTitle.hideError()
        textFieldDate.hideError()
        textFieldTime.hideError()
        txtFieldDuration.hideError()
        txtFieldNoOfPlayer.hideError()
        txtFieldType.hideError()
        txtMatchType.hideError()
        textFieldFieldSize.hideError()
        textFieldAgeGroupFrom.hideError()
        textFieldAgeGroupTo.hideError()
        txtFieldPrice.hideError()
        
        if (!btnAgreeTerms.isChecked && isSTCPaySelected){
            
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please agree terms and conditions to continue".localized, type: .info)
            
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Please agree terms and conditions to continue".localized , type: .info)
            
            
            
            return .failure("Please agree terms and conditions to continue".localized)
        }
        
        return .success

    }
    
   override func validateGameData(isGoToSettings:Bool = false) {
        
           
           print("\(^choosenDate) \(^selectedTime)")
           
           let date = "\(^choosenDate) \(^selectedTime)".stringToDate(format:"yyyy-MM-dd h:mm a")
           let value = Validate()
           
           switch value {
               
           case .success:
               
               if ^selectedDate?.isTimeLessThan12Noon {
                   
                   let stringWithTime = "timeLimitAlert".localizeWithFormat(arguments: (^self.btnTime?.titleLabel?.text))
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
//               Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
               return
               
           }
           
        
    }
    
    @IBAction func didTapContinue(_ sender: UIButton) {
        
        invitePeople = true
    //    if payOnlineVlaue == false{
          //  if UserSingleton.shared.menuModal?.gPlusForCashGame == true{
        if gamePlayData?.gPlusForGame == true{
                if UserSingleton.shared.isGrintafyPlus == false /*|| UserSingleton.shared.menuModal?.packageEnum == .dreamer*/  {
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.cashSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
                
              /*  if UserSingleton.shared.menuModal?.packageEnum == .organizer || UserSingleton.shared.isGrintafyPlus {
                    validateGameData(isGoToSettings: false)
                    return
                }else{
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.cashSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }*/

            }
    //    }
        validateGameData(isGoToSettings: false)
    }
    
    @IBAction func didTapCancelGame(_ sender: UIButton) {
        
        actionCancelGame()
        
    }
    
    @IBAction func didTapChangeImage(_ sender: UIButton) {
        
        coverImageCurrentIterateIndex += 1
        
        if (coverImageCurrentIterateIndex >= ^arrCoverPics?.count){
         coverImageCurrentIterateIndex = 0
        }
        imgCoverPhoto?.backgroundColor = .clear
        if let url = URL(string: ^arrCoverPics?[coverImageCurrentIterateIndex].original){
            imgCoverPhoto.loadImageWithUrl(with: url)
            
            self.setGameImageDict(original: ^self.arrCoverPics?[^self.coverImageCurrentIterateIndex].original, thumbnail: ^self.arrCoverPics?[^self.coverImageCurrentIterateIndex].thumbnail)
        }
        
    }
    
    @IBAction func didTapUploadImage(_ sender: UIButton) {
        
        
        if ((UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .dreamer) && UserSingleton.shared.isGrintafyPlusAvail){
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.uploadImages
            ez.topMostVC?.present(vc, animated: false)
            return
            
        }
        
        if (UserSingleton.shared.isGrintafyPlus){
            
            self.view.endEditing(true)
            
            ez.runThisInMainThread {
                
                CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = true
                
                CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: {[weak self] (img , _ , _, videoUrl) in
                    
                    self?.imgCoverPhoto?.image = img
                    self?.setCoverImageUI(isUploaded: true)
                    self?.apiUploadImageOrVideo(img: img)
                    
                }) {}
            }
            
        }
        
    }
    
    
    @IBAction func btnDeleteImage(_ sender: UIButton) {
        
        if let original = self.arrCoverPics?.first?.original {
            
            if original != ""{
                
                self.imgCoverPhoto?.loadImageWithUrl(with: URL(string: original) , completed: nil)
                self.setGameImageDict(original: original, thumbnail: ^self.arrCoverPics?.first?.thumbnail)
                self.dictCoverImage = [:]
                
            }
            
        }
        
    }
    
    @IBAction func didTapEditImage(_ sender: UIButton) {
        
        if (UserSingleton.shared.isGrintafyPlus){
            
            self.view.endEditing(true)
            
            ez.runThisInMainThread {
                
                CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = true
                
                CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: {[weak self] (img , _ , _, videoUrl) in
                    
                    self?.imgCoverPhoto?.image = img
                    self?.setCoverImageUI(isUploaded: true)
                    self?.apiUploadImageOrVideo(img: img)
                    
                }) {}
            }
            
        }
    }
    
    @IBAction override func actionCurrencyPicker(_ sender: UIButton) {
        
        if isSTCPaySelected{
            return
        }
        
        guard let arrCurrency = self.arrCurrencies else {return}
        
        var  arr = [String]()
        if  L102Language.isRTL {
            arr = arrCurrency.compactMap{($0.nameAr)}
        }
        else{
            arr = arrCurrency.compactMap{($0.nameEn)}
        }
        
        txfCurrency.inputView = self.pickerView
        txfCurrency.becomeFirstResponder()
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: arr , columns: 1, aSelectedStringBlock: {[weak self] (index , item) in
            
            if let val = item as? String{
                //self?.lblCurrency.text = val
                if val == "SAR" || val == "ريال سعودي"{
                    let textFont = UIFont(name: "CircularStd-Book", size: 14) ?? UIFont.systemFont(ofSize: 14)
                    self?.lblCurrency?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 14,
                      textColor: UIColor(hexString: "42C55A"),
                      textLast: ""
                    )
                }else{
                    self?.lblCurrency.text = val
                }
                
                
                
                self?.currencyId = arrCurrency[index]._id
            }
            
        })
        
    }
    
    @IBAction override func actionGameDuration(_ sender: Any) {
        
        if txtFieldDuration.isUserInteractionEnabled {
            self.configurePickerViewsPlayer(array : Arrays.gameDuration.get() , textField : txtFieldDuration)
        }
    }
    
    @IBAction override func actionBtnSelectLocation(_ sender: UIButton) {
        
        self.view.endEditing(true)
        
        if isFromMyBooking {
            
        }else {
            
            UtilityFunctions.showActionSheetWithStringButtons(buttons: Arrays.chooseLocationOptionsTitle.get()) { [weak self](buttonTitle) in
                
                let arr  = Arrays.chooseLocationOptionsTitle.get()
                
                if(buttonTitle == arr[0]) {
                    
                    ez.runThisInMainThread {
                        
                        guard let vc = R.storyboard.pickupGame.checkInPlacePickerViewController() else{return}
                        vc.delegate = self
                        ez.topMostVC?.presentVC(vc)
                        
                        
                        //                        if let self = self{
                        //                            guard let btnTime = self.btnTime else {return}
                        //                            guard let btnDate = self.btnDate else {return}
                        //                            guard let btnSelectLocation = self.btnSelectLocation else {return}
                        //                            guard let txtFieldType = self.txtFieldType else {return}
                        //                            guard let txtFieldDuration = self.txtFieldDuration else {return}
                        //
                        //
                        //                            Utility.shared.getPlacePicker {[weak self](coordinates, address, name, _,_,_) in
                        //
                        //                                self?.longitude = Double(coordinates.longitude)
                        //                                self?.latitude = Double(coordinates.latitude)
                        //                                self?.showFieldName(from: "")
                        //                                //                            self?.constHeightFieldName.constant = 0
                        //                                //                            self?.txtFieldName.text = ""
                        //                                sender.setTitleColor(.black , for: .normal)
                        //                                self?.btnSelectLocation.setTitle("\(/address)", for: .normal)
                        //                                self?.fieldId = nil
                        //                                self?.toggleUserInteraction([btnTime , btnDate ], [txtFieldType , txtFieldDuration], isEnable: /name != "" )
                        //
                        //                            }
                        //                        }
                        
                    }
                }
                else if(buttonTitle == arr[1]) {
                    
                    let bookFieldForThisGameVC = StoryboardScene.PickupGame.bookFieldForThisGameViewController.instantiate()
                    bookFieldForThisGameVC.delegate = self
                    self?.pushVC(bookFieldForThisGameVC)
                }
                else if(buttonTitle == arr[2]) {
                    
                    UserDefaults.standard.set(true, forKey: "isPickUpGame")
                    
                    if (UserSingleton.shared.isShowFieldsInDiscover){
                        let vc = StoryboardScene.BookAField.initialScene.instantiate()
                        vc.isFromDiscoverTab = false
                        vc.isFromPickup = true
                        self?.pushVC(vc)
                    }else{
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Fields in your country are currently unavailable".localized, type: .info)
                        
                    }
                }
            }
        }
    }

    
    @IBAction func didTapNoOfPlayers(_ sender: UIButton) {
        
        if !(^UserSingleton.shared.loggedInUser?.data?.clubAccount){
            let switchCaptainVSCaptainEnabled = switchCaptainVsCaptain.isOn ? "true" : "false"
            
            if switchCaptainVSCaptainEnabled == "true"{
                self.configurePickerViewsPlayer(array : Arrays.noOfCaptainPlayers.get() , textField : txtFieldNoOfPlayer)
            }else{
                self.configurePickerViewsPlayer(array : Arrays.noOfPlayers.get() , textField : txtFieldNoOfPlayer)
            }
        }else{
            
            txtFieldNoOfPlayer.becomeFirstResponder()
        }
    }
    
    @IBAction func didTapFieldSize(_ sender: UIButton) {
        
        self.index = sender.tag
        
        if isFromMyBooking {} else{
            
            guard let arrFieldSize = self.arrFieldSize else {return }
            
            if arrFieldSize.count != 0 && ^textFieldFieldSize.isUserInteractionEnabled{
                self.configurePickerViews(array : arrFieldSize , textField : textFieldFieldSize)
            }
            
        }
        
    }
    
    @IBAction func didTapFieldType(_ sender: UIButton) {
        
        self.index = sender.tag
        
        if isFromMyBooking {} else{
            
            guard let arrFieldType = self.arrFieldType else {return }
            
            if arrFieldType.count != 0 && ^txtFieldType.isUserInteractionEnabled{
                self.configurePickerViews(array : arrFieldType , textField : txtFieldType)
            }
            
        }
    }
    
    @IBAction func didTapMatchType(_ sender: UIButton) {
        
        self.index = sender.tag
        
        if self.arrMatchType?.count != 0 {
            
            guard let arrMatchType = self.arrMatchType else {return}
            self.configurePickerViews(array : arrMatchType , textField : txtMatchType)
        }
    }
    
    @IBAction func didTapSelectDateAndTime(_ sender: UIButton) {
//        if (isAnyPlayerJoined){
//            return
//        }
        
        if isFromMyBooking {
            
            
        }else {
            
            showDatePicker(sender: sender, pickerTitle: "pickerTitle.selectDate".localized, type: DateTimePickerMode.date.get())
            
        }
        
    }
    
    
    @IBAction func didTapSwitchPinGame(_ sender: UISwitch) {

        if ((UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .dreamer) && UserSingleton.shared.isGrintafyPlusAvail){
            
            sender.isOn = false

            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.pinGame
            ez.topMostVC?.present(vc, animated: false)
            return
            
        }
        
    }
    
    @IBAction func didTapGenderType(_ sender: UIButton) {
        
        if (isAnyPlayerJoined){
            return
        }
        
        parentGenderTypeButtons.subviews.forEach { view in
            view.backgroundColor = UIColor(hexString: "#333333")
            (view as? UIButton)?.isSelected = false
        }
        
        sender.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        sender.isSelected = true
        
       // selectedGender = ^ENUM_GENDER_TYPE_FROM_UI(rawValue: ^sender.titleLabel?.text)?.getServerType
        
        if sender.tag == 0 {
            self.selectedGender = "male"
        }else  if sender.tag == 1 {
            self.selectedGender = "female"
        }else{
            self.selectedGender = "mixed"
        }
        
    }
    
    @IBAction func didTapSelectGameType(_ sender: UIButton) {
        
        parentGameTypeButtons.subviews.forEach { view in
            view.backgroundColor = UIColor(hexString: "#333333")
            (view as? UIButton)?.isSelected = false
        }
        
        sender.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        sender.isSelected = true
        
        if sender.tag == 0 {
            self.selectedGameType = "amateur"
        }else  if sender.tag == 0 {
            self.selectedGameType = "intermediate"
        }else{
            self.selectedGameType = "pro"
        }
        
      //  self.selectedGameType = sender.titleLabel?.text?.lowercased()
    }
    
    @IBAction func didTapPaymentSelectionType(_ sender: UIButton) {
        
        parentPaymentTypeButtons.subviews.forEach { view in
            view.backgroundColor = UIColor(hexString: "#333333")
            (view as? UIButton)?.isSelected = false
        }
        
        sender.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        sender.isSelected = true
        
        if sender.tag == 0 {
            payOnlineVlaue = false
        }else{
            payOnlineVlaue = true
        }
        
        lblPaymentAlert?.isHidden = !(sender.tag == 1 && !canSelectSTCPay)
        
        if (!(/lblPaymentAlert?.isHidden)){
            setPaymentAlertText()
        }
        
        var index = sender.tag
        index = !canSelectSTCPay && index == 1 ? 0 : index
        
        self.isSTCPaySelected = index == 1
        
//        self.viewPaymentMethods.isHidden = self.isSTCPaySelected == false //use to display which payment gateway supported if user selected online payment
        
        self.view.endEditing(true)

    }
    
    @IBAction func didTapGetPreviousGameData(_ sender: UISwitch) {
        if sender.isOn{
            self.getPreviousCreatedGameData()
        }
        else{
            self.resetFieldsData()
        }
    }
    
    @IBAction func didTapCaptainVsCaptain(_ sender: UISwitchCustom) {
        if sender.isOn{
            txtFieldNoOfPlayer?.text =  ^(Arrays.noOfCaptainPlayers.get()[2])
            txtFieldNoOfPlayer?.placeholder = "Number of Players per Team".localized//"Number of Players Needed".localized

        }else{
            txtFieldNoOfPlayer?.text =  ^(Arrays.noOfPlayers.get()[14])
            txtFieldNoOfPlayer?.placeholder = "Number of Players Needed".localized

        }
        
       // sender.isOn = !sender.isOn
    }
    
    
    @IBAction func didTapAgreeTerms(_ sender: UIButton) {
        
        sender.isSelected = !sender.isSelected
        
    }
    
    func actionCancelGame() {
        
        let isGameFull = ^self.gameDetailModel?.data?.playersNeeded == ^self.gameDetailModel?.data?.joinedPositionNew?.count
        let isAnyPlayerJoied = ^self.gameDetailModel?.data?.joinedPositionNew?.count > 0
        let isStcGame = ^self.gameDetailModel?.data?.isStcPay
        
        let gameFullMsg = "All players have paid, Are you sure you want to cancel the game?".localized
        let playerPaidMsg = "Some player have paid. Are you sure you want to cancel?".localized
        
        let msg = ^self.gameDetailModel?.data?.tryOut ? ("Are you sure you want to cancel this Tryout?".localized) : (L102Language.isRTL ?  "هل أنت متأكد من إلغاء التمرين ؟" : "alert.cancelGameEvent".localized)
        
      
        if isStcGame{
            
            UtilityFunctions.show(alert: Alert.alert.getLocalised() , message: isGameFull ? gameFullMsg : isAnyPlayerJoied ? playerPaidMsg : msg , buttonText: "alertTitle.ok".localized) { [weak self] in
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.selectReason
                vc.cancelReasonType = .games
                vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
                    
                    let reason = selectedReason?._id != nil ? ^selectedReason?._id : text
                    
                    self?.apiCancelGame(router: GameEndPoint.cancelEvent(gameId: ^self?.gameDetailModel?.data?._id, reason: reason))
                    
                }
                
                self?.presentVC(vc)
                
                
            }
            
        }else{
            
            UtilityFunctions.show(alert: Alert.alert.getLocalised() , message: msg , buttonText: "alertTitle.ok".localized) { [weak self] in
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.selectReason
                vc.cancelReasonType = .games
                vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
                    
                    let reason = selectedReason?._id != nil ? ^selectedReason?._id : text
                    
                    self?.apiCancelGame(router: GameEndPoint.cancelEvent(gameId: ^self?.gameDetailModel?.data?._id, reason: reason))
                    
                }
                
                self?.presentVC(vc)
                
            }
        }
    }
    
    //MARK: - api's Common
    func apiCancelGame(router : Router,isPayment:Bool = false,paymentSuccessMessage:String = "",transaction:TransactionData? = nil) {
        
        APIManager.shared.request(with: router , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                
                Alerts.shared.show( alert : Alert.success.getLocalised() , message : "EventHasBeenCancelled".localized , type : .info)
                self?.popVC()
                UserDefaults.standard.setValue(true, forKey: "screenBackCancel")
                UserDefaults.standard.synchronize()
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)

            }
                
            }, loader: true)
    }

    
    func resetFieldsData() {
        
        //calls enabled switch
        self.switchIsCallsEnabled?.isOn = true
        
        //private switch
        self.switchIsPrivate.isOn = false
        self.isPrivate = "false"
        
        //standby switch
        self.switchStandBy?.isOn = false
        
        //cover image
        if let original = self.arrCoverPics?.first?.original {
            if original != ""{
                self.imgCoverPhoto?.loadImageWithUrl(with: URL(string: original) , completed: nil)
                self.setGameImageDict(original: original, thumbnail: ^self.arrCoverPics?.first?.thumbnail)
                self.dictCoverImage = [:]
            }
            
        }
        
        //game title
        self.txtFieldGameTitle?.text = ""
        
        //description
        self.txtViewAboutGame.text = ""
        
        //location and field
        self.fieldId = nil
        showFieldName(from: "")
        self.textFieldLocation.text = ""
        self.latitude  = nil
        self.longitude = nil
        
        
        //date and time
        self.selectedTime = Date().dateToString(format: "h:mm a").lowercased()
        self.choosenDate = Date().dateToString(format: "yyyy-MM-dd").lowercased()
        self.textFieldDate.text = L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormat.rawValue) : Date().dateToString(format: Keys.dateFormat.rawValue)
        self.textFieldTime.text = Date().dateToString(format: "h:mm a").lowercased()
        
        //duration
        self.txtFieldDuration.text = ""
        
        //players needed
        
        //field type
        self.fieldTypeId = ^arrFieldType?[0]._id
        self.txtFieldType?.text = L102Language.isRTL ? arrFieldType?[0].ar :   arrFieldType?[0].en
        
        //match type
        self.matchTypeId = ^arrMatchType?[0]._id
        self.txtMatchType?.text = L102Language.isRTL ? arrMatchType?[0].ar : arrMatchType?[0].en
                
        //field size
        self.fieldSizeId = ^arrFieldSize?[0]._id
        self.textFieldFieldSize.text = L102Language.isRTL ? arrFieldSize?[0].ar : arrFieldSize?[0].en
        
        //age group
        self.setPreFilledAge(minAge: 8 , maxAge: 60)
        
        //gender
        didTapGenderType(parentGenderTypeButtons.subviews.first as! UIButton)
        
        //gametype
        didTapSelectGameType(parentGameTypeButtons.subviews.first as! UIButton)

        //payment type
        self.didTapPaymentSelectionType(parentPaymentTypeButtons.subviews.first as! UIButton)
        
        //price and currency
        self.lblCurrency.text = "string.SAR".localized
        self.currencyId = nil
        self.txtFieldPrice.text = ""

        self.gameDetailModel = nil
    }
    
    func getPreviousCreatedGameData() {
        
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
                self?.gameDetailModel = response
                
                //this check is added because
                //suppose if user previous was premium and his game was pinned
                //but when he was no premium and try to copy previous game
                //then automatically pinned should not be true
                //so setting here false
                if (UserSingleton.shared.canPinGame == false){
                    self?.gameDetailModel?.data?.pinned = false
                }
                
                self?.preFillGameData()
                
            case .failure(let err):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^err.0 , type: .info)
                
            }
        }, loader: true)
        
        
    }
  
    
    override func getCurrency(){
        APIManager.shared.request(with: HomeEndPoint.getCurrency, completion: {[weak self] (response) in
            switch response {
            case .success(let responseValue):
                guard let response = responseValue  as? CurrencyModel else {return}
                self?.arrCurrencies = response.data?.currencies
                self?.arrFieldSize = response.data?.fieldSizes ?? []
                self?.arrCoverPics = response.data?.coverPics ?? []
                
                if(^self?.arrFieldSize?.count > 0 ) && !(^self?.isGameEdit){
                    
                    self?.textFieldFieldSize?.text =  L102Language.isRTL ? self?.arrFieldSize?[0].ar :   self?.arrFieldSize?[0].en
                    self?.fieldSizeId = ^self?.arrFieldSize?[0]._id
                    
                }
                
                if let url = URL(string: ^self?.arrCoverPics?[^self?.coverImageCurrentIterateIndex].original){
                    
                    self?.imgCoverPhoto.loadImageWithUrl(with: url)
                    self?.setGameImageDict(original: ^self?.arrCoverPics?[^self?.coverImageCurrentIterateIndex].original, thumbnail: ^self?.arrCoverPics?[^self?.coverImageCurrentIterateIndex].thumbnail)
                }
                
                if ^self?.isGameEdit {
                    
                    
                    return
                }
                
                
                self?.currencyId = ^self?.arrCurrencies?.first?._id
                
                if  L102Language.isRTL {
                    
                    //self?.lblCurrency.text = ^self?.arrCurrencies?.first?.nameAr
                    if ^self?.arrCurrencies?.first?.nameEn == "SAR"{
                        let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                        self?.lblCurrency?.attributedText = NSAttributedString.withTextAndIcon(
                          text: "",
                          icon: "\u{e900}",
                          textFont: textFont,
                          iconSize: 12,
                          textColor: UIColor(hexString: "42C55A"),
                          textLast: ""
                        )
                    }else{
                        self?.lblCurrency.text = ^self?.arrCurrencies?.first?.nameAr
                    }
                    
                    
                }
                else{
                    
                    if ^self?.arrCurrencies?.first?.nameEn == "SAR"{
                        let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                        self?.lblCurrency?.attributedText = NSAttributedString.withTextAndIcon(
                          text: "",
                          icon: "\u{e900}",
                          textFont: textFont,
                          iconSize: 12,
                          textColor: UIColor(hexString: "42C55A"),
                          textLast: ""
                        )
                    }else{
                        self?.lblCurrency.text = ^self?.arrCurrencies?.first?.nameEn
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    override func apiCreatePickupGames(_ isGoToSettings:Bool = false) {
        
        btnContinue?.isUserInteractionEnabled = false
        var dictOfImageJson : String?
        
        if dictCoverImage.count != 0 {
            dictOfImageJson = self.toJSON(dict: self.dictCoverImage)
        }
        
        //        guard let date = (self.btnDate.titleLabel?.text)?.stringToDateWithFormat(format : Keys.dateFormatWithDay.rawValue).millisecondsSince1970 else {return}
        let date = "\(^choosenDate) \(^selectedTime)".stringToDate(format:"yyyy-MM-dd h:mm a").millisecondsSince1970
//        guard let date = (self.btnDate.titleLabel?.text)?.stringToDateWithFormatWithLocale(format: Keys.dateFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue).millisecondsSince1970 else {
//
//            btnContinue.isUserInteractionEnabled = true
//
//            return} // change
        
        let finalDate = date //+ Double(NSTimeZone.local.secondsFromGMT() * 1000)
        let gameDate = finalDate.abs.toString
   
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        let privateGame:String = ((self.gameDetailModel?.data?.isPrivate ?? false) ? "true" : "false")
        
        let privateGamed:String = switchIsPrivate.isOn ? "true" : "false"

        
        let minAge1 = ^self.textFieldAgeGroupFrom.text?.toInt()//self.gameDetailModel?.data?.minAge ?? 8
        let maxAge1 = ^self.textFieldAgeGroupTo.text?.toInt()
        
        var standBy = switchStandBy?.isOn //((self.gameDetailModel?.data?.standByEnable ?? (isSTCPaySelected ? false : true)) ? true : false)
        
        if payOnlineVlaue == true {
            standBy = false
        }
        
        
        
        let switchIsCallsEnabled = switchIsCallsEnabled.isOn ? "true" : "false" //((self.gameDetailModel?.data?.showContact ?? true) ? "true" : "false")
        let settings = Settings(gender: self.selectedGender, yob: nil)
        let switchCaptainVSCaptainEnabled = switchCaptainVsCaptain.isOn ? "true" : "false"
        let pinned = UserSingleton.shared.canPinGame ? switchNewPinGame.isOn : false
        
        var jsonSettings:String?
        do {
            let encodedData = try JSONEncoder().encode(settings)
            jsonSettings = String(data: encodedData,encoding: .utf8)
        }catch let error{
            debugPrint(error)
        }
        
        
        APIManager.shared.request(with: GameEndPoint.createPickupGames(title: ^txtFieldGameTitle?.text, date: gameDate, time: self.textFieldTime.text , lat: self.latitude, lng: self.longitude, address: ^self.textFieldLocation.text, fieldId: self.fieldId ?? "", isPrivate: privateGamed, description: self.txtViewAboutGame.text, price: txtFieldPrice.text, minAge: Double(minAge1), maxAge: Double(maxAge1), fieldType: fieldTypeId , matchType: matchTypeId, playersNeeded: txtFieldNoOfPlayer.text, position: "[]" , coverPic: dictOfImageJson , duration : slotDuration == "" ? txtFieldDuration.text : slotDuration , _id : gameId == "" ? (isGameEdit ? self.gameDetailModel?.data?._id : nil) : gameId , offset: dateOffset.toString, standByEnabled: standBy, currencyId: self.currencyId, showContact: switchIsCallsEnabled, paymentType: isSTCPaySelected ? "stcPay" : "cash", enableGLive: self.enableGlive == nil ? nil : ^self.enableGlive ? "true" : "false", disableGLive: isGliveSelectedInOrderSummary, settings: jsonSettings, pinned: pinned, premium: nil,fieldSize: fieldSizeId,gameType: selectedGameType,captainVsCaptain: switchCaptainVSCaptainEnabled), completion:  { [weak self] (response) in
            
            self?.btnContinue.isUserInteractionEnabled = true
            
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
                    
                    if self?.isFromDiscover == true {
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
                        UserDefaults.standard.setValue(true, forKey: "screenBackCancel")
                        UserDefaults.standard.synchronize()
                        NotificationCenter.default.post(name: Notification.Name("NotificationupdateDataIdentifier"), object: nil)
                        self?.openSuccessOfEdit()
                    }
                    
                } else {
                    
                    if isFromMyBooking {
                        
                        self?.delegate?.updatedBookingFieldData(createPickupModal : response.data)
                        
                    } //update My Booking Home Data
                    
                    //Add Glive Payment Flow
                    if model.enableGLive && ^self?.isGliveSelectedInOrderSummary && !(^self?.isGlivePageActionDone){
                        
                        self?.payForGLive(fieldData: response, invitePeople: invitePeople, isFromMyGamePlaceHolder: self?.isFromMyGamePlaceHolder ?? false, isFromMyBooking: isFromMyBooking,isGoToSettings: isGoToSettings)
                        
                    } else {

                        self?.invitePeopleFlow(fieldData: response, invitePeople: invitePeople,gameData: response.data2)
                        
                    }
                }
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
    //MARK: - Invite People Flow
    func invitePeopleFlow(fieldData response: CreatePickupGamesModal, invitePeople:Bool,gameData:GameDetailData?) {
        
        guard let model = response.data else { return }
        
        if invitePeople {
            
            if let id = model._id {
                self.gameId = id
            }
            
            let vc = StoryboardScene.CreateGame.invitePlayersTOViewController.instantiate()
            vc.gameData = ((gameId : model._id , thumbnailURL : model.coverPic?.thumbnail))
            vc.createPickupModal = response.data
            vc.gameDetailData = gameData
            vc.inviteData = (title :  response.data?.title , date : response.data?.date , time : response.data?.time)
            vc.isFromGamePickUp = true
            vc.isFromSettings = true
            vc.isFromDiscover = self.isFromDiscover
            vc.isFromMyGamePlaceHolder = self.isFromMyGamePlaceHolder
            vc.isFromMyBooking = self.isFromMyBooking
            vc.comeFrom = .createGame
            vc.nearByInvite = nearByInviteCreate
//            vc.clouserBack = {
//                self.popVC()
//            }
            vc.clouserBack = {[self] value in
                if value == true{
                    nearByInviteCreate = true
                }
            }
            
            self.pushVC(vc)
            
        } else {
            
            GoToBackAfterPost()
            
        }
    }
    
    override func GoToBackAfterPost(){
        
        if self.isFromMyGamePlaceHolder == false {
            
            if let viewControllers: [UIViewController] = (self.navigationController?.viewControllers){
                
                _ = self.navigationController?.popToViewController(viewControllers[viewControllers.count - (isFromMyBooking ? 3 : 2)], animated: true);
                
            }else{
                
                if self.navigationController?.isModal == true {
                    self.navigationController?.dismiss(animated: false, completion: nil)
                }
                
                self.popVC(to: LMRootViewController.self)
                
            }
            
        } else {
            
            if self.navigationController?.isModal == true {
                
                self.navigationController?.dismiss(animated: false, completion: nil)
                
            }
            
            self.popVC(to: LMRootViewController.self)
        }
        
        ez.runThisAfterDelay(seconds: 1.5 , after: {
            
            let vc = StoryboardScene.CreateGame.gameCreationSuccessViewController.instantiate()
            ez.topMostVC?.presentVC(vc)
            
        })
        
    }
    
   override func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        
        print(address)
        guard let btnTime = self.btnTime else {return}
        guard let btnDate = self.btnDate else {return}
        guard let btnSelectLocation = self.btnSelectLocation else {return}
        guard let txtFieldType = self.txtFieldType else {return}
        guard let txtFieldDuration = self.txtFieldDuration else {return}
    
        self.longitude = Double(coordinates.longitude)
        self.latitude  =  Double(coordinates.latitude)
        self.showFieldName(from: "")
        self.constHeightFieldName?.constant = 0
        self.txtFieldName?.text = ""
//        btnSelectLocation.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , for: .normal)
//        self.btnSelectLocation?.setTitle("\(^address)", for: .normal)
        self.textFieldLocation.text = ^address
        self.fieldId = nil
        self.toggleUserInteraction([btnTime , btnDate ], [txtFieldType , txtFieldDuration], isEnable: ^address != "" )
        
        self.lblInfoCopyPrevoiusData?.isHidden = false
        self.switchGetPrevoiusData?.isHidden = false
        self.switchGetPrevoiusData?.superview?.isHidden = false
        self.heightFromAbove?.constant = 60.0
        self.fieldCountryCodeSelected = countryCode
    }
    //MARK: Date And Time Picker Functions
    
    //MARK:- Show Picker for Time And Date
    
    override func showDatePicker(sender: UIButton, pickerTitle: String, type: String) {
        
        let selectedDateText = btnDate.titleLabel?.text
        let today = Date()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = Keys.dateFormat.rawValue
        
        let isRTL = L102Language.isRTL
        let dateTodayString = isRTL ? today.dateToStringArabic(format: Keys.dateFormat.rawValue) : today.dateToString(format: Keys.dateFormat.rawValue)
        let selectedDateFromText = dateFormatter.date(from: selectedDateText ?? "")
        
        let min24HourDateFromCurrent = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
        let isStcDefaultSelected = ((isStcGameEdit && isAnyPlayerJoined) || (isStcGameEdit && isSTCPaySelected))
        let sixMonthsLater = Calendar.current.date(byAdding: .month, value: 6, to: Date())

        var minDateToShow: Date = Date()
        
        // Check if selected date is today
        if let selectedDate = selectedDateFromText,
           Calendar.current.isDate(selectedDate, inSameDayAs: today) {
            // If it's today, only allow current and future time
            minDateToShow = today
        } else {
            // Future date selected: allow all times
            minDateToShow = isStcDefaultSelected ? min24HourDateFromCurrent : Calendar.current.startOfDay(for: selectedDateFromText ?? today)
        }
        
        DatePickerDialog(showCancelButton: true).show(
            pickerTitle,
            doneButtonTitle: "buttonTitle.done".localized,
            cancelButtonTitle: "buttonTitle.cancel".localized,
            defaultLocale: !isRTL,
            defaultDate: today,
            minimumDate: type == DateTimePickerMode.date.get() ? today : minDateToShow,
            maximumDate: type == DateTimePickerMode.date.get() ? sixMonthsLater : nil,
            datePickerMode: type == DateTimePickerMode.date.get() ? .dateAndTime : .time,
            lastText: sender.title(for: .normal)
        ) { [weak self] dateTime in
            
            guard let self = self else { return }

            if isStcDefaultSelected, let dateTime = dateTime {
                let isSelectedTimeLessThan24Hour = false // Add your 24hr check logic here if needed
                if isSelectedTimeLessThan24Hour {
                    Alerts.shared.show(
                        alert: Alert.oops.getLocalised(),
                        message: "In order to select STC pay, the game must be more than 24 hours from current time.".localized,
                        type: .info
                    )
                    return
                }
            }
            
            if let dateTime = dateTime {
                self.selectedDate = dateTime
                self.selectedTime = dateTime.dateToString(format: "h:mm a").lowercased()
                self.choosenDate = dateTime.dateToString(format: "yyyy-MM-dd").lowercased()
                self.updateTheUI(dateTime, type)
            } else {
                sender.setTitle(sender.title(for: .normal), for: .normal)
            }
        }
    }
    
  /*  override func showDatePicker(sender : UIButton  , pickerTitle : String , type : String) {
        
        let date = btnDate.titleLabel?.text
        let dateToday =  L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormat.rawValue)  :  Date().dateToString(format: Keys.dateFormat.rawValue)
        let min24HourDateFromCurrent = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
        let isStcDefaultSelected = ((isStcGameEdit && isAnyPlayerJoined) || isStcGameEdit && isSTCPaySelected)
        
        let setMinDate = isStcDefaultSelected ? min24HourDateFromCurrent : Date()///date?.contains(dateToday) ? Date() : nil
        let maxDate = Calendar.current.date(byAdding: .month, value: 6, to: Date())
        DatePickerDialog(showCancelButton: true).show(pickerTitle ,
                                                      doneButtonTitle: "buttonTitle.done".localized,
                                                      cancelButtonTitle: "buttonTitle.cancel".localized ,
                                                      defaultLocale: !L102Language.isRTL,
                                                      defaultDate: Date(),
                                                      minimumDate: Date() ,
                                                      maximumDate: type == DateTimePickerMode.date.get() ? maxDate : nil ,
                                                      datePickerMode: type == DateTimePickerMode.date.get() ? .dateAndTime : .time ,
                                                      lastText: sender.title(for: .normal)) { [weak self] (dateTime) in
            
            if isStcDefaultSelected && dateTime != nil{
                
                let isSelectedTimeLessThan24Hour = false//min24HourDateFromCurrent > dateTime ?? Date()
                if isSelectedTimeLessThan24Hour {
                    
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "In order to select STC pay, the game must be more than 24 hours from current time.".localized, type: .info)
                    
                }else{
                    
                    self?.selectedDate = dateTime
                    self?.selectedTime = dateTime?.dateToString(format: "h:mm a").lowercased()
                    self?.choosenDate = dateTime?.dateToString(format: "yyyy-MM-dd").lowercased()
                    
                    self?.updateTheUI(dateTime, type)
                }
                
            }else{
                if dateTime == nil {
                    
                    sender.setTitle(sender.title(for: .normal), for: .normal)
                    
                }
                else{
                    
                    self?.selectedDate = dateTime
                    self?.selectedTime = dateTime?.dateToString(format: "h:mm a").lowercased()
                    self?.choosenDate = dateTime?.dateToString(format: "yyyy-MM-dd").lowercased()
                    
                    self?.updateTheUI(dateTime, type)
                    
                }
            }
        }
    }*/
    
    override func updateTheUI(_ dateTime: Date?, _ type : String) {
        
        if(type == DateTimePickerMode.date.get()) {
            let dateString = L102Language.isRTL ? dateTime?.dateToStringArabic(format: Keys.dateFormat.rawValue) : dateTime?.dateToString(format: Keys.dateFormat.rawValue)
            textFieldDate.text = dateString
            
            //Also set the time as well from here:
            let timeString = dateTime?.dateToString(format: "h:mm a").lowercased()
            textFieldTime.text = timeString
            
        } else {
            let timeString = dateTime?.dateToString(format: "h:mm a").lowercased()
            textFieldTime.text = timeString
        }
        self.selectedTime = dateTime?.dateToString(format: "h:mm a").lowercased()
        self.choosenDate = dateTime?.dateToString(format: "yyyy-MM-dd").lowercased()
        
    }
  
}



