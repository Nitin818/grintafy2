//
//  CreateGameViewController.swift
//  Grintafy
//
//  Created by admin on 18/05/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

struct Settings:Codable {
    let gender:String?
    let yob:[String]?
}

class CreateGameViewController: CreatePickupGameViewController {
    
//    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
//        
//        // Construct a regular expression pattern to match WhatsApp links and whatsapp.com links
//        let pattern = "(?i)https?://(?:[wW]{3}\\.)?whatsapp\\.com/|https?://wa\\.me/\\d+|https?://api\\.whatsapp\\.com/send/\\?phone"
//        let regex = try! NSRegularExpression(pattern: pattern, options: [])
//        let pattern1 = "(?i)https://chat.whatsapp.com/[a-zA-Z0-9]+%7C(?i)https://wa.me/[a-zA-Z0-9]+"
//        let regex1 = try! NSRegularExpression(pattern: pattern1, options: [])
//
//        
//        
//        let newText = (textView.text as NSString).replacingCharacters(in: range, with: text)
//   
//        if newText.contains("whatsapp"){
//            //   lblDescriptionError?.text = "".localized
//            return false
//        }
//                
//        if textView == txtViewAboutGame{
//            let numberOfChars = newText.count
//            return numberOfChars < 280
//        }
//        
//        // Check if the new text matches the WhatsApp link pattern
//        if regex.firstMatch(in: newText, options: [], range: NSMakeRange(0, newText.count)) != nil || regex1.firstMatch(in: newText, options: [], range: NSMakeRange(0, newText.count)) != nil  {
//            // Reject the input by returning false
//            return false
//        }
//        
//        return true
//        
//    }
    
    @IBOutlet weak var viewPinGame: UIStackView!
    @IBOutlet weak var switchPinGame: UISwitchCustom!
    
    var isDefaultOnlineGame = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    override func initialSetup(shouldLoad: Bool) {
        
        txtViewAboutGame?.delegate = self
        self.setPinGameUI()
        
        if (isDefaultOnlineGame){
            
            didTapPaymentType(btnCollectionsPaymentMethod[1]) //1 means online
            
        }else{
            
            didTapPaymentType(btnCollectionsPaymentMethod.first!)
            
        }
        
        
        lblTitle?.text = isGameEdit ? "Edit Game".localized : "Create Game".localized
        
        txtFieldGameTitle?.delegate = self
        self.isAnyPlayerJoined = ^gameDetailModel?.data?.joined > 0 || ^self.gameDetailModel?.data?.pendingPaymentCount > 0
        
        //Uncomment to hide online payment option on tryout
        viewPaymentOption?.isHidden = false //UserSingleton.isClubAccount;
        
        lblEnterTheGameDetailsBelow?.text =  "Enter the game details below".localized
        
        
        lblPrivateGame?.text =  "Private game".localized
        
        lblEnterTheGameSheduleTitle?.text =  "Enter the game schedule and type".localized
        
        txtFieldDuration?.placeholder =  "Enter game duration(hrs)".localized
        
        txtFieldGameTitle?.placeholder =  "Enter game title".localized
        
        lblInfoCopyPrevoiusData?.text = "Copy previous game data".localized
        lblTitle?.text =  "Create a game".localized
        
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
        sliderAge?.isUserInteractionEnabled = !isAnyPlayerJoined
        sliderAge?.alpha = isAnyPlayerJoined ? 0.3 : 1
        lblJoinedErrorMessage?.isHidden = !isAnyPlayerJoined
        txtFieldDuration.delegate = self
        
        lblSelectedAgeRange?.text =  L102Language.isRTL == true ? "\(self.maxAge) - \(self.minAge)": "\(self.minAge) - \(self.maxAge)"
        
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .bookAFieldNotificationKey, object: nil)
        
        self.btnDate?.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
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
            self.btnDate?.setTitle(bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue), for: .normal)
            
            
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
            lblJoinedErrorMessage?.textAlignment = .right
            lblPaymentAlert?.textAlignment = .right
            switchIsPrivate?.semanticContentAttribute = .forceRightToLeft
            switchIsCallsEnabled?.semanticContentAttribute = .forceRightToLeft
            switchGetPrevoiusData?.semanticContentAttribute = .forceRightToLeft
            switchIsPrivate?.semanticContentAttribute = .forceRightToLeft
            isStandBy?.semanticContentAttribute = .forceRightToLeft
            txtFieldType?.textAlignment = .left
            txtFieldDuration.textAlignment = .left
            txtMatchType?.textAlignment = .left
            txtFieldNoOfPlayer?.textAlignment = .left
            txtViewAboutGame?.textAlignment = .right
            txtFieldName?.textAlignment = .right
            lblAgeGroup?.textAlignment = .right
            lblSelectRequirements?.textAlignment = .right
            lblPrivateGame?.textAlignment = .right
            lblEnableCalls?.textAlignment = .right
            lblShowStandby?.textAlignment = .right
            self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice])
            btnSelectLocation?.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
            
            self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration])
            
            
            
        } else {
            
            lblJoinedErrorMessage?.textAlignment = .left
            lblPaymentAlert?.textAlignment = .left
            switchIsPrivate?.semanticContentAttribute = .forceLeftToRight
            switchIsPrivate?.semanticContentAttribute = .forceLeftToRight
            switchIsCallsEnabled?.semanticContentAttribute = .forceLeftToRight
            switchGetPrevoiusData?.semanticContentAttribute = .forceLeftToRight
            isStandBy?.semanticContentAttribute = .forceLeftToRight
            lblPrivateGame?.textAlignment = .left
            lblEnableCalls?.textAlignment = .left
            lblShowStandby?.textAlignment = .left
            txtViewAboutGame?.textAlignment = .left
            txtFieldNoOfPlayer?.textAlignment = .right
            txtFieldType?.textAlignment = .right
            txtMatchType?.textAlignment = .right
            txtFieldNoOfPlayer?.textAlignment = .right
            txtFieldDuration?.textAlignment = .right
            self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice])
            
            self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration])
            
        }
        
        //        btnDate.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        //        btnDate.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
        //
        //        btnTime.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        //        btnTime.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
        
        self.txtViewAboutGame?.placeholder = "GameDescripionText".localized
        
        let isPermissionToEdit = !canSelectSTCPay
        
        if (isStcGameEdit && isPermissionToEdit) || (isAnyPlayerJoined){
            
            setStcPaySelection(isDisabled: true)
            
        }
        txtFieldDuration?.placeholder =  "Select duration".localized
        
        txtFieldDuration?.placeHolderColor2 = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        //        txtFieldDuration.placeHolderColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
    }
    
    func setPinGameUI(){
        
        if (UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.isGrintafyPlusAvail == false || ^UserSingleton.shared.discoverhomeData?.constants?.package == "dreamer"){
            viewPinGame?.isHidden = true
        }else{
            viewPinGame?.isHidden = UserSingleton.shared.isGrintafyPlus == false
        }
        
        //        switchPinGame.isOn = ^gameDetailModel?.data?.pinned
    }
    
    override func setUpTheme() {
        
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
        
        switchGetPrevoiusData?.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        switchGetPrevoiusData?.layer.cornerRadius = 16
        isStandBy?.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        isStandBy?.layer.cornerRadius = 16
        switchIsPrivate?.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        switchIsPrivate?.layer.cornerRadius = 16
        switchIsCallsEnabled?.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        switchIsCallsEnabled?.layer.cornerRadius = 16
        txtViewAboutGame?.placeholderColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        txtViewAboutGame?.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        //        txtFieldGameTitle.placeHolderColor = UIColor.lightGray
        txtFieldPrice?.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        self.txtFieldPrice?.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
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
    }
    
    @IBAction func didTapGoToSettings(_ sender: UIButton) {
        
        invitePeople = false
        validateGameData(isGoToSettings: true)
        
    }
    
    override func actionSubmit(_ sender: UIButton) {
        invitePeople = false
        validateGameData(isGoToSettings: false)
    }
    
    @IBAction func didTapPaymentType(_ sender: UIButton) {
        
        if sender.tag != 1 || sender.tag == 1 && canSelectSTCPay{
            
            btnCollectionsPaymentMethod?.forEach { (senderl) in
                senderl.isSelected = sender == senderl
            }
        }
        
        //        btnCollectionsPaymentMethod.forEach { (senderl) in
        //            senderl.isSelected = sender == senderl
        //        }
        
        var index = sender.tag
        
        
        switch (ENUM_PAYMENT_METHOD.init(rawValue: index)) ?? .cash{
            
        case .cash:
            
            txtFieldPrice?.alpha = 1
            txtFieldPrice?.isUserInteractionEnabled = true
            
        case .free:
            
            txtFieldPrice?.text = "0"
            txtFieldPrice?.alpha = 0.5
            txtFieldPrice?.isUserInteractionEnabled = false
            
        case .online:
            txtFieldPrice?.alpha = 1
            txtFieldPrice?.isUserInteractionEnabled = true
            
            
        }
        
        lblPaymentAlert?.isHidden = !(sender.tag == 1 && !canSelectSTCPay)
        
        if (!(/lblPaymentAlert?.isHidden)){
            setPaymentAlertText()
            
        }
        
        index = !canSelectSTCPay && index == 1 ? 0 : index
        
        self.isSTCPaySelected = index == 1
        
        self.viewPaymentMethods.isHidden = self.isSTCPaySelected == false
        
        self.view.endEditing(true)
        
    }
    
    override func resetEachField() {
        super.resetEachField()
        
        self.btnSelectLocation?.setTitle("Add Location".localized, for: .normal)
        self.btnSelectLocation?.setTitleColor(UIColor.colorRed, for: .normal)
        self.fieldId = nil
        self.selectedTags = self.arrTags.filter({$0._id != "all_static"})
        self.gameDetailModel = nil
        
    }
    
    override func preFillGameData() {
        
        if let btnSelected = self.btnCollectionsPaymentMethod?.filter({$0.tag == getPaymentType(type: gameDetailModel?.data?.paymentType ?? "cash").rawValue}).first{
            
            self.didTapPaymentType(btnSelected)
            
        }
        
        super.preFillGameData()
        
        if isGameEdit{
            
            self.lcHieghtConstraintBottomBtn?.constant = 0
            self.btnSubmitAndInvitePeople?.isHidden = false
            self.btnSubmitAndInvitePeople?.setTitle("Save".localized, for: .normal)
            
        }
        
        
        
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
                btnCollectionsPaymentMethod?[1].alpha = 1
                
            }else{ //cannot select
                
                //btnDropDownArrow?.alpha = 0.5
                lblPaymentType?.textColor = colorPaymentType?.withAlphaComponent(0.5)
                
                btnCollectionsPaymentMethod?[1].alpha = 0.5
                
                if isSTCPaySelected{
                    lblPaymentAlert?.isHidden = false
                    
                    setPaymentAlertText()
                }
                isSTCPaySelected = false
                
            }
            
        }
    }
    
    override func onIsStcPayEnabled() {
        
        viewPaymentMethods?.isHidden = isSTCPaySelected == false
        
        //        if isSTCPaySelected{
        //
        //            btnCollectionsPaymentMethod[0].isSelected = false
        //            btnCollectionsPaymentMethod[1].isSelected = true
        //            btnCollectionsPaymentMethod[2].isSelected = false
        //        }else{
        //
        //            btnCollectionsPaymentMethod[1].isSelected = false
        //            btnCollectionsPaymentMethod[0].isSelected = true
        //            btnCollectionsPaymentMethod[2].isSelected = false
        //
        //        }
        
        lblPaymentType?.text = isSTCPaySelected ? (L102Language.isRTL ? "الدفع الاكتروني" : "Online Payment".localized) : "Cash".localized
        
        standbyView?.isHidden = isSTCPaySelected
        isStandBy?.isOn = !isSTCPaySelected
        isStandBy?.isUserInteractionEnabled = !isSTCPaySelected
//        isStandBy?.backgroundColor = isSTCPaySelected ? UIColor.lightGray : UIColor(hexString: "F03030")
        
        btnDropDownArrow?.isHidden = isSTCPaySelected
        
        if isSTCPaySelected{
            
            if sarString != "string.SAR".localized{
                lblPaymentAlert?.isHidden = false
                setPaymentAlertText()
            }
            
            self.currencyId = ^self.arrCurrencies?.first?._id
            
            if  L102Language.isRTL {
               // self.lblCurrency?.text = ^self.arrCurrencies?.first?.nameAr
                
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
               // self.lblCurrency?.text = ^self.arrCurrencies?.first?.nameEn
                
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
            
            if isDisabled && isStcGameEdit && ^gameDetailModel?.data?.joined > 0{
                
                lblCurrency?.textColor = lblCurrency.textColor.withAlphaComponent(0.5)
                txtFieldPrice?.textColor = txtFieldPrice.textColor?.withAlphaComponent(0.5)
                txtFieldPrice?.isUserInteractionEnabled = false
            }
            
        }
    }
    
    func setPaymentTypeEnabled(isEnable:Bool){
        
        btnCollectionsPaymentMethod?.forEach { (btn) in
            btn.isUserInteractionEnabled = isEnable
        }
        
        containerPaymentType?.alpha = isEnable ? 1.0 : 0.5
        lblPaymentAlert?.isHidden = isEnable == false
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
        
        let location = self.btnSelectLocation?.title(for: .normal)?.trim() == "Add Location".localized ? nil : self.btnSelectLocation.title(for: .normal)?.trim()
        
        let value : Valid = Validation.sharedInstance.validate(createPickupGamesDetail: ^txtFieldGameTitle?.text?.trim(), price: txtFieldPrice?.text?.trim() , playersNeeded: self.txtFieldNoOfPlayer?.text?.trim() , location : location , fieldType : txtFieldType?.text?.trim(), matchType : ^txtMatchType?.text?.trim() , gameDuration : txtFieldDuration?.text?.trim() , gameDescr: self.txtViewAboutGame?.text,stcGame: isSTCPaySelected)
        
        return value
        
    }
    
    func validateGameData(isGoToSettings:Bool = false) {
        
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
                                
                                
                                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                                vc.popUpType = .popupAgreeTerms
                                vc.blockDataUpdate = { [weak self] (success) in
                                    
                                    if (^(success as? Bool)) {
                                        
                                        self?.showSTCPayPopup(data: nil, completion: { (data) in
                                            
                                            self?.apiCreatePickupGames(isGoToSettings)
                                            
                                        })
                                    }
                                    
                                }
                                
                                ez.topMostVC?.present(vc, animated: false)
                                
                                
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
                        
                        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                        vc.popUpType = .popupAgreeTerms
                        vc.blockDataUpdate = { [weak self] (success) in
                            
                            if (^(success as? Bool)) {
                                
                                self?.showSTCPayPopup(data: nil, completion: { (data) in
                                    
                                    self?.apiCreatePickupGames(isGoToSettings)
                                    
                                })
                                
                            }
                        }
                        
                        ez.topMostVC?.present(vc, animated: false)
                        
                    }else{
                        
                        self.apiCreatePickupGames(isGoToSettings)
                        
                    }
                }
                
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            return
            
        }
        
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
        
        btnPost?.isUserInteractionEnabled = false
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
        
        let arrTagsJson = convertArrayIntoJson(array: arrTagsId as! [String])
        let finalArrTags = arrTagsJson == "[]" ? convertArrayIntoJson(array: allTagsId as! [String]) : arrTagsJson
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        let privateGame:String = ((self.gameDetailModel?.data?.isPrivate ?? false) ? "true" : "false")
        let minAge1 = self.gameDetailModel?.data?.minAge ?? 8
        let maxAge1 = self.gameDetailModel?.data?.maxAge ?? 60
        let standBy = ((self.gameDetailModel?.data?.standByEnable ?? (isSTCPaySelected ? false : true)) ? true : false)
        let switchIsCallsEnabled = ((self.gameDetailModel?.data?.showContact ?? true) ? "true" : "false")
        let settings = Settings(gender: self.gameDetailModel?.data?.settings?.gender ?? "mixed", yob: nil)
        let freeSelected = btnCollectionsPaymentMethod.filter({$0.tag == ENUM_PAYMENT_METHOD.free.rawValue}).first?.isSelected
        let pinned = UserSingleton.shared.canPinGame ? (gameDetailModel?.data?.pinned ?? UserSingleton.shared.canPinGame) : false
        //let switchCaptainVSCaptainEnabled = switchCaptainVsCaptain.isOn ? "true" : "false"
        
        var jsonSettings:String?
        do {
            let encodedData = try JSONEncoder().encode(settings)
            jsonSettings = String(data: encodedData,encoding: .utf8)
        }catch let error{
            debugPrint(error)
        }
        
        
        APIManager.shared.request(with: GameEndPoint.createPickupGames(title: ^txtFieldGameTitle?.text, date: gameDate, time: self.btnTime?.titleLabel?.text , lat: self.latitude, lng: self.longitude, address: self.btnSelectLocation.title(for: .normal), fieldId: self.fieldId ?? "", isPrivate: privateGame, description: self.txtViewAboutGame.text, price: txtFieldPrice.text, minAge: Double(minAge1), maxAge: Double(maxAge1), fieldType: fieldTypeId , matchType: matchTypeId, playersNeeded: txtFieldNoOfPlayer.text, position: finalArrTags , coverPic: dictOfImageJson , duration : slotDuration == "" ? txtFieldDuration.text : slotDuration , _id : gameId == "" ? (isGameEdit ? self.gameDetailModel?.data?._id : nil) : gameId , offset: dateOffset.toString, standByEnabled: standBy, currencyId: self.currencyId, showContact: switchIsCallsEnabled, paymentType: isSTCPaySelected ? "stcPay" : ^freeSelected ? "free" : "cash", enableGLive: self.enableGlive == nil ? nil : ^self.enableGlive ? "true" : "false", disableGLive: isGliveSelectedInOrderSummary, settings: jsonSettings, pinned: pinned, premium: nil,fieldSize: nil,gameType: nil, captainVsCaptain: "false"), completion:  { [weak self] (response) in
            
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
                            self?.openSuccessOfEdit()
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
                            
                            self?.GoToBackAfterPost()
                        }
                        
                        //                        self?.invitePeopleFlow(fieldData: response, invitePeople: invitePeople)
                    }
                }
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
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
                
                self?.GoToBackAfterPost()
            }
            
            
        }
        vc.modalPresentationStyle = .fullScreen
        vc.isFromNewGameDesign = true
        self.present(vc, animated: true, completion: nil)
    }
    
    func GoToSettings(model:CreatePickupGamesModal){
        
        let vc = StoryboardScene.Tryout.createGameSettingsViewController.instantiate()
        vc.arrTags = self.arrTags
        vc.gameDetailModel = self.gameDetailModel
        vc.selectedTags = self.selectedTags
        vc.isSTCPaySelected = self.isSTCPaySelected
        vc.createPickupGamesModal = model
        vc.isFromDiscover = self.isFromDiscover
        vc.isFromMyGamePlaceHolder = self.isFromMyGamePlaceHolder
        vc.isFromMyBooking = self.isFromMyBooking
        vc.isGameEdit = self.isGameEdit
        vc.isAnyPlayerJoined = self.isAnyPlayerJoined
        self.pushVC(vc)
    }
    
    func GoToBackAfterPost(){
        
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
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = .CreateGamePopUp
            ez.topMostVC?.presentVC(vc)
        })
        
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
                //                self?.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
                
                self?.btnDate?.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
                
                self?.btnTime?.setTitle(^self?.gameDetailModel?.data?.time, for: .normal)
                
                var selectedPositionList:[LanguageHandlerString] = []
                self?.arrTags.forEach({ (position) in
                    
                    if ^self?.gameDetailModel?.data?.position?.contains(where: {$0._id == ^position._id}){
                        selectedPositionList.append(position)
                    }
                    
                })
                
                self?.viewPlayerPositions?.selectedTags = NSMutableArray(array: selectedPositionList ?? [])
                self?.selectedTags = selectedPositionList
                self?.viewPlayerPositions?.collectionView.reloadData()
                
                self?.toggleUserInteraction([^self?.btnDate , ^self?.btnTime , ^self?.btnFieldDuration ], [^self?.txtFieldDuration , ^self?.txtFieldType], isEnable: true)
                
                if self?.gameDetailModel?.data?.fieldId != nil{
                    
                    
                    
                    self?.btnSelectLocation.setTitle("Add Location".localized, for: .normal)
                    self?.btnSelectLocation.setTitleColor(UIColor.colorRed, for: .normal)
                    
                    self?.fieldId = nil
                    
                }
                
                self?.vwFirstName.isHidden = true
                
            case .failure(let err):
                print(err)
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^err.0 , type: .info)
                
            }
        }, loader: true)
        
        
    }
    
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
    
    
}
