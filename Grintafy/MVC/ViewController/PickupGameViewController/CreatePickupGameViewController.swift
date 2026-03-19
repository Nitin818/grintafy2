//
//  CreatePickupGameViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 31/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
//import RangeSeekSlider
import EZSwiftExtensions
import IBAnimatable
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

extension Notification.Name {
    
    public static let refreshMyGameScreen =  Notification.Name(rawValue: NotificationNames.refreshMyGameScreen.get())
}


protocol gameLinkedToFieldDelegate {
    func updatedBookingFieldData(createPickupModal : CreatePickupData?)
}


class CreatePickupGameViewController: TryoutBaseViewController , GrowingTextViewDelegate ,reloadTagRowDelegate , BookFieldForThisGameDelegate , CheckInPlacePickerViewControllerDelegate {
    
    @IBOutlet weak var textFieldAgeGroupTo: ACFloatingTextfield!
    @IBOutlet weak var textFieldAgeGroupFrom: ACFloatingTextfield!
    @IBOutlet weak var containerPaymentType: UIStackView!
    @IBOutlet weak var viewPaymentMethods: UIView!
    @IBOutlet weak var viewAddedYears: UIView!
    @IBOutlet weak var viewSelectYear: UIView!
    @IBOutlet weak var collectionViewYears: UICollectionView!
    @IBOutlet weak var textFieldYear: UITextField!
    @IBOutlet weak var btnSelectYear: UIButton!
    @IBOutlet weak var btnGoToSettings: UIButton!
    @IBOutlet var btnCollectionsPaymentMethod: [UIButton]!
    @IBOutlet weak var lblJoinedErrorMessage: UILabel!
    @IBOutlet weak var viewPaymentOption: UIView!
    @IBOutlet weak var standbyView: UIStackView!
    @IBOutlet weak var btnPaymentType: UIButton!
    @IBOutlet weak var btnPayInfo: UIButton!
    @IBOutlet weak var btnDropDownArrow: UIButton!
    @IBOutlet weak var btnPaymentSelection: UIButton!
    @IBOutlet weak var txtfieldPaymentType: UITextField!
    @IBOutlet weak var lblPaymentAlert: UILabel!
    @IBOutlet weak var lblPaymentType: UILabel!

    @IBOutlet weak var lblEnableCalls: UILabel!
    @IBOutlet weak var lblShowStandby: UILabel!
    @IBOutlet weak var lblEnterTheGameDetailsBelow: UILabel!
    @IBOutlet weak var lblPrivateGame: UILabel!
    @IBOutlet weak var lblEnterTheGameSheduleTitle: UILabel!
    //MARK: - Outlets
    @IBOutlet weak var imgCoverPhoto: UIImageView!
    @IBOutlet weak var txtFieldGameTitle: ACFloatingTextfield!
    @IBOutlet weak var btnSelectLocation: UIButton!
    @IBOutlet weak var txtFieldPrice: ACFloatingTextfield!
    @IBOutlet weak var txtViewAboutGame: GrowingTextView!
    @IBOutlet weak var viewPlayerPositions: JCTagListView!
    @IBOutlet weak var sliderAge: RangeSeekSlider!
    @IBOutlet weak var txtMatchType: ACFloatingTextfield!
    @IBOutlet weak var txtFieldNoOfPlayer: ACFloatingTextfield!
    @IBOutlet weak var btnFieldType: UIButton!
    @IBOutlet weak var txtFieldType: ACFloatingTextfield!
    @IBOutlet weak var btnMatchType: UIButton!
    @IBOutlet weak var btnNoOfPlayer: UIButton!
    @IBOutlet weak var constraintViewPlayerPositionHeight: NSLayoutConstraint!
    @IBOutlet weak var btnDuration: UIButtonPicker!
    
    @IBOutlet weak var imgCamera: UIImageView!
    @IBOutlet weak var btnUploadCoverImg: UIButton!
    @IBOutlet weak var btnDate: UIButton!
    @IBOutlet weak var btnTime: UIButton!
    @IBOutlet weak var lblSelectedAgeRange: UILabel!
    @IBOutlet weak var btnSelectAllTags: UIButton!
    
    @IBOutlet weak var switchIsPrivate: UISwitch!
    @IBOutlet weak var isStandBy: UISwitch!
    @IBOutlet weak var btnPost: UIButton!
    
    @IBOutlet weak var txtFieldDuration: ACFloatingTextfield!
    @IBOutlet weak var btnFieldDuration: UIButton!
    @IBOutlet weak var lcHieghtConstraintBottomBtn: NSLayoutConstraint!
    
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var constHeightFieldName: NSLayoutConstraint! //72
    @IBOutlet weak var txtFieldName: UITextField!
    @IBOutlet var lblSelectRequirements: UILabel?
    @IBOutlet var lblAgeGroup: UILabel?
    
    @IBOutlet weak var txfCurrency: UITextField!
    @IBOutlet weak var lblCurrency: AnimatableLabel!
    @IBOutlet weak var lblInfoCopyPrevoiusData: UILabel!
    @IBOutlet weak var switchGetPrevoiusData: UISwitch!
    
    @IBOutlet weak var switchIsCallsEnabled: UISwitch!
    @IBOutlet weak var heightFromAbove: NSLayoutConstraint!
    @IBOutlet weak var vwFirstName: UIView!
    @IBOutlet weak var constVwNameHeight: NSLayoutConstraint!
    @IBOutlet weak var vwEnterGameDetailsTitle: UIView!
    @IBOutlet weak var vwEnterGameScheduleAndTypeTitle: UIView!
    @IBOutlet weak var vwPlayerJoiningReqtitle: UIView!
    @IBOutlet weak var vwAgeGroupTitle: UIView!

    //MARK: - Properties
    var dataSourceYearCollectionView:CollectionViewDataSource?

    var slotDuration = ""
    
    var isFromMyBooking = false
    var bookingData : MyBookingsList?
    
    var isGameEdit = false
    var gameDetailModel : GameDetailModel?
    
    //    let bookFieldForThisGameVC =
    var arrMatchType : [LanguageHandlerString]?
    var arrFieldType : [LanguageHandlerString]?
    var arrFieldSize : [LanguageHandlerString]?
    var arrCoverPics : [ImageURL]?
    var arrCurrencies : [Currencies]?
    
    var pickerViewDataSource: PickerViewCustomDataSource?
    var pickerView = UIPickerView()
    
    var pickerViewYear = UIPickerView()
    var pickerViewDataSourceYear: PickerViewCustomDataSource?

    var dictCoverImage = [String : Any]()
    var isPrivate = "false"
    
    var layout = JCCollectionViewTagFlowLayout()
    
    let initialValue : CGFloat = 76.0
    
    var selectedTags = [LanguageHandlerString]()
    var arrTags = [LanguageHandlerString]()
    
    var arrPostionListing = [String]()
    var longitude :  Double?
    var latitude : Double?
    
    var minAge : Int = 8
    var maxAge : Int = 60
    
    var isGliveSelectedInOrderSummary:Bool?
    var enableGlive:Bool?
    var fieldId : String?
    var invitePeople = false
    
    var index :Int?
    
    var fieldSizeId : String? // for backend Purpose
    var fieldTypeId : String? // for backend Purpose
    var matchTypeId : String? // for backend Purpose
    var currencyId  : String? // for backend Purpose
    
    
    var gameId  = ""
    
    var colorDropDownArrow:UIColor?
    var colorPaymentType:UIColor?
    
    var gameDateEnglish : String?
    var selectedDate: Date?
    
    var isStcGameEdit:Bool{
        return isGameEdit && self.gameDetailModel?.data?.paymentType == "stcPay"
    }
    
    var choosenDate: String?{
        didSet{
           
            onChoosenDate()

        }
    }
    var selectedTime: String?
    //For FromMyBooking
    var delegate : gameLinkedToFieldDelegate?
    var isFromDiscover = false
    var isFromMyGamePlaceHolder = false
    var arrCurrencyPickerData = [String]()
    let disposeBag = DisposeBag()
    var isSTCPaySelected = false{
        didSet{
       
            onIsStcPayEnabled()
        }
    }
    var selectedPickerDate = ""
    var canSelectSTCPay:Bool{
        
        let today = Date()
        let modifiedDate = Calendar.current.date(byAdding: .day, value: 1, to: today)!
        let date = "\(^choosenDate) \(^selectedTime)".stringToDate(format:"yyyy-MM-dd h:mm a")

        let isGameGreaterThan24Hour = modifiedDate < date
        return true//isFromTryout ? true : isGameGreaterThan24Hour
    }
    var isFristTime:Bool = false
    
    var isAnyPlayerJoined = false
    var isGlivePageActionDone:Bool = false
    var arrayYear:[String] = []
    var arraySelectedYear:[String] = []
    var maximumYearsAddLimit = 10
    var isFromTryout:Bool = false
    var fieldCountryCodeSelected:String? = nil
    var sarString = ""
    
    func setUpTheme() {
        
        btnDropDownArrow?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        colorDropDownArrow = btnDropDownArrow?.tintColor
        colorPaymentType = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        lblCurrency?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnPayInfo?.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.lightGray
        viewPlayerPositions?.tagTextColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions?.tagStrokeColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions?.tagSelectedBackgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.black
        viewPlayerPositions?.tagSelectedTextColor = AppMode.isDarkMode ? UIColor.black : UIColor.white
//        viewPlayerPositions?.tagSelectedBackgroundColor =
        
//        txtFieldGameTitle.pl
        
        btnSelectLocation?.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
        btnDate?.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
        btnTime?.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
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

        txtFieldGameTitle?.placeHolderColor = UIColor.lightGray
        txtFieldPrice.placeHolderColor2 = UIColor.lightGray
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldGameTitle.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtViewAboutGame.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblPaymentType.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldPrice.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFieldName.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldName.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldDuration.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldType.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtMatchType.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldNoOfPlayer.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblSelectedAgeRange.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblInfoCopyPrevoiusData.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txfCurrency.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSubmitAndInvitePeople.rx.backgroundColor))
//            .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwEnterGameScheduleAndTypeTitle.rx.backgroundColor))
//            .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwPlayerJoiningReqtitle.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        
        if vwEnterGameDetailsTitle != nil {
            themeService.rx
                .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwEnterGameDetailsTitle.rx.backgroundColor))
                .disposed(by: self.disposeBag)
        }
        
        if vwPlayerJoiningReqtitle != nil{
            themeService.rx
                .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwPlayerJoiningReqtitle.rx.backgroundColor))
                .disposed(by: self.disposeBag)
        }
        
        if vwAgeGroupTitle != nil{
            themeService.rx
                .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwAgeGroupTitle.rx.backgroundColor))
                .disposed(by: self.disposeBag)
        }
        
        imgCoverPhoto?.backgroundColor = .clear//AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderGray
    }

    func setYearsArray(){
        
        let eightYearOldYear = Date().year - 8
        let sixtyYearOldYear = Date().year - 60
        
        for var year in sixtyYearOldYear...eightYearOldYear{
            
            self.arrayYear.append(year.toString)
        }
        
    }
    
    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setYearsArray()
        
        setUpTheme()

        if ^UserSingleton.shared.loggedInUser?.data?.clubAccount{
            if #available(iOS 10.0, *) {
                txtFieldNoOfPlayer.keyboardType = .asciiCapableNumberPad
            } else {
                txtFieldNoOfPlayer.keyboardType = .asciiCapable
            }
//            txtFieldNoOfPlayer?.paddingLeft = 0
            btnNoOfPlayer.isHidden = true
//            txtFieldNoOfPlayer?.paddingRight = 0
            txtFieldNoOfPlayer.delegate = self
        }
        
        textFieldAgeGroupTo?.delegate = self
        textFieldAgeGroupFrom?.delegate = self
        
        txtFieldPrice?.delegate = self
        self.initialSetup(shouldLoad:true)
        
        self.getCurrency()
    }
    
    func onChoosenDate(){
        if (isStcGameEdit && isAnyPlayerJoined) || (isStcGameEdit && !canSelectSTCPay && isSTCPaySelected){
            
            if canSelectSTCPay{ // can select
               
                
                
            }else{ //cannot change
                
            
            }
            
        }else{
            
            if canSelectSTCPay{ // can select
                
                lblPaymentAlert?.isHidden = canSelectSTCPay
                
                btnDropDownArrow?.tintColor = colorDropDownArrow
                lblPaymentType?.textColor = colorPaymentType
                
            }else{ //cannot select
                
                btnDropDownArrow?.tintColor = colorDropDownArrow?.withAlphaComponent(0.5)
                lblPaymentType?.textColor = colorPaymentType?.withAlphaComponent(0.5)
                
                if isSTCPaySelected{
                    lblPaymentAlert?.isHidden = false
                    
                    setPaymentAlertText()
                }
                isSTCPaySelected = false
                
            }
            
        }
    }
   
    func onIsStcPayEnabled(){
        lblPaymentType?.text = isSTCPaySelected ? (L102Language.isRTL ? "الدفع الاكتروني" : "Online Payment".localized) : "Cash".localized
        
        containerPaymentType.isHidden = isSTCPaySelected == false
        
        standbyView?.isHidden = isSTCPaySelected
        isStandBy?.isOn = !isSTCPaySelected
        isStandBy?.isUserInteractionEnabled = !isSTCPaySelected
        isStandBy?.backgroundColor = isSTCPaySelected ? UIColor.lightGray : UIColor(hexString: "F03030")
        
        btnDropDownArrow?.isHidden = isSTCPaySelected
        
        if isSTCPaySelected{
            
            if self.sarString != "string.SAR".localized{
                lblPaymentAlert?.isHidden = false
                setPaymentAlertText()
            }
            
            self.currencyId = ^self.arrCurrencies?.first?._id
            
            if  L102Language.isRTL {
                //self.lblCurrency.text = ^self.arrCurrencies?.first?.nameAr
                if ^self.arrCurrencies?.first?.nameEn == "SAR"{
                    self.sarString = ^self.arrCurrencies?.first?.nameEn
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
                    self.sarString = ^self.arrCurrencies?.first?.nameEn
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
    
    func setStcPaySelection(isDisabled:Bool){
        
        txtfieldPaymentType?.isUserInteractionEnabled = !isDisabled
        txtFieldPrice?.isUserInteractionEnabled = !(isStcGameEdit && isDisabled)
        txfCurrency.isUserInteractionEnabled = !(isStcGameEdit && isDisabled)
        btnPaymentSelection?.isUserInteractionEnabled = !(isStcGameEdit && isDisabled)
        btnPaymentType?.isUserInteractionEnabled = !isDisabled
        
        if isDisabled{
            
            btnPaymentSelection?.borderColor = btnPaymentSelection?.borderColor?.withAlphaComponent(0.5)
            btnDropDownArrow?.tintColor = btnDropDownArrow?.tintColor.withAlphaComponent(0.5)
            
            lblPaymentType?.textColor = lblPaymentType?.textColor.withAlphaComponent(0.5)
            
        }
        
        if isDisabled && isStcGameEdit{
            
            lblCurrency.textColor = lblCurrency.textColor.withAlphaComponent(0.5)
            txtFieldPrice?.textColor = txtFieldPrice.textColor?.withAlphaComponent(0.5)
        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        isFristTime = false
        UserDefaults.standard.set(false, forKey: "isPickUpGame")
    }
    
    //MARK: - Growing Text View Delegate
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        
        UIView.animate(withDuration: 0.2) { [weak self] in
            self?.view.layoutIfNeeded()
        }
    }
    
    
    
    //MARK: - UItextField Delegate
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        
        let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
        let compSepByCharInSet = string.components(separatedBy: aSet)
        let numberFiltered = compSepByCharInSet.joined(separator: "")
        
    /*    if textField == txtFieldGameTitle{
            
            let maxLength = 30
            let currentString: NSString = (textField.text ?? "") as NSString
            let newString: NSString =
            currentString.replacingCharacters(in: range, with: string) as NSString
            return newString.length <= maxLength
            
        }*/
        
        
        if textField == txtFieldGameTitle {

            let maxLength = 30
            let currentText = textField.text ?? ""

            guard let stringRange = Range(range, in: currentText) else { return false }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)

            // Digit count check
            let digitCount = updatedText.filter { $0.isNumber }.count

            // Alert if digits exceed 3
            if digitCount > 3 {
             //  showDigitLimitAlert()
                if gameDetailModel?.data?.tryOut == false{
                    txtFieldGameTitle.showErrorWithText(errorText: "You can not enter more than 3 numbers in game title".localized)
                    return false
                }
            }
            txtFieldGameTitle.hideError()
            // Length limit check
            return updatedText.count <= maxLength
        }
        
        if textField == txtFieldNoOfPlayer || textField == textFieldAgeGroupFrom || textField == textFieldAgeGroupTo{
            if string == numberFiltered{
                
                if text == "" && string == "0" {
                    return false
                }else{
                    return true
                }
                
            }else{
                return false
            }
        }else{
            
            if textField == txtFieldPrice { //string == numberFiltered && textField == txtFieldPrice{
                let newLength = text.count + string.count - range.length
                
                guard let oldText = textField.text, let r = Range(range, in: oldText) else {
                    return true
                }
                
                let newText = oldText.replacingCharacters(in: r, with: string)
                let isNumeric = newText.isEmpty || (Double(newText) != nil)
                let numberOfDots = newText.components(separatedBy: ".").count - 1
                
                let numberOfDecimalDigits: Int
                if let dotIndex = newText.index(of: ".") {
                    numberOfDecimalDigits = newText.distance(from: dotIndex, to: newText.endIndex) - 1
                } else {
                    numberOfDecimalDigits = 0
                }
                
                if (numberOfDots == 0){
                    return isNumeric && newLength <= 5
                }else{
                    return newLength <= 8 && isNumeric && numberOfDots <= 1 && numberOfDecimalDigits <= 2
                }
                
            }else if string == numberFiltered{
                
                let newLength = text.count + string.count - range.length
                return newLength <= 6
                
            } else {
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "alertTitle.PhoneNoEnglish".localized , type: .info)
                return false
            }
        }
    }
    
    //MARK: - Initial setup
    func initialSetup(shouldLoad:Bool) {
        self.addBottomView()
        txtFieldGameTitle?.delegate = self
        self.isAnyPlayerJoined = ^gameDetailModel?.data?.joined > 0 || ^self.gameDetailModel?.data?.pendingPaymentCount > 0
        
        //Uncomment to hide online payment option on tryout
        viewPaymentOption?.isHidden = false //UserSingleton.isClubAccount;
        
        lblEnterTheGameDetailsBelow?.text = UserSingleton.isClubAccount ? "Enter the Tryout details below".localized : "Enter the game details below".localized

        
        
        lblPrivateGame?.text = UserSingleton.isClubAccount ? "Private Tryout".localized : "Private game".localized
        
        lblEnterTheGameSheduleTitle?.text = UserSingleton.isClubAccount ? "Enter the Tryout schedule and type".localized : "Enter the game schedule and type".localized
        
        txtFieldDuration?.placeholder = UserSingleton.isClubAccount ? "Enter Tryout duration(hrs)".localized : "Enter game duration(hrs)".localized
        
        txtFieldGameTitle?.placeholder = UserSingleton.isClubAccount ? "Enter Tryout title".localized : "Enter game title".localized
        
        lblInfoCopyPrevoiusData?.text = UserSingleton.isClubAccount ? "Copy previous Tryout data".localized : "Copy previous game data".localized
        lblTitle.text = UserSingleton.isClubAccount ? "Create pickup Tryout".localized : "Create a game".localized
        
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
//        collectionViewYears.isUserInteractionEnabled = !isAnyPlayerJoined
        btnSelectYear?.isUserInteractionEnabled = !isAnyPlayerJoined
        textFieldYear?.isUserInteractionEnabled = !isAnyPlayerJoined
        viewSelectYear?.alpha = !isAnyPlayerJoined ? 1 : 0.5
        collectionViewYears?.alpha = !isAnyPlayerJoined ? 1 : 0.5

        sliderAge?.alpha = isAnyPlayerJoined ? 0.3 : 1
        lblJoinedErrorMessage?.isHidden = !isAnyPlayerJoined
        txtFieldDuration.delegate = self
        
        lblSelectedAgeRange?.text =  L102Language.isRTL == true ? "\(self.maxAge) - \(self.minAge)": "\(self.minAge) - \(self.maxAge)"
        
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .bookAFieldNotificationKey, object: nil)
        
        self.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
        //        gameDateEnglish = Date().dateToString(format: Keys.dateFormatWithDay.rawValue)
        self.selectedPickerDate = L102Language.isRTL ? Date().dateToString(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue)
        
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
            
            self.selectedPickerDate = bookingData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : L102Language.isRTL ? Keys.localeEN.rawValue : Keys.localeEN.rawValue) ?? ""
            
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
            txtFieldType?.textAlignment = .left
            txtFieldDuration.textAlignment = .right
            txtMatchType?.textAlignment = .left
            txtFieldNoOfPlayer?.textAlignment = .left
            txtViewAboutGame?.textAlignment = .right
            txtFieldName?.textAlignment = .right
            lblAgeGroup?.textAlignment = .right
            lblSelectRequirements?.textAlignment = .right
            lblPrivateGame?.textAlignment = .right
            lblEnableCalls?.textAlignment = .right
            lblShowStandby?.textAlignment = .right
            self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice,txtFieldDuration])
            btnSelectLocation?.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
            
            self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration,btnDate,btnTime])
            
            
            
        } else {
            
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
            txtFieldNoOfPlayer?.textAlignment = .right
            txtFieldType?.textAlignment = .right
            txtMatchType?.textAlignment = .right
            txtFieldNoOfPlayer?.textAlignment = .right
            txtFieldDuration?.textAlignment = .left
            self.changeTextFieldAlignment(textFields: [txtFieldGameTitle , txtFieldPrice,txtFieldDuration])

            self.changeButtonImageAlignment(btns: [btnFieldType ,btnMatchType ,btnFieldType , btnNoOfPlayer,btnFieldDuration,btnTime,btnDate])

        }
        
//        btnDate.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
//        btnDate.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
//        
//        btnTime.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
//        btnTime.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
        
        self.txtViewAboutGame?.placeholder = ^UserSingleton.shared.loggedInUser?.data?.clubAccount ? "Enter Tryout description...".localized : "GameDescripionText".localized

        let isPermissionToEdit = !canSelectSTCPay
        
        if (isStcGameEdit && isPermissionToEdit) || (isAnyPlayerJoined){
            
           setStcPaySelection(isDisabled: true)
            
        }
        
        if collectionViewYears != nil{
            configureYearsCollectionView(arr: self.arraySelectedYear)
        }
    }
    
    func preFillGameData () {
        
        self.isSTCPaySelected = self.gameDetailModel?.data?.paymentType == "stcPay"
        
//        self.textFieldYear?.text = /self.gameDetailModel?.data?.settings?.yob?.toString
        
//        btnSelectYear?.setTitle(/self.textFieldYear?.text?.isEmpty ? "Select Year".localized : "", for: .normal)
        
        if let original = self.gameDetailModel?.data?.coverPic?.original {
            
            if original != ""{
                
                self.imgCoverPhoto?.loadImageWithUrl(with: URL(string: original) , completed: nil)
                imgCamera.image = nil
                btnUploadCoverImg.setTitle("", for: .normal)
                self.dictCoverImage["original"]  = gameDetailModel?.data?.coverPic?.original
                self.dictCoverImage["thumbnail"] = gameDetailModel?.data?.coverPic?.thumbnail
                
            }
            
        }
        if self.gameDetailModel?.data?.captainVsCaptain == true{
            self.txtFieldNoOfPlayer?.text =  "\(self.gameDetailModel?.data?.teamSize ?? 0)"
        }else{
            self.txtFieldNoOfPlayer?.text =  "\(self.gameDetailModel?.data?.playersNeeded ?? 0)" //^(Arrays.noOfPlayers.get()[14] )
        }
        
       // self.lblCurrency.text =  L102Language.isRTL ? (self.gameDetailModel?.data?.currencyId?.nameAr) : (self.gameDetailModel?.data?.currencyId?.nameEn)
        
        
        
        if ^self.gameDetailModel?.data?.currencyId?.nameEn == "SAR"{
            self.sarString = self.gameDetailModel?.data?.currencyId?.nameEn ?? "SAR"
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
            self.lblCurrency.text =  L102Language.isRTL ? (self.gameDetailModel?.data?.currencyId?.nameAr) : (self.gameDetailModel?.data?.currencyId?.nameEn)  
        }
        
        
        
        self.currencyId = self.gameDetailModel?.data?.currencyId?._id
        self.txtFieldGameTitle?.text = self.gameDetailModel?.data?.title
        self.txtFieldPrice.text = self.gameDetailModel?.data?.price?.toString
        self.btnSelectLocation.setTitle(self.gameDetailModel?.data?.address, for: .normal)
        
        self.switchIsCallsEnabled?.isOn = ^self.gameDetailModel?.data?.showContact
        
        self.arraySelectedYear = self.gameDetailModel?.data?.settings?.yob?.map({$0.toString}) ?? []
        if collectionViewYears != nil{
            configureYearsCollectionView(arr: self.arraySelectedYear)
            viewAddedYears?.isHidden = self.arraySelectedYear.isEmpty
        }
        if (isGameEdit){
            
            btnSelectYear?.isUserInteractionEnabled = true
            viewSelectYear?.alpha = (arraySelectedYear.count < maximumYearsAddLimit && !isAnyPlayerJoined) ? 1 : 0.5
            textFieldYear?.isUserInteractionEnabled = (arraySelectedYear.count < maximumYearsAddLimit && !isAnyPlayerJoined)
            
        }else{
            
            btnSelectYear?.isUserInteractionEnabled = true
            viewSelectYear?.alpha = arraySelectedYear.count < maximumYearsAddLimit ? 1 : 0.5
            textFieldYear?.isUserInteractionEnabled = arraySelectedYear.count < maximumYearsAddLimit
            
        }
        
        self.btnDate.setTitle(self.gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue), for: .normal) // change
        
        self.selectedPickerDate = self.gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : L102Language.isRTL ? Keys.localeEN.rawValue : Keys.localeEN.rawValue) ?? ""
        
        self.btnTime?.setTitle(self.gameDetailModel?.data?.time?.lowercased(), for: .normal)
        
        let time = self.gameDetailModel?.data?.time?.stringToDate(format: "h:mm a")
        self.selectedTime = time?.dateToString(format: "h:mm a").lowercased()
        
        if self.gameDetailModel?.data?.date == nil{
            self.choosenDate = Date().dateToString(format: "yyyy-MM-dd").lowercased()
        }
        
        if isGameEdit {
            let gDate = ^self.gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue , locale:Keys.localeEN.rawValue).stringToDate(format: "dd/MM/yyyy, EEE")
            self.choosenDate = gDate.dateToString(format: "yyyy-MM-dd").lowercased()
        }
        
        showFieldName(from: ^gameDetailModel?.data?.fieldName)
        
        if let value = self.gameDetailModel?.data?.isPrivate {
            self.isPrivate = value ? "true" : "false"
            self.switchIsPrivate?.setOn(value, animated: false)
        }
        self.isStandBy?.isOn = ^gameDetailModel?.data?.standByEnable
        
        self.setPreFilledAge(minAge: self.gameDetailModel?.data?.minAge ?? 8 , maxAge: self.gameDetailModel?.data?.maxAge ?? 60)
        
        self.fieldId = self.gameDetailModel?.data?.fieldId
        self.txtMatchType?.text = L102Language.isRTL ? self.gameDetailModel?.data?.matchType?.ar : self.gameDetailModel?.data?.matchType?.en
        self.txtFieldType?.text =  L102Language.isRTL ? self.gameDetailModel?.data?.fieldType?.ar : self.gameDetailModel?.data?.fieldType?.en
        
        self.fieldTypeId = self.gameDetailModel?.data?.fieldType?._id
        self.matchTypeId = self.gameDetailModel?.data?.matchType?._id
        self.fieldSizeId = self.gameDetailModel?.data?.fieldSize?._id
        
        self.toggleUserInteraction([btnTime , btnDate ], [txtFieldType , txtFieldDuration], isEnable: true)
        
        
        self.txtFieldNoOfPlayer.text = self.gameDetailModel?.data?.playersNeeded?.toString
        self.txtViewAboutGame.text = self.gameDetailModel?.data?.description
        
        self.btnSelectLocation.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), for: .normal)
        
        if isGameEdit{
            self.lcHieghtConstraintBottomBtn?.constant = 0
            self.btnSubmitAndInvitePeople.isHidden = true
        }
        self.btnPost.setTitle("Save".localized, for: .normal)
        
        self.latitude  = gameDetailModel?.data?.location?[1]
        self.longitude = gameDetailModel?.data?.location?[0]
        
        self.txtFieldDuration.text = ^gameDetailModel?.data?.duration?.replacingOccurrences(of: "string.hrs".localized , with: "")
        
        if ^gameDetailModel?.data?.isField {
            self.toggleUserInteraction([btnDate , btnTime , btnFieldDuration ], [txtFieldDuration , txtFieldType], isEnable: false)
        }
//
//        if isSTCPaySelected{
//
//            self.currencyId = /self.arrCurrencies?.first?._id
//
//            if  L102Language.isRTL {
//                self.lblCurrency.text = /self.arrCurrencies?.first?.nameAr
//            }
//            else{
//                self.lblCurrency.text = /self.arrCurrencies?.first?.nameEn
//            }
//
//        }
        btnSelectLocation.setTitleColor(UIColor.appColorB3B3B3, for: .normal)
    }
    
    func setPreFilledAge (minAge : Int , maxAge : Int) {
        
        self.minAge = minAge
        self.maxAge = maxAge
        
        lblSelectedAgeRange?.text = L102Language.isRTL ? "\(maxAge) - \(minAge)" : "\(minAge) - \(maxAge)"
        
        
        sliderAge?.selectedMinValue = CGFloat(minAge)
        sliderAge?.selectedMaxValue = CGFloat(maxAge)
        sliderAge?.refresh()
    }
    
    
    func setFieldTypeId(id : String?) {
        
        guard let selectedIndex = self.index else {return}
        
        switch(selectedIndex) {
            
        case 3:
            fieldTypeId = id
            
        case 4:
            matchTypeId = id
            
        case 5:
            fieldSizeId = id
            
        default:
            break
        }
    }
    
    
    //MARK: - Set Up tagViews
    func setTagViewValues(arr : [LanguageHandlerString]?) {
        
        guard let arrayTags = arr else {return}
        let arrForHieght = arrayTags.map{return $0.ar!}
        
        self.viewPlayerPositions?.tags = NSMutableArray(array : arrayTags)
        self.viewPlayerPositions?.isRTL = L102Language.isRTL
        self.viewPlayerPositions?.tagTextFont = UIFont(name: HelperNames.fontBoldName.get(), size: 12)
        
        guard let arrTemp : [Float] = self.layout.calculateContentHeight(arrForHieght) as? Array else{return}
        
        ez.runThisInMainThread {
            
            self.constraintViewPlayerPositionHeight?.constant = CGFloat(arrTemp[0]) + 50.0
            //            self.viewPlayerPositions.layoutIfNeeded()
            self.view.layoutIfNeeded()
        }
        
        self.viewPlayerPositions?.delegate = self
        self.viewPlayerPositions?.collectionView.reloadData()
        
        
        // for Game Edit
        if isGameEdit {
            
            
            
            var selectedPositionList:[LanguageHandlerString] = []
            arr?.forEach({ (position) in
                
                if ^self.gameDetailModel?.data?.position?.contains(where: {$0._id == ^position._id}){
                    selectedPositionList.append(position)
                }
                
            })
            self.viewPlayerPositions?.selectedTags = NSMutableArray(array: selectedPositionList ?? [])
            
            self.selectedTags =  selectedPositionList//self.gameDetailModel?.data?.position ?? []
            
            self.viewPlayerPositions?.collectionView.reloadData()
            btnSelectAllTags?.isSelected = self.selectedTags.count == ^arr?.count
        }
    }
    
    
    //MARK:- Show Picker for Time And Date
    
    @objc func showDatePicker(sender: UIButton, pickerTitle: String, type: String) {
        
        let today = Date()
        
        // Formatter for parsing "30/July/2025, Wed"
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "dd/MMMM/yyyy, EEE"
        
        // Try reading selected date from btnDate
        //        guard let selectedDateText = btnDate.titleLabel?.text,
        //              let selectedDateFromText = dateFormatter.date(from: selectedDateText) else {
        //
        //            Alerts.shared.show(
        //                alert: Alert.oops.getLocalised(),
        //                message: "Please select a date first.".localized,
        //                type: .info
        //            )
        //            return
        //        }
        
        let selectedDateText =  self.selectedPickerDate
        
        let selectedDateFromText = dateFormatter.date(from: selectedDateText)
        
        // Helper values
        let isRTL = L102Language.isRTL
        let min24HourDateFromCurrent = Calendar.current.date(byAdding: .day, value: 1, to: today)!
        let isStcDefaultSelected = ((isStcGameEdit && isAnyPlayerJoined) || (isStcGameEdit && isSTCPaySelected))
        let sixMonthsLater = Calendar.current.date(byAdding: .month, value: 6, to: today)
        
        // Determine if selected date is today
        let isBtnDateToday = Calendar.current.isDate(selectedDateFromText ?? Date(), inSameDayAs: today)
        
        // Decide minimum date/time to allow
        var minDateToShow: Date = today
        if type == DateTimePickerMode.time.get() {
            // Time picker - restrict past time if date is today
            minDateToShow = isBtnDateToday ? today : Calendar.current.startOfDay(for: selectedDateFromText ?? Date())
        } else {
            // Date picker - respect STC pay rule
            minDateToShow = isStcDefaultSelected ? min24HourDateFromCurrent : today
        }

        // Show the picker
        DatePickerDialog(showCancelButton: true).show(
            pickerTitle,
            doneButtonTitle: "buttonTitle.done".localized,
            cancelButtonTitle: "buttonTitle.cancel".localized,
            defaultLocale: !isRTL,
            defaultDate: today,
            minimumDate: minDateToShow,
            maximumDate: type == DateTimePickerMode.date.get() ? sixMonthsLater : nil,
            datePickerMode: type == DateTimePickerMode.date.get() ? .dateAndTime : .time,
            lastText: sender.title(for: .normal)
        ) { [weak self] dateTime in
            
            guard let self = self else { return }

            if isStcDefaultSelected, let dateTime = dateTime {
                let isSelectedTimeLessThan24Hour = false // Add your actual 24h logic here if needed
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
    
    
  /*  @objc func showDatePicker(sender : UIButton  , pickerTitle : String , type : String) {
        
        let date = btnDate.titleLabel?.text
        let dateToday =  L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue)  :  Date().dateToString(format: Keys.dateFormatWithDay.rawValue)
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
                                                            if isSelectedTimeLessThan24Hour{
                                                                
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
    
    @objc func updateTheUI(_ dateTime: Date?, _ type : String) {
        if(type == DateTimePickerMode.date.get()) {
            let dateString = L102Language.isRTL ? dateTime?.dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : dateTime?.dateToString(format: Keys.dateFormatWithDay.rawValue)
            btnDate.setTitle(dateString, for: .normal)
            
            selectedPickerDate = dateTime?.dateToString(format: Keys.dateFormatWithDay.rawValue) ?? ""
            
            //Also set the time as well from here:
            let timeString = dateTime?.dateToString(format: "h:mm a").lowercased()
            btnTime?.setTitle(timeString, for: .normal)
            
        } else {
            let timeString = dateTime?.dateToString(format: "h:mm a").lowercased()
            btnTime?.setTitle(timeString, for: .normal)
        }
        self.selectedTime = dateTime?.dateToString(format: "h:mm a").lowercased()
        self.choosenDate = dateTime?.dateToString(format: "yyyy-MM-dd").lowercased()
    }
    
    //MARK:- Configure Picker View - For Match Type, Field Type , No Of Players Needed
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = L102Language.isRTL ? array[0].ar : array[0].en
        self.setFieldTypeId(id: array[0]._id)
        
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: {[weak self] (index , item) in
            
            guard let item = item as? LanguageHandlerString else {return}
            textField?.text = (L102Language.isRTL ? item.ar : item.en)
            self?.setFieldTypeId(id: item._id)
        })
    }
    
    //MARK:- Configure Picker View -  No Of Players Needed
    func configurePickerViewsPlayer(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = array[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            textField?.text = array[index]
        })
    }
    
    
    //MARK: - Delegate from Already Book A Field For This Game
    func actionMyBookingsData(myBookingFieldData : GetMyBookingsData? ){
        
        guard let latitude = myBookingFieldData?.fieldLocation?[1] , let longitude = myBookingFieldData?.fieldLocation?[0] else {return}
        
        self.toggleUserInteraction([btnTime , btnDate  ,btnFieldType], [txtFieldType , txtFieldDuration], isEnable: false)
        
        self.btnSelectLocation.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , for: .normal)
        self.btnSelectLocation.setTitle(myBookingFieldData?.fieldAddress, for: .normal)
        
        self.btnDate.setTitle(myBookingFieldData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue), for: .normal) // change
        
        selectedPickerDate = myBookingFieldData?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue) ?? ""
        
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
        self.btnTime?.setTitle(myBookingFieldData?.time?.lowercased(), for: .normal)
        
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
        self.heightFromAbove?.constant = 16.0
        
        
    }
    
    //MARk: - Disable UserInteraction Of UIButtons
    
    func toggleUserInteraction(_ arrButtons : [UIButton?] , _ arrTxtFields : [UITextField?] ,isEnable : Bool) {
        
        for textField in arrTxtFields {
            textField?.isUserInteractionEnabled = isEnable
        }
        
        for  button in arrButtons {
            button?.isUserInteractionEnabled = isEnable
        }
    }
    
    
    ///MARK:- show FieldName if Game is Linked with ANy Field
    func showFieldName(from fieldName : String?) {
        
        if(^fieldName == "" ) {
            self.vwFirstName?.isHidden = true
            self.constVwNameHeight?.constant = 0
        }else {
            self.vwFirstName?.isHidden = false
            self.constVwNameHeight?.constant = 79
            self.txtFieldName?.text = ^fieldName
        }
    }
    
    
    // setGameImageDict
    func setGameImageDict(original : String? , thumbnail : String?) {
        
        self.dictCoverImage["original"]  = ^original
        self.dictCoverImage["thumbnail"] = ^thumbnail
        
    }
    
    //MARK: - Validation  Functions
    func Validate() -> Valid {
        
        let location = self.btnSelectLocation.title(for: .normal)?.trim() == "SelectLocation".localized ? nil : self.btnSelectLocation.title(for: .normal)?.trim()
        
        let value : Valid = Validation.sharedInstance.validate(createPickupGames: ^txtFieldGameTitle?.text?.trim(), price: txtFieldPrice.text?.trim() , playersNeeded: self.txtFieldNoOfPlayer.text?.trim() , location : location , fieldType : txtFieldType.text?.trim(), matchType : ^txtMatchType?.text?.trim() , gameDuration : txtFieldDuration.text?.trim() , gameDescr: self.txtViewAboutGame.text,stcGame: isSTCPaySelected, year: self.arraySelectedYear)
        
        return value
    }
    
    
    //MARK: - Api Functions - Create Pick Up Game
    func apiCreatePickupGames() {
        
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
        
        let arrTagsId = self.selectedTags.map{return $0._id}
        
        let arrTagsJson = convertArrayIntoJson(array: arrTagsId as! [String])
        let finalArrTags = arrTagsJson == "[]" ? nil : arrTagsJson
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        let settings = Settings(gender: nil,yob: self.arraySelectedYear)
        
    //    let switchCaptainVSCaptainEnabled = switchCaptainVsCaptain.isOn ? "true" : "false"
            
        var jsonSettings:String?
        do {
            
            let encodedData = try JSONEncoder().encode(settings)
            jsonSettings = String(data: encodedData,encoding: .utf8)
            
        }catch let error{
            debugPrint(error)
        }
        
        APIManager.shared.request(with: GameEndPoint.createPickupGames(title: ^txtFieldGameTitle?.text, date: gameDate, time: self.btnTime?.titleLabel?.text , lat: self.latitude, lng: self.longitude, address: self.btnSelectLocation.title(for: .normal), fieldId: self.fieldId ?? nil, isPrivate: self.isPrivate, description: self.txtViewAboutGame.text, price: txtFieldPrice.text, minAge: nil, maxAge: nil, fieldType: fieldTypeId , matchType: matchTypeId, playersNeeded: txtFieldNoOfPlayer.text, position: finalArrTags , coverPic: dictOfImageJson , duration : slotDuration == "" ? txtFieldDuration.text : slotDuration , _id : gameId == "" ? (isGameEdit ? self.gameDetailModel?.data?._id : nil) : gameId , offset: dateOffset.toString, standByEnabled: ^isStandBy?.isOn, currencyId: self.currencyId, showContact: ^switchIsCallsEnabled?.isOn ? ("True") : ("False"), paymentType: isSTCPaySelected ? "stcPay" : "cash", enableGLive: self.enableGlive == nil ? nil : ^self.enableGlive ? "True" : "False", disableGLive: isGliveSelectedInOrderSummary, settings: jsonSettings, pinned: gameDetailModel?.data?.pinned ?? UserSingleton.shared.canPinGame, premium: nil,fieldSize: nil,gameType: nil, captainVsCaptain: "false"), completion:  { [weak self] (response) in
            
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
                        self?.openSuccessOfEdit()
                    }
                    
                    
                    
                } else {
                    if isFromMyBooking {
                        self?.delegate?.updatedBookingFieldData(createPickupModal : response.data)
                    } //update My Booking Home Data
                    //Add Glive Payment Flow
                    if model.enableGLive && ^self?.isGliveSelectedInOrderSummary{
                        self?.payForGLive(fieldData: response, invitePeople: invitePeople, isFromMyGamePlaceHolder: self?.isFromMyGamePlaceHolder ?? false, isFromMyBooking: isFromMyBooking)
                    } else {
                        self?.invitePeopleFlow(fieldData: response, invitePeople: invitePeople)
                    }
                }
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func openSuccessOfEdit(){
        
        ez.runThisAfterDelay(seconds: 1.5 , after: {
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = ^self.gameDetailModel?.data?.tryOut ? .editTryoutPopup : .editGamePopup
            ez.topMostVC?.presentVC(vc)
        })
    }
    
    func getPrevoiusGameData(){
        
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
                self?.preFillGameData()
                //                self?.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
                
                self?.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
                
                self?.selectedPickerDate = L102Language.isRTL ? Date().dateToString(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue)
                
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
                
                
            case .failure(let err):
                print(err)
                
                 Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^err.0 , type: .info)
                
            }
            }, loader: true)
    }
    
    func showSTCPayPopup(data:Any?,completion:@escaping (Any?)->()){
        
        if ez.topMostVC is STCPayPopupViewController {
            return
        }
        let stcNo = UserSingleton.shared.loggedInUser?.data?.stcPayNo
        
        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.isFromCreateGame = true
        vc.popUpType = (stcNo != nil && !(^stcNo?.replacingOccurrences(of: "+966", with: "").isBlank)) ? PopType.stc_confirm_no : PopType.stc_enter_no
        vc.popupData = data
        vc.blockDataUpdate = completion
        ez.topMostVC?.presentVC(vc)
        
    }
    
    // validateGameData
    
    func validateGameData () {
        
        
        print("\(^choosenDate) \(^selectedTime)")
        
        let date = "\(^choosenDate) \(^selectedTime)".stringToDate(format:"yyyy-MM-dd h:mm a")
        let value = Validate()
        
        switch value {
        case .success:
            
            if ^selectedDate?.isTimeLessThan12Noon {
               
             
                let stringWithTime = UserSingleton.isClubAccount ? "timerAlertTryout".localizeWithFormat(arguments: (^self.btnTime.titleLabel?.text)) : "timeLimitAlert".localizeWithFormat(arguments: (^self.btnTime.titleLabel?.text))
                
                
                stringWithTime.alert(title: nil, options: "No".localized, "Yes".localized, completion: { [weak self] (selectedOption) in
                    if selectedOption == "Yes".localized {
                        if UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true{
                            self?.showPhonePopup()
                        }else{
                            
                            if ^self?.isSTCPaySelected && !(^self?.isStcGameEdit){
                                
                                self?.showSTCPayPopup(data: nil, completion: { (data) in
                                    
                                    self?.apiCreatePickupGames()
                                    
                                })
                                
                            }else{
                                
                                self?.apiCreatePickupGames()
                                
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
                            
                            self.apiCreatePickupGames()
                            
                        })
                        
                    }else{
                        
                        self.apiCreatePickupGames()
                        
                    }
                }
                
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func getCurrency(){
        APIManager.shared.request(with: HomeEndPoint.getCurrency, completion: {[weak self] (response) in
            switch response {
            case .success(let responseValue):
                guard let response = responseValue  as? CurrencyModel else {return}
                self?.arrCurrencies = response.data?.currencies
                self?.arrFieldSize = response.data?.fieldSizes ?? []
                self?.arrCoverPics = response.data?.coverPics ?? []
                                
                if ^self?.isGameEdit {
                    
                   
                    return
                }
                
                
                self?.currencyId = ^self?.arrCurrencies?.first?._id
                
                if  L102Language.isRTL {
                    
                  //  self?.lblCurrency.text = ^self?.arrCurrencies?.first?.nameAr
                    
                    if ^self?.arrCurrencies?.first?.nameEn == "SAR"{
                        self?.sarString = ^self?.arrCurrencies?.first?.nameEn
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
                    
                   // self?.lblCurrency.text = ^self?.arrCurrencies?.first?.nameEn
                    
                    if ^self?.arrCurrencies?.first?.nameEn == "SAR"{
                        self?.sarString = ^self?.arrCurrencies?.first?.nameEn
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
    
    
    //MARK: - Open GLive Payment View
    func payForGLive(fieldData: CreatePickupGamesModal, invitePeople:Bool, isFromMyGamePlaceHolder:Bool, isFromMyBooking: Bool) {
        guard let vc = R.storyboard.gLive.gliveOptionViewController() else { return }
        vc.fieldId = fieldData.data?.fieldId
        vc.invitePeople = invitePeople
        vc.isFromMyGamePlaceHolder = isFromMyGamePlaceHolder
        vc.isFromMyBooking = isFromMyBooking
        vc.pickupGameModel = fieldData
        self.pushVC(vc)
    }
    
    //MARK: - Invite People Flow
    func invitePeopleFlow(fieldData response: CreatePickupGamesModal, invitePeople:Bool) {
        
        guard let model = response.data else { return }
        
        if invitePeople {
            
            if let id = model._id {
                self.gameId = id
            }
            
            let vc = StoryboardScene.PickupGame.invitePlayerViewController.instantiate()
            vc.gameData = ((gameId : model._id , thumbnailURL : model.coverPic?.thumbnail))
            vc.createPickupModal = response.data
            vc.inviteData = (title :  response.data?.title , date : response.data?.date , time : response.data?.time)
            vc.isFromGamePickUp = true
            
            self.pushVC(vc)
            
        } else {
            
            if self.isFromMyGamePlaceHolder == false {
                
                let viewControllers: [UIViewController] = (self.navigationController!.viewControllers) as [UIViewController];
                
                _ = self.navigationController!.popToViewController(viewControllers[viewControllers.count - (isFromMyBooking ? 3 : 2)], animated: true);
                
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
    }
    
    // Api Upload Image
    func apiUploadImageOrVideo(img  : UIImage?) {
        
        APIManager.shared.request(withImage: HomeEndPoint.uploadImageOrVideo , image: img , imageName : "imageToUpload")  {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                
                self?.setGameImageDict(original : ^model.data?.original , thumbnail : ^model.data?.thumbnail)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }
    }
    
    
    //Get Match & Fieled Type
    func apiGetMatchAndFieldType() {
        
        APIManager.shared.request(with: GameEndPoint.getMatchType, completion: {[weak self] (response) in
            
            switch response{
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? MatchAndFieldTypeModal else {return}
                guard let  arrGroundType = response.data?.groundtypes , let arrMatchType = response.data?.matchType else {return}
                
                self?.arrFieldType = arrGroundType
                self?.arrMatchType = arrMatchType
                
                if(^self?.arrMatchType?.count > 0 ) && !(^self?.isGameEdit){
                    
                    self?.txtMatchType?.text =  L102Language.isRTL ? arrMatchType[0].ar :   arrMatchType[0].en
                    self?.matchTypeId = ^arrMatchType[0]._id
                    
                }
                
                if(^self?.arrFieldType?.count > 0 ) && !(^self?.isGameEdit){
                    
                    self?.txtFieldType?.text =  L102Language.isRTL ? arrGroundType[0].ar :   arrGroundType[0].en
                    self?.fieldTypeId = ^arrGroundType[0]._id
                }
                //self?.txtFieldType.text =
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: false)
    }
    
    
    // Position Listings
    func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arrTags = responses.data  else {return}
                
                self?.arrTags = arrTags
                self?.setTagViewValues(arr : self?.arrTags)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    
    //MARK: - Function Notification Recieved from Order Summary
    
    @objc func notificationReceived(_ notification: Notification) {
        
        if  let fieldDetail = notification.userInfo?["fieldDetailModel"] as? DescriptionData {
            print(fieldDetail)
        }
        
        guard let fieldDetailModel = notification.userInfo?["fieldDetailModel"] as? DescriptionData , let date = notification.userInfo?["bookingDate"] as? String, let time = notification.userInfo?["bookingTime"]  as? String , let latitude = fieldDetailModel.location?[1] , let longitude = fieldDetailModel.location?[0] , let paymentModel = notification.userInfo?["paymentModel"] as? PaymentModel else { return}
        
        showFieldName(from: ^fieldDetailModel.name)
        
        imgCoverPhoto?.loadImageWithUrl(with: URL.init(string: ^fieldDetailModel.mainImage?.original), placeholderImage: nil, options: []) { (image, erro, valueType, ur) in
        }
        
        setGameImageDict(original: ^fieldDetailModel.mainImage?.original, thumbnail: ^fieldDetailModel.mainImage?.thumbnail)
        
        //        self.constHeightFieldName.constant = 72
        //        self.txtFieldName.text = /fieldDetailModel.name
        
        if let slot = paymentModel.slotDuration {
            slotDuration = slot
        }
        
        self.toggleUserInteraction( [self.btnTime , self.btnDate  , self.btnFieldType] , [self.txtFieldType , self.txtFieldDuration], isEnable: false )
        
        self.btnSelectLocation.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , for: .normal)
        self.btnSelectLocation.setTitle(fieldDetailModel.address, for: .normal)
        
        
        //Change
        //        let dated =  date.stringToDateWithFormat(format: "dd MMM yyyy").formated(withFormat: Keys.dateFormatWithDay.rawValue)?.toString(format: Keys.dateFormatWithDay.rawValue)
        
        let dated = date.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        //        self.btnTime.setTitle(time, for: .normal)
        //        self.btnDate.setTitle(dated, for: .normal)
        
        btnDate.setTitle(dated, for: .normal)
        btnTime?.setTitle(time, for: .normal)
        selectedPickerDate = date.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeEN.rawValue : Keys.localeEN.rawValue)
        
        let gTime = time.stringToDate(format: "h:mm a")
        self.selectedTime = gTime.dateToString(format: "h:mm a").lowercased()
        let gDate = date.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue , locale:Keys.localeEN.rawValue).stringToDate(format: "dd/MM/yyyy, EEE")
        self.choosenDate = gDate.dateToString(format: "yyyy-MM-dd").lowercased()
        
        //        self.btnDate.titleLabel?.text = dated
        //        self.btnTime?.titleLabel?.text = time
        self.fieldTypeId = fieldDetailModel.groundType?._id
        
        self.txtFieldType?.text = L102Language.isRTL ? fieldDetailModel.groundType?.ar?.capitalized : fieldDetailModel.groundType?.en?.capitalized
        self.txtFieldDuration.text = ^paymentModel.slotDuration + " " + "string.hrs".localized
        self.fieldId = fieldDetailModel._id
        
        if isGameEdit{
            self.enableGlive = ^fieldDetailModel.gLiveExists && ^paymentModel.gliveSelected
        }else{
            self.enableGlive = nil
        }
        
        self.isGliveSelectedInOrderSummary = ^paymentModel.gliveSelected
        self.isGlivePageActionDone = false
        self.latitude = latitude
        self.longitude = longitude
        
        self.lblInfoCopyPrevoiusData?.isHidden = true
        self.switchGetPrevoiusData?.isHidden = true
        self.heightFromAbove?.constant = 16.0
        
    }
    
    func configurePickerViewsYear(array : [String] , textField : UITextField?){
        
        textFieldYear?.tintColor = UIColor.clear
        textField?.inputView = self.pickerViewYear
        textField?.becomeFirstResponder()
        
//        textField?.text = array[0]
//        self.pickerViewYear.selectRow(0, inComponent: 0, animated: true)
        
        pickerViewYear.addKeyboardToolBar()
        textFieldYear?.addDoneOnKeyboardWithTarget(self, action: #selector(self.onDoneYearSelection))
        
        pickerViewDataSourceYear = PickerViewCustomDataSource(picker: pickerViewYear, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
//            textField?.text = array[index]
        })
    }
    
    @objc func onDoneYearSelection(){
        
        viewAddedYears.isHidden = false
        
        let index = self.pickerViewYear.selectedRow(inComponent: 0)
//        textFieldYear?.text = self.arrayYear[index]
        if arraySelectedYear.contains(self.arrayYear[index]){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Year already selected".localized , type: .info)
            self.textFieldYear?.resignFirstResponder()
            return
        }

        arraySelectedYear.append(self.arrayYear[index])
        self.dataSourceYearCollectionView?.items = self.arraySelectedYear
        self.collectionViewYears.reloadData()
        
        btnSelectYear?.isUserInteractionEnabled = true
        textFieldYear?.isUserInteractionEnabled = arraySelectedYear.count < maximumYearsAddLimit
        viewSelectYear?.alpha = arraySelectedYear.count < maximumYearsAddLimit ? 1 : 0.5

//        ez.runThisAfterDelay(seconds: 0.1) {
//        
//            let item = self.collectionViewYears.numberOfItems(inSection: 0) - 1
//            let lastItemIndex = IndexPath(item: item, section: 0)
//            self.collectionViewYears.scrollToItem(at: lastItemIndex, at: .left, animated: true)
//            
//        }
        
//        btnSelectYear?.setTitle("", for: .normal)
        self.textFieldYear?.resignFirstResponder()
    }
    
    @IBAction func didTapSelectYear(_ sender: UIButton) {
        
        if (isAnyPlayerJoined){
            return
        }
        
        if (arraySelectedYear.count >= maximumYearsAddLimit){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You can select maximum 10 years only".localized , type: .info)

            return
        }
        
        configurePickerViewsYear(array: arrayYear, textField: textFieldYear)
        
    }
    
    //MARK: - btn Action Game Duration
    @IBAction func actionGameDuration(_ sender: Any) {
        
        if txtFieldDuration.isUserInteractionEnabled {
            self.configurePickerViewsPlayer(array : Arrays.gameDuration.get() , textField : txtFieldDuration)
        }
    }
    
    @IBAction func didTapPaymentInfo(_ sender: UIButton) {
        
        if ez.topMostVC is STCPayPopupViewController {
            return
        }
        
        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.popUpType = PopType.stcPopupInfo
        ez.topMostVC?.presentVC(vc)
        
    }
    
    @IBAction func actionPaymentType(_ sender: UIButton) {
        
        if !canSelectSTCPay{
            if !isSTCPaySelected{
                lblPaymentAlert?.isHidden = false
                setPaymentAlertText()
            }
            return
        }
        
        let arr = ["Cash".localized,L102Language.isRTL ? "الدفع الاكتروني" : "Online Payment".localized]
        
        txtfieldPaymentType?.inputView = self.pickerView
        txtfieldPaymentType?.becomeFirstResponder()
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        //        pickerView.addKeyboardToolBar()
        txtfieldPaymentType?.addRightButtonOnKeyboardWithText("Done".localized, target: self, action: #selector(self.actionSelectPaymentType(selector:)))
        
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: arr , columns: 1, aSelectedStringBlock: {[weak self] (index , item) in
            
            //            if let val = item as? String{
            //                self?.lblPaymentType.text = val
            //                self?.isSTCPaySelected = index == 1
            //            }
            
        })
        
    }
    
    func setPaymentAlertText(){
        
        if (sarString == "string.SAR".localized){
            
            lblPaymentAlert?.text = "In order to select Online Payment, the game time must be more than 24 hours from current time".localized
        }else{
            
            lblPaymentAlert?.text = "In order to select Online Payment, the game must be more than 24 hours from current time and currency must be SAR".localized
            
        }
    }
    
    @objc func actionSelectPaymentType(selector:UITextField){
        
       
        
        var index = pickerView.selectedRow(inComponent: 0)
        
        lblPaymentAlert?.isHidden = !(index == 1 && !canSelectSTCPay)
        
        if (!(^lblPaymentAlert?.isHidden)){
            setPaymentAlertText()
            
        }
        
        index = !canSelectSTCPay && index == 1 ? 0 : index
        
        self.isSTCPaySelected = index == 1
        
        self.view.endEditing(true)

    }
    
    @IBAction func actiongetPrevoiusGameData(_ sender: UISwitch) {
        if sender.isOn{
            self.getPrevoiusGameData()
        }
        else{
            self.resetEachField()
        }
    }
    
    func resetEachField(){
        
        self.imgCamera.image =  R.image.ic_camera_upload()
        self.imgCoverPhoto?.image = nil
        self.btnUploadCoverImg.setTitle("lblUploadCover".localized, for: .normal)
        self.dictCoverImage = [:]
        
        self.lblCurrency.text = "string.SAR".localized
        self.sarString = "string.SAR".localized
        self.currencyId = nil
        self.txtFieldGameTitle?.text = ""
        self.txtFieldPrice.text = ""
        
        self.btnSelectLocation.setTitle("SelectLocation".localized, for: .normal)
        
        self.btnDate.setTitle(L102Language.isRTL ? Date().dateToStringArabic(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue), for: .normal)
        
        selectedPickerDate = L102Language.isRTL ? Date().dateToString(format: Keys.dateFormatWithDay.rawValue) : Date().dateToString(format: Keys.dateFormatWithDay.rawValue)
        
        self.btnTime?.setTitle(Date().dateToString(format: "h:mm a").lowercased(), for: .normal)
        
        self.selectedTime = Date().dateToString(format: "h:mm a").lowercased()
        self.choosenDate = Date().dateToString(format: "yyyy-MM-dd").lowercased()
        
        self.isPrivate = "false"
        self.isStandBy?.isOn = false
        self.setPreFilledAge(minAge: 8 , maxAge: 60)
        
        self.apiGetMatchAndFieldType()
        
        self.txtViewAboutGame.text = ""
        self.btnSelectLocation.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red: 0.7233634591, green: 0.7233806252, blue: 0.7233713269, alpha: 1), for: .normal)
        
        //        self.lcHieghtConstraintBottomBtn.constant = 0
        self.btnPost.setTitle("Save".localized, for: .normal)
        
        self.latitude  = nil
        self.longitude = nil
        self.txtFieldDuration.text = ""
        
        self.viewPlayerPositions?.selectedTags = []
        self.selectedTags = []
        self.viewPlayerPositions?.collectionView.reloadData()
        
        
        
        
        
        
        //        if let original = self.gameDetailModel?.data?.coverPic?.original {
        //
        //            self.imgCoverPhoto.loadImageWithUrl(with: URL(string: original) , completed: nil)
        //            imgCamera.image = nil
        //            btnUploadCoverImg.setTitle("", for: .normal)
        //
        //            if original != "" {
        //                self.dictCoverImage["original"]  = gameDetailModel?.data?.coverPic?.original
        //                self.dictCoverImage["thumbnail"] = gameDetailModel?.data?.coverPic?.thumbnail
        //            }
        //        }
        
        //        self.lblCurrency.text =  L102Language.isRTL ? (self.gameDetailModel?.data?.currencyId?.nameAr) : (self.gameDetailModel?.data?.currencyId?.nameEn)
        //        self.currencyId = self.gameDetailModel?.data?.currencyId?._id
        //        self.txtFieldGameTitle.text = self.gameDetailModel?.data?.title
        //        self.txtFieldPrice.text = self.gameDetailModel?.data?.price?.toString
        //        self.btnSelectLocation.setTitle(self.gameDetailModel?.data?.address, for: .normal)
        
        //        self.btnDate.setTitle(self.gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: Keys.dateFormatWithDay.rawValue, locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue), for: .normal) // change
        //
        //        self.btnTime.setTitle(self.gameDetailModel?.data?.time?.lowercased(), for: .normal)
        //        showFieldName(from: /gameDetailModel?.data?.fieldName)
        
        //        if let value = self.gameDetailModel?.data?.isPrivate {
        //            self.isPrivate = value ? "true" : "false"
        //            self.switchIsPrivate.setOn(value, animated: false)
        //        }
        //        self.isStandBy.isOn = /gameDetailModel?.data?.standByEnable
        
        //        self.setPreFilledAge(minAge: /self.gameDetailModel?.data?.minAge , maxAge: /self.gameDetailModel?.data?.maxAge)
        //        self.fieldId = self.gameDetailModel?.data?.fieldId
        //        self.txtMatchType.text = L102Language.isRTL ? self.gameDetailModel?.data?.matchType?.ar : self.gameDetailModel?.data?.matchType?.en
        
        //        self.txtFieldType.text =  L102Language.isRTL ? self.gameDetailModel?.data?.fieldType?.ar : self.gameDetailModel?.data?.fieldType?.en
        
        //        self.fieldTypeId = self.gameDetailModel?.data?.fieldType?._id
        //        self.matchTypeId = self.gameDetailModel?.data?.matchType?._id
        
        //        self.toggleUserInteraction([btnTime , btnDate ], [txtFieldType , txtFieldDuration], isEnable: true)
        
        
        //        self.txtFieldNoOfPlayer.text = self.gameDetailModel?.data?.playersNeeded?.toString
        //        self.txtViewAboutGame.text = self.gameDetailModel?.data?.description
        
        //        self.btnSelectLocation.setTitleColor(.black, for: .normal)
        
        //        self.lcHieghtConstraintBottomBtn.constant = 0
        //        self.btnPost.setTitle("Save".localized, for: .normal)
        
        //        self.latitude  = gameDetailModel?.data?.location?[1]
        //        self.longitude = gameDetailModel?.data?.location?[0]
        
        //        self.txtFieldDuration.text = /gameDetailModel?.data?.duration?.replacingOccurrences(of: "string.hrs".localized , with: "")
        
        //        if gameDetailModel?.data?.isField == 1 {
        //            self.toggleUserInteraction([btnDate , btnTime , btnFieldDuration ], [txtFieldDuration , txtFieldType], isEnable: false)
        //        }
        
        
        switchIsCallsEnabled?.isOn = true
        isStandBy?.isOn = true
    }

    
}

//MARK: - Button Actions
extension CreatePickupGameViewController {
    
    @IBAction func actionCurrencyPicker(_ sender: UIButton) {
        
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
                if val == "SAR" || val == "ريال سعودي"{
                    self?.sarString = val
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    self?.lblCurrency.attributedText = NSAttributedString.withTextAndIcon(
                        text: "",
                        icon: "\u{e900}",
                        textFont: textFont,
                        iconSize: 12,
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
    
    @IBAction func actionBtnUploadCoverImage(_ sender: UIButton) {
        
        self.view.endEditing(true)
        
        ez.runThisInMainThread {
            
            CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = true
            
            CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: {[weak self] (img , _ , _, videoUrl) in
                
                self?.imgCoverPhoto?.image = img
                sender.setTitle("", for: .normal)
                self?.imgCamera.image = nil
                self?.btnUploadCoverImg.setTitle("", for: .normal)
                
                self?.apiUploadImageOrVideo(img: img)
                
            }) {}
        }
    }
    
    @IBAction func actionBtnSelectLocation(_ sender: UIButton) {
        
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
    
    @objc func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        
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
        btnSelectLocation.setTitleColor(AppMode.isDarkMode ?  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , for: .normal)
        self.btnSelectLocation?.setTitle("\(^address)", for: .normal)
        self.fieldId = nil
        self.toggleUserInteraction([btnTime , btnDate ], [txtFieldType , txtFieldDuration], isEnable: ^address != "" )
        
        self.lblInfoCopyPrevoiusData?.isHidden = false
        self.switchGetPrevoiusData?.isHidden = false
        self.heightFromAbove?.constant = 60.0
        self.fieldCountryCodeSelected = countryCode
    }
    
    @IBAction func actionBtnCollection(_ sender: UIButton) {
        
        self.view.endEditing(true)
        
        self.index = sender.tag
        
        switch sender.tag {
            
        case 1:
            if isFromMyBooking {
                
            }else {
                
//                if isStcGameEdit && !canSelectSTCPay && isSTCPaySelected{ //game time left is less than 24 hour// cannot change date time
//
//                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot edit game time if game remaining hours are less than 24 hrs.".localized , type: .info)
//                    return
//                }
                
                showDatePicker(sender: sender, pickerTitle: "pickerTitle.selectDate".localized, type: DateTimePickerMode.date.get())
            }
            
            
        case 2 :
            // No need to perform action on time selection.
            if isFromMyBooking {
                
            }else {
                showDatePicker(sender: sender, pickerTitle: "pickerTitle.selectTime".localized, type: DateTimePickerMode.time.get())
            }
            
        case 3:
            
            if isFromMyBooking {} else{
                
                guard let arrFieldType = self.arrFieldType else {return }
                
                if arrFieldType.count != 0 && ^txtFieldType.isUserInteractionEnabled{
                    self.configurePickerViews(array : arrFieldType , textField : txtFieldType)
                }
                
            }
            
        case 4:
            
            if self.arrMatchType?.count != 0 {
                
                guard let arrMatchType = self.arrMatchType else {return}
                self.configurePickerViews(array : arrMatchType , textField : txtMatchType)
            }
            
        case 5:
            
            if !(^UserSingleton.shared.loggedInUser?.data?.clubAccount){
                
                self.configurePickerViewsPlayer(array : Arrays.noOfPlayers.get() , textField : txtFieldNoOfPlayer)
            }else{
                
                txtFieldNoOfPlayer.becomeFirstResponder()
            }
            
        default:
            break
        }
    }
    
    @IBAction func actionSwitchPrivateGame(_ sender: UISwitch) {
        
        self.isPrivate = sender.isOn ? "true" :  "false"
    }
    
    @IBAction func actionSwitchStandby(_ sender: UISwitch) {
        
        sender.isOn = !sender.isOn
    }
    
    @IBAction func actionSubmit(_ sender: UIButton) {
        
        invitePeople = true
        validateGameData ()
    }
    
    @IBAction func actionBtnPost(_ sender: UIButton) {
        
        invitePeople = false
        validateGameData ()
    }
    
    
    @IBAction func actionBtnSelectAllPositions(_ sender: UIButton) {
        
        if !sender.isSelected {
            
            self.viewPlayerPositions?.selectedTags = NSMutableArray(array : self.arrTags)
            self.selectedTags = self.arrTags
            
        }else {
            
            self.viewPlayerPositions?.selectedTags = NSMutableArray(array: [LanguageHandlerString]())
            self.selectedTags.removeAll()
        }
        
        sender.isSelected = !sender.isSelected
        
        self.viewPlayerPositions?.collectionView.reloadData()
    }
    
    //MARK: - Delegate
    func getSelectedArr(_ selectedArr: [Any]!) {
        
        guard let arrSelected : [LanguageHandlerString] = selectedArr as? [LanguageHandlerString] else{return}
        self.selectedTags =  arrSelected
        
        self.selectedTags.forEach { (tag) in
            debugPrint(tag.en)
        }
        
        btnSelectAllTags?.isSelected = self.arrTags.count == self.selectedTags.count
    }
    
    func showPhonePopup(){
        let vc = StoryboardScene.LoginAndSignup.phoneVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
    }
    
    func showOTPPopup(countryCode:String,phoneNum:String,isSaudi:Bool){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        vc.countryCode = countryCode
        vc.phoneNumber = phoneNum
        vc.isSaudiNumber = isSaudi
        self.present(vc, animated: false, completion: nil)
    }
}

// MARK: - RangeSeekSliderDelegate
extension CreatePickupGameViewController: RangeSeekSliderDelegate {
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        self.maxAge = Int(maxValue)
        self.minAge = Int(minValue)
        lblSelectedAgeRange?.text =  L102Language.isRTL == true ? "\(self.maxAge) - \(self.minAge)": "\(self.minAge) - \(self.maxAge)"
    }
}

extension CreatePickupGameViewController:PhoneVerificationPopupDelegate, OTPVerificationPopupDelegate{
    
    
    func otpVerifiedForEmail(email: String) {
        
    }
    
    func otpSent(countryCode: String, phoneNum: String, isSaudi: Bool, isSTC: Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }

    func otpVerified(countryCode:String,phoneNum:String){
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser

    }
    
}


extension CreatePickupGameViewController{
    
    func configureYearsCollectionView(arr: [Any]){
        
        if let layout = collectionViewYears?.collectionViewLayout as? UICollectionViewFlowLayout {
//            layout.estimatedItemSize = CGSize(width: 1.0, height: 1.0)
            layout.scrollDirection = .horizontal
        }
        
        
        let width = ((UIScreen.main.bounds.width - 48)/2)
                
        dataSourceYearCollectionView = CollectionViewDataSource.init(items: arr , collectionView: collectionViewYears, cellIdentifier: CellIdentifiers.HashTagCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 32, cellWidth: 100, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            
            let cell = cell as? HashTagCollectionViewCell
            cell?.btnTitle.tag = ^indexPath?.row
            cell?.btnTitle.addTarget(self, action: #selector(self.didTapYear(sender:)), for: .touchUpInside)
            cell?.lblTitle.text = self.arraySelectedYear[^indexPath?.row]
            cell?.lblTitle.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            cell?.lblTitle.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
        })
        
        dataSourceYearCollectionView?.sizeForItemAt = { (indexPath)-> CGSize in

//            let cell = self.collectionViewYears.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.HashTagCollectionViewCell.rawValue, for: indexPath) as? HashTagCollectionViewCell
//
//            let size: CGSize = cell?.contentView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize) ?? CGSize.zero
//            debugPrint(size.width)
//            return CGSize(width: size.width + 24, height: 48)
//            
//            guard let self = self else { return .zero }

              let text = self.arraySelectedYear[indexPath.row]
              let font = UIFont.systemFont(ofSize: 14) // Match your label’s font
              let attributes: [NSAttributedString.Key: Any] = [.font: font]
              let textSize = (text as NSString).size(withAttributes: attributes)
              
              return CGSize(width: textSize.width + 32, height: 48) // +padding

        }
        
        self.collectionViewYears?.dataSource = dataSourceYearCollectionView
        self.collectionViewYears?.delegate   = dataSourceYearCollectionView
        
    }
    
    @objc func didTapYear(sender:UIButton){
        
        if isAnyPlayerJoined{
            return
        }
        
        self.arraySelectedYear.remove(at: sender.tag)
        self.dataSourceYearCollectionView?.items = self.arraySelectedYear
        self.collectionViewYears.reloadData()
        
        btnSelectYear?.isUserInteractionEnabled = true
        viewSelectYear?.alpha = arraySelectedYear.count < maximumYearsAddLimit ? 1 : 0.5
        textFieldYear?.isUserInteractionEnabled = arraySelectedYear.count < maximumYearsAddLimit
        
        viewAddedYears.isHidden = self.arraySelectedYear.isEmpty
    }
    
}
