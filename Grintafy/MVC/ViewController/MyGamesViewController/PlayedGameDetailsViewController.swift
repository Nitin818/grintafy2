//
//  PlayedGameDetailsViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/22/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import SDWebImage
//import HCSStarRatingView
//import GrowingTextView
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import MBCircularProgressBar

class PlayedGameDetailsViewController: BaseViewController {
    
    @IBOutlet weak var lblPriceDuration: UILabel!
    @IBOutlet weak var viewSupportChat: UIView!
    @IBOutlet var lblSubtitles: [UILabel]!
    @IBOutlet weak var imageViewManOfTheMatchBackground: UIImageView!
    @IBOutlet weak var imageViewNoManShield: UIImageView!
    
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var imageViewCrown: UIImageView!
    @IBOutlet weak var imageViewNoManOfTheMatch: UIImageView!
    @IBOutlet weak var lblManOfTheMatchVotes: LabelTitle!
    @IBOutlet weak var progressManOfTheMatch: MKMagneticProgress!
    @IBOutlet weak var imageViewManOfTheMatch: UIImageView!
    @IBOutlet weak var viewNoManOfTheMatch: UIView!
    @IBOutlet weak var imageViewChatSupport: UIImageView!
    @IBOutlet weak var imageViewReceipt: UIImageView!
    @IBOutlet weak var lblGamePaymentType: LabelTitleGreen!

    @IBOutlet weak var stackViewPayment: UIStackView!
    @IBOutlet weak var viewRecieptHeader: UIView!
    
    @IBOutlet weak var btnSupportChat: UIButton!
    @IBOutlet weak var imageViewStcPayIcon: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblRateOrganizerSubtitle: UILabel!
    @IBOutlet weak var lblRatePlayerSubtitle: UILabel!
    @IBOutlet weak var lblGliveGameEnded: UILabel!
    @IBOutlet weak var lblGameEnded: UILabel!
    @IBOutlet var lblRatingInfoCollection: [UILabel]!
    @IBOutlet var imgGLive: UIStackView!
    @IBOutlet var lblMatchName: UILabel!
    @IBOutlet var lblGameDateAndTime: UILabel!
    @IBOutlet var lblPosition: UILabel!
    @IBOutlet var lblManOfTheMatch: UILabel?
    @IBOutlet var lblVotePercentage: UILabel!
    @IBOutlet var grintaCard: GrintafyPlayerCard?
    @IBOutlet var subViewGrintaCard: UIView?
    @IBOutlet var subViewNoShow: UIView!
    @IBOutlet var subViewVoteForManOfTheMatch: UIView!
    @IBOutlet var subViewRequestACopy: UIView!
    @IBOutlet var subViewManOfTheMatch: UIView!
    @IBOutlet var subViewRateFields: UIView!
    @IBOutlet var subViewBannerNotification: UIView!
    @IBOutlet var subViewRateOtherPlayers: UIView!
    @IBOutlet var subViewUploadScorecard: UIView!
    @IBOutlet var subViewAlreadyVoted: UIView?
    @IBOutlet var subViewFieldAlreadyRated: UIView?
    @IBOutlet var subViewManOfTheMatchDetails: UIView!
    @IBOutlet weak var subViewRateOrganiser: UIView!
    @IBOutlet weak var subViewOrganiserAlreadyRated: UIView!
    @IBOutlet var imgGLiveBanner: UIImageView!
    @IBOutlet var nextIcons: [UIImageView]!
    @IBOutlet var imgManOfTheMatchPlaceholder: UIImageView!
    @IBOutlet var imgRateOtherPlayers: UIImageView!
    @IBOutlet var imgVoteForMan: UIImageView!
    @IBOutlet var imgUploadScorecard: UIImageView!
    @IBOutlet var imgRateFields: UIImageView!
    @IBOutlet var imgRequestACopy: UIImageView!
    @IBOutlet var btnBroadcasts: UIButton!
    @IBOutlet var btnGroupChat: UIButton!
    @IBOutlet weak var viewOrganiserratingPopup: UIView!
    
    @IBOutlet weak var imgOrganiserRateBackground: UIImageView!
    @IBOutlet weak var imgOrganiser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblNameRateOrganiser: UILabel!
    @IBOutlet weak var lblGameNameRateOrganiser: UILabel!
    @IBOutlet weak var viewStarRating: FixedCosmosView!
    @IBOutlet weak var tvReviewRateOrganiser: GrowingTextView!
    @IBOutlet weak var lblGameTimeRateOrganiser: UILabel!
    @IBOutlet weak var lblRateYrOrg: UILabel!
    @IBOutlet weak var viewCardRateOrganiser: UIView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var vwDetails: UIView!
    @IBOutlet weak var btnViewDetails: UIButton!
    @IBOutlet weak var btnMarkPlayers: UIButton!
    @IBOutlet weak var btnSubmitRateOrgnr: UIButton!
    @IBOutlet weak var vwNoShowSubSub: UIView!
    @IBOutlet weak var vwManOfMatch: UIView!
    @IBOutlet weak var vwRateOtherPlayers: UIView!
    @IBOutlet weak var vwVoteForMOTM: UIView!
    @IBOutlet weak var vwUploadScoreCard: UIView!
    @IBOutlet weak var vwRateFields: UIView!
    @IBOutlet weak var vwRateOrganiser: UIView!
    @IBOutlet weak var vwRequestCopy: UIView!
    
    @IBOutlet weak var vwOrganisorPopUp: UIView!

    var gameDetailModel : GameDetailModel?{
        didSet{
            paymentDisplayData()
        }
    }
    var gameSectionType : GameSectionType?
    var isCreator = false
    var isOpenVoting = false
    var isOpenVoting2 = false //Manpreet
    var shouldOpenTeamSorting = false
    var isFromDiscover = false
    weak var delegate : GameDetailViewControllerDelegate?
    var shouldRefresh = false
    var hasFlippedImage = false
    var isRedirectedFromChat = false
    var isRedirectedFromChatToRatePlayer = false
    var isFromUploadScoreCard = false
    var gameIdFromChat:String?
    var achievementData:AchievementsData?
    let disposeBag = DisposeBag()
    var isTryout:Bool{
        get{
            return ^gameDetailModel?.data?.tryOut
        }
    }
    
    func setUpTheme() {

        lblManOfTheMatch?.text = "No Man Of The Match".localized
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        imgManOfTheMatchPlaceholder.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_vote_manom.png") : #imageLiteral(resourceName: "ic_vote_man_btn.png")
        imgVoteForMan.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_vote_manom.png") : #imageLiteral(resourceName: "ic_vote_man_btn.png")
        imgRateOtherPlayers.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_rate_player.png") : #imageLiteral(resourceName: "ic_rating_playes_btn.png")
        imgUploadScorecard.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_scorecard_upload.png") : #imageLiteral(resourceName: "ic_upload_score_card_btn.png")
        imgRateFields.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_rate_field.png") : #imageLiteral(resourceName: "Group 4 Copy 2")
        imgOrganiserRateBackground.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_rate_field.png") : #imageLiteral(resourceName: "Group 4 Copy 2")
        imgRequestACopy.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_rqst_bd_cst.png") : #imageLiteral(resourceName: "ic_rqst_bd_cst")

        nextIcons[0].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")
        nextIcons[1].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")
        nextIcons[2].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")
        nextIcons[3].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")
        nextIcons[4].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")
        nextIcons[5].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")
        nextIcons[6].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")
        nextIcons[7].image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_small_new") : #imageLiteral(resourceName: "ic_next_small")

        imgOrganiser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : .black
        grintaCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
         btnViewDetails.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.1764705882, green: 0.1764705882, blue: 0.1764705882, alpha: 1) , for: .normal)
        btnBroadcasts.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.1764705882, green: 0.1764705882, blue: 0.1764705882, alpha: 1) , for: .normal)
        btnGroupChat.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.1764705882, green: 0.1764705882, blue: 0.1764705882, alpha: 1) , for: .normal)

        btnBroadcasts.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "Ic_broadcast_newdark") : #imageLiteral(resourceName: "Ic_broadcast_newdark") , for: .normal)
        btnGroupChat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_new_dark") : #imageLiteral(resourceName: "ic_chat_group") , for: .normal)

        btnSubmitRateOrgnr.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)

        themeService.rx
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwOrganisorPopUp.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblNameRateOrganiser.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameNameRateOrganiser.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTimeRateOrganiser.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblRateYrOrg.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (tvReviewRateOrganiser.rx.textColor))

            .disposed(by: self.disposeBag)

        
        lblRatingInfoCollection.forEach { (label) in
            label.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.6797759533, green: 0.6091520786, blue: 0.5098599792, alpha: 1)
        }
        
        if let subviewVoted = subViewAlreadyVoted{
            themeService.rx
                .bind({ $0.yellowColor }, to: (subviewVoted.rx.backgroundColor))
                
                .disposed(by: self.disposeBag)
        }
        
        if let alreadyRatedVoted = subViewFieldAlreadyRated{
            themeService.rx
                .bind({ $0.yellowColor }, to: (alreadyRatedVoted.rx.backgroundColor))
                
                .disposed(by: self.disposeBag)
        }
        
        if let alreadyRatedOrganizer = subViewOrganiserAlreadyRated{
            themeService.rx
                .bind({ $0.yellowColor }, to: (alreadyRatedOrganizer.rx.backgroundColor))
                
                .disposed(by: self.disposeBag)
        }
        
        themeService.rx
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (subViewBannerNotification.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (subViewNoShow.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwManOfMatch.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwRateOtherPlayers.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwVoteForMOTM.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwUploadScoreCard.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwRateFields.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwRateOrganiser.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwRequestCopy.rx.backgroundColor))
            .bind({ $0.myGamesSubSubBgColor }, to: (vwNoShowSubSub.rx.backgroundColor))
            .bind({ $0.vwDetails }, to: (vwDetails.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.cellLabelTitleColor }, to: (lblMatchName.rx.textColor))
            .bind({ $0.cellLabelTitleColor }, to: (lblGameDateAndTime.rx.textColor))
            .bind({ $0.cellLabelTitleColor }, to: (lblGameEnded.rx.textColor))

            .disposed(by: self.disposeBag)

        stackViewPayment.isHidden = false
        
        imageViewStcPayIcon.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblGamePaymentType.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        
        imageViewManOfTheMatchBackground.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_mom_bg_dark-1") : #imageLiteral(resourceName: "ic_mom_bg-1")
        
        imageViewCrown.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green_arabic") : #imageLiteral(resourceName: "ic_crown_darkgreen_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green") : #imageLiteral(resourceName: "ic_crown_darkgreen"))

        lblRatePlayerSubtitle.textAlignment = L102Language.isRTL ? .right : .left
        
        lblSubtitles.forEach { (lbl) in
            lbl.textAlignment = L102Language.isRTL ? .right : .left
        }
        
    }
    
    @IBAction func didTapReciept(_ sender: UIButton) {
        
        let vc = StoryboardScene.Games.recieptViewController.instantiate()
        vc.gameData = self.gameDetailModel?.data
        vc.isFromDetail = true
        vc.modalPresentationStyle = .overCurrentContext
        self.present(vc, animated: true, completion: nil)
        
    }
    
    func paymentDisplayData(){
        
        imageViewStcPayIcon?.isHidden = false
        let gameType = ^gameDetailModel?.data?.tryOut ? "Tryout" : "Game"
        lblGamePaymentType?.text = getPaymentTypeText(paymentType: ^gameDetailModel?.data?.paymentType, isTryout: ^gameDetailModel?.data?.tryOut)
        imageViewStcPayIcon?.image = (!(^gameDetailModel?.data?.isStcPay) ? #imageLiteral(resourceName: "ic_cash_card-1") : #imageLiteral(resourceName: "ic_online_card-2"))
        imageViewStcPayIcon?.image = imageViewStcPayIcon.image?.withRenderingMode(.alwaysTemplate)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpTheme()

        setupData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if isRedirectedFromChat || isFromUploadScoreCard{
            
            self.apiGetGameDetail(gameId: gameIdFromChat, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )
        }
        else{
            if(shouldRefresh) {
                shouldRefresh = false
                self.apiGetGameDetail(gameId: ^self.gameDetailModel?.data?._id, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )
            }
        }
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        viewOrganiserratingPopup.addGestureRecognizer(tap)
        
        tvReviewRateOrganiser.placeholder = "writeReview".localized
        
    }
    
    func gliveEnabled() {
        //Uncomment these lines when available
     //   subViewRequestACopy.isHidden = !GLiveConstants.isGliveEnabled
        imgGLiveBanner.isHidden = !(^gameDetailModel?.data?.enableGLive)
        
        //subViewBannerNotification.isHidden = !GLiveConstants.isGliveEnabled
    }
    
    
    
    func setupData() {
                
        viewStarRating.rating = 0.0
        
        imageViewLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imageViewLogo?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        progressManOfTheMatch?.font = R.font.circularStdBold(size: 24.0)!
        progressManOfTheMatch?.titleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        progressManOfTheMatch.percentColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        progressManOfTheMatch.percentLabelFormat = "%.1f%%"
        
        progressManOfTheMatch?.progressShapeColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        progressManOfTheMatch?.backgroundShapeColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)).withAlphaComponent(0.3)
        progressManOfTheMatch.orientation = .top
        
//        progressManOfTheMatch?.unitFontName = "Circular Std Bold"
//        progressManOfTheMatch?.unitFontSize = 20
//        progressManOfTheMatch?.valueFontName = "Circular Std Bold"
//        progressManOfTheMatch?.valueFontSize = 20
//        progressManOfTheMatch?.fontColor = UIColor.white
        
//        var percentage =  String(format:"%.1f", (Float(0)/Float(totalUserVoted)) * 100)
//
//        //            var percentage =  String(format:"%.1f", (Float(2)/Float(2)) * 100)
//
//        if totalUserVoted == 0 {
//            percentage = "0"
//        }
//
//        progressManOfTheMatch?.value = percentage.toDouble()?.toCGFloat ?? 0.0
        
        imageViewReceipt?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_receipt") : #imageLiteral(resourceName: "ic_receipt_light")
        imageViewChatSupport?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_support") : #imageLiteral(resourceName: "ic_support")
        
//        btnSupportChat.isHidden = true
        
        if (^gameDetailModel?.data?.isStcPay){
            
            if (^gameDetailModel?.data?.completed){
                viewSupportChat.isHidden = true
            }else if (^gameDetailModel?.data?.isPartOf){
                viewSupportChat.isHidden = false
            }else {
                viewSupportChat.isHidden = true
            }
            
//            btnSupportChat.isHidden = ^gameDetailModel?.data?.completed || (gameDetailModel?.data?.isPartOf == false)
//            btnSupportChat.addTarget(self, action: #selector(self.didTapChatSupport(_:)), for: .touchUpInside)
            
        }
        
        viewRecieptHeader.isHidden = !((^gameDetailModel?.data?.isStcPay) && (^gameDetailModel?.data?.isPartOf))
        paymentDisplayData()
//        imageViewStcPayIcon.isHidden = !(/gameDetailModel?.data?.isStcPay)
//        imageViewStcPayIcon.image = !(/gameDetailModel?.data?.isStcPay) AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_online_card") : #imageLiteral(resourceName: "ic_online_card_black")
        
//        imageViewStcPayIcon.image = !(/gameDetailModel?.data?.isStcPay) ? #imageLiteral(resourceName: "ic_cash_card") : #imageLiteral(resourceName: "ic_online_card")
        
        lblRateOrganizerSubtitle.text = ^gameDetailModel?.data?.tryOut ? "Organiser rating will help them in enhancing their Tryout experience".localized : "Organiser rating will help them in enhancing their game experience".localized
        
        lblRatePlayerSubtitle.text = ^gameDetailModel?.data?.tryOut ? "Rating motivate players to improve their skills and helps organizers choose skills players for their Tryout".localized : "Rating motivate players to improve their skills and helps organizers choose skills players for their games".localized
        
        lblGameEnded.text = ^gameDetailModel?.data?.tryOut ? "Tryout ended".localized : "Game ended".localized
        
        lblTitle.text = ^gameDetailModel?.data?.tryOut ? "Played Tryout".localized : "Played Game".localized
        
        if L102Language.isRTL{
            if let rateView = viewStarRating {
//                rateView.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        viewStarRating.parentView = viewStarRating
        viewStarRating.emptyColor = UIColor.lightGray
        viewStarRating.emptyBorderColor = UIColor.clear
        viewStarRating.filledBorderColor = UIColor.clear
        viewStarRating.filledColor = UIColor.colorRed
        viewStarRating.didTouchCosmos = didTouchCosmos
        viewStarRating.didFinishTouchingCosmos = didFinishTouchingCosmos
        viewStarRating.settings.disablePanGestures = false
        
        gliveEnabled()
        //Request a Copy View is Hidden for now
        subViewRequestACopy.isHidden = true
        subViewBannerNotification.isHidden = true
        
        imageViewManOfTheMatch.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "mom_text_arabic_white") : #imageLiteral(resourceName: "mom_text_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "mom_text_white") : #imageLiteral(resourceName: "mom_text"))
//        imageViewNoManOfTheMatch.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "no_mom_text_white") : #imageLiteral(resourceName: "no_mom_text")
        
        if let gameData = gameDetailModel?.data {
            subViewGrintaCard?.isHidden = true
            subViewManOfTheMatch.size = CGSize(width: subViewManOfTheMatch.frame.size.width,
                                               height: 120)
            
            lblMatchName.text = gameData.title
            
            let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            
            let dayName = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            if L102Language.isRTL {
                lblGameDateAndTime.text = ^date  +  " · "  + "\u{200E}" + ^gameData.time  +  " · " + ^dayName
                
            } else {
                lblGameDateAndTime.text = ^date  +  " · "   + ^gameData.time + " · " +  ^dayName
            }
            
            
            
            let currency =   L102Language.isRTL ? (^gameDetailModel?.data?.currencyId?.nameAr) : (^gameDetailModel?.data?.currencyId?.nameEn)
            let amountTxt = " " + currency + " " + ^gameDetailModel?.data?.price?.toString + " · "
            
            
            //                let amountTxt = " " + "string.SAR".localized + " " + /gameDetailModel?.data?.price?.toString + " · "
            let durationTxt = " " + ^gameDetailModel?.data?.duration + " " + "string.hrs".localized
            
            lblPriceDuration.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Price:".localized , amountTxt,  "Duration:".localized, durationTxt], arrColor: [AppMode.isDarkMode ? .white : .black , AppMode.isDarkMode ? .white : .black, AppMode.isDarkMode ? .white : .black, AppMode.isDarkMode ? .white : .black], arrFont: [AppFontName.bold.get(), AppFontName.normal.get() , AppFontName.bold.get(), AppFontName.normal.get()] , arrSize: [16.0 ,16.0, 16.0 ,16.0], arrNextLineCheck: [false , false, false , false])
            
            
            self.lblGameTimeRateOrganiser.text = lblGameDateAndTime.text
        }
        if gameDetailModel?.data?.manOfTheMatch?._id != nil {
            
            grintaCard?.updateManOfTheMatchData(userData: gameDetailModel?.data?.manOfTheMatch,isCheckFemale: false)
            if (^gameDetailModel?.data?.manOfTheMatch?.isDeleted){
                
                imageViewLogo?.borderColor = UIColor.init(hexString: "#656565")
            }
            
            subViewManOfTheMatch.size = CGSize(width: subViewManOfTheMatch.frame.size.width,
                                               height: 360)
            subViewGrintaCard?.isHidden = false
            subViewVoteForManOfTheMatch.isHidden = true
            subViewManOfTheMatch.isHidden = false
            subViewManOfTheMatchDetails?.isHidden = false
//            lblManOfTheMatch?.isHidden = true
            viewNoManOfTheMatch.isHidden = true
            
        } else {
            if ^gameDetailModel?.data?.expired {
                subViewVoteForManOfTheMatch.isHidden = true
                subViewManOfTheMatch.isHidden = false
                subViewManOfTheMatchDetails?.isHidden = true
//                lblManOfTheMatch?.isHidden = false
                viewNoManOfTheMatch.isHidden = false
                
            } else {
                subViewManOfTheMatch.isHidden = true
                subViewManOfTheMatchDetails?.isHidden = true
//                lblManOfTheMatch?.isHidden = true
                subViewVoteForManOfTheMatch.isHidden = false
                subViewAlreadyVoted?.isHidden = !(^gameDetailModel?.data?.iVoted)
                viewNoManOfTheMatch.isHidden = true
            }
        }
        
        subViewNoShow.isHidden = ^gameDetailModel?.data?.createdById != ^UserSingleton.shared.loggedInUser?.data?._id
        
        if (^gameDetailModel?.data?.createdById != ^UserSingleton.shared.loggedInUser?.data?._id) {
            subViewRateOrganiser.isHidden = false
        }
        else{
            subViewRateOrganiser.isHidden = true
        }
        
//        subViewRateOrganiser.isHidden = /gameDetailModel?.data?.createdById == /UserSingleton.shared.loggedInUser?.data?._id
        
        let isNotCompletedYet = ^gameDetailModel?.data?.completed == false
        let isJoinedLessThan5 = ^gameDetailModel?.data?.joinedCount < 5
        let disabledColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.4)
        //MARK: - Changed Card Colors Here
//        subViewUploadScorecard.viewWithTag(56)?.backgroundColor = isNotCompletedYet ? disabledColor : .clear
//        subViewRateFields.viewWithTag(56)?.backgroundColor = (isNotCompletedYet || /gameDetailModel?.data?.fieldRated) ? disabledColor : .clear
//        subViewRateOrganiser.viewWithTag(56)?.backgroundColor = (isNotCompletedYet || /gameDetailModel?.data?.organizerRated) ? disabledColor : .clear
        subViewRateOtherPlayers.alpha = isNotCompletedYet || isJoinedLessThan5 ? 0.4 : 1
      //  subViewRequestACopy.viewWithTag(56)?.backgroundColor = isNotCompletedYet ? disabledColor : .clear
        subViewVoteForManOfTheMatch.alpha = isNotCompletedYet || isJoinedLessThan5 ? 0.4 : 1
        
        subViewUploadScorecard.alpha = isNotCompletedYet ? 0.4 : 1
        
        subViewRateOrganiser.alpha = isNotCompletedYet || ^gameDetailModel?.data?.creatorDeleted ? 0.4 : 1
//        subViewRateOtherPlayers.backgroundColor = isNotCompletedYet ? disabledColor : .clear
//        if isNotCompletedYet{
//            subViewRateOrganiser.alpha = 0.5
//        }
//        else{
//            subViewRateOrganiser.alpha = 1
//
//        }
        
        
        
        let isAllowedToRateField = !(^gameDetailModel?.data?.fieldRated)
        let isAllowedToRateOrganiser = !(^gameDetailModel?.data?.organizerRated)
        subViewFieldAlreadyRated?.isHidden = isAllowedToRateField
        subViewOrganiserAlreadyRated?.isHidden = isAllowedToRateOrganiser
        
        if subViewOrganiserAlreadyRated.isHidden{
            viewCardRateOrganiser.cornerRadiusCustom = 8.0
            viewCardRateOrganiser.clipsToBounds = true
        }
        else{
            viewCardRateOrganiser.cornerRadiusCustom = 0.0
            viewCardRateOrganiser.clipsToBounds = true
        }
        
        
        if ^gameDetailModel?.data?.isField {
            subViewRateFields.isHidden = true
        }
        
        if gameDetailModel?.data?.manOfTheMatch?._id != nil {
            self.setManOfMatchData()
        }
        
        if isNotCompletedYet {
            lblGameEnded.text = ^gameDetailModel?.data?.tryOut ? "Tryout ongoing".localized : "Game_Ongoing".localized
        }
        
        if L102Language.isRTL {
            if !hasFlippedImage {
                hasFlippedImage = true
                nextIcons.forEach() { $0.image = $0.image?.withHorizontallyFlippedOrientation() }
                imgRateOtherPlayers.image = imgRateOtherPlayers.image?.withHorizontallyFlippedOrientation()
                imgManOfTheMatchPlaceholder.image = imgManOfTheMatchPlaceholder.image?.withHorizontallyFlippedOrientation()
                imgVoteForMan.image = imgVoteForMan.image?.withHorizontallyFlippedOrientation()
                imgUploadScorecard.image = imgUploadScorecard.image?.withHorizontallyFlippedOrientation()
                imgRateFields.image = imgRateFields.image?.withHorizontallyFlippedOrientation()
                imgRequestACopy.image = imgRequestACopy.image?.withHorizontallyFlippedOrientation()
                
                imgOrganiserRateBackground.image = imgOrganiserRateBackground.image?.withHorizontallyFlippedOrientation()
            }
            
            btnBroadcasts.semanticContentAttribute = .forceRightToLeft
            btnGroupChat.semanticContentAttribute = .forceRightToLeft
            
            btnBroadcasts.titleEdgeInsets = .init(top: 0, left: -8, bottom: 0, right: 0)
            btnGroupChat.titleEdgeInsets = .init(top: 0, left: -8, bottom: 0, right: 0)
            btnBroadcasts.imageEdgeInsets = .init(top: 0, left: 8, bottom: 0, right: 0)
            btnGroupChat.imageEdgeInsets = .init(top: 0, left: 8, bottom: 0, right: 0)
        } else {
            btnBroadcasts.semanticContentAttribute = .forceLeftToRight
            btnGroupChat.semanticContentAttribute = .forceLeftToRight
            btnBroadcasts.titleEdgeInsets = .init(top: 0, left: 8, bottom: 0, right: 0)
            btnGroupChat.titleEdgeInsets = .init(top: 0, left: 8, bottom: 0, right: 0)
            btnBroadcasts.imageEdgeInsets = .init(top: 0, left: -8, bottom: 0, right: 0)
            btnGroupChat.imageEdgeInsets = .init(top: 0, left: -8, bottom: 0, right: 0)
        }
    }
    
    private func didTouchCosmos(_ rating: Double,_ view:FixedCosmosView?) {
        
        if let ratingView = view{
            viewStarRating.rating = rating
        }
        
    }
    
    private func didFinishTouchingCosmos(_ rating: Double) {
    
    }
    
    // Set Data Of Match
    func setManOfMatchData() {
        
        let model = gameDetailModel?.data?.manOfTheMatch
        
        lblVotePercentage?.text = "\(^gameDetailModel?.data?.manOfMatchVotes)%"
        lblPosition.text = L102Language.isRTL ? model?.position?.codeAr : model?.position?.codeEn
        
//        progressManOfTheMatch?.value = /gameDetailModel?.data?.manOfMatchVotes.toCGFloat
        progressManOfTheMatch.setProgress(progress: (^gameDetailModel?.data?.manOfMatchVotes.toDouble/100.0).toCGFloat)

        let voteText = ^gameDetailModel?.data?.momVotesReceived == 1 ? "Vote".localized : "Votes".localized
        lblManOfTheMatchVotes.text = ^gameDetailModel?.data?.momVotesReceived?.toString + " " + voteText
    }
    
    @IBAction func hideNotification(_ sender: Any) {
        subViewBannerNotification.isHidden = true
    }
    
    @IBAction func viewGameDetails(_ sender: Any) {
     //   let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
      //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
      //  vc.gameId = gameDetailModel?.data?._id
        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//        vc.gameDetailModel = gameDetailModel
//        vc.gameSectionType = gameSectionType
        vc.gameId = gameDetailModel?.data?._id
        vc.isCreator = isCreator
        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
        vc.isFromDiscover = isFromDiscover
        vc.delegate = delegate
        vc.isOpenVoting = isOpenVoting
        self.pushVC(vc)
    }
    
    @IBAction func openManOfTheMatch(_ sender: Any) {
        
//        if self.gameDetailModel?.data?.joinedCount == 0{return}
//
//        let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
//        vc.gameId =  /self.gameDetailModel?.data?._id
//        vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//        if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
//            vc.momDeclared = true
//
//        }
//        vc.isOwner = /UserSingleton.shared.loggedInUser?.data?._id == /self.gameDetailModel?.data?.createdById
//        pushVC(vc)
        
        if (self.gameDetailModel?.data?.manOfTheMatch?._id == nil){
            return
        }
        
        
        if (^self.gameDetailModel?.data?.joinedCount < 5){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
            return
        }
        //            if self.gameDetailModel?.data?.joinedCount == 0{return}
        
        let vc = StoryboardScene.Games.manOfTheMatchViewController.instantiate()
        vc.gameId =  ^self.gameDetailModel?.data?._id
        vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
        if self.gameDetailModel?.data?.manOfTheMatch?.userName != "" {
            vc.momDeclared = true
        }
        vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
        vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
        pushVC(vc)
        
//        if (^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById){
//
//            if self.gameDetailModel?.data?.joinedCount == 0{return}
//
//            let vc = StoryboardScene.Games.manOfTheMatchOrganizerViewController.instantiate()
//            vc.gameId =  ^self.gameDetailModel?.data?._id
//            vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//            if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
//                vc.momDeclared = true
//
//            }
//
//            vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
//            vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
//            pushVC(vc)
//
//        }else{
//
//            if (^self.gameDetailModel?.data?.joinedCount < 5){
//
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
//                return
//            }
//            //            if self.gameDetailModel?.data?.joinedCount == 0{return}
//
//            let vc = StoryboardScene.Games.manOfTheMatchViewController.instantiate()
//            vc.gameId =  ^self.gameDetailModel?.data?._id
//            vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//            if self.gameDetailModel?.data?.manOfTheMatch?.userName != "" {
//                vc.momDeclared = true
//            }
//            vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
//            vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
//            pushVC(vc)
//
//        }
    }
    
    @IBAction func rateOtherPlayers(_ sender: Any) {

        if (^gameDetailModel?.data?.joinedCount < 5){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
            return
        }

        if gameDetailModel?.data?.completed == false {
            self.openGameOnGoingPopUp(text: isTryout ? "Tryout is ongoing, you can rate players after the game is finished".localized : "Game is ongoing, you can rate players after the game is finished".localized)
            return
        }
        EventsManager.logEvent(withNameString: "RatePlayersTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        let vc = StoryboardScene.MyGames.playerListForRateViewController.instantiate()
        vc.gameId = gameDetailModel?.data?._id
        vc.gameDetailModel = gameDetailModel
        pushVC(vc)
    }
    
    @IBAction func uploadScoreCard(_ sender: Any) {
        EventsManager.logEvent(withNameString: "ViewScoreCardTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        if gameDetailModel?.data?.completed == false  {
            
            self.openGameOnGoingPopUp(text: isTryout ? "Tryout is ongoing, you can upload score card after game is finished".localized : "Game is ongoing, you can upload score card after game is finished".localized)
            return
            
        }
        
        let vc = StoryboardScene.Feed.createScoreCardViewController.instantiate()
        vc.isFromGameDetail = true
        vc.achievementData = self.achievementData
        vc.gameId = gameDetailModel?.data?._id
        pushVC(vc)
    }
    
    @IBAction func rateFields(_ sender: Any) {
        if gameDetailModel?.data?.completed == false {
            self.openGameOnGoingPopUp(text: isTryout ? "Tryout is ongoing, you can rate field after the game is finished".localized : "Game is ongoing, you can rate field after the game is finished".localized)
            return
        }
        if ^gameDetailModel?.data?.isField {
            if (^gameDetailModel?.data?.fieldRated) {
                return // Already rate the field
            }
            EventsManager.logEvent(withNameString: "RateFieldTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
            
            let vc = StoryboardScene.MyGames.fieldRatingViewController.instantiate()
            vc.gameDetailModel = gameDetailModel?.data
            pushVC(vc)
        }
    }
    
    //MARK:- Rate Organiser
    
    @IBAction func actionRateOrganiser(_ sender: Any) {
        
        /*
        if gameDetailModel?.data?.completed == false {
            self.openGameOnGoingPopUp(text: "gameOngoingRateLater".localized)
            return
        }
//        else if gameDetailModel?.data?.expired == true {
//            return
//        }
        
        
        if ^gameDetailModel?.data?.organizerRated || ^gameDetailModel?.data?.creatorDeleted{
            return
        }
        
        if !subViewOrganiserAlreadyRated.isHidden{
            return
        }
        */
        
    /*    let vc = StoryboardScene.PremiumAccount.premiumDetailRatingViewController.instantiate()
        vc.gameDetailModel = gameDetailModel
        vc.playerRated = { [weak self] (_) in
            self?.subViewOrganiserAlreadyRated?.isHidden = false
        }
        self.pushVC(vc)
        
        return
        
        if (^gameDetailModel?.data?.premium){
            
            let vc = StoryboardScene.PremiumAccount.organizerRatingSelectionViewController.instantiate()
            vc.playerData = RatePlayerData(data: gameDetailModel?.data?.joinedPeople?.first)
            vc.gameId = gameDetailModel?.data?._id
            vc.gameDetailModel = gameDetailModel
            vc.playerRated = { [weak self] (_) in
                self?.subViewOrganiserAlreadyRated?.isHidden = false
            }
            pushVC(vc)
            
        }else{
            
            let vc = StoryboardScene.PremiumAccount.quickOrganizerRatingViewController.instantiate()
            vc.gameDetailModel = gameDetailModel
            vc.playerRated = { [weak self] (_) in
                self?.subViewOrganiserAlreadyRated?.isHidden = false
            }
            self.pushVC(vc)
            
            /*
            self.lblNameRateOrganiser.text = ^gameDetailModel?.data?.creatorName
            self.imgOrganiser.data = gameDetailModel?.data
            self.imgOrganiser.loadImageWithUrl(with: URL.init(string: ^gameDetailModel?.data?.creatorImage?.thumbnail), completed: nil)
            imgOrganiser?.shield = ^gameDetailModel?.data?.shield
            imgOrganiser?.isFemale = ^gameDetailModel?.data?.isFemale

            self.lblGameNameRateOrganiser.text  = ^gameDetailModel?.data?.title

            viewOrganiserratingPopup.isHidden = false
            self.view.bringSubviewToFront(viewOrganiserratingPopup)
            */
            
        }*/
        
       
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer) {
        
        if (sender.view == vwOrganisorPopUp){
            debugPrint("yeah")
        }
        
        let point = sender.location(in: vwOrganisorPopUp)
        if vwOrganisorPopUp.point(inside: point, with: nil) == false {
            // write your stuff here
            debugPrint("yeah")
            viewOrganiserratingPopup.isHidden = true

        }
        
//        viewOrganiserratingPopup.isHidden = true
    }
    
    @IBAction func actionSubmitRating(_ sender: Any) {
        if viewStarRating?.rating == 0.0{
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "errror.zeroRating".localized, type: .info)
            return
        }
        
        self.postOrganiserRatingAPIRequest()
    }
    
    func openVoteForManOfTheMatch(isNeedRedirectionAnimation:Bool = true){
        
        if gameDetailModel?.data?.completed == false  {
            self.openGameOnGoingPopUp(text: isTryout ? "Tryout is ongoing, you can vote for man of the match after the game is finished".localized : "Game is ongoing, you can vote for man of the match after the game is finished".localized)
            return
            
        } else if gameDetailModel?.data?.expired == true {
            return
        }
        
        if gameDetailModel?.data?.joinedCount == 0 {return}
        
        
        shouldRefresh = true
        
        if (^gameDetailModel?.data?.iVoted){
            
//            if (^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById){
//
//
//                if self.gameDetailModel?.data?.joinedCount == 0{return}
//
//                let vc = StoryboardScene.Games.manOfTheMatchOrganizerViewController.instantiate()
//                vc.gameId =  ^self.gameDetailModel?.data?._id
//                vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//                if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
//                    vc.momDeclared = true
//
//                }
//                vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
//                vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
//                vc.isFromVoteManOfTheMatch = true
//                self.navigationController?.pushViewController(vc, animated: isNeedRedirectionAnimation)
//
//            }else{
//
//
                if self.gameDetailModel?.data?.joinedCount == 0{return}
                
                let vc = StoryboardScene.Games.manOfTheMatchViewController.instantiate()
                vc.gameId =  ^self.gameDetailModel?.data?._id
                vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
                if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
                    vc.momDeclared = true
                }
                vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
                vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
                vc.isFromVoteManOfTheMatch = true
                self.navigationController?.pushViewController(vc, animated: isNeedRedirectionAnimation)
                
//            }
        }else{
            
            if (^self.gameDetailModel?.data?.joinedCount < 5){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
                return
            }
            
            let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
            vc.blockOpenLeftForVoting = { [weak self] (gameData) in
                self?.gameDetailModel = gameData
                self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: false)
            }
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.gameCompleted = ^gameDetailModel?.data?.completed
            vc.achievementData = self.achievementData
            vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById
            vc.isCreator = self.isCreator
            vc.gameSectionType = self.gameSectionType
            
            pushVC(vc)
        }
    }
    
    @IBAction func voteForManOfTheMatch(_ sender: Any) {
        
        openVoteForManOfTheMatch()
       
    }
    
    @IBAction func markAsANoShow(_ sender: Any) {
        
        let vc = StoryboardScene.MyGames.noShowNewViewController.instantiate()
        vc.gameId = ^self.gameDetailModel?.data?._id
        self.pushVC(vc)
        
    }
    
    //Open aanounceMent VC
    func openAnnouncementVC() {
        let vc  = StoryboardScene.MyGames.anouncementViewController.instantiate()
        vc.gameId =  ^self.gameDetailModel?.data?._id
        vc.isOwner = self.isCreator
        self.pushVC(vc)
    }
    
    @IBAction func didTapChatSupport(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        self.initiateGrintaChat(^gameDetailModel?.data?.supportId?._id, ^gameDetailModel?.data?.supportId?.fullName, ^gameDetailModel?.data?.supportId?.profilePicURL?.original, gameId: gameDetailModel?.data, askedForSupport: gameDetailModel?.data?.askedSupport)
    }
    
    @IBAction func openBroadcasts(_ sender: Any) {
        let vc  = StoryboardScene.MyGames.anouncementViewController.instantiate()
        vc.gameId =  ^self.gameDetailModel?.data?._id
        vc.isOwner = self.isCreator
        vc.isPlayed = true
        self.pushVC(vc)
    }
    
    @IBAction func chatGroup(_ sender: Any) {
        EventsManager.logEvent(withNameString: "OpenGroupChat", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        self.initiateGrpChat(gameDetailModel?.data?._id, name: ^gameDetailModel?.data?.title, img: ^gameDetailModel?.data?.coverPic?.thumbnail , self.gameDetailModel?.data , true, chatType: .gameGroup)
    }
    
    @IBAction func requestACopy(_ sender: Any) {
        EventsManager.logEvent(withNameString: "RequestACopy", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        if let requestVC = R.storyboard.gLive.requestCopyViewController() {
            self.pushVC(requestVC)
        }
    }
    
    // initiate Single Chat
    func initiateGrintaChat(_ userId : String ,_  name : String ,_ profilePicURL : String?,gameId:GameDetailData?,askedForSupport:Bool?) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        vc.gameId = gameId
        vc.isAskedForSupport = ^askedForSupport
        vc.isGrintaSupport = true
        pushVC(vc)
    }
    
    //OnGoing PopUp
    func openGameOnGoingPopUp(text: String) {
        
        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
        vc.popUpType = PopType.GameOnGoing
        vc.gameOngoingText = text
        presentVC(vc)
    }
    
    //Open User Profile
    func openProfile(userId : String?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetail(gameId: String?, gameType: GameSectionType?, isCreator: String? ) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.imgGLiveBanner.isHidden = !(^response.data?.enableGLive)

                
                self?.gameDetailModel?.data?.manOfTheMatch?._id = response.data?.manOfTheMatch?._id
                self?.gameDetailModel?.data?.expired = ^response.data?.expired
                self?.gameDetailModel?.data?.fieldRated = ^response.data?.fieldRated
                self?.gameDetailModel?.data?.iVoted = ^response.data?.iVoted
                self?.setupData()
                
                // link redirection from chat
                if ^self?.isRedirectedFromChat{
                    self?.gameDetailModel = response
                    self?.setupData()

                    
                    self?.isRedirectedFromChat = false
                    
                    if ^self?.isRedirectedFromChatToRatePlayer{
                        
                        if (^self?.gameDetailModel?.data?.joinedCount < 5){
                            
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)

                            return
                        }
                        
                        EventsManager.logEvent(withNameString: "RatePlayersTapped", infoDictionary: [ "gameName" : ^self?.gameDetailModel?.data?.title])
                        let vc = StoryboardScene.MyGames.playerListForRateViewController.instantiate()
                        vc.achievementData = self?.achievementData
                        vc.gameId = self?.gameIdFromChat
                        vc.gameDetailModel = self?.gameDetailModel
                        self?.pushVC(vc)
                    }
                    else{
                        
                        if (^self?.subViewVoteForManOfTheMatch.isHidden){
                            
                            self?.openManOfTheMatch(UIButton())
                            
                        }else{
                            
                            self?.voteForManOfTheMatch(UIButton())

                        }
                        
                    }
                    
                   
                }
                
                if (self?.isFromUploadScoreCard ?? false){
                    self?.gameDetailModel = response
                    self?.setupData()

                    
                    self?.isFromUploadScoreCard = false
                    self?.uploadScoreCard(UIButton())
                }
                
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    
    func postOrganiserRatingAPIRequest(){
        
        var commentString : String?
        
        if tvReviewRateOrganiser.text != ""{
            commentString = tvReviewRateOrganiser.text
        }
        
        APIManager.shared.request(with: GameEndPoint.giveOrganiserRating(stars: Double(viewStarRating?.rating ?? 0.0), ratedTo: gameDetailModel?.data?.createdById, review: commentString, gameId: gameDetailModel?.data?._id,quality: nil,commitment: nil,attitude: nil,cooperative: nil,punctuality: nil), completion: { [weak self](response) in
            switch response{
            case .success(let responseValue) :
                
                if let self = self {
                    
                    self.viewOrganiserratingPopup.isHidden = true
                    
                    self.viewCardRateOrganiser.cornerRadiusCustom = 0.0
                    self.viewCardRateOrganiser.clipsToBounds = true
                    
                    self.subViewOrganiserAlreadyRated?.isHidden = false
                    Alerts.shared.show(alert: "alertTitle.success".localized, message: "ratedSuccessfully".localized, type: .info)
                    
                }
                
            case .failure(let str, _) :
                
                if let self = self{
                    self.viewOrganiserratingPopup.isHidden = true
                }

                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)

                
            }
        }, loader: true)
    }
    
}
