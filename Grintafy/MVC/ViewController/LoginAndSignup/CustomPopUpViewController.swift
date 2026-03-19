//
//  CustomPopUpViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 03/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import SDWebImage
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

enum popUpTableCellTypeEnum : Int{

    case RecurrentDateCell = 1
    case PlayerPositionCell
    case FieldReviewCell
}

enum ENUM_CANCEL_REASONS : String{

    case feeds = "feeds"
    case games = "games"
    case players = "players"
    case camps = "camps"
}

enum PopType : Int {

    case ReviewPopUp = 1
    case ConfirmedBookingPopUp
    case CreateGamePopUp
    case SetSkillsPopUp
    case AdsBannerPopUp
    case AdsPopUp
    case GuestLoginPopUp
    case GameOnGoing
    case HelpPopup
    case profileUpdate
    case stc_payment_detail
    case stc_confirm_no
    case stc_enter_no
    case academyRegistration
    case stcPopupInfo
    case selectReason
    case any
    case onlinePaymentInfo
    case editGamePopup
    case editTryoutPopup
    case academySubscription
    case registrationConfirmDetails
    case challengePost
    case commonPopup
    case whatsNew
    case promo
    case paymentSafe
    case feedCancelReason
    case deleteAccount
    case alertBox
    case grintaChallengePost
    case campRegisterConfirmDetails
    case campPaymentDetails
    case grintafyPlusOrPremiumAccountAlert
    case subscribeToChangeCard
    case subscibtionCongratulations
    case grintafyPlusInfo
    case chooseACard
    case cardChangedSuccess
    case popupAgreeTerms
    case callOrganizer
    case coinGamePayment
    case createBattle
    case acceptBattle
    case uploadPost
}

enum popUpDismissState : Int {
    
    case login
    case signup
    case same
}

protocol CustomPopUpViewControllerDelegate {
    func openChat(userId : String? , userName: String? , profilePic : String?)
    func stcPopUpDidClickProceedToPayment(popupData:Any?)
    func didConfirmedDetails()
    func didClosePopup(popupType:PopType)
    //func openMyBookings()
}

extension CustomPopUpViewControllerDelegate{
    func stcPopUpDidClickProceedToPayment(popupData:Any?){}
    func openChat(userId : String? , userName: String? , profilePic : String?){}
    func didConfirmedDetails(){}
    func didClosePopup(popupType:PopType){}
}


class CustomPopUpViewController: BaseViewController {
    
    var popUpType : PopType!
    var titleText = ""
    var descText  = ""
    var image : UIImage?
    var gameOngoingText: String?
    var amountWithCoin:Double=0.0
    
    @IBOutlet weak var heightConstraintReviewPopup: NSLayoutConstraint!
    var cancelReasonType:ENUM_CANCEL_REASONS = .games
    @IBOutlet weak var lblSubtitleVideoUnderReview: LabelSubTitle!
    @IBOutlet weak var imageViewIconCommonPopup: UIImageViewCustom!
    @IBOutlet weak var lblSubtitleCommonPopup: LabelSubTitle!
    @IBOutlet weak var lblTextCommonPopup: LabelRadioTitle!
    @IBOutlet weak var viewCommonPopup: AnimatableView!
    @IBOutlet weak var viewPopupChallengePost: AnimatableView!
    @IBOutlet weak var viewSeparator: UIView!
    @IBOutlet weak var viewReviewHeader: UIView!
    @IBOutlet weak var btnSubmitReason: UIButton!
    @IBOutlet weak var textViewReason: AnimatableTextView!
    @IBOutlet weak var textFieldSelectReason: ACFloatingTextfield!
    @IBOutlet weak var lblSelectReason: UILabel!
    @IBOutlet weak var btnCloseReasonPopup: UIButton!
    @IBOutlet weak var viewCancelGameReason: UIView!
    @IBOutlet weak var lblPickupGameCreatedSuc: UILabel!
    @IBOutlet weak var viewBackground: UIView!
    
    //MARK : - PopUp Review
    @IBOutlet weak var viewReviewPopUp: AnimatableView!
    @IBOutlet weak var viewBookingConfirmedPopUp: AnimatableView!
    @IBOutlet weak var viewCreateGamePopUp : AnimatableView!

    @IBOutlet weak var viewPopUpSetSkills: AnimatableView!
    @IBOutlet weak var viewAdvertisementPopUp: AnimatableView!
    
    @IBOutlet weak var viewGuestLoginPopUp: UIView!
    @IBOutlet weak var viewAdvertismentBanner: UIView!
    
    //gameOnGoing
    @IBOutlet weak var viewGameOnGoingPopUp: AnimatableView!
    
    @IBOutlet weak var viewGoToProfile: AnimatableView!
    // FieldReviewData Property
    @IBOutlet weak var tableViewReview: UITableView!
    @IBOutlet weak var lblReviewCount: UILabel!
    @IBOutlet var lblOngoing: UILabel!
    
    @IBOutlet weak var labelCancel: UILabel!
    @IBOutlet weak var btnSubmitCancelView: UIButton!
    @IBOutlet weak var btnCancelVieww: UIButton!
    @IBOutlet weak var btnArrowDownCare: UIButton!
    
    @IBOutlet weak var viewCoinPaymentSuccessPopup: UIView!
    @IBOutlet weak var labelCoinTitle: LabelRadioTitle!
    @IBOutlet weak var labelCoinSubtitle: LabelSubTitle!
    @IBOutlet weak var labelCoinGameName: LabelSubTitle!
    @IBOutlet weak var labelCoinCount: LabelSubTitle!
    
    @IBOutlet weak var labelThanksVideo: LabelRadioTitle!
    
    var popupData:Any?
    var tableDataSourceReview : TableViewDataSource?
    var arrDataSource : [FieldReviewData]?
    var arrDataSourceString : [String]?
    
    
    var arrDataSourcePosition : [LanguageHandlerString?]?
    
    var isRecurrentPopUp  = false
    var popUpCellType : popUpTableCellTypeEnum = .FieldReviewCell
    
    var imageUrl : String?
    var adsTitle : String?
    var adsDescr : String?
    var adId : String?
    
    var webUrl : String?
    var bookingConfirmedText : String?
    
    var blockUpdateOnSelectReason:((LanguageHandlerString?,String?)->())?
    
    var popState : popUpDismissState!
    
    var delegate : CustomPopUpViewControllerDelegate?
    
    var arrayReasons:[LanguageHandlerString] = []{
        didSet{
            
            switch (cancelReasonType){
                
            case .games,.players,.camps:
                textFieldSelectReason?.placeholder = "Select your reason".localized
                textFieldSelectReason?.labelPlaceholder?.textAlignment = L102Language.isRTL ? .right : .left
                arrayReasons.insert(LanguageHandlerString(ar: "أختر السبب", en: "Select your reason"), at: 0)
                arrayReasons.append(LanguageHandlerString.init(ar: "اخرى", en: "Other"))
                textFieldSelectReason?.textAlignment = L102Language.isRTL ? .right : .left
                self.configureReasonPickerView(array: arrayReasons.map({L102Language.isRTL ? /$0.ar : /$0.en}), textField: textFieldSelectReason)
                
            case .feeds:
                
                arrayReasons.insert(LanguageHandlerString(ar: "أختر السبب", en: "Select your reason"), at: 0)
                self.configureReasonPickerView(array: arrayReasons.map({L102Language.isRTL ? /$0.ar : /$0.en}), textField: textFieldSelectReason)

            }
            
            
        }
    }
    
    var imageIconCommonPopup:UIImage?
    var titleCommonPopup:String?
    var subtitlCommonPopup:String?
    
    // MARK: - Booking confirm
    @IBOutlet weak var lblBookingTitle: UILabel!
    @IBOutlet weak var lblBookingText: UILabel!
 
 
    // MARK: - PickUpGamePopUp delegate
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDesc: UILabel!
    
    // IBOutlet AdvertisementPopUp
    @IBOutlet weak var imageViewAdvertisment: UIImageView!
    @IBOutlet weak var lblAdsTitle: UILabel!
    @IBOutlet weak var lblAdsDescritpion: UILabel!
    @IBOutlet weak var lblSideMenu: UILabel!
    @IBOutlet weak var btnMyBookings: UIButton!

    //IBOutlet Banner
    @IBOutlet weak var lblAdsBannerTitle: UILabel!
    @IBOutlet weak var imageViewAdsBanner: UIImageView!
    @IBOutlet weak var imageViewMyBooking: UIImageView!
    @IBOutlet weak var imageViewGameCreated: UIImageView!

    @IBOutlet weak var vwGuestLoginHeaderVwBg: UIView!
    @IBOutlet weak var imgVwGrintafyLogo: UIImageView!
    @IBOutlet weak var btnLogIn: UIButton!
    @IBOutlet weak var btnCreateAnAccount: UIButton!
    @IBOutlet weak var lblIWillJoin: UILabel!
    @IBOutlet weak var btnLater: UIButton!
    
    @IBOutlet weak var imgVwVotePopUp: UIImageView!
    @IBOutlet weak var lblUpdateYourProfile: UILabel!
    @IBOutlet weak var LblGoToYourProfile: UILabel!
    @IBOutlet weak var btnGoToProfileScreen: UIButton!
    
    var pickerReasonViewDataSource:PickerViewCustomDataSource?
    var reasonPickerView = UIPickerView()
    
        let disposeBag = DisposeBag()
        
        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
            imageViewMyBooking.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "checkbox_dark") : #imageLiteral(resourceName: "ic_check_booking")
            imgVwGrintafyLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "Group 7") : #imageLiteral(resourceName: "GrintafyLogo CMYK")
            imgVwVotePopUp.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_vote_popup_dark") : #imageLiteral(resourceName: "ic_vote_popup_dark")
            imageViewGameCreated.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "checkbox_dark") : #imageLiteral(resourceName: "ic_check_booking")

            btnCreateAnAccount.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnMyBookings.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnGoToProfileScreen.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnLogIn.setBackgroundColor(AppMode.isDarkMode ? .clear : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1), forState: .normal)
            btnLogIn.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
            btnLater.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
            btnLater.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            btnLogIn.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            btnCreateAnAccount.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            btnGoToProfileScreen.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            btnSubmitReason.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            
            btnCloseReasonPopup.tintColor = UIColor.white
            
            themeService.rx
        
                .bind({ $0.popUpBackgroundColor }, to: (viewGoToProfile.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblUpdateYourProfile.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (LblGoToYourProfile.rx.textColor))
                .disposed(by: self.disposeBag)

            
            themeService.rx
                .bind({ $0.popUpBackgroundColor }, to: (viewGuestLoginPopUp.rx.backgroundColor))
                .bind({ $0.myGamesCardBgColor }, to: (vwGuestLoginHeaderVwBg.rx.backgroundColor))
                .bind({ $0.editProfileButtonBackgroundColor }, to: (lblIWillJoin.rx.textColor))
                .disposed(by: self.disposeBag)

            
            themeService.rx
//                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.popUpBackgroundColor }, to: (viewBookingConfirmedPopUp.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblBookingTitle.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblBookingText.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblSideMenu.rx.textColor))
                .disposed(by: self.disposeBag)

            themeService.rx
                .bind({ $0.popUpBackgroundColor }, to: (viewCreateGamePopUp.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblTitle.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblDesc.rx.textColor))
                .disposed(by: self.disposeBag)
            
            themeService.rx
        
                .bind({ $0.popUpBackgroundColor }, to: (viewReviewPopUp.rx.backgroundColor))
                .bind({ $0.headerViewBackgroundColor }, to: (viewReviewHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblReviewCount.rx.textColor))
                .disposed(by: self.disposeBag)
            
            themeService.rx
                .bind({ $0.popUpBackgroundColor }, to: (viewPopupChallengePost.rx.backgroundColor))
                .disposed(by: self.disposeBag)
            
            themeService.rx
                .bind({ $0.popUpBackgroundColor }, to: (viewCommonPopup.rx.backgroundColor))
                .disposed(by: self.disposeBag)
            
            themeService.rx
                .bind({ $0.popUpBackgroundColor }, to: (viewCoinPaymentSuccessPopup.rx.backgroundColor))
                .disposed(by: self.disposeBag)

            viewSeparator.backgroundColor = AppMode.isDarkMode ? UIColor.clear : UIColor.lightGray
            
        }


    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()

        popState = .same
        viewBackground.backgroundColor = UIColor.clear
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.dismissVc(tapGestureRecognizer:)))
        self.viewBackground.addGestureRecognizer(tapGestureRecognizer)
        
        initWithAttribute(type: popUpType)
        
        labelCancel?.text = cancelReasonType == .camps  ? "camp.cancelCamp".localized : "Cancel Event".localized
        btnSubmitCancelView?.setTitle("Submit".localized, for: .normal)
        btnCancelVieww?.setTitle("Cancel".localized, for: .normal)
        
        if L102Language.isRTL {
            btnArrowDownCare?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        UIView.animate(withDuration: 0.15) { [weak self] in

            self?.viewBackground.backgroundColor = UIColor.black
            self?.viewBackground.layer.opacity = 0.77
        }
    }

    //MARK : - InitWithAttribute
    func initWithAttribute (type : PopType )  {
        self.selectPopType(type: type)
    }
    
    func resetMenu(){
        UserDefaults.standard.set(false, forKey: Keys.isGuestLogin.rawValue)
        UserDefaults.standard.set(false, forKey: "profileUpdatePopUp")
        UserDefaults.standard.set(true, forKey: "checkMiddleTab")
        UserDefaults.standard.removeObject(forKey: "GrintafyUser")
        UserDefaults.standard.removeObject(forKey: "Contacts")
        UserDefaults.standard.removeObject(forKey: "setCenterTabButton")
        UserDefaults.standard.removeObject(forKey: "checkChildTab")
     //   UserDefaults.standard.removeObject(forKey: "TutorialMenu")
        UserDefaults.standard.removeObject(forKey: "MenuButtonSelected")
        UserDefaults.standard.removeObject(forKey: "MenuButtonFirstSelected")
        UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
        UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
        UserDefaults.standard.removeObject(forKey: "showAnimationOneTime")
        UserDefaults.standard.removeObject(forKey: "PurchaseDataGrintafyy")
        UserDefaults.standard.removeObject(forKey: "ChangeCardDataGrintafyy")
        UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
        UserDefaults.standard.removeObject(forKey:  "checkIndexx")
        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
        UserDefaults.standard.removeObject(forKey: "SelectedForYouAll")
        UserDefaults.standard.removeObject(forKey: "selectedUpcoming")
        UserDefaults.standard.removeObject(forKey: "selectedChallengeUpcoming")
        UserDefaults.standard.removeObject(forKey: "SaveotherUserId")
        UserDefaults.standard.synchronize()
    }
    
    func selectPopType (type : PopType) {
    
        switch type {
         

        case .ReviewPopUp:
                viewReviewPopUp.isHidden = false
                setUpReviewPopUp()
            
        case .ConfirmedBookingPopUp :
                viewBookingConfirmedPopUp.isHidden  = false
                setUpConfirmedBookingView(str : ^bookingConfirmedText)
            
        case .cardChangedSuccess:
            viewCreateGamePopUp.isHidden = false
            lblPickupGameCreatedSuc.text = "Profile Card has been \n successfully updated".localized
            lblDesc.isHidden = true
            
        case .CreateGamePopUp :
                viewCreateGamePopUp.isHidden = false
                lblPickupGameCreatedSuc.text = UserSingleton.isClubAccount ? "Pick up Tryout created successfully".localized : "Pick up game created successfully".localized
            lblDesc.text = UserSingleton.isClubAccount ? "You can manage this Tryout in my games".localized : "You can manage this game in my games".localized

        case .editGamePopup :
            
            viewCreateGamePopUp.isHidden = false
            lblPickupGameCreatedSuc.text = "Your game edited successfully".localized

            lblTitle.text = "Your game edited successfully".localized
            lblDesc.text = "You can manage this game in my games".localized
            
        case .editTryoutPopup :
            
            viewCreateGamePopUp.isHidden = false
            lblPickupGameCreatedSuc.text = "Your Tryout edited successfully".localized

            lblTitle.text = "Your Tryout edited successfully".localized
            lblDesc.text = "You can manage this Tryout in my games".localized
            
        case .HelpPopup :
            viewCreateGamePopUp.isHidden = false
            lblTitle.text = "success_in_help".localized
            lblDesc.text = "alertHelpSuceess".localized
            
        case .SetSkillsPopUp:
                viewPopUpSetSkills.isHidden = false
            
        case .AdsBannerPopUp:
            viewAdvertismentBanner.isHidden = false
            self.setUpAdsBannerData()
            
            
        case .AdsPopUp:
            viewAdvertisementPopUp.isHidden = false
            self.setUpAdsPopUpData()
            
        case .GuestLoginPopUp:
            viewGuestLoginPopUp.isHidden = false
            
        case .GameOnGoing:
            viewGameOnGoingPopUp.isHidden = false
            lblOngoing.text = gameOngoingText
            
        case .profileUpdate:
//            viewGoToProfile.isHidden = false
            viewGoToProfile.isHidden = true

                
        case .selectReason:
            viewCancelGameReason.isHidden = false
            setCancelReasonPopupData()
            
        case .feedCancelReason:
            viewCancelGameReason.isHidden = false
            setFeedCancelReasonPopupData()
            
        case .challengePost:
            
            viewPopupChallengePost.isHidden = false
        case .grintaChallengePost:
            
            viewPopupChallengePost.isHidden = false
            lblSubtitleVideoUnderReview?.isHidden = true
            
        case .commonPopup:
            
            viewCommonPopup.isHidden = false
            imageViewIconCommonPopup.image = imageIconCommonPopup
            lblTextCommonPopup.text = titleCommonPopup
            lblSubtitleCommonPopup.text = subtitlCommonPopup
            
            lblSubtitleCommonPopup.isHidden = ^subtitlCommonPopup?.isEmpty || subtitlCommonPopup == nil
        case .coinGamePayment:
            viewCoinPaymentSuccessPopup.isHidden = false
            labelCoinTitle.text = "survey.thankyou".localized
            labelCoinSubtitle.text = "coinGame.paymentDone".localized
            
            if (popupData as? GameData)?.tryOut == true{
                labelCoinGameName.text = "\("coinGame.tryoutName".localized): \((popupData as? GameData)?.title ?? "")"
            }else{
                labelCoinGameName.text = "\("coinGame.gameName".localized): \((popupData as? GameData)?.title ?? "")"
            }
            labelCoinCount.text = "\("coinGame.TotalCoins".localized): \(amountWithCoin.toInt)"
        case .createBattle,.acceptBattle:
            viewPopupChallengePost.isHidden = false
            lblSubtitleVideoUnderReview?.text = type == .acceptBattle ?  "battle.videoSubmitted".localized : "battle.battleCreated".localized
            labelThanksVideo.text = "battle.get_ready_captain_v2".localized
        case .uploadPost:
            viewPopupChallengePost.isHidden = false
            lblSubtitleVideoUnderReview?.text = "Your video has been submitted".localized
            labelThanksVideo?.text = "ThankyouVideo".localized
        default:
            break
        }
    }
    
    
    
    //MARK : - Custom Methods
    func setUpReviewPopUp () {
        
        
        
        switch popUpCellType {
            
        case .RecurrentDateCell:
            configureTableView()
            lblReviewCount.text = "Dates".localized // reuse

            
        case .PlayerPositionCell:
            lblReviewCount.text = "PlayerPosition".localized // reuse
            
            let topInset: CGFloat = 20.0 // You can adjust this value as needed
            tableViewReview.contentInset = UIEdgeInsets(top: topInset, left: 0, bottom: 0, right: 0)
            heightConstraintReviewPopup.constant = ^arrDataSourcePosition?.count > 4 ? CGFloat(54 + ((4) * 64)) : CGFloat(54 + ((^arrDataSourcePosition?.count) * 64))

            configureTableView()
            tableDataSourceReview?.items = arrDataSourcePosition ?? []
            
            tableViewReview.reloadData()

    
        case .FieldReviewCell:
            configureTableView()
            if arrDataSource?.count == 1 {
                
                lblReviewCount.text = ^arrDataSource?.count.toString +  " " + "Review".localized
                
            }else {
                
                lblReviewCount.text = ^arrDataSource?.count.toString +  " " + "Reviews".localized
            }
            
        }
           
    }
    
 
    //MARK:- setUpBookingData
    
    func setUpConfirmedBookingView(str : String?) {
        
        lblBookingText.text = ^str + ". " + ^lblBookingText.text
    }

    
    
    func popUpTypeView (type : PopType) -> UIView {
    
        switch type {
            
        case .ReviewPopUp:
            return viewReviewPopUp
            
        case .ConfirmedBookingPopUp:
            return viewBookingConfirmedPopUp
            
        case .CreateGamePopUp, .HelpPopup,.editGamePopup,.editTryoutPopup :
            return viewCreateGamePopUp
            
        case .SetSkillsPopUp:
            return viewPopUpSetSkills
            
        case .AdsBannerPopUp:
            return viewAdvertismentBanner
            
            
        case .AdsPopUp:
            return viewAdvertisementPopUp
            
        case .GuestLoginPopUp:
            return viewGuestLoginPopUp
            
        case .GameOnGoing:
            return viewGameOnGoingPopUp
            
        case .profileUpdate:
            return viewGoToProfile
            
        case .selectReason,.feedCancelReason:
            return viewCancelGameReason
            
        case .challengePost,.grintaChallengePost:
            return viewPopupChallengePost
            
        case .commonPopup:
            return viewCommonPopup
            
        case .coinGamePayment:
            return viewCoinPaymentSuccessPopup
            
        default:
            
            return UIView()
            break
        }
    }
    
    func popUpTableCellType(type: popUpTableCellTypeEnum) -> String {
    
        switch type {
            
        case .RecurrentDateCell:
            return CellIdentifiers.ReviewPopUpTableCell1.rawValue
            
        case .PlayerPositionCell:
            return CellIdentifiers.GameDetailTableCell.rawValue
            
        default:
            return CellIdentifiers.ReviewPopUpTableCell.rawValue
        
        }
    }
    
    func setUpAdsBannerData() {
        
        viewAdvertismentBanner.addTapGesture { (gesture) in
            self.apiAdsClick()
        }
    
        self.imageViewAdsBanner.loadImageWithUrl(with: URL(string: imageUrl ?? ""), completed: nil)
        self.lblAdsBannerTitle.text = adsDescr

    }
    
    
    func setUpAdsPopUpData () {
        
        viewAdvertisementPopUp.addTapGesture { (gesture) in
            self.apiAdsClick()
        }
    
        self.imageViewAdvertisment.loadImageWithUrl(with: URL(string: imageUrl ?? ""), completed: nil)
        self.lblAdsTitle.text = adsTitle
        
        self.lblAdsDescritpion.text = adsDescr
    }
    
    
    func dismissPopUp (view : UIView,completion: (()->())? = nil) {
        
        switch popState {
            
        case .login?:
            
            self.dismiss(animated: false)
            
            let vc = StoryboardScene.Registration.registerLandingPageViewController.instantiate()
            self.resetMenu()
//            let  vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
            self.instantiateLoginOrRegisterVC(arrVC: [vc ])
            return
            
        case .signup?:
            
            self.dismiss(animated: false)
//            let  vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
//            let vc1 = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
            let vc = StoryboardScene.Registration.registerLandingPageViewController.instantiate()
            self.resetMenu()
            self.instantiateLoginOrRegisterVC(arrVC: [vc])
            
            return
        
        default:
            break
        }
        
        if let type = self.popUpType{
            
            switch (type){
                
            case.campPaymentDetails,.stc_payment_detail:
                (self.popupData as? GameData)?.promoData = nil
                
            case .CreateGamePopUp,.editGamePopup,.editTryoutPopup:
                
                if (UserSingleton.isClubAccount){
                    (UserSingleton.shared.tabbarController?.viewControllers?.first(where: {$0.isKind(of: MyGamesParentViewController.self)}) as? MyGamesParentViewController)?.tryOutVC?.updateGameListModel()
                }else{
                //    (UserSingleton.shared.tabbarController?.viewControllers?.first(where: {$0.isKind(of: MyGamesParentViewController.self)}) as? MyGamesParentViewController)?.gamesVc?.updateGameListModel()
                }
                
            default:
                break
            }
        }
        
    
        UIView.animate(withDuration: 0.25, animations: { [weak self] in
            
            view.transform = .init(translationX: 0, y: Screen.HEIGHT/1.5)
            self?.viewBackground.backgroundColor = UIColor.clear
            
        }) { (value) in
            self.dismissVC(completion: completion)
        }
    }
    
    func instantiateLoginOrRegisterVC (arrVC : [UIViewController]) {
        
        guard let window = (UIApplication.shared.delegate as? AppDelegate)?.window else { return }

        let navigationController = UINavigationController()
        navigationController.viewControllers = arrVC
        
        navigationController.navigationBar.isTranslucent = false
        navigationController.navigationBar.isHidden = true
        navigationController.modalPresentationStyle = .fullScreen
        
        ez.runThisAfterDelay(seconds: 0.1) {
            ez.topMostVC?.present(navigationController, animated: true, completion: nil)
        }
//        self.setWindowAnimation(window : window, rootViewController : navigationController , statusBarColor : UIColor.clear)
    }
    
    func setWindowAnimation(window : UIWindow , rootViewController : UIViewController , statusBarColor : UIColor) {
        
        if #available(iOS 13.0, *) {
            let tag = 3848245

            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = statusBarColor
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = statusBarColor
                keyWindow?.addSubview(statusBarView)
                
            }

        }else{
        
        UIApplication.shared.statusBarStyle = .lightContent
        let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
        statusBar.backgroundColor = statusBarColor
        }
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: {
            
            window.rootViewController = rootViewController
        }, completion: { completed in
            // maybe do something here
        })
    }
    
    
    //MARK: - Api Ads CLick
    func apiAdsClick() {
    
        APIManager.shared.request(with:  NotificationEndPoint.clicAds(adId: adId) , completion: {
            (response) in
            
            switch response {
                
            case .success(_):
                
                self.dismissPopUp(view: (self.popUpTypeView(type: self.popUpType)))
                
                var urlStr = ""
                
                if (self.webUrl?.contains("https://"))! {
                    urlStr = ^self.webUrl
                } else {
                    urlStr = "https://" + ^self.webUrl
                }
                
                let url  = URL(string: urlStr)
                
                if UIApplication.shared.canOpenURL(url!) {
                   // UIApplication.shared.openURL(url!)
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(url!, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(url!)
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: true)
    }
    
    
    //Mark: - Configure TableView
    func configureTableView () {
        
        tableViewReview.tableFooterView = UIView()
        
        tableDataSourceReview = TableViewDataSource(items: popUpCellType == .FieldReviewCell ? arrDataSource : arrDataSourceString , tableView: tableViewReview, cellIdentifier: self.popUpTableCellType(type: popUpCellType) , configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cellType = self?.popUpCellType else  {return}
            
            switch cellType {
                
            case .RecurrentDateCell  :
                if let cell = cell as? ReviewPopUpTableCell  , let row = indexPath?.row {
                    
                    if let data  = self?.arrDataSourceString?[row] {
                        cell.configureCellRecurrentDate(model : data)
                    }
                }
                
            case .PlayerPositionCell :
                if let cell = cell as? GameDetailTableCell , let indexPath = indexPath {
                    
                    if let position = item as? LanguageHandlerString {
                        
                        cell.configureGameDetailCellInDetail(position : position)
                    }
                }
                
            default:
                
                if let cell = cell as? ReviewPopUpTableCell , let item = item  as? FieldReviewData , let indexPath = indexPath {
                    cell.configureCell(model: item, indexPath: indexPath)
                }
            }
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
                
                guard let cellType = self?.popUpCellType else  {return}
                
                switch cellType {
                    
                case .RecurrentDateCell  : break
                    
                case .FieldReviewCell :
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    
                    guard let model = self?.arrDataSource?[indexPath.row] else {return}
                    let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
                    vc.otherUserId = model.ratedBy?._id
                    vc.modalPresentationStyle = .overFullScreen
                    navigationController.viewControllers = [vc]
                    navigationController.modalPresentationStyle = .overFullScreen

                    self?.presentVC(navigationController)
                    
                case .PlayerPositionCell :
                    break
            }
        }, willDisplayCell: nil, viewforHeaderInSection: nil)
        
        tableViewReview.dataSource = tableDataSourceReview
        tableViewReview.delegate   = tableDataSourceReview
        ez.runThisAfterDelay(seconds: 1) {
            self.setTableViewBgView()
        }
        
    }
    
    @IBAction func didTapOkForAcademy(_ sender: Any) {
        
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
    }
    
    @IBAction func actionCrossBannerAds(_ sender: Any) {
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
    }
    
    @IBAction func actionLoginOrCreateAccount(_ sender: UIButton) {
        
        UserDefaults.standard.set(false, forKey: Keys.isGuestLogin.rawValue)
        popState = sender.tag == 0 ? .login : .signup
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
    }
    
    @IBAction func actionJoinLater(_ sender: Any) {
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
    }
    
    @IBAction func openMyBookings(_ sender: Any) {
        
        let tabBar = ((((UIApplication.shared.delegate as? AppDelegate)?.window?.rootViewController as? UINavigationController)?.viewControllers.first as? LMRootViewController)?.leftVc?.homeTabVC as? HomeTabBarViewController)
        
        tabBar?.selectedIndex = 1
        
        tabBar?.viewControllers?.forEach({ vc in
            
            if let vc = vc as? MyGamesParentViewController{
                
                if (vc.isFristTime){
                    vc.isOpenMyBooking = true
                }else{
                    vc.openMyBookings()
                }
                
            }
            
        })
        
        UserSingleton.shared.defaultHomeSelectedIndex = 1
        
//        let vc = StoryboardScene.Feed2.bookingViewController.instantiate()
//            UIView.animate(withDuration: 0.25, animations: { [weak self] in
//
//                self?.viewBookingConfirmedPopUp.transform = .init(translationX: 0, y: Screen.HEIGHT/1.5)
//                self?.viewBackground.backgroundColor = UIColor.clear
//
//            }) { (value) in
//                self.dismissVC(completion: {
//                    ez.topMostVC?.pushVC(vc)
//                })
//            }

        self.dismissVC(completion: {
//                            ez.topMostVC?.pushVC(vc)
                        })
    }
    
    @IBAction func actionGoToProfile(_ sender: Any) {
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
        
        vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
        vc.scrolltoInfo = true
        ez.topMostVC?.pushVC(vc)
    }
    
    
    //MARK : - UITapGesture handler
    @objc func dismissVc (tapGestureRecognizer: UITapGestureRecognizer) {
                
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType)) {
            self.delegate?.didClosePopup(popupType: self.popUpType)
        }
    }
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (^tableDataSourceReview?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = popUpCellType == .PlayerPositionCell ? "noSpecificPosition".localized : ""
            //"noplayerfound".localized
            emptyLabel.textAlignment = .center
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            self.tableViewReview?.backgroundView = emptyLabel
            
            self.tableDataSourceReview?.items = []
            self.tableViewReview?.reloadData()
            
        }else {
            self.tableViewReview?.backgroundView = nil
        }
    }
}

extension CustomPopUpViewController{
    
    //MARK: - Api Ads CLick
    func apiGetReasons() {
        
        APIManager.shared.request(with:  GameEndPoint.getCancelReasons(type: cancelReasonType.rawValue) , completion: {
            (response) in
            
            switch response {
                
            case .success(let data):
                
                self.arrayReasons = (data as? [LanguageHandlerString]) ?? []
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiGetFeedCancelReasons() {
        
        APIManager.shared.request(with:  GameEndPoint.feedCancelReasons , completion: {
            (response) in
            
            switch response {
                
            case .success(let data):
                
                self.arrayReasons = (data as? [LanguageHandlerString]) ?? []
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }

    
    @IBAction func actionSelectReasonClose(_ sender: UIButton) {
        
        self.dismissPopUp(view: (self.popUpTypeView(type: self.popUpType)))

    }
    
    @IBAction func didTapCancelGame(_ sender: UIButton) {
        
        self.dismissPopUp(view: (self.popUpTypeView(type: self.popUpType)))
    }
    
    @IBAction func didTapSelectReason(_ sender: UIButton) {
        
        textFieldSelectReason.becomeFirstResponder()
        
    }
    
    func setCancelReasonPopupData(){
        
        apiGetReasons()
        
        switch (cancelReasonType){
            
        case .players:
            
            textViewReason.placeholderText = "Write the reason to cancel game...".localized
            
        case .feeds:
            
            textViewReason.placeholderText = "Write the reason to cancel game...".localized
            
        case .games:
            
            textViewReason.placeholderText = "Write the reason to cancel game...".localized
            
        case .camps:
            
            textViewReason.placeholderText = "Write the reason...".localized
            
        }
        
        textViewReason.textColor = UIColor.white
        textFieldSelectReason.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    func setFeedCancelReasonPopupData(){
        
        apiGetFeedCancelReasons()
        textViewReason.placeholderText = "Write the reason to cancel game...".localized
        textViewReason.textColor = UIColor.white
        textFieldSelectReason.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    //MARK:- Configure Picker View - For Match Type, Field Type , No Of Players Needed
    func configureReasonPickerView(array : [String] , textField : UITextField?){
        
        textField?.tintColor = UIColor.clear
        textField?.inputView = self.reasonPickerView
        textField?.text = array[0]
        
        
        
        self.reasonPickerView.selectRow(0, inComponent: 0, animated: true)
        //        reasonPickerView.addKeyboardToolBar()
        self.textFieldSelectReason.addDoneOnKeyboardWithTarget(self, action: #selector(self.didDoneOnSelectReason(sender:)))
        
        pickerReasonViewDataSource = PickerViewCustomDataSource(picker: reasonPickerView, items: array , columns: 1, aSelectedStringBlock: {[weak self] (index , item) in
            
            guard let item = item as? String else {return}
            textField?.text = item
            
            
        })
        
    }
    
    @objc func didDoneOnSelectReason(sender:UITextField) {
        
        let selectedReason = self.arrayReasons[self.reasonPickerView.selectedRow(inComponent: 0)]
        textFieldSelectReason.text = L102Language.isRTL ? selectedReason.ar : selectedReason.en
        textFieldSelectReason.resignFirstResponder()
        textViewReason.resignFirstResponder()
        
        textViewReason.isHidden = !(selectedReason._id == nil && self.reasonPickerView.selectedRow(inComponent: 0) != 0)
        
    }
    
    @IBAction func didTapSubmitGameReason(_ sender: UIButton) {
        
        if (self.arrayReasons.isEmpty){
            return
        }
        
        let selectedReason = self.arrayReasons[self.reasonPickerView.selectedRow(inComponent: 0)]
        let reason = selectedReason._id == nil ? nil : selectedReason
        
        if ^textViewReason.text.trimmed().isBlank && selectedReason._id == nil && self.reasonPickerView.selectedRow(inComponent: 0) != 0{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Write the reason".localized, type: .info)
            return
            
        }else if selectedReason._id == nil && self.reasonPickerView.selectedRow(inComponent: 0) == 0{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select a reason".localized, type: .info)
            return
        }
        
        textFieldSelectReason.resignFirstResponder()
        textViewReason.resignFirstResponder()
        
        blockUpdateOnSelectReason?(reason,reason == nil ? textViewReason.text.trimmed() : nil)
        self.dismissPopUp(view: (self.popUpTypeView(type: self.popUpType)))
    }
    
}
