//
//  NewPopupsViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/06/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

enum ENUM_GRINTAFY_PLUS_ALERT_TYPE{
    case chat_club
    case video
    case promo
    case profile_visit
    case common
    case changeCard
    case pinGame
    case uploadImages
    case cashSubscribe
    case clubPrediction
    case joinSubscribe
    case resalSubscribe
    case tdcSubscribe
    case teamSortingSubscribe
    case inviteNearbyToGame
    case editProfileCoverImage
    case profileViewsImageClick
    case feedPage
    case statsOrganizerRating
    case premium_game
    case premium_tryout
    case premium_tryout_join_game
}

class NewPopupsViewController: CustomPopUpViewController {
    
    //Choose a card
    @IBOutlet weak var viewPopupAgreeTerms: ViewMainPopupBackground!
    @IBOutlet weak var btnSubscribeInLockedPopup: UIButton!
    @IBOutlet weak var btnChangeCard: UIButton!
    @IBOutlet weak var btnSubscribe: UIButton!
    @IBOutlet weak var pagerViewLogos: FSPagerView!{
        didSet{
            
            let width = 66
            let height = 92
            pagerViewLogos.delegate = self
            pagerViewLogos.dataSource = self
            
            pagerViewLogos?.itemSize = CGSize(width: width, height: height)
            pagerViewLogos?.interitemSpacing = 8
            pagerViewLogos?.transformer = FSPagerViewTransformer(type: .linear)
            pagerViewLogos?.isUserInteractionEnabled = true
            pagerViewLogos?.isScrollEnabled = false
            
            let nib = UINib(nibName: PremiumShieldLogosCollectionViewCell.className, bundle: nil)
            
            self.pagerViewLogos?.register(nib, forCellWithReuseIdentifier: PremiumShieldLogosCollectionViewCell.className)
            
            ez.runThisAfterDelay(seconds: 0.01) { [weak self] in
                
                guard let self = self else {return}
               
                self.pagerViewLogos.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
            }
        }
    }
    @IBOutlet weak var viewChangeACard: ViewMainPopupBackground!
    @IBOutlet weak var lblSubtitleChooseACard: LabelSubTitle!
    @IBOutlet weak var pageControlChooseACard: UIPageControl!
    @IBOutlet weak var pagerViewChooseACard: FSPagerView!{
        
        didSet{
            
            pagerViewChooseACard.delegate = self
            pagerViewChooseACard.dataSource = self
            
            let nib = UINib(nibName: ChooseACardCollectionViewCell.className, bundle: nil)
            
            self.pagerViewChooseACard.register(nib, forCellWithReuseIdentifier: ChooseACardCollectionViewCell.className)
            ez.runThisAfterDelay(seconds: 0.01) { [weak self] in
                
                guard let self = self else {return}
                
                self.pagerViewChooseACard.collectionView.clipsToBounds = false
                self.pagerViewChooseACard?.itemSize = CGSize(width: self.pagerViewChooseACard.bounds.width, height: self.pagerViewChooseACard.bounds.height - 56)
                self.pagerViewChooseACard.interitemSpacing = 26
                self.pagerViewChooseACard.transformer = nil
                self.pagerViewChooseACard.shadowRadius = 0
                self.pagerViewChooseACard.collectionViewLayout.leadingSpaceOffset = nil
                self.pagerViewChooseACard.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
            }
            
            
        }
    }
    var arrayChooseCard:[ENUM_SHIELDS_NEW] = []
    //Choose a card
    
    //Grintafy Plus Info popup
    @IBOutlet weak var lblSubscriptionInfo: UILabel!
    @IBOutlet weak var viewPopupGrintafyPlusInfo: UIView!
    //Grintafy Plus Info popup

    //Congratualtions in subscribtion
    @IBOutlet weak var lblGrintafyTitle: UILabel!
    @IBOutlet weak var popupBackground: UIImageView!
    @IBOutlet weak var playerCardView: GrintafyPlayerCard!
    @IBOutlet weak var viewSubscribtionCongratulation: ViewMainPopupBackground!
    //Congratualtions in subscribtion
    
    //Subscribe to change card
    @IBOutlet weak var buttonSubscribeChangeCard: UIButton!
    @IBOutlet weak var viewSubscribeChangeCard: ViewMainPopupBackground!
    //Subscribe to change card
    
    //Premium Account
    @IBOutlet weak var lblPremiumAccountTitle: UILabel!
    @IBOutlet weak var lblPremiumAccountSubtitle: LabelTitle!
    @IBOutlet weak var viewPremiumAccountAlert: ViewMainPopupBackground!
    //Premium Account
    
    //Delete Account
    @IBOutlet weak var lblDeleteAccountErrorMsg: LabelTitle!
    @IBOutlet weak var btnEye: UIButton!
    @IBOutlet weak var viewDeleteAccount: ViewMainPopupBackground!
    @IBOutlet weak var textFieldEnterPassword: UITextField!
    //Delete Account
    
    @IBOutlet weak var lblEditCardText: UILabel!
    @IBOutlet weak var btnBackk: UIButton!
    
    var blockDataUpdate:((Any?)->())?

    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL{
            btnBackk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        // Do any additional setup after loading the view.
    }
    
    override func setUpTheme() {
        
    }
    
    override func selectPopType(type: PopType) {
     
        viewDeleteAccount.isHidden = true
        viewPremiumAccountAlert.isHidden = true
        viewSubscribeChangeCard?.isHidden = true
        viewSubscribtionCongratulation.isHidden = true
        viewPopupGrintafyPlusInfo.isHidden = true
        viewChangeACard.isHidden = true
        viewPopupAgreeTerms.isHidden = true

        switch type {
         
        case .popupAgreeTerms:
            viewPopupAgreeTerms.isHidden = false
            
        case .chooseACard:
            
        //    btnSubscribe.setGrintafyPlusColor()
//            btnSubscribe.isHidden = UserSingleton.shared.isGrintafyPlus
//            btnChangeCard.isHidden = !btnSubscribe.isHidden
            btnChangeCard.setTitle(UserSingleton.shared.isGrintafyPlus ? "Change Card".localized : "Subscribe".localized , for: .normal)
            
            UserSingleton.shared.framesSequence.forEach { frame in
                arrayChooseCard.append(ENUM_SHIELDS_NEW(rawValue: frame) ?? .al_ittihad)
            }
            
            lblSubtitleChooseACard?.text = ["Choose".localized,"\(1)","/","\(arrayChooseCard.count)","themes".localized].joined(separator: " ")
            viewChangeACard.isHidden = false
//            btnChangeCard.setGrintafyPlusColor()
            pagerViewChooseACard?.reloadData()
            pageControlChooseACard.currentPage = 0
            pageControlChooseACard?.pageIndicatorTintColor = UIColor.darkGray
            pageControlChooseACard?.currentPageIndicatorTintColor = UIColor.colorGrintafyPlusYellow
            pageControlChooseACard?.numberOfPages = arrayChooseCard.count
            lblEditCardText?.text = "Edit Card".localized
            
        case .grintafyPlusInfo:
            lblSubscriptionInfo.textAlignment = L102Language.isRTL ? .right : .left
            viewPopupGrintafyPlusInfo.isHidden = false
            
        case .subscibtionCongratulations:
            
            let data = (popupData as? SubscriptionModelData)
            let isDreamer = data?.type.lowercased() == "dreamer"
            let isOrganizer = data?.type.lowercased() == "organizer"
            
            lblGrintafyTitle.text = isDreamer ? "Thank you captain you have successfully upgraded your profile to The Dreamer You are now a true Grintafier".localized : isOrganizer ? "Thank you captain you have successfully upgraded your profile to the organizer! You are now a true Grintafier".localized : "Thank you, Captain! You have successfully upgraded your profile to The G.O.A.T. Package. You are now amongst the elite!".localized
            popupBackground.backgroundColor = isDreamer ? UIColor(hexString: "0A1B0D") : UIColor(hexString: "1B0A0A")
            playerCardView.borderLayerColor = UIColor(hexString: "#F9C924")
            playerCardView.setCardData(userData: UserSingleton.shared.loggedInUser?.data)
            viewSubscribtionCongratulation.isHidden = false
            break
         
        case .subscribeToChangeCard:
            
            buttonSubscribeChangeCard.setGrintafyPlusColor()
            viewSubscribeChangeCard?.isHidden = false

            break
            
            
            
        case .grintafyPlusOrPremiumAccountAlert:
            
            btnSubscribeInLockedPopup.isHidden = UserSingleton.shared.isGrintafyPlus
            
           // btnSubscribeInLockedPopup.setGrintafyPlusColor()
            let type = (popupData as? ENUM_GRINTAFY_PLUS_ALERT_TYPE) ?? .chat_club
            switch (type){
             
            case .feedPage:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, uploading videos longer than 60 seconds is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, uploading videos longer than 60 seconds is available only for our Grintafy Plus users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus: Dreamer Package, to showcase your football talent with 2-minute clips and get discovered by coaches and scouts.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .statsOrganizerRating:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Performance Breakdown is only available for Grintafy Plus (Organizers Package) users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, Performance Breakdown is only available for Grintafy Plus (Organizers Package) users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus: Organizer Package, Improve your football organizing skills with spiderweb tool insights.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .premium_tryout:
                
                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Grintafy Plus".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["As a Grintafy Plus: Dreamer Package member, you will have access to our exclusive premium tryouts, which are specifically designed for our premium users. These tryouts are not available to non-premium users, and are created to provide our premium members with a unique and competitive advantage. By participating in our premium tryouts, you will have the opportunity to showcase your skills and abilities in a highly selective and supportive environment, increasing your chances of success and taking your career to the next level.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                
            case .premium_tryout_join_game:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, this Tryout is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["To join , you have to upgrade your account to Grintafy Plus".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .premium_game:
                
                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Grintafy Plus".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["As a Grintafy Plus game, the organizer of this game is a verified Plus member. After the game, you'll have the opportunity to rate your experience and provide valuable feedback to help the organizer continue to improve and provide even better events in the future. Join now and experience the difference of playing with a Grintafy Plus member!".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .editProfileCoverImage:
                
                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, change the card is available only for our".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Subscribe now to view change the card".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .inviteNearbyToGame:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Invting Players beyond 5KM is only available for Grintafy Plus (Organizers Package) users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, Invting Players beyond 5KM is only available for Grintafy Plus (Organizers Package) users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus: Organizer Package, Invite players within 10kmexpand to join your football games and your team for an exciting match".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .pinGame:
                
                
//                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain , Upload cover image is only available for Grintafy Plus users.".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
//                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["To add a new background to your game, you must subscribe to Grintafy Plus.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Pin Games is only available for Grintafy Plus (Organizers Package) users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, Pin Games is only available for Grintafy Plus (Organizers Package) users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus: Organizer Package, pin your game to the top, and attract more players to join your game!".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
            case .uploadImages:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain , Upload cover image is only available for Grintafy Plus users.".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["To add a new background to your game, you must subscribe to Grintafy Plus.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
            case .cashSubscribe:
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Organize cash games is available only for our Grintafy Plus  (Organizers Package) users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus (Organizers Package) to be able to Organize cash games and elevate your game".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
            case .clubPrediction:
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, you can’t change your favorite club yet. This feature is available only for Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus to unlock club changes".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
            case .joinSubscribe:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Join cash games is available only for our Grintafy Plus (Dreamer Package) users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus (Dreamer Package) to be able to Join cash games and elevate your game".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
            case .resalSubscribe:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Specific stores to redeem coins is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus for exclusive access to the store page and elevate your game".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
            case .tdcSubscribe:
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, this challenge is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus to be able to join this challenge.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
            case .teamSortingSubscribe:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Team sorting is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus to be able to sort your team before the game".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
                btnSubscribeInLockedPopup?.setTitle("Subscribe to Grintafy Plus".localized, for: .normal)
                
            case .changeCard:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, this feature is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, this feature is available only for our Grintafy Plus users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["To unlock this feature, you have to upgrade your account to Grintafy Plus".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .common:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, this feature is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, this feature is available only for our Grintafy Plus users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["To unlock this feature, you have to upgrade your account to Grintafy Plus".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                
            case .chat_club:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, Chat with club feature is only available for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, Chat with club feature is only available for our Grintafy Plus users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus: Dreamer package, connect with your favorite football clubs and unlock endless opportunities for success.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                break
                
            case .video:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, uploading videos longer than 60 seconds is  available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, uploading videos longer than 60 seconds is  available only for our Grintafy Plus users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus: Dreamer Package, to showcase your football talent with 2-minute clips and get discovered by coaches and scouts.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                break
                
            case .promo:
                
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, This Promocode is available only for our Grintafy Plus users.".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, This Promocode is available only for our Grintafy Plus users.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Upgrade to Grintafy Plus: Dreamer Package, get exclusive promo codes and save money on your football games.".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                break
                
            case .profile_visit,.profileViewsImageClick:
           
                lblPremiumAccountTitle.setFormattedText(text: "Hey Captain, this feature is available only for our Grintafy Plus users".localized, targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)

                
//                lblPremiumAccountTitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, this feature is available only for our Grintafy Plus users".localized], arrColor: [UIColor.white], arrFont: [AppFontName.bold.get()], arrSize: [18], arrNextLineCheck: [false])
                
                lblPremiumAccountSubtitle.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["To unlock this feature, you have to upgrade your account to Grintafy Plus".localized], arrColor: [UIColor.white], arrFont: [AppFontName.normal.get()], arrSize: [14], arrNextLineCheck: [false])
                break
                
            default:
                break
            }
            
            
            
            viewPremiumAccountAlert.isHidden = false

            
        case .deleteAccount:
            
            viewDeleteAccount.isHidden = false

            lblDeleteAccountErrorMsg.isHidden = true
            textFieldEnterPassword.placeholder = "Re-enter password".localized
            textFieldEnterPassword.placeHolderColor2 = AppMode.isDarkMode ? UIColor.lightGray : UIColor.colorPlaceholderLightGray
            textFieldEnterPassword.textColor = AppMode.isDarkMode ? .white : .black
            textFieldEnterPassword.textAlignment = L102Language.isRTL ? .right : .left
            textFieldEnterPassword.tintColor = AppMode.isDarkMode ? .white : .black
            
            let selectedImage = UIImage(named: "ic_show_pass")
            let notSelectedImage = UIImage(named: "ic_show_pass_not show")
            let tintedSelectedImage = selectedImage?.withRenderingMode(.alwaysTemplate)
            let tintedNotSelectedImage = notSelectedImage?.withRenderingMode(.alwaysTemplate)
            btnEye.setImage(tintedSelectedImage, for: .selected)
            btnEye.setImage(tintedNotSelectedImage, for: .normal)
            
            btnEye.tintColor = AppMode.isDarkMode ? .white : .black
            
            break
            
        default:
            
            break
        }
        
    }
    
    override func popUpTypeView(type: PopType) -> UIView {
        
        switch type {
       
        case .grintafyPlusInfo:
            return viewPopupGrintafyPlusInfo
            
        case .subscibtionCongratulations:
            
            return viewSubscribtionCongratulation
            
        case .subscribeToChangeCard:
            
            return viewSubscribeChangeCard
            
        case .deleteAccount:
            
            return viewDeleteAccount
        
        case .grintafyPlusOrPremiumAccountAlert:
            
            return viewPremiumAccountAlert
            
        case .chooseACard:
            
            return viewChangeACard
            
        default:
            
            return viewDeleteAccount
        }
        
    }

    @IBAction func didTapClose(_ sender: Any) {
        
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
        delegate?.didClosePopup(popupType: popUpType)
    }
    
    //MARK: Congratualtions in subscribtion
    @IBAction func didTapContinueContralutions(_ sender: Any) {
        
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType)) { [weak self] in
            self?.blockDataUpdate?(nil)
        }
    }
    
    //MARK: Alert to change card need subscription
    
    @IBAction func didTapChangeCard(_ sender: Any){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
        
    }
    
    @IBAction func didTapSubscribe(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
    }
    
    //MARK: Alert to subscribe and View Plans
    
    @IBAction func didTapViewPlans(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
        
    }
    
    //MARK: Delete Account
    
    
    @IBAction func didTapToglePasswordSecurity(_ sender: UIButton) {
        
        sender.isSelected = !sender.isSelected
        self.textFieldEnterPassword.isSecureTextEntry = sender.isSelected == false
        
    }
    
    @IBAction func didTapSubmitDeleteAccount(_ sender: Any) {
        
        if (^textFieldEnterPassword.text?.trimmed().isEmpty){
            
            lblDeleteAccountErrorMsg.text = "alert.enterPassword".localized
            lblDeleteAccountErrorMsg.isHidden = false
            return
        }
        
        guard let popupData = popupData as? (reasonId:String?,otherReason:String?) else {
             return
        }
        
        let router = DiscoverPlayerEndPoint.deleteAccount(reasonId: popupData.reasonId, reason: popupData.reasonId == nil ? popupData.otherReason : nil, otp: ^textFieldEnterPassword.text?.trimmed())

        APIManager.shared.request(with: router , completion: { [weak self] (response) in

            switch response {

            case .success(let responseValue):

                guard let self = self else {return}
                self.lblDeleteAccountErrorMsg.isHidden = true
                
                self.dismiss(animated: false) {
                    
                    self.blockDataUpdate?(nil)
                    
                }

              break

            case.failure(let str, let msg):
                
                self?.lblDeleteAccountErrorMsg.text = str
                self?.lblDeleteAccountErrorMsg.isHidden = false
                break
            }

        }, loader: true)
        
    }
    
    @IBAction func didTapAgree(_ sender: UIButton) {
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType)) { [weak self] in
            self?.blockDataUpdate?(true)
        }
    }
    
    @IBAction func didTapCancelTerms(_ sender: Any) {
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
        delegate?.didClosePopup(popupType: popUpType)
    }
    //MARK:Change a card
    
    @IBAction func didTapChangeACardInPremiumAccount(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        if (UserSingleton.shared.isGrintafyPlus == false){
            
            let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.presentVC(vc)
            
        }else{
            
            apiChangeFrame()
        }
        
    }
    
    func apiChangeFrame(){
        
        let router = DiscoverPlayerEndPoint.changeFrame(frame: arrayChooseCard[^pagerViewChooseACard.centermostIndexPath.row].rawValue)
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in

            switch response {

            case .success(let responseValue):
                UserSingleton.shared.isCardChangedFromEditProfile = true
                UserDefaults.standard.setValue(true, forKey: "setCenterTabButton")
                UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
                UserDefaults.standard.setValue(true, forKey: "checkChildTab")
                UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
                UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
                UserDefaults.standard.removeObject(forKey:  "checkIndexx")
                UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
                UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
                UserDefaults.standard.setValue(true, forKey: "PurchaseDataGrintafyy")
                UserDefaults.standard.setValue(true, forKey: "ChangeCardDataGrintafyy")
                UserDefaults.standard.synchronize()
                self?.reloadApp2()
              break

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        }, loader: true)
        
    }
}
extension NewPopupsViewController:FSPagerViewDelegate,FSPagerViewDataSource{
    
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        
        switch (pagerView){
            
        case pagerViewLogos:
            
            return arrayChooseCard.count

        case pagerViewChooseACard:
            
            return arrayChooseCard.count

        default:
            
            return arrayChooseCard.count
        }
        
    }
    
    func pagerViewDidScroll(_ pagerView: FSPagerView) {
        
        //setting yellow border of current selected
        if pagerView == pagerViewLogos{
            
            for i in 0..<pagerViewLogos.numberOfItems {
                
                if let cell = pagerViewLogos.cellForItem(at: i) as? PremiumShieldLogosCollectionViewCell {
                    
                    cell.viewContainer.borderColor = pagerViewLogos.currentIndex == i ? UIColor.colorGrintafyPlusYellow : UIColor(hexString: "404040")
                    cell.lblClubName.isHidden = pagerViewLogos.currentIndex != i
                    cell.imageViewLogo.image = pagerViewLogos.currentIndex == i ? arrayChooseCard[i].getColoredLogoImage() : arrayChooseCard[i].getLogoImage()

                }
            }
        }
//        pageControlChooseACard.currentPage = pagerView.currentIndex
        
//        //logos pager synch with choose card pager
//        if pagerView == pagerViewChooseACard{
//
//            // Get the contentOffset of the topPagerView
//            let topContentOffset = pagerView.collectionView.contentOffset
//
//            let finalOffsetOfLogosX = 56.5 * (topContentOffset.x / 353)
//            // Set the contentOffset of the bottomPagerView to match the topPagerView
//            self.pagerViewLogos.collectionView.contentOffset = CGPoint(x: finalOffsetOfLogosX, y: 0)
//
//        }
    }
   
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        
        switch (pagerView){
            
        case pagerViewLogos:
            
            let cell = pagerView.dequeueReusableCell(withReuseIdentifier: PremiumShieldLogosCollectionViewCell.className, at: index) as! PremiumShieldLogosCollectionViewCell
            cell.clipsToBounds = false
            cell.viewContainer.borderColor = pagerViewLogos.currentIndex == index ? UIColor.colorGrintafyPlusYellow : UIColor(hexString: "404040")
            cell.imageViewLogo.image = pagerViewLogos.currentIndex == index ? arrayChooseCard[index].getColoredLogoImage() : arrayChooseCard[index].getLogoImage()
            cell.imageViewLogo.image = arrayChooseCard[index].getLogoImage()
            cell.lblClubName.text = arrayChooseCard[index].getClubName()
            cell.lblClubName.isHidden = pagerViewLogos.currentIndex != index
            cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)

            return cell

        case pagerViewChooseACard:
            
            let cell = pagerView.dequeueReusableCell(withReuseIdentifier: ChooseACardCollectionViewCell.className, at: index) as! ChooseACardCollectionViewCell
            cell.clipsToBounds = false
            cell.isLastItem = index == arrayChooseCard.count - 1
            cell.loadShield(type:arrayChooseCard[index])
            
            return cell
            
        default:
            
            let cell = pagerView.dequeueReusableCell(withReuseIdentifier: ChooseACardCollectionViewCell.className, at: index) as! ChooseACardCollectionViewCell
            cell.clipsToBounds = false
            cell.loadShield(type:arrayChooseCard[index])
    //        cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
            
            return cell
            
        }
      
    }
    
    func pagerViewDidEndDecelerating(_ pagerView: FSPagerView) {
        
        
        switch (pagerView){
            
        case pagerViewChooseACard:
            
            let currentIndex = pagerView.centermostIndexPath.row
            pageControlChooseACard.currentPage = currentIndex
            lblSubtitleChooseACard.text = ["Choose".localized,"\(currentIndex + 1)","/","\(arrayChooseCard.count)","themes".localized].joined(separator: " ")
            pagerViewLogos.scrollToItem(at: currentIndex, animated: true)
        default:
            break
        }
        
        
    }
    
    func pagerView(_ pagerView: FSPagerView, willDisplay cell: FSPagerViewCell, forItemAt index: Int) {
        
        debugPrint(index)
        
        if let cell = cell as? PremiumShieldLogosCollectionViewCell{
            
            cell.viewContainer.borderColor = pagerViewLogos.currentIndex == index ? UIColor.colorGrintafyPlusYellow : UIColor(hexString: "404040")
            cell.imageViewLogo.image = pagerViewLogos.currentIndex == index ? arrayChooseCard[index].getColoredLogoImage() : arrayChooseCard[index].getLogoImage()
            
        }

        
    }
    
    func pagerView(_ pagerView: FSPagerView, didSelectItemAt index: Int) {
        
        switch (pagerView){
            
        case pagerViewLogos:
            
            pagerViewLogos.scrollToItem(at: index, animated: true)
            pagerViewChooseACard.scrollToItem(at: index, animated: true)
            
        default:
            
            break
        }
        
    }
}

//MARK:- Common Functions
extension NewPopupsViewController{
    
    @objc func reloadApp2() {
        redDotNotif = nil
        redDotFeeds = nil
        //TO DO Phase 3
          if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
              
//              UserDefaults.standard.setValue(true, forKey: "setCenterTabButton")
//              UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
//              UserDefaults.standard.setValue(true, forKey: "checkChildTab")
//              UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
//              UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
//              UserDefaults.standard.removeObject(forKey:  "checkIndexx")
//              UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
//              UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
//              UserDefaults.standard.synchronize()
              
              NotificationCenter.default.removeObserver(vc)
              NotificationCenter.default.removeObserver(vc.leftVc as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC as Any)
              
              for index in  0...4 {
                  NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC?.viewControllers?[index] as Any)
              }
              
              if  let bookVc = vc.leftVc?.homeTabVC?.viewControllers?[1] as? BookingViewController {
                  NotificationCenter.default.removeObserver(bookVc.segmentedViewController)
              }
              
              if  let MyGameVc = vc.leftVc?.homeTabVC?.viewControllers?[3] as? BookingViewController {
                  NotificationCenter.default.removeObserver(MyGameVc.segmentedViewController)
              }
              
              NotificationCenter.default.removeObserver(vc.leftVc?.settingVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.profileVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.promotionVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.LikedFiledVC as Any)
              
//              vc.leftVc?.homeTabVC?.selectedIndex = 3
              vc.leftVc?.homeTabVC?.setViewControllers([], animated:false)
              
              
              vc.leftVc = nil
              vc.leftVc?.homeTabVC = nil
              vc.leftVc?.settingVC = nil
              vc.leftVc?.profileVC = nil
              vc.leftVc?.promotionVC = nil
              vc.leftVc?.paymentHistory = nil
              vc.leftVc?.LikedFiledVC = nil
              vc.leftVc?.eliteVC = nil
              vc.leftVc?.displayModeVC = nil
              vc.contentViewController = nil
              
          }
          
          self.navigationController?.popToRootViewController(animated: false)
          let rootviewcontroller: UIWindow = ((UIApplication.shared.delegate?.window)!)!
          
          rootviewcontroller.rootViewController = StoryboardScene.Home.initialScene.instantiate()
          
        
        
          let mainwindow = (UIApplication.shared.delegate?.window!)!
          mainwindow.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //UIColor(hue: 0.6477, saturation: 0.6314, brightness: 0.6077, alpha: 0.8)
          
          mainwindow.makeKeyAndVisible()
          
          UIView.transition(with: mainwindow, duration: 0.2, options: .transitionCrossDissolve, animations: { () -> Void in
          }) { (finished) -> Void in
          }
          
       //   self.tabBarController?.tabBar.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.95) : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.95)
          
          if #available(iOS 13.0, *) {
              let tag = 3848245
              
              let keyWindow = UIApplication.shared.connectedScenes
                  .map({$0 as? UIWindowScene})
                  .compactMap({$0})
                  .first?.windows.first
              
                keyWindow?.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            
              if let statusBar = keyWindow?.viewWithTag(tag) {
                  statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
              } else {
                  let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                  let statusBarView = UIView(frame: height)
                  statusBarView.tag = tag
                  statusBarView.layer.zPosition = 999999
                  statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                  keyWindow?.addSubview(statusBarView)
                  
              }
              
          }else{
              UIApplication.shared.statusBarStyle = .lightContent
              let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
              statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
          }
          
      }
    
}
