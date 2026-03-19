//
//  ProfileNewViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 24/03/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import MXSegmentedPager
import EZSwiftExtensions
import IBAnimatable
//import Branch
import BranchSDK
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SideMenu
import IQKeyboardManagerSwift


var checlFisrtt = false
var observer1234: NSObjectProtocol?

class ProfileNewViewController: UIViewController, ClubAndBrandViewControllerDelegate, UITextFieldDelegate, UITextViewDelegate {
    func selectedvalue(clubSelected: Clubs?, brandSelected: Brands?) {
        if let val =  clubSelected{
            let imgUrl = URL(string : ^val.image)
            btnFavClub?.loadImageWithUrl(with: imgUrl)
            selectedClub = val
            
            if L102Language.isRTL {
                lblFavClub?.text = ^val.nameAr
            }
            else{
                lblFavClub?.text = ^val.nameEn
            }
            
            apiSaveProfile(routerObj(false))
            
            
          //  lblFavClub.text = val.clubName
        }
        if let val =  brandSelected{
            let imgUrl = URL(string : ^val.image)
            btnFavBrand?.loadImageWithUrl(with: imgUrl)
            selectedBrand = val
            if L102Language.isRTL {
                txtFavBrand?.text = val.nameAr
            }else{
                txtFavBrand?.text = val.nameEn
            }
            apiSaveProfile(routerObj(false))
        }
    }
    
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var viewGrantifyPlus: UIView!
    @IBOutlet weak var imgViewGrantifyPlus: UIImageView!
    @IBOutlet weak var lblPlus: UILabel!
    @IBOutlet weak var lblCoins: UILabel!
    @IBOutlet weak var viewPremiumShields: UIView!
    @IBOutlet weak var imageViewUserProfile: UIImageView!
    @IBOutlet weak var imageViewCoverPic: UIImageView!
    @IBOutlet weak var imageViewLargeShieldBack: UIImageView!
    @IBOutlet weak var imageViewShieldBack: UIImageView!
    @IBOutlet weak var viewCardView: UIView!
    @IBOutlet weak var imageViewCrown: UIImageView!
    @IBOutlet weak var imageViewShieldBottomLeft: UIImageView!
    @IBOutlet weak var imageViewShieldBottomRight: UIImageView!
    @IBOutlet weak var playerCardCenterView: UIView!
    @IBOutlet weak var imageViewShieldFront: UIImageView!
    
    @IBOutlet weak var btnEditViewHeight: NSLayoutConstraint!
    @IBOutlet weak var viewNewFollowing: UIView!
    @IBOutlet weak var viewNewFollowers: UIView!
    @IBOutlet weak var viewNewViews: UIView!
    
    @IBOutlet weak var btnEditProfileInfo: AnimatableButton!
    @IBOutlet weak var txfJerseyNumber: EnglishOnlyTextField?
    @IBOutlet weak var bottomConstraintClickHere: NSLayoutConstraint!
    @IBOutlet weak var leadingConstrainClickHere: NSLayoutConstraint!
    @IBOutlet weak var viewClickHereArabic: UIView!
    @IBOutlet weak var viewClickHere: UIView!
    @IBOutlet weak var bottomConstraintChatIcon: NSLayoutConstraint!
    @IBOutlet weak var trailingConstraintChatIcon: NSLayoutConstraint!
    @IBOutlet weak var leadingConstraintNotificationIcon: NSLayoutConstraint!
    @IBOutlet weak var viewsParent: UIStackView!
    @IBOutlet weak var lblViews: UILabel!
    @IBOutlet weak var viewFollowFollowingSection: UIStackView!
    @IBOutlet weak var viewFollowInviteSection: UIView!
    @IBOutlet weak var heightConstraintTopHeading: NSLayoutConstraint!
    @IBOutlet weak var lblCompleteProfile: UILabel!
    @IBOutlet weak var viewPercentage: LinearProgressView!
    @IBOutlet weak var lblPercentage: UILabel!
    @IBOutlet weak var collectionViewPercentage: UICollectionView!
    
    @IBOutlet weak var stackViewPlayers: UIStackView!
    
    @IBOutlet weak var editProfileIconBtn: UIButton!
    
    
    @IBOutlet weak var lblSeeMoreDetails: UILabel!
    //MARK: -  IBOutlet
    @IBOutlet weak var lblPlayers: UILabel!
    @IBOutlet weak var imageViewClub: UIImageView!
    @IBOutlet weak var clubCardCenterView: UIView!
    @IBOutlet weak var grintaClubCardView: GrintafyPlayerCard!
    @IBOutlet weak var imageViewClubLinked: UIImageView!
    @IBOutlet weak var imageViewBgOfSkills: UIImageView!
//    @IBOutlet weak var playerCardCenterView: UIView!
    @IBOutlet var viewHeader: UIView!
    @IBOutlet var bgView: UIView?
    @IBOutlet weak var infoView: UIView!
    
    @IBOutlet weak var btnFoot: UIButton!
    
    @IBOutlet weak var btnFollow: UIButton!
    
    @IBOutlet weak var viewFollowingBggg: UIView!
    @IBOutlet weak var btnFavBrand: UIImageView!
    @IBOutlet weak var btnFavClub: UIImageView!
    ///Like RB , CF
    @IBOutlet weak var lblPositionKeys: UILabel?
    @IBOutlet weak var topConstraintShadowView: NSLayoutConstraint!
    @IBOutlet weak var ratingViewPlayers: HCSStarRatingView!
    @IBOutlet weak var ratingViewGLive: HCSStarRatingView!
    @IBOutlet weak var btnShareProfile: UIButton!
    @IBOutlet weak var btnChat: UIButton!
    @IBOutlet weak var btnInvite: UIButton!
    @IBOutlet weak var lblPostCount: UILabel!
    @IBOutlet weak var lblFollowingCount: UILabel!
    @IBOutlet weak var lblFollowerCount: UILabel!
    @IBOutlet weak var lblRatingPlayersCount: UILabel!
    @IBOutlet weak var lblRatingGLiveCount: UILabel!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var btnMore: UIButton!
    @IBOutlet weak var playerWidthConstaint: NSLayoutConstraint?
    @IBOutlet weak var gliveWidthConstaint: NSLayoutConstraint?
    @IBOutlet var btnEnableNotifications: UIButton!
    @IBOutlet var subViewGLiveRating: UIView!
    @IBOutlet weak var topBar: AnimatableView!
    @IBOutlet var subViewFollowingFollowerButtons: UIView?
    @IBOutlet var grintaCardView: GrintafyPlayerCard?
    @IBOutlet var subViewStackRating: UIStackView?
    @IBOutlet var btnEditProfile: UIButton!
    @IBOutlet weak var topBarGradientView: AnimatableView!
    
    
    @IBOutlet weak var lblAgeGroup: UILabel!
    
    @IBOutlet weak var lblOtherUsername: UILabel!
    
    @IBOutlet var vwInfoPopUp: UIView?
    
    @IBOutlet var vwInfoPopUpTop: UIView?
    @IBOutlet weak var lblwhatDoesTis: UILabel!
    
    @IBOutlet var vwInfoPopUpMonthly: UIView?
    @IBOutlet weak var lblAvgGame: UILabel!
    @IBOutlet weak var lblBasedOnDAta: UILabel!
    
    @IBOutlet var vwInfoPopUpPerGame: UIView?
    @IBOutlet weak var lblAvgRating: UILabel!
    @IBOutlet weak var lblYOuPlay: UILabel!
    
    @IBOutlet var vwInfoPopUpFavDay: UIView?
    @IBOutlet weak var lblFavDay: UILabel!
    @IBOutlet weak var lblWeTrack: UILabel!
    
    @IBOutlet var vwInfoPopUpWeek: UIView?
    @IBOutlet weak var lblTOW: UILabel!
    @IBOutlet weak var lblDoYOuPlay: UILabel!

    @IBOutlet weak var imageProfileLogo: UIImageView!
    
    @IBOutlet weak var viewEditProfileHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnSeeMore: UIButton!
    
    @IBOutlet weak var viewSeeMoreHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewSeeMore: UIView!
    @IBOutlet weak var viewSeeLess: UIView!
    @IBOutlet weak var viewSeeLessHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var txtBio: UITextView!
    @IBOutlet weak var viewEditScreen: UIView!
 //   @IBOutlet weak var lblAge: UILabel!
    @IBOutlet weak var txtAge: AnimatableTextField!
//    @IBOutlet weak var lblWeight: UILabel!
    @IBOutlet weak var txfWeight: EnglishOnlyTextField!
    @IBOutlet weak var txfHeight: EnglishOnlyTextField?
  //  @IBOutlet weak var lblHeight: UILabel!
    @IBOutlet weak var lblFoot: UILabel!
    @IBOutlet weak var lblFavClub: UILabel!
    @IBOutlet weak var txtJersey: UILabel!
    @IBOutlet weak var txtFavBrand: UILabel!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var scrollViewProfile: UIScrollView!
    @IBOutlet weak var viewCoin: UIView!
    
    @IBOutlet weak var viewBg123: UIView!
    @IBOutlet weak var whoIPlayedFor: UIView?
    @IBOutlet weak var btnEditWhoIPlayedFor: UIButton?
    @IBOutlet weak var heightConstraintTableView: NSLayoutConstraint?
    @IBOutlet weak var tableView: UITableView?
    
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var stackViewSettingEdit: UIStackView!
    
    @IBOutlet weak var viewOtherFollow: UIView!
    @IBOutlet weak var viewOtherTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewOtherFollowHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var lblPostText: UILabel!
    @IBOutlet weak var lblFollowingText: UILabel!
    @IBOutlet weak var lblFollowersText: UILabel!
    @IBOutlet weak var lblViewsText: UILabel!
    @IBOutlet weak var lblGetToKnowMeText: UILabel!
    @IBOutlet weak var lblAgeTextt: UILabel!
    @IBOutlet weak var lblWeightText: UILabel!
    @IBOutlet weak var lblHeighttext: UILabel!
    @IBOutlet weak var lblFootTextt: UILabel!
    @IBOutlet weak var lblFavClubTextt: UILabel!
    @IBOutlet weak var lblJerseyNumberTxt: UILabel!
    @IBOutlet weak var lblWhoiplayedTextt: UILabel!
    @IBOutlet weak var lblFavBrandTextt: UILabel!
    @IBOutlet weak var lblSeeLessDetailsTextt: UILabel!
    @IBOutlet weak var btnBcakProfilenew: UIButton!
    @IBOutlet weak var containerViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var animatedStatsView: AnimatableView!
    @IBOutlet var statsBtnCollection:[UIButton]!
    @IBOutlet weak var viewSliderLine: UIView!
    
    @IBOutlet weak var stackViewTickCross: UIStackView!
    @IBOutlet weak var viewContainerProfileMenuTab: UIView!
    @IBOutlet weak var btnInvitess: UIButton!
    @IBOutlet weak var viewBackBlock: UIView!
    @IBOutlet weak var profileMenuView: UIView!
    
    @IBOutlet weak var lblMenuSetting: UILabel!
    @IBOutlet weak var lblMenuPlus: UILabel!
    @IBOutlet weak var lblMenuCoins: UILabel!
    @IBOutlet weak var lblMenuActivity: UILabel!
    @IBOutlet weak var imgViewMenuGplus: UIImageView!
    @IBOutlet weak var profileMenuBottomConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var otherActivityTV: UITableView!
    @IBOutlet weak var lblOtherActivities: UILabel!
    @IBOutlet weak var otherActivityView: AnimatableView!
    @IBOutlet weak var otherViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var otherActivityTVBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var otherActivityTVHeightConstraint: NSLayoutConstraint!
    
    
    //MARK: - Property
    var delegate1:ProfileInfoVCDelegate?
    var dobChosen: Date?
    var journeyType: JourneyType = .Amateur // define profile shield
    var openSeeMore = false
    var otherUserId : String?
    var clubPredict = false
    var isFollowing = false
    var profilePostViewController  =  StoryboardScene.SideMenu.profilePostsViewController.instantiate()
    var profileStatsViewController =  StoryboardScene.SideMenu.profileStatsViewController.instantiate()
    var profileDashboardViewController =  StoryboardScene.SideMenu.profileDashboardVC.instantiate()
    var profileInfoViewController  =  StoryboardScene.SideMenu.profileInfoVC.instantiate()
//    var profileVideosViewController  =  StoryboardScene.SideMenu.profileVideosVC.instantiate()
    var footSelected: FootUsed?
    var arrClubs:[Clubs]?
    // Sonu
    var profileAchievementsViewController  =  StoryboardScene.SideMenu.profileAchievementsVC.instantiate()

    var isOpenMissingSkillsPopup = false
    var isOpenChangeCardPopup = false
    var isFromTryout:Bool = false
    var isOpenInfo = false
    var isMyprofile = false{
        didSet{
        }
    }
    var loaderHideee = false
    var isFirstTime = true
    var profileModel : Profilemodel?
    var profileData : ProfileData?
    var blockReloadData:(()->())? = nil

    var followerCount : Int?
    var viewBlockView = UIView()
    var lblNoData : UILabel?
    
    var indexPath : IndexPath?
    var delegate : ProfileVcDelegate?
    var delegateShare : ShareProfile?
    
    var isSetPagerRequired = true
    var isFromDiscover = false
    
    var heightHeader = 0.0
    
    var scrollToAchievemnt = false
    var scrolltoInfo = false
    let disposeBag = DisposeBag()
    var isLoaderNeeded:Bool = true
    var isFromHome = false
    var isFirstTimeApi:Bool = true
    var isFromFeedSwipe = false
    var isScrollToOrganizerSpiderChart = false
    var profileStatsSegmentedVC : ProfileStatsSegmentedVC?
    var selectedClub:Clubs?
    var selectedBrand:Brands?
    var firstMenu = false
    
    var arrBrands:[Brands]?
    //var checkFirstMenuProfileTab = true
    var childVCProfile = StoryboardScene.Play.newtabMiddleViewController.instantiate()
    var point : CGPoint?
    var getCurrentColor:UIColor{
        get{
            let color = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
            return color
        }
    }
    
    var isEditInfoEnabled: Bool = false {
        didSet {
            for obj in [txtAge,txfWeight,txfHeight,btnFoot,btnFavClub,txfJerseyNumber,txtBio,btnFavBrand] {
                obj?.isUserInteractionEnabled = isEditInfoEnabled
            }
        }
    }
    
    var comeFromTab = false
    
    var tableViewDataSource: TableViewDataSource? {
        didSet {
            tableView?.delegate = tableViewDataSource
            tableView?.dataSource = tableViewDataSource
        }
    }
    
    var tableViewOtherActivityDataSource: TableViewDataSource? {
        didSet {
            otherActivityTV?.delegate = tableViewOtherActivityDataSource
            otherActivityTV?.dataSource = tableViewOtherActivityDataSource
        }
    }
    
    var expectedTableHeight: CGFloat = 0 {
        didSet {
            heightConstraintTableView?.constant = expectedTableHeight
        }
    }
    
    var expectedOtherActivityTableHeight: CGFloat = 0 {
        didSet {
            otherActivityTVHeightConstraint?.constant = expectedOtherActivityTableHeight
        }
    }
    
    var KExpectedOtherActivityViewHeight = 0.0
    
    let kExpectedCellHeight: CGFloat = 66
    var firstTime123 = true
    
    deinit {
//        NotificationCenter.default.removeObserver(self)
//        if let observer = observer1234 {
//            NotificationCenter.default.removeObserver(observer)
//        }
    }
    
    
    //MARK : - ViewController LifeCycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
      //  childVCProfile.removeFromParent()
        
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        
        firstMenu = true
        let menuButtonFirstSelected = UserDefaults.standard.value(forKey: "MenuButtonFirstSelected") as? Bool
        if menuButtonFirstSelected == true {
            let checkFirstMenuProfileTab = UserDefaults.standard.value(forKey: "checkFirstMenuProfileTab") as? Bool
            if checkFirstMenuProfileTab == nil{
                UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
                UserDefaults.standard.synchronize()
//                NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationProfileIdentifier"), object: nil)
//                
//                NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedProfileNotification(notification:)), name: Notification.Name("NotificationProfileIdentifier"), object: nil)
                
                
                
                if let observer = observer1234 {
                    NotificationCenter.default.removeObserver(observer)
                  //  observer1234 = nil // Clear the reference
                }
                
                observer1234 = NotificationCenter.default.addObserver(forName: .myNotification, object: nil, queue: .main) { [weak self] notification in
                    self?.handleNotification(notification)
                }
                
                
            }else if checkFirstMenuProfileTab == true{
//                NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationProfileIdentifier"), object: nil)
                //
                //                NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedProfileNotification(notification:)), name: Notification.Name("NotificationProfileIdentifier"), object: nil)
                
                if let observer = observer1234 {
                    NotificationCenter.default.removeObserver(observer)
                   // observer1234 = nil // Clear the reference
                }
                
                observer1234 = NotificationCenter.default.addObserver(forName: .myNotification, object: nil, queue: .main) { [weak self] notification in
                    self?.handleNotification(notification)
                }
                
                
                
            }
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationProfileCloseIdentifier"), object: nil)
            
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedProfileCloseNotification(notification:)), name: Notification.Name("NotificationProfileCloseIdentifier"), object: nil)
            
        }
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "OpenProfileMenu"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(OpenProfileMenu(notification:)), name: Notification.Name("OpenProfileMenu"), object: nil)
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationChangeMenuIconIdentifier"), object: nil)
        
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedChangeMeTabIconNotification(notification:)), name: Notification.Name("NotificationChangeMenuIconIdentifier"), object: nil)
        
        tableDataSourceConfiguration()
        tableDataSourceOtherActivityConfiguration()
        setTabBarIcon()
        setupNotifications()
        self.initialSetUp()
        updateEditInfo()
        txtAge?.inputView = datePicker
        isEditInfoEnabled = false
        let tap = UITapGestureRecognizer(target: self, action: #selector(pushWithClub))
        tap.numberOfTapsRequired = 1
        self.btnFavClub?.addGestureRecognizer(tap)
        
        
        let tapBrand = UITapGestureRecognizer(target: self, action: #selector(pushWithBrand))
        tapBrand.numberOfTapsRequired = 1
        self.btnFavBrand?.addGestureRecognizer(tapBrand)
        
        DispatchQueue.main.async { [weak self] in
            if self?.otherUserId != nil{
                UserDefaults.standard.setValue(self?.otherUserId, forKey: "SaveotherUserId")
                UserDefaults.standard.synchronize()
                self?.apiUserProfileData()
                self?.setUpBlockView()
                self?.profileStatsSegmentedVC?.profileStatsVC?.scrollViewStats.isScrollEnabled = false
                self?.profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = false
                //  if self?.isMyprofile == true {
                self?.profileStatsSegmentedVC?.profileDashboardVC?.scrollViewDash.isScrollEnabled = false
                
            }
            // }
        }
        imgViewGrantifyPlus?.transform = CGAffineTransform(scaleX: 1, y: 1)
    
        self.setShieldData()

       // btnInvite.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white , for: .normal)
        
      //  btnInvite.borderColor = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
//        btnFollow.borderColor = color

//        segmentedPager.parallaxHeader.view?.backgroundColor = .black
//        
//        segmentedPager.segmentedControl.segmentWidthStyle = .dynamic
//        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 10)
            
        
    //    profilePostViewController.delegate = self
        
        ez.runThisAfterDelay(seconds: 0.5, queue: .main) {
         //   self.bgView?.addTopInsideCurveLayer()
        }
        
        //Manage text of Arabic
      //  playerWidthConstaint?.constant = L102Language.isRTL ? 80.0 : 50.0
        gliveWidthConstaint?.constant = L102Language.isRTL ? 80.0 : 50.0

        imageViewCoverPic?.addTapGesture { (_) in
            self.enlargeImage(image: self.profileData?.coverPic?.original?.url,
                              refernceView: self.imageViewCoverPic)
        }
        imageViewUserProfile?.addTapGesture { (_) in
            self.enlargeImage(image: self.profileData?.profilePicUrl?.original?.url,
                              refernceView: self.imageViewUserProfile)
        }
       // heightConstraintTopHeading?.constant = 84 + UIScreen.main.safeAreaHeightTop
     //   topConstraintShadowView?.constant = UIScreen.main.safeAreaHeightTop
        // Do any additional setup after loading the view.
        
//        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissInfoView))
//        tap.numberOfTapsRequired = 1
//        self.infoView.addGestureRecognizer(tap)
        
       // self.view.isHidden = false
        
//        if self.isFromHome{
//            btnBack.isHidden = true
//        }
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        
        if L102Language.isRTL {
            self.imageViewShieldFront?.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBack?.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewCrown?.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewLargeShieldBack?.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomLeft?.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomRight?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "UPDATE_ACHIEVEMENTS"), object: nil)

        NotificationCenter.default.addObserver(self, selector: #selector(self.updateAchievements), name: NSNotification.Name(rawValue: "UPDATE_ACHIEVEMENTS"), object: nil)
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: NotificationNames.updateCoins.get()), object: nil)
        NotificationCenter.default.addObserver(forName: Notification.Name(rawValue: NotificationNames.updateCoins.get()), object: nil, queue: nil) { [weak self] notification in
            
            let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
      //      let coinsValue1 = coinsValue?.roundedWithAbbreviations
            let numberValue = formatPoints(num: coinsValue ?? 0)
          //  self?.lblCoins?.text = numberValue
            
            let sepearteValue = coinsValue?.delimiter
            self?.lblCoins?.text = "\(sepearteValue ?? "0")"
            
            
            //self?.lblCoins?.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")"
        }

//        viewClickHere.addTapGesture { _ in
//            
//            if (Utility.shared.guestLogin()){
//                Utility.shared.showGuestLoginPopUp()
//                return
//            }
//            
//            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//            vc.popUpType = .chooseACard
//            ez.topMostVC?.present(vc, animated: false)
//            
//        }
        
//        viewClickHereArabic.addTapGesture { _ in
//            
//            if (Utility.shared.guestLogin()){
//                Utility.shared.showGuestLoginPopUp()
//                return
//            }
//            
//            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//            vc.popUpType = .chooseACard
//            ez.topMostVC?.present(vc, animated: false)
//            
//        }
        
    }
    
    @objc func methodOfReceivedProfileNotification(notification: Notification) {
        // if checlFisrtt == true {
     //   checlFisrtt = false
      //  DispatchQueue.main.async { [self] in
        
            let checkFirstMenuProfileTab = UserDefaults.standard.value(forKey: "checkFirstMenuProfileTab") as? Bool
            if checkFirstMenuProfileTab == true {
                UserDefaults.standard.setValue(false, forKey: "checkFirstMenuProfileTab")
                UserDefaults.standard.synchronize()
                childVCProfile.removeFromParent()
                //                childVCProfile.remove()
                viewContainerProfileMenuTab?.isHidden = false
                childVCProfile = StoryboardScene.Play.newtabMiddleViewController.instantiate()
                childVCProfile.selectedProfileScreen = true
                let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                if tutorialMenu == nil{
                childVCProfile.countTutorial = 1
            }else{
                childVCProfile.countTutorial = 0
            }
            self.addChild(childVCProfile)
            
            // Set the frame of the child view controller's view to match the bounds of the container view
            if let containere = viewContainerProfileMenuTab{
                childVCProfile.view.frame = containere.bounds
                containere.backgroundColor = .clear
                childVCProfile.view.backgroundColor = .clear
                // Add the child's view to the container view
                containere.addSubview(childVCProfile.view)
                // Notify the child view controller
                childVCProfile.didMove(toParent: self)
            }
        }else{
            let purchaseDataGrintafyy = UserDefaults.standard.value(forKey: "PurchaseDataGrintafyy") as? Bool
            let changeCardDataGrintafyy = UserDefaults.standard.value(forKey: "ChangeCardDataGrintafyy") as? Bool
            if purchaseDataGrintafyy == true{
               
                UserDefaults.standard.setValue(false, forKey: "checkFirstMenuProfileTab")
                UserDefaults.standard.synchronize()
                childVCProfile.removeFromParent()
                //                childVCProfile.remove()
                viewContainerProfileMenuTab?.isHidden = false
                childVCProfile = StoryboardScene.Play.newtabMiddleViewController.instantiate()
                childVCProfile.selectedProfileScreen = true
                let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                if tutorialMenu == nil{
                childVCProfile.countTutorial = 1
            }else{
                childVCProfile.countTutorial = 0
            }
            self.addChild(childVCProfile)
            
            // Set the frame of the child view controller's view to match the bounds of the container view
            if let containere = viewContainerProfileMenuTab{
                childVCProfile.view.frame = containere.bounds
                containere.backgroundColor = .clear
                childVCProfile.view.backgroundColor = .clear
                // Add the child's view to the container view
                containere.addSubview(childVCProfile.view)
                // Notify the child view controller
                childVCProfile.didMove(toParent: self)
            }
                
                UserDefaults.standard.removeObject(forKey: "PurchaseDataGrintafyy")
                UserDefaults.standard.synchronize()
                
            }else if changeCardDataGrintafyy == true{
                
                UserDefaults.standard.setValue(false, forKey: "checkFirstMenuProfileTab")
                UserDefaults.standard.synchronize()
                childVCProfile.removeFromParent()
                //                childVCProfile.remove()
                viewContainerProfileMenuTab?.isHidden = false
                childVCProfile = StoryboardScene.Play.newtabMiddleViewController.instantiate()
                childVCProfile.selectedProfileScreen = true
                let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                if tutorialMenu == nil{
                childVCProfile.countTutorial = 1
            }else{
                childVCProfile.countTutorial = 0
            }
            self.addChild(childVCProfile)
            
            // Set the frame of the child view controller's view to match the bounds of the container view
            if let containere = viewContainerProfileMenuTab{
                childVCProfile.view.frame = containere.bounds
                containere.backgroundColor = .clear
                childVCProfile.view.backgroundColor = .clear
                // Add the child's view to the container view
                containere.addSubview(childVCProfile.view)
                // Notify the child view controller
                childVCProfile.didMove(toParent: self)
            }
                
                UserDefaults.standard.removeObject(forKey: "ChangeCardDataGrintafyy")
                UserDefaults.standard.synchronize()
                
            }
            
            else{
                viewContainerProfileMenuTab.isHidden = false
                childVCProfile.selectedProfileScreen = true
                childVCProfile.enableMainView()
            }
        }
        //}
        // }
        
    }
    
    func handleNotification(_ notification: Notification) {
        let checkFirstMenuProfileTab = UserDefaults.standard.value(forKey: "checkFirstMenuProfileTab") as? Bool
            /* if checkFirstMenuProfileTab == true {
            UserDefaults.standard.setValue(false, forKey: "checkFirstMenuProfileTab")
            UserDefaults.standard.synchronize()
            childVCProfile.removeFromParent()
            //                childVCProfile.remove()
            viewContainerProfileMenuTab?.isHidden = false
            childVCProfile = StoryboardScene.Play.newtabMiddleViewController.instantiate()
            childVCProfile.selectedProfileScreen = true
            let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
            if tutorialMenu == nil{
                childVCProfile.countTutorial = 1
            }else{
                childVCProfile.countTutorial = 0
            }
            self.addChild(childVCProfile)
            
            // Set the frame of the child view controller's view to match the bounds of the container view
            if let containere = viewContainerProfileMenuTab{
                childVCProfile.view.frame = containere.bounds
                containere.backgroundColor = .clear
                childVCProfile.view.backgroundColor = .clear
                // Add the child's view to the container view
                containere.addSubview(childVCProfile.view)
                // Notify the child view controller
                childVCProfile.didMove(toParent: self)
            }
        }
        else{
            
            viewContainerProfileMenuTab.isHidden = false
            childVCProfile.selectedProfileScreen = true
            childVCProfile.enableMainView()
        }*/
    }
    
    var checkProfileMenuOpen = true
    
    @objc func OpenProfileMenu(notification: Notification) {
        let isMe = self.profileModel?.data?._id == ^UserSingleton.shared.loggedInUser?.data?._id
        if isMe == true{
            if checkProfileMenuOpen == true{
                checkProfileMenuOpen = false
               // profileMenuView?.isHidden = false
                startScrollOpen()
            }else{
                startScrollClose()
               // profileMenuView?.isHidden = true
                checkProfileMenuOpen = true
            }
        }else{
           // startScrollClose()
            checkProfileMenuOpen = false
            profileMenuView?.isHidden = true
        }
    }
    
    @objc func methodOfReceivedChangeMeTabIconNotification(notification: Notification) {
        setTabBarIcon()
    }
    
    @objc func methodOfReceivedProfileCloseNotification(notification: Notification) {
     //   viewContainerProfileMenuTab.isHidden = true
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
     //   self.tabBarItem.title = ""//"Profile".localized
//        self.isEditInfoEnabled = false
//        self.btnEditProfileInfo.setTitle("Edit Profile Details", for: .normal)
//        self.btnEditProfileInfo.isSelected = false

//        (self.tabBarController as? HomeTabBarViewController)?.stack?.isHidden = true
   
//        if self.isFromHome{
//            btnBack.isHidden = true
//        }
        NotificationCenter.default.post(name: .stopPlayerNotification, object: nil)
        
        let postProfileScreens = UserDefaults.standard.value(forKey: "PostProfileScreens") as? Bool
        if postProfileScreens == true {
            UserDefaults.standard.removeObject(forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            DispatchQueue.main.async { [weak self] in
                let saveotherUserId = UserDefaults.standard.value(forKey: "SaveotherUserId") as? String
                if self?.otherUserId != ^UserSingleton.shared.loggedInUser?.data?._id{
                    self?.otherUserId = saveotherUserId
                }else{
                    self?.otherUserId = ^UserSingleton.shared.loggedInUser?.data?._id
                }
                self?.apiUserProfileData()
                self?.setUpBlockView()

//                let nc = NotificationCenter.default
//                nc.post(name: Notification.Name("updateHeader"), object: nil)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                    let postProfileScreens = UserDefaults.standard.value(forKey: "PostDeleteScreen") as? Bool
                    if postProfileScreens == true{
                        
                        UserDefaults.standard.removeObject(forKey: "PostDeleteScreen")
                        UserDefaults.standard.synchronize()
                        
                        if let routerrr = self?.routerObj(true){
                            self?.apiSaveProfile(routerrr)
                        }
                    }
                }
            }
        }
//
//        self.setShieldData()
        
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.switchToInfo), name: NSNotification.Name(rawValue: "SWITCH_TO_INFO"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.addTeam), name: NSNotification.Name(rawValue: "ADD_TEAM"), object: nil)
    
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
//        let coinsValue1 = coinsValue?.roundedWithAbbreviations
        let numberValue = formatPoints(num: coinsValue ?? 0)
     //   lblCoins?.text = numberValue
        
        let sepearteValue = coinsValue?.delimiter
        lblCoins.text = "\(sepearteValue ?? "0")"
       // lblCoins?.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")"
        
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        
//        profileAchievementsViewController.updateData()
        
    }
    
    
    func selectedPreviousIndex(index:Int){
        self.tabBarController?.selectedIndex = index
    }
    
    
    func startScrollClose() {
            // Move view down
            let newBottomConstant: CGFloat = 350 // Adjust to how much you want it to move
            
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseInOut, animations: {
                self.profileMenuBottomConstraint.constant = newBottomConstant
                self.view.layoutIfNeeded()
            }) { _ in
                // Bounce Effect
                UIView.animate(withDuration: 0, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 1.0, options: .curveEaseOut, animations: {
                    self.profileMenuBottomConstraint.constant = newBottomConstant
                    self.profileMenuView.isHidden = true
                    self.view.layoutIfNeeded()
                }) { _ in
                    UIView.animate(withDuration: 0.2, animations: {
                       // self.profileMenuBottomConstraint.constant = newBottomConstant
                        self.view.layoutIfNeeded()
                    }) { _ in
                        // Reset and Repeat
                      //  self.profileMenuView.isHidden = true

                    }
                }
            }
        }
    
    func startScrollOpen() {
        // Move view Top
        self.profileMenuView.isHidden = false
        UIView.animate(withDuration: 0.5, delay: 0.1, options: .curveEaseInOut, animations: {
            self.profileMenuBottomConstraint.constant = -25
            self.view.layoutIfNeeded()
        }) { _ in
            //self.startAutoScroll() // Loop Animation
        }
    }
    
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ senderTag : Int) {
        
        UIView.animate(withDuration: 0.25) {
            
            let btn = self.statsBtnCollection[senderTag]
 
            UIView.animate(withDuration: 0.25) { [weak self] in
                self?.point = self?.viewSliderLine?.center
                self?.point?.x = (btn.center.x)
                self?.viewSliderLine?.center = (self?.point!)!
            }
            self.viewSliderLine?.layoutIfNeeded()
            
        }
    }
    
    private func tableDataSourceConfiguration() {
        tableViewDataSource = TableViewDataSource(items: [],
                                                  tableView: tableView,
                                                  cellIdentifier: CellIdentifiers.WhoIPlayedForCell.rawValue,
                                                  configureCellBlock: { (cell, item, indexPath) in
                                                    
                                                    (cell as? WhoIPlayedForCell)?.team = (item as? Team)
                                                    //                                                    (cell as? WhoIPlayedForCell)?.isMoreVisible = false
                                                    
        }, aRowSelectedListener: nil, willDisplayCell: nil, viewforHeaderInSection: nil)
        tableViewDataSource?.cellHeight = kExpectedCellHeight
    }
    
    private func tableDataSourceOtherActivityConfiguration() {
        tableViewOtherActivityDataSource = TableViewDataSource(items: [],
                                                  tableView: otherActivityTV,
                                                  cellIdentifier: CellIdentifiers.WhoIPlayedForCell.rawValue,
                                                  configureCellBlock: { (cell, item, indexPath) in
                                                    
                                                  //  (cell as? WhoIPlayedForCell)?.campData = (item as? CampData)
                                                    //                                                    (cell as? WhoIPlayedForCell)?.isMoreVisible = false
            
            
            guard let cell = cell as? WhoIPlayedForCell else { return }
            
            (cell).isMe = ^self.profileModel?.data?._id?.isMe
          //  (cell).isCampInEditable = (self.btnCrossSummerCamp.isHidden == false)
            (cell).campData = (item as? CampData)
            cell.btnSwitch?.tag = ^indexPath?.row
            cell.btnDownloadReport?.tag = ^indexPath?.row
            cell.btnEye?.tag = ^indexPath?.row
            cell.btnDownload?.tag = ^indexPath?.row
            (cell).btnSwitch?.addTarget(self, action: #selector(self.didTapToggleCampReport(sender:)), for: .touchUpInside)
            (cell).btnDownloadReport?.addTarget(self, action: #selector(self.didTapDownloadReport(sender:)), for: .touchUpInside)
//            (cell).stackViewOther?.isHidden = false
            
            
            if (item as? CampData)?.showReport == true && (item as? CampData)?.report != nil {
                (cell).stackViewOther?.isHidden = false
            }else{
                (cell).stackViewOther?.isHidden = true
            }
            
            let isMe = self.profileModel?.data?._id == ^UserSingleton.shared.loggedInUser?.data?._id
            
            if isMe == true{
                (cell).btnEye?.isHidden = true
                
                if (item as? CampData)?.report == nil{
                    (cell).btnDownload?.isHidden = true
                }else{
                    (cell).btnDownload?.isHidden = false
                }
            }
            
            
            (cell).clouserEye = { value11 in
                (self.tableViewOtherActivityDataSource?.items?[value11] as? CampData)?.showReport = true
            }
            
            (cell).clouserDownload = { value11 in
                guard let url = (self.tableViewOtherActivityDataSource?.items?[value11] as? CampData)?.report else { return }
                
                guard let url = URL(string: url) else {
                    return //be safe
                }
                
                Utility.shared.openLinkInBrowser(url: url)
            }
                                                    
        }, aRowSelectedListener: nil, willDisplayCell: nil, viewforHeaderInSection: nil)
        tableViewOtherActivityDataSource?.cellHeight = kExpectedCellHeight
    }
    
    
    @objc func didTapToggleCampReport(sender:UISwitch){
        
        (self.tableViewOtherActivityDataSource?.items?[sender.tag] as? CampData)?.showReport = sender.isOn
        
    }
    
    @objc func didTapDownloadReport(sender:UIButton){
        
        guard let url = (self.tableViewOtherActivityDataSource?.items?[sender.tag] as? CampData)?.report else { return }
        
        guard let url = URL(string: url) else {
            return //be safe
        }
        
        Utility.shared.openLinkInBrowser(url: url)
        
    }
    
    
    
    func getClubs(completion: (()->())? = nil){
        
        APIManager.shared.request(with: LoginEndpoint.getInfoClubs, completion: { (response) in
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? InfoClubModel else {return}
                self.arrClubs = responses.data?.clubs
                completion?()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func pushToBrandAndClub(isClub:Bool){
        
       
       // self.btnCrossBioAction()
        
        
       // txtBio?.text = profileModel?.data?.bio
        txtBio?.resignFirstResponder()
        txtBio?.isEditable = false
        
        updateInfoKnowMe.updateKnowMe = false
        UserDefaults.standard.set(true, forKey: "PostProfileScreens")
        UserDefaults.standard.synchronize()
        guard let vc = storyboard?.instantiateVC(ClubAndBrandViewController.self) else { fatalError()}
        let _ = isClub ? (vc.arrClubs = self.arrClubs) : (vc.arrBrands = self.arrBrands)
        let title = isClub ? "Pick Club" : "Pick Brand"
        vc.titleText = title
        vc.delegate = self
        vc.isClubs = isClub
        ez.topMostVC?.pushVC(vc)
        
    }
    
    @objc func pushWithClub() {
        if ^editProfileIconBtn?.isSelected{
          
            if ((self.arrClubs ?? []).isEmpty){
            
                self.getClubs { [weak self] in
                    
                    self?.pushToBrandAndClub(isClub: true)
                    
                }
                
            }else{
                
                self.pushToBrandAndClub(isClub: true)
                
            }
             
        }
    }
    
    
    @objc func pushWithBrand() {
        if ^editProfileIconBtn?.isSelected{
            
            if ((self.arrBrands ?? []).isEmpty){
            
            self.getBrands { [weak self] in
                
                self?.pushToBrandAndClub(isClub: false)

                
            }
            }else{
                
                self.pushToBrandAndClub(isClub: false)

            }
            
        }
    }
    
    
    func getBrands(completion: (()->())? = nil){
        
        APIManager.shared.request(with: LoginEndpoint.getInfoBrands, completion: { (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? InfoBrandModel else {return}
                self.arrBrands = responses.data?.brands
                completion?()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    private var datePicker: UIDatePicker {
        let datePicker = UIDatePicker()
        let maxDate = Date().dateOfYearsGap(years: -8)
        let minDate = Date().dateOfYearsGap(years: -60)
        datePicker.date = ^maxDate
        datePicker.maximumDate = maxDate
        datePicker.minimumDate = minDate
        datePicker.locale = Locale(identifier: "en_US_POSIX")
        datePicker.datePickerMode = .date
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        } else {
            // Fallback on earlier versions
        }
        datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
        return datePicker
    }
    
    @objc func dateChanged(_ datePicker: UIDatePicker) {
        
        let years = datePicker.date.yearDifference
        txtAge?.text = "\(years)" //+ "profileYears".localized
        
        dobChosen = datePicker.date
    }
    
    func setupNotifications(){
        
        NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue: "HIDE_FROM_FEED"), object: nil, queue: nil) { [weak self] (notification) in
         
            guard let self = self else {return}
            
            DispatchQueue.main.async {
            
                self.view.isHidden = true
                
            }
            
        }
        
        let nc = NotificationCenter.default
        nc.addObserver(self, selector: #selector(userLoggedIn), name: Notification.Name(NotificationNames.showInfoView.get()), object: nil)
        nc.addObserver(self, selector: #selector(reSetHeaderHeight), name: Notification.Name("resetHeaderHeight"), object: nil)
        nc.addObserver(self, selector: #selector(updateHeaderValues), name: Notification.Name("updateHeader"), object: nil)
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        checkProfileMenuOpen = true
      //  self.tabBarItem.title = ""
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "SWITCH_TO_INFO"), object: nil)
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "ADD_TEAM"), object: nil)

    }
    
    @objc func switchToInfo(){
//        self.scrollToInfo(delay: 0.0)
        
        let indxToScroll = (L102Language.isRTL ? 4 : 0)
        //        ez.runThisAfterDelay(seconds: delay, after: {
      //  self.segmentedPager.pager.showPage(at: indxToScroll, animated: false)
        //        })
    }
    
    @objc func addTeam(){
        self.profileInfoViewController.btnEditWhoIPlayedForAction(UIButton())
    }
    
    @objc func updateAchievements(){
        self.profileAchievementsViewController.updateData(loaderNeeded: true, delay: 0.0)
    }
    
    private func routerObj(_ forBio: Bool) -> LoginEndpoint {
        
        let strTrimmed =  ^txtBio?.text
        
        print(strTrimmed.trimmingCharacters(in: .newlines))
    
        var myStringafd  = String()
       
        if dobChosen == nil {
            dobChosen = UserSingleton.shared.loggedInUser?.data?.dob?.stringToDate(format: "yyyy-MM-dd'T'HH:mm:ss.000Z")
            let formatter = DateFormatter()
            formatter.locale =  Locale(identifier: "en_US_POSIX")
            // initially set the format based on your datepicker date / server String
            formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.000Z"
            
            let myString = formatter.string(from: /dobChosen) // string purpose I add here
            // convert your string to date
            let yourDate = formatter.date(from: myString)
            //then again set the date format whhich type of output you need
            formatter.dateFormat = "dd-MMM-yyyy"
            // again convert your date to string
            myStringafd = formatter.string(from: yourDate!)
        } else {
            let formatter = DateFormatter()
            formatter.locale =  Locale(identifier: "en_US_POSIX")
            // initially set the format based on your datepicker date / server String
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            
            let myString = formatter.string(from: /dobChosen) // string purpose I add here
            // convert your string to date
            let yourDate = formatter.date(from: myString)
            //then again set the date format whhich type of output you need
            formatter.dateFormat = "dd-MMM-yyyy"
            // again convert your date to string
            myStringafd = formatter.string(from: yourDate!)
        }
        

       // myStringafd
        
        
       // (dobChosen != nil) ? /dobChosen?.string("dd MMMM, yyyy") : nil
        
        return LoginEndpoint.updateProfile(email: nil, fullname: nil, city: nil, state: nil,
                                           nationality: nil, profilePicURL: nil, coverPic: nil,
                                           description: (forBio ? ^txtBio?.text?.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines) : ^txtBio?.text?.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)), language: nil, primary: nil, secondary: nil,
                                           dob: myStringafd,
                                           nationalityName: nil, nationalityCode: nil, nationalityCountryCode: nil,
                                           foot: ((footSelected == nil) ? nil : ^footSelected?.rawValue.uppercased()),
                                           height: (forBio ? nil : ^txfHeight?.text),
                                           weight: (forBio ? nil : ^txfWeight?.text),
                                           jersey: (forBio ? nil : ^txfJerseyNumber?.text == "" ? nil : ^txfJerseyNumber?.text),
                                           favClub:(forBio ? nil : selectedClub?._id),
                                           favBrand: (forBio ? nil : selectedBrand?._id), userName: nil, tryOut: nil, clubChampions : nil, clubEstablishYear:  nil, stcPayNo: nil, gender: nil, skip: false, verifyProfilePopup: nil)
    }
    
    private func resetTheEditableData(_ loginModel: PlayerLoginModal) {
        let info = profileModel?.data?.info
        info?.jersey = loginModel.data?.jersey
        info?.weight = loginModel.data?.weight
        info?.height = loginModel.data?.height
        info?.foot = loginModel.data?.foot
        info?.footUsed = loginModel.data?.footUsed ?? .other
        info?.teams = loginModel.data?.teams
        
        info?.favBrand  = loginModel.data?.favBrand
        info?.favClub = loginModel.data?.favClub
        profileModel?.data?.bio = loginModel.data?.description
        profileModel?.data?.info = info
        profileModel?.data?.dob = loginModel.data?.dob
        isEditInfoEnabled = false
        updateEditInfo()
    }
    
    func updateEditInfo() {
        
        isEditInfoEnabled = false
//        btnCrossBio?.isHidden = true
//        btnCrossGoKnowOption?.isHidden = true
        setUserInfo(isEditInfoEnabled)
        
        
        let isMe = ^profileModel?.data?._id?.isMe
        if isMe{
//            self.getBrands()
//            self.getClubs()
            self.isLoaderNeeded = false
        }
        else{
//            btnEditBio?.isHidden = true
//            btnEditWhoIPlayedFor?.isHidden = true
//            btnEditGoKnowOption?.isHidden = true
        }
        
    /*    if ^profileModel?.data?.clubAccount{
            
            lblHowIDescribe.text = "About the Club".localized
            whoIPlayedFor?.isHidden = true
            viewYearOfEstb.isHidden = false
            viewNoOfChampion.isHidden = false
            stackViewGetToKnowMe.isHidden = true
            let yearOf = ^profileModel?.data?.clubEstablishYear?.toString
            let clubChampion = ^profileModel?.data?.clubChampions?.toString
            textFieldYearOfEstb.text = yearOf == "" ? "-" : yearOf
            textFieldChampion.text = clubChampion == "" ? "-" : clubChampion
            let city = (L102Language.isRTL ? ^profileModel?.data?.city?.ar : ^profileModel?.data?.city?.en)
            
            textFieldCity.text = city
            
            stackViewCity.isHidden = city.isBlank
        }*/
        
    }
    
    private func setUserInfo(_ isMe: Bool) {

        let userInfo = profileModel?.data
    
        var info = userInfo?.info
      
//        btnEditSummerCamp.isHidden = ^userInfo?._id?.isMe == false
          tableViewDataSource?.items = info?.teams?.reversed()
       
        
//        summerCampTableViewDataSource?.items = info?.camps ?? []
//        summerCampTableViewDataSource?.tableView?.reloadData()
        
//        btnCrossSummerCamp.isHidden = true
//        let editButtonShouldVisible = ^profileModel?.data?._id?.isMe
//        btnEditGoKnowOption?.isHidden = !editButtonShouldVisible
//        btnEditBio?.isHidden = !editButtonShouldVisible
//        btnEditWhoIPlayedFor?.isHidden = !editButtonShouldVisible
        tableViewDataSource?.tableView?.reloadData()
//        if !isMe {//=> Info will not visible of others if its empty
//            bioView?.isHidden = (^userInfo?.bio == "")
//        }
        expectedTableHeight = ^info?.teams?.count.toCGFloat * kExpectedCellHeight
//        expectedSummerCampTableHeight = ^info?.camps?.count.toCGFloat * kExpectedCellHeight
//        tableViewSummerCamp.superview?.isHidden = (info?.camps ?? []).count == 0
        
        if ^info?.camps?.count > 0 {
            KExpectedOtherActivityViewHeight = 68
            otherActivityView?.isHidden = false
            otherActivityTVBottomConstraint?.constant = 8
            otherViewHeightConstraint?.constant = 60
            tableViewOtherActivityDataSource?.items = info?.camps ?? []
            tableViewOtherActivityDataSource?.tableView?.reloadData()
            
            expectedOtherActivityTableHeight = ^info?.camps?.count.toCGFloat * kExpectedCellHeight
            
        }else{
//            KExpectedOtherActivityViewHeight = 68
            otherActivityView?.isHidden = true
            otherActivityTVBottomConstraint?.constant = 0
            otherViewHeightConstraint?.constant = 0
        }
        
        
        if !updateInfoKnowMe.updateKnowMe{
          //  btnCrossGoKnowOption?.isHidden = false
           // isEditInfoEnabled = true
            return
        }
        
        txtBio?.text = userInfo?.bio
        txtBio?.delegate = self
        
        IQKeyboardManager.shared.enable = false
        
        let dob = userInfo?.dob?.stringToFullDateFormat()
        
        txtAge?.text = [^dob?.yearDifference.toString, "profileYears".localized].joined()
        txfWeight?.text = [^info?.weight?.toString, "KG".localized].joined()
        txfHeight?.text = [^info?.height?.toString, "cm".localized].joined()
        footSelected = info?.footUsed
      //  btnLeftShoe?.isSelected = info?.footUsed == .left
      //  btnRightShoe?.isSelected = info?.footUsed == .right
        txfJerseyNumber?.text = info?.jersey?.toString == "" ? "0" : info?.jersey?.toString
       // lblJerseyNumber?.text = info?.jersey?.toString
        
        let imgUrlClub = URL(string : ^info?.favClub?.image)
        btnFavClub?.loadImageWithUrl(with: imgUrlClub, placeholderImage: #imageLiteral(resourceName: "ic_place_holder-1"), options: .highPriority, completed: nil)
        selectedClub = info?.favClub
        
        let imgUrlBrand = URL(string : ^info?.favBrand?.image)
        btnFavBrand?.loadImageWithUrl(with: imgUrlBrand, placeholderImage: #imageLiteral(resourceName: "ic_place_holder-1"), options: .highPriority, completed: nil)
        selectedBrand = info?.favBrand
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            if let val =  self.txtBio?.contentSize.height{
               // self.heightTextViewBio.constant = val + 20.0
            }
        }
        
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        
        if  textField == self.txfWeight{
            guard let preText = textField.text as NSString?,
                preText.replacingCharacters(in: range, with: string).count <= 3 else { return false}
        }
        
       else if  textField == self.txfJerseyNumber{
            guard let preText = textField.text as NSString?,
                preText.replacingCharacters(in: range, with: string).count <= 2 else { return false}
        }
        else if  textField == self.txfHeight{
            guard let preText = textField.text as NSString?,
                preText.replacingCharacters(in: range, with: string).count <= 3 else { return false}
        }
        
        
    

        //        if let textField = self.txfHeight{
        //            guard let preText = textField.text as NSString?,
        //                preText.replacingCharacters(in: range, with: string).count <= 3 else { return false}
        //        }
        
        return true
        
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if let textField = self.txfJerseyNumber{
            if textField.text == "0"{
                txfJerseyNumber?.text = ""
            }
        }
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
//        let nc = NotificationCenter.default
//        nc.post(name: Notification.Name("resetHeaderHeight"), object: nil)
        delegate1?.didClickOnEditBio()
        
    }
    func textViewDidEndEditing(_ textView: UITextView) {
//        let nc = NotificationCenter.default
//        nc.post(name: Notification.Name("resetHeaderHeight"), object: nil)
    }
    
    func textViewDidChange(_ textView: UITextView) {
        
//        if self.heightTextViewBio.constant < 100.0{
//            self.heightTextViewBio.constant =  self.txfBio.contentSize.height
//        }
    }
    
    
    @IBAction func btnEditProfileClick(_ sender: UIButton) {
        UserDefaults.standard.set(true, forKey: "PostProfileScreens")
        UserDefaults.standard.synchronize()
        DispatchQueue.main.async{
            let vc = StoryboardScene.SideMenu.editProfileViewController.instantiate()
            vc.delegate = self
            self.pushVC(vc)
        }
    }
    
    @IBAction func btnBackClick(_ sender: UIButton) {
        self.popVC()
    }
    
    
    
    @IBAction func btnSettingClick(_ sender: UIButton) {
        UserDefaults.standard.set(true, forKey: "PostProfileScreens")
        UserDefaults.standard.synchronize()
        let vc = StoryboardScene.SideMenu.settingsViewController.instantiate()
        self.pushVC(vc)
    }
    
    
    @IBAction func btnSeeMoreClick(_ sender: UIButton) {
        openSeeMore = true
        viewEditProfileHeightConstraint.constant = 490 + KExpectedOtherActivityViewHeight + (heightConstraintTableView?.constant ?? 0) + (otherActivityTVHeightConstraint?.constant ?? 0) //550 + (heightConstraintTableView?.constant ?? 0) //650//450
        viewSeeMoreHeightConstraint.constant = 10
        viewSeeMore.isHidden = true
        
        viewSeeLess.isHidden = false
        viewSeeLessHeightConstraint.constant = 50
        
        viewEditScreen.isHidden = false
        
//        if btnSeeMore.isSelected{
//            viewEditProfileHeightConstraint.constant = 0
//            viewSeeMoreHeightConstraint.constant = 50
//            viewSeeMore.isHidden = false
//        }else{
//           
//        }
//        btnSeeMore.isSelected = !btnSeeMore.isSelected
        
      
        
        
print("Testttt")
//        if sender.isSelected{
//            !sender.isSelected
//        }else{
//            viewEditProfileHeightConstraint.constant = 0
//        }
        
    }
    
    
    @IBAction func btnLessDetailClick(_ sender: UIButton) {
        openSeeMore = false
        viewEditProfileHeightConstraint.constant = 0
        viewSeeMoreHeightConstraint.constant = 50
        viewSeeMore.isHidden = false
        
        viewSeeLess.isHidden = true
        viewSeeLessHeightConstraint.constant = 10
        
        viewEditScreen.isHidden = true
    }
    
    func setShieldData() {
        // Sonu:- Set shield data
        grintaCardView?.lblUserName?.textColor = .lightGray // UIColor.black.withAlphaComponent(0.8)
        var color = getCurrentColor
        switch self.journeyType {
        case .Amateur:
            imageViewBgOfSkills?.isHidden = false
            break
        case .KeyPlayer:
            color = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            playerCardCenterView?.backgroundColor = #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164)
//            playerCardCenterView.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
        case .Pro:
            color = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
            playerCardCenterView?.backgroundColor = color // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164) // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.5237050514)
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
        case .WorldClass:
            color = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
            playerCardCenterView?.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
        case .Legend:
            color = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 1) // #colorLiteral(red: 0.4911762373, green: 0.3463919638, blue: 0.355595598, alpha: 0.7835509418)
            playerCardCenterView?.backgroundColor = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8235766267) // color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
        case .GOAT:
            color = #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
            grintaCardView?.lblUserName?.textColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 0.7432577055)
            playerCardCenterView?.backgroundColor = color
            imageViewBgOfSkills?.isHidden = true
        default:
            imageViewBgOfSkills?.isHidden = false
            break
        }

//        grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : color
        
//        grintaCardView?.borderLayerColor = uico
        
        profileInfoViewController.blockReloadData2 = { [weak self] (data) in
            
            self?.profileData?.info?.leftPercent = data.data?.leftPercent ?? []
            self?.profileData?.info?.profilePercent = data.data?.profilePercent?.toInt
            
            self?.updateCompleteProfile(profileData: self?.profileData)
        }
    }
    
 
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
//        (self.tabBarController as? HomeTabBarViewController)?.stack?.isHidden = false

    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        lblNoData?.frame = CGRect.init(x: 0 , y: self.viewBlockView.centerY - 64 , w: Screen.WIDTH, h: 24)
       
        if isFromTryout && !isOpenInfo {

            self.profileInfoViewController.isFromTryout = self.isFromTryout && !isOpenInfo
            self.profileInfoViewController.blockReloadData = self.blockReloadData
            ez.runThisAfterDelay(seconds: 1) {
            
                if let btnEdit = self.profileInfoViewController.btnEditGoKnowOption{
                    
                    self.profileInfoViewController.btnEditGoToKnowMeAction(btnEdit)
                    
                }
                
            }
            
            self.btnEditProfile.isHidden = isFromTryout && !isOpenInfo
            
        }
        
        if scrolltoInfo{
            scrolltoInfo = false

            scrollToInfo()
        }
        
        
    }
    
    
    override func awakeFromNib() {
        super.awakeFromNib()

        setTabBarIcon()

    }
    
    
    func setTabBarIcon() {
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        var normalImageName = "MeTabNewIcon"
        var darkImageName = "MeSelectedNewIcons"
        var lightImageName = "MeSelectedNewIcons"
        
        if UserSingleton.shared.loggedInUser?.data?.gender == "male"{
            normalImageName = "MeTabNewIcon"
            darkImageName = "MeSelectedNewIcons"
            lightImageName = "MeSelectedNewIcons"
        }else{
            normalImageName = "MeFemaleUnSelectedNewIcons"
            darkImageName = "MeFemaleSelectedNewIcons"
            lightImageName = "MeFemaleSelectedNewIcons"
        }
        
        
     
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        let attributesUnselected = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 10),NSAttributedString.Key.foregroundColor: UIColor.white]
        self.tabBarItem.setTitleTextAttributes(attributesUnselected as [NSAttributedString.Key : Any], for: .normal)
        self.tabBarItem.title = "Profile".localized

    }
    
    func scrollToInfo(delay:Double = 1.0){
        
//        if (^self.profileData?.clubAccount && ^self.profileData?.tvAccount){
//            return
//        }
        
        
        let indxToScroll = (L102Language.isRTL && !isFromTryout ? 3 : L102Language.isRTL && isFromTryout ? 4 : 0)
        ez.runThisAfterDelay(seconds: delay, after: { [weak self] in
            
            guard let self = self else {return}
            
           // self.segmentedPager.pager.showPage(at: indxToScroll, animated: false)
        })
        
    }
    
    func scrollToAcheivement(){
        
//        if (^self.profileData?.clubAccount && ^self.profileData?.tvAccount){
//            return
//        }
//        self.segmentedPager .isHidden = true
        
        var indxToScroll = (L102Language.isRTL ? 1 : 4)
        
//        if (isFirstTimeApi){
//            ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
//                guard let self = self else {return}
//                self.segmentedPager.pager.showPage(at: indxToScroll, animated: false)
//
//            }
//        }
             
        ez.runThisAfterDelay(seconds: isFirstTimeApi ? 1 : 0.5) { [weak self] in
            
            guard let self = self else {return}
            
            indxToScroll = (L102Language.isRTL ? 0 : 4)
//            self.segmentedPager.isHidden = false
           // self.segmentedPager.pager.showPage(at: indxToScroll, animated: true)
            self.scrollToAchievemnt = false
        }
        
        
        //        })
        
    }
    
    func scrollToStats(offset:Double? = nil){
    
//        if (^profileData?.clubAccount && ^profileData?.tvAccount){
//            return
//        }
        
        let indxToScroll = (L102Language.isRTL ? (^profileData?.clubAccount ? 1 : 3) : 1)
        
        if isMyprofile {
            
            ez.runThisAfterDelay(seconds: 1.0, after: { [weak self] in
                
                guard let self = self else {return}
                
               // self.segmentedPager.pager.showPage(at: indxToScroll, animated: true)
                
                if (offset != nil){
                    
                    ez.runThisAfterDelay(seconds: 0.5, after: { [weak self] in
                        self?.view.subviews.forEach { (view) in
                            
//                            if view.isKind(of: MXScrollView.self){
//                                (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: ^offset), animated: true)
//                            }
                            
                        }
                    })
                }
                
            })
            
            
        } else {
            
         //   self.segmentedPager.pager.showPage(at: indxToScroll, animated: true)
            
        }
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        viewBlockView.frame = CGRect.init(x: 0, y: 0, w: Screen.WIDTH, h: Screen.HEIGHT)
        
    }
    
    // MARK: - Custom Mehtod's
    func initialSetUp () {
        
        
//        let lionShield = Shield_Shark.instanceFromNib()
//        lionShield.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
//        lionShield.transform = CGAffineTransform(scaleX: 1, y: 1)
//        viewPremiumShields.addSubview(lionShield)
//        viewCardView.isHidden = true
        
        //self.viewHeader.isHidden = false
        subViewFollowingFollowerButtons?.isHidden = true
        
        viewEditProfileHeightConstraint?.constant = 0
        viewSeeMoreHeightConstraint?.constant = 50
        viewSeeMore?.isHidden = false
        
        viewSeeLess?.isHidden = true
        viewSeeLessHeightConstraint?.constant = 10
        
        
        
        
        viewEditScreen?.isHidden = true
        lblPlus?.text = "Plus".localized
        lblSeeMoreDetails?.text = "See More Details".localized
       
        btnInvitess?.setTitle("Invite".localized, for: .normal)
        
        lblAgeTextt?.text = "Age".localized
        lblWeightText?.text = "Weight".localized
        lblHeighttext?.text = "Height".localized
        lblFootTextt?.text = "Foot".localized
        lblFavClubTextt?.text = "Favourite Club".localized
        lblJerseyNumberTxt?.text = "Jersey Number".localized
        lblFavBrandTextt?.text = "Favourite Brand".localized
        lblSeeLessDetailsTextt?.text = "See Less Details".localized
       // btnEditProfileInfo?.setTitle("Edit Profile Details".localized, for: .normal)
        
        lblMenuSetting?.text = "Settings".localized
        lblMenuPlus?.text = "Plus".localized
        lblMenuCoins?.text = "Coins".localized
        lblMenuActivity?.text = "Activity".localized
        lblOtherActivities?.text = "OtherProfileActivities".localized
        
        if UserSingleton.shared.isGrintafyPlus{
            imgViewMenuGplus?.image = UIImage(named: "GPlusiconMenu")
            lblMenuPlus?.textColor = UIColor(hexString: "FFE05E")
        }else{
            imgViewMenuGplus?.image = UIImage(named: "GPlusWhiteicon")
            lblMenuPlus?.textColor = UIColor.white
        }
        
        // handle App Ads Feature
        let adsManager = AdsManager.shared
        
        if adsManager.isShowProfileAds {
            adsManager.isShowProfileAds = false
            adsManager.apiAdvertisement(type: 3 , fieldId: nil)
        }
        
        if L102Language.isRTL {
            ratingViewPlayers?.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnBcakProfilenew?.transform = CGAffineTransform(scaleX: -1, y: 1)
            txtAge?.textAlignment = .right
            txfWeight?.textAlignment = .right
            txfHeight?.textAlignment = .right
            lblFoot?.textAlignment = .right
//            ratingViewGLive.transform = CGAffineTransform(scaleX: -1, y: 1)
//            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
//            viewPercentage.transform = CGAffineTransform(scaleX: -1, y: 1)

        }
        
        //ratingViewGLive.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        // Parallax Header
//        segmentedPager.pager.backgroundColor = UIColor.black
//        segmentedPager.parallaxHeader.view = viewHeader
        if #available(iOS 11.0, *) {
          //  segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        
        _ = 580.0
        let height = isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount) ? (624.0) : 540
        heightHeader = 624.0//height
      
//        segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
//        
//        //          segmentedPager.parallaxHeader.height = 535// + UIScreen.main.safeAreaHeightTop
//        
//        segmentedPager.parallaxHeader.contentView.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
//        
//        segmentedPager.parallaxHeader.mode = .topFill
//        segmentedPager.parallaxHeader.minimumHeight = topBar.frame.height + UIScreen.main.safeAreaHeightTop
//        segmentedPager.bounces = false
//        
//        segmentedPager.segmentedControl.selectionIndicatorHeight = 1.0
//        segmentedPager.segmentedControl.selectionIndicatorEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: -2, right: 0)
//        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
//        segmentedPager.segmentedControl.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
//        
//        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white.withAlphaComponent(0.44) , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
//        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
//        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
//        segmentedPager.segmentedControl.selectionIndicatorColor = #colorLiteral(red: 0.99, green: 0.2, blue: 0.1, alpha: 1)
//        
//        segmentedPager.segmentedControl.segmentWidthStyle = .dynamic
//        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top:0, left: 10, bottom: 0, right: 10)
//        
//        segmentedPager.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) //UIColor.KoyomiColor.appDefaultBgColor
//        
        gestureHandler()
        
//        viewHeader.isHidden = true
//        profilePostViewController.view.isHidden  = true
//        profileStatsViewController.view.isHidden = true
//        
//        profileAchievementsViewController.view.isHidden = true // Sonu
//        
//        profileDashboardViewController.view.isHidden = true
//        profileInfoViewController.view.isHidden = true
        profileInfoViewController.delegate = self
        
       // segmentedPager.segmentedControl.isHidden = true
        
        configurePercentLeftCollectionView(arr: profileData?.info?.leftPercent ?? [])
        
        if (isMyprofile){
            lblViews?.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
        }else{
            lblViews?.superview?.isHidden = true
        }
        
        
    }
    
    @objc func dismissInfoView() {
       // self.infoView.isHidden = true
    }
    
    @objc func userLoggedIn(){
//        self.infoView.isHidden = false
//        let window = UIApplication.shared.keyWindow!
//        self.infoView.frame = window.frame
//        self.view.addSubview(self.infoView)
    }
    
    @objc func reSetHeaderHeight(){
       // topBar.backgroundColor = #colorLiteral(red: 0.168627451, green: 0.168627451, blue: 0.168627451, alpha: 1)

//        if segmentedPager.parallaxHeader.height == 520.0{
//            
//            segmentedPager.parallaxHeader.height = topBar.frame.height + UIScreen.main.safeAreaHeightTop
//        }
//        else if segmentedPager.parallaxHeader.height == topBar.frame.height + UIScreen.main.safeAreaHeightTop {
//            bgView?.isHidden = false
//            
//          //  segmentedPager.parallaxHeader.height = 520.0
//        }
    }
    
    @objc func updateHeaderValues(){
        self.apiUserProfileData()
    }
    
    func setUpBlockView () {
        
        viewBlockView.frame = CGRect.init(x: 0, y: 0, w: Screen.WIDTH, h: Screen.HEIGHT)
        viewBlockView.backgroundColor = UIColor.white
        viewBlockView.alpha = 0.0
        
        let backBtn = UIButton(x: L102Language.isRTL ? (Screen.WIDTH - 48) : 0, y: (UIScreen.main.bounds.height >= 812 ? 44 : 24), w: 48, h: 44, target: self, action: #selector(self.actionBack(_:)))
        backBtn.setImage((L102Language.isRTL ? R.image.ic_back_sh()?.imageFlippedForRightToLeftLayoutDirection() : R.image.ic_back_sh()), for: .normal)
        viewBlockView.addSubview(backBtn)
        
        lblNoData = UILabel.init()
        lblNoData?.textAlignment = .center
        lblNoData?.text = "No Longer Data Available".localized
        
        guard let lblNoData = lblNoData else {return}
        viewBlockView.addSubview(lblNoData)
        
        self.view.addSubview(viewBlockView)
    }
    
    
    // post share feature
    func handleShare() {
        
        guard let userID = otherUserId else  {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        var image = UIImage()
        
        if (^profileData?.grintafyPlus && ^profileData?.frame != "gold"){
            
            image = viewPremiumShields.takeScreenshot()
            
        }else{
            
            image = viewCardView.takeScreenshot()
            
        }
        
        apiUploadImageOrVideo(img: image, type: ImageType.profilePic.get()) { [weak self] (url) in
            
            guard let self = self else {return}
            
            let text = ^L102Language.isRTL ? "سلام، شوف الملف الرياضي للاعب هذا في قرنتافاي ، شكله لعيب! ممكن نطلبه يلعب معنا تمرين او مباراه عبر التطبيق✊🏼" : "Hey, check out this player’s profile on Grintafy, we could invite him for a pickup game through the app , he seems good ✊🏼".localized
            
            self.CreateBranchIOLink(type: DeeplinkType.userProfileShare.rawValue , id : userID, txt: text,imageUrl: url)
            
        }
        
        
    }
    
    @IBAction func btnEditClick(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        let info = profileModel?.data?.info
        if sender.isSelected { //Make content editable
          //  btnCrossGoKnowOption?.isHidden = false
            isEditInfoEnabled = true
            stackViewTickCross.isHidden = false
            editProfileIconBtn.isHidden = true
           // btnEditProfileInfo.setTitle("Done".localized, for: .normal)
            //Remove the KG & cm from the value
            txfWeight?.text = info?.weight?.toString
            txfHeight?.text = info?.height?.toString
            
            txtBio?.isEditable = true
            delegate1?.didClickOnEditBio()
            ez.runThisAfterDelay(seconds: 0.2) { [weak self] in
                self?.txtBio?.becomeFirstResponder()
            }
            
           // btnEditProfileInfo?.isSelected = true
            
        }
        else {
          //  btnEditProfileInfo?.isSelected = false
          //  btnEditProfileInfo.setTitle("Edit Profile Details".localized, for: .normal)
            view.endEditing(true)
            apiSaveProfile(routerObj(true))
            txtBio?.isEditable = false
            
            updateInfoKnowMe.updateKnowMe = true
            
            let isValid = self.checkGetToKnowMeValidation()
            
            if isValid{
                apiSaveProfile(routerObj(true))
            }
            
        }
    }
    
    
    @IBAction func btnCrossTickClick(_ sender: UIButton) {
        switch sender.tag {
        case 0: //Cross click
            stackViewTickCross.isHidden = true
            editProfileIconBtn.isHidden = false
            view.endEditing(true)
            txtBio?.isEditable = false
            updateInfoKnowMe.updateKnowMe = true
            
            let isValid = self.checkGetToKnowMeValidation()
            
            if isValid{
                apiSaveProfile(routerObj(false))
            }
        case 1: //Tick click
       
            view.endEditing(true)
            txtBio?.isEditable = false
            
            updateInfoKnowMe.updateKnowMe = true
            
            let isValid = self.checkGetToKnowMeValidation()
            
            if isValid{
                apiSaveProfile(routerObj(false))
            }
        default:
            break
        }
    }
    
    
    
    @IBAction func segmentStatsClick(_ sender: UIButton) {
        statsButtonUIColor(tag: sender.tag)
        if let vc = self.profileStatsSegmentedVC?.segmentedViewController.segmentControllers[sender.tag]{
            self.profileStatsSegmentedVC?.segmentedViewController.delegate?.didMoveToPage!(vc, segment:self.profileStatsSegmentedVC?.selectedSegment, index:sender.tag)
            self.profileStatsSegmentedVC?.segmentedViewController.setSelectedSegmentAt(sender.tag, animated: true)
        }
        scrollViewAnimate(sender.tag)
    }
    
    
    private func apiSaveProfile(_ router: Router) {
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            switch response {
            case .success(let data):
             //   self?.btnCrossGoKnowOption?.isHidden = true
                updateInfoKnowMe.updateKnowMe = true
              //  NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
                
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
                    }
                }
                
                let nc = NotificationCenter.default
                nc.post(name: Notification.Name("updateHeader"), object: nil)
                nc.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)

                if let profileModel = data as? PlayerLoginModal {
                    self?.resetTheEditableData(profileModel)
                 //   self?.blockReloadData2?(profileModel)
                }
                self?.stackViewTickCross.isHidden = true
                self?.editProfileIconBtn.isHidden = false
                self?.editProfileIconBtn?.isSelected = !(/(self?.editProfileIconBtn!.isSelected))
                
                if ^self?.isFromTryout{
                    self?.blockReloadData?()
                    ez.topMostVC?.navigationController?.popViewController(animated: true)
                    
                }
                
            case .failure(let msg, _):
               // self?.editProfileIconBtn?.isSelected = !(^(self?.editProfileIconBtn!.isSelected))
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
            }, loader: true)
    }
    
    @IBAction func btnChoseFoot(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
//        btnFoot.setTitle("", for: normal)
//        btnFoot.setTitle("", for: sele)
        if sender.isSelected{
            footSelected = .right
            lblFoot.text = "Right".localized
        }
        else{
            footSelected = .left
            lblFoot.text = "Leftt".localized
        }
    }
    
    @IBAction func btnClickFavClub(_ sender: UIButton) {
        
        switch sender.tag {
        case 0: //Club Click
           // self.pushToBrandAndClub(isClub: true)
            if ^editProfileIconBtn?.isSelected{
              
                if ((self.arrClubs ?? []).isEmpty){
                
                    self.getClubs { [weak self] in
                        
                        self?.pushToBrandAndClub(isClub: true)
                        
                    }
                    
                }else{
                    
                    self.pushToBrandAndClub(isClub: true)
                    
                }
                 
            }
        case 1: //Fav Click
            //self.pushToBrandAndClub(isClub: false)
            if ^editProfileIconBtn?.isSelected{
                
                if ((self.arrBrands ?? []).isEmpty){
                
                self.getBrands { [weak self] in
                    
                    self?.pushToBrandAndClub(isClub: false)

                    
                }
                }else{
                    
                    self.pushToBrandAndClub(isClub: false)

                }
                
            }
        default:
            break
        }
        
    }
    
    
    @IBAction func btnEditWhoIPlayedForAction(_ sender: UIButton) {
        UserDefaults.standard.set(true, forKey: "PostProfileScreens")
        UserDefaults.standard.synchronize()
        guard let vc = storyboard?.instantiateVC(EditWhoIPlayedForVC.self) else { fatalError()}
        vc.teams = profileModel?.data?.info?.teams ?? []
        vc.profileModel = profileModel
        ez.topMostVC?.pushVC(vc)
    }
    
    func checkGetToKnowMeValidation() -> Bool{
        
        if txfWeight?.text == ""{
            
        //   self.editProfileIconBtn?.isSelected = !(^(self.editProfileIconBtn!.isSelected))
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال الوزن" : "Weight can't be empty.".localized, type: .info)
            return false

        }
         else if txfHeight?.text == ""{
            
        //   self.editProfileIconBtn?.isSelected = !(^(self.editProfileIconBtn!.isSelected))
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال الطول" : "Height can't be empty.".localized, type: .info)
            return false
            
        }
        
         else if txfJerseyNumber?.text == "" && !isFromTryout{
          //  self.editProfileIconBtn?.isSelected = !(/(self.editProfileIconBtn!.isSelected))
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال رقم التيشرت" : "Tshirt number can't be empty.".localized, type: .info)
            return false
        }
        
        return true
    }
    
    
    //MARK: - Api Upload Image & Video & Post
    func apiUploadImageOrVideo(img  : UIImage? , type : String,completion:@escaping (String)->()) {
        
        APIManager.shared.request(withImage: HomeEndPoint.uploadImageOrVideo, image: img , imageName: "imageToUpload", completion: { [weak self]  (response) in
            
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                
                completion(^model.data?.thumbnail)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }
    
    //MARK: - ProfilePostsViewControllerDelegate
    func updateProfile() {
        apiUserProfileData()
    }
    
    func updateProfile_() {
        apiUserProfileData()
    }

    //MARK: - Gestures For diplaying Followings And followers List
    func gestureHandler() {
        
        
        viewNewFollowing?.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            
            self.showFollowFollowersList(isfollowing : true , listCount :  self.profileData?.following ?? 0)
        }
        
        lblFollowingCount?.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            
            self.showFollowFollowersList(isfollowing : true , listCount :  self.profileData?.following ?? 0)
        }
        
        
        viewNewFollowers?.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            self.showFollowFollowersList(isfollowing : false , listCount :  self.profileData?.followers ?? 0)
        }
        
        lblFollowerCount?.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            self.showFollowFollowersList(isfollowing : false , listCount :  self.profileData?.followers ?? 0)
        }
        
        
        viewNewViews?.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            var views = ^(^self.lblViews?.text).toInt()
            
            if (views == 0){
                return
            }
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.PremiumAccount.profileVisitListViewController.instantiate()
            ez.topMostVC?.pushVC(vc)
   
        }
        
        lblViews?.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            var views = ^(^self.lblViews?.text).toInt()
            
            if (views == 0){
                return
            }
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.PremiumAccount.profileVisitListViewController.instantiate()
            ez.topMostVC?.pushVC(vc)
   
        }
        
        
    }
    
    //MARK: - Show Listing of Followings Followers
    func showFollowFollowersList(isfollowing : Bool , listCount : Int) {
 
        let vc =  StoryboardScene.SideMenu.followersListViewController.instantiate()
        vc.isFollowing = isfollowing
        vc.profileData = (anotherProfile : true , userId : self.otherUserId)
        vc.listCount = listCount

        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
    
    func updateCompleteProfile(profileData:ProfileData?){
        
        isMyprofile = ^profileData?._id == ^UserSingleton.shared.loggedInUser?.data?._id
        
        let gliveViewHeight = (GLiveConstants.isGliveEnabled && (profileData?.liveRating?.toDouble() != 0)) ? 32.0 : 0.0
        let isMyProfileCompleted = isMyprofile && (profileData?.info?.leftPercent ?? []).isEmpty
        
        let heightWithoutLeft = isMyProfileCompleted ? 540 : 600.0 + gliveViewHeight
        let heightToCompleteProfile = isMyProfileCompleted ? 540 : 624.0 + gliveViewHeight
        let height = isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount) ? ((profileData?.info?.leftPercent ?? []).isEmpty ? heightWithoutLeft : heightToCompleteProfile) : (isMyprofile && ^UserSingleton.shared.loggedInUser?.data?.clubAccount) ? 500 : 540
        
        if (^profileData?.tvAccount && ^profileData?.clubAccount){
            
            heightHeader = height
          
          //  segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
            
        }else{
            
            heightHeader = height
          
          //  segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
            
        }
        
        if (isMyprofile){
            lblViews?.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
        }else{
            lblViews?.superview?.isHidden = true
        }
        
        if (isFirstTimeApi){
            
//            self.view.subviews.forEach { (view) in
//                
//                if view.isKind(of: MXScrollView.self){
//                    (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: -1200), animated: true)
//                }
//                
//            }
            
            isFirstTimeApi = false
        }
        
        if (^UserSingleton.shared.loggedInUser?.data?.clubAccount){
            
//            lblPercentage.isHidden = true
//            collectionViewPercentage.isHidden = true
//            viewPercentage.isHidden = true
//            lblCompleteProfile.isHidden = true
            
        }
        
        
//        lblPercentage?.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
//        collectionViewPercentage.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
//        viewPercentage.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
//        lblCompleteProfile.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
    
//        if (isMyprofile){
//            
//            if ((profileData?.info?.leftPercent ?? []).isEmpty){
//                lblPercentage.isHidden = true
//                collectionViewPercentage.isHidden = true
//                viewPercentage.isHidden = true
//                lblCompleteProfile.isHidden = true
//            }
//            
//        }
        
//        let array = [LeftPercent(label: "Age"),LeftPercent(label: "Bio"),LeftPercent(label: "Club"),LeftPercent(label: "Abcd")]
//
//        configurePercentLeftCollectionView(arr: array)
//
      //  configurePercentLeftCollectionView(arr: profileData?.info?.leftPercent ?? [])
//        lblPercentage.text = ^profileData?.info?.profilePercent?.toString + "%"
//        lblCompleteProfile.text = ^profileData?.info?.profilePercent == 100 ? "Your profile is 100% complete".localized : "Complete your profile".localized
//        viewPercentage.barColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)).withAlphaComponent(0.15)
//        viewPercentage.trackColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
//        viewPercentage.animationDuration = 0.2
//        viewPercentage.progressLinear = Float(profileData?.info?.profilePercent ?? 0)
        
        
//        if (/UserSingleton.shared.loggedInUser?.data?.clubAccount) {
//            self.grintaCardView?.imageViewShieldBack.isHidden = true
//            self.imageViewShieldFront.isHidden = true
//            self.imageViewShieldBack.isHidden = true
//            self.imageViewLargeShieldBack.isHidden = true
//        }
//        else
        
        // Sonu
        self.grintaCardView?.viewShieldType?.isHidden = true//false//uncomment to run label of achievement
        self.grintaCardView?.lblShieldType?.text = ^profileData?.info?.journey?.title
        self.grintaCardView?.imgShieldIcon?.loadImageWithUrl(with: URL(string: ^profileData?.info?.journey?.logo))
        
        
//        if ^profileData?.clubAccount { // Hide new shields for Club
////            self.grintaCardView?.imageViewShieldBack.isHidden = true
////            self.imageViewShieldFront.isHidden = true
////            self.imageViewShieldBack.isHidden = true
////            self.imageViewLargeShieldBack.isHidden = true
////            self.imageViewShieldBottomLeft.isHidden = true
////            self.imageViewShieldBottomRight.isHidden = true
////            self.imageViewCrown.isHidden = true
////            self.grintaCardView?.viewShieldType?.isHidden = true//uncomment to run label of achievement
//        }else {
            // Update shields
            self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 0.388083262)
            switch self.journeyType {
            case .Amateur:
//                self.grintaCardView?.viewShieldType?.isHidden = false//uncomment to run label of achievement
                self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
                self.grintaCardView?.imageViewShieldBack.isHidden = true
                self.imageViewShieldFront?.isHidden = true
                self.imageViewShieldBack?.isHidden = true
                self.imageViewLargeShieldBack?.isHidden = true
                self.imageViewShieldBottomLeft?.isHidden = true
                self.imageViewShieldBottomRight?.isHidden = true
                self.imageViewCrown?.isHidden = true
            case .KeyPlayer:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_key_player_bg")
                self.imageViewShieldFront?.image = UIImage (named: "ic_fr_nosheild_key_player")
                self.imageViewShieldBack?.image = UIImage (named: "ic_bg_nosheild_key_player")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewShieldBack?.isHidden = false
                self.imageViewShieldFront?.isHidden = false
                self.imageViewLargeShieldBack?.isHidden = true
                self.imageViewShieldBottomLeft?.isHidden = true
                self.imageViewShieldBottomRight?.isHidden = true
                self.imageViewCrown?.isHidden = true
            case .Pro:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_pro_bg")
                self.imageViewLargeShieldBack?.image = UIImage (named: "ic_bg_nosheild_pro")
//                self.imageViewShieldBack.image = UIImage (named: "ic_bg_nosheild_pro")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewLargeShieldBack?.isHidden = false
                self.imageViewShieldBottomLeft?.isHidden = true
                self.imageViewShieldBottomRight?.isHidden = true
                self.imageViewShieldBack?.isHidden = true
                self.imageViewShieldFront?.isHidden = true
                self.imageViewCrown?.isHidden = true
            case .WorldClass:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_world_class_bg")
                self.imageViewShieldFront?.image = UIImage (named: "world_class_light")
                self.imageViewLargeShieldBack?.image = UIImage (named: "ic_bg_nosheild_world_class")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewLargeShieldBack?.isHidden = false
                self.imageViewShieldFront?.isHidden = false
                self.imageViewShieldBottomLeft?.isHidden = false
                self.imageViewShieldBottomRight?.isHidden = false
                self.imageViewShieldBack?.isHidden = true
                self.imageViewCrown?.isHidden = true
            case .Legend:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_bg_legendNew")
//                self.imageViewShieldFront.image = UIImage (named: "insideLegendDemoFront")
                self.imageViewLargeShieldBack?.image = UIImage (named: "ic_bg_nosheild_legend")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewLargeShieldBack?.isHidden = false
                self.imageViewShieldBottomLeft?.isHidden = true
                self.imageViewShieldBottomRight?.isHidden = true
                self.imageViewShieldBack?.isHidden = true
                self.imageViewShieldFront?.isHidden = true
                self.imageViewCrown?.isHidden = true
            case .GOAT:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_goat_inner_background")
                self.imageViewShieldFront?.image = UIImage (named: "ic_goat_fr_nosheild")
                self.imageViewShieldBack?.image = UIImage (named: "ic_goat_bg_nosheild")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewShieldFront?.isHidden = false
                self.imageViewShieldBack?.isHidden = false
                self.imageViewCrown?.isHidden = false
                self.imageViewLargeShieldBack?.isHidden = true
                self.imageViewShieldBottomLeft?.isHidden = true
                self.imageViewShieldBottomRight?.isHidden = true
            default:
                self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
                self.grintaCardView?.imageViewShieldBack.isHidden = true
                self.imageViewShieldFront?.isHidden = true
                self.imageViewShieldBack?.isHidden = true
                self.imageViewLargeShieldBack?.isHidden = true
                self.imageViewShieldBottomLeft?.isHidden = true
                self.imageViewShieldBottomRight?.isHidden = true
                self.imageViewCrown?.isHidden = true
//                self.grintaCardView?.viewShieldType?.isHidden = true
//                self.grintaCardView?.viewShieldType?.isHidden = false//uncomment to run label of achievement
            }
      //  }
    }
    
    func setShieldRelatedData(profileData : ProfileData?){
        
        viewPremiumShields?.subviews.forEach { view in
            if (view.isKind(of: Shield_Base.self)){
                view.removeFromSuperview()
            }
        }
        
        let type = (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) ?? .male
        switch type{
            
        case .al_hilal_sfc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Shark.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
           // view.transform = CGAffineTransform(scaleX: 1.154, y: 1.14)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 16
//            trailingConstraintChatIcon.constant = -12
//            bottomConstraintChatIcon.constant = -42
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
//            leadingConstrainClickHere.constant = -110

            break
        case .zamalek_sc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Archer.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
          //  view.transform = CGAffineTransform(scaleX: 0.87, y: 0.87)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 14
//            trailingConstraintChatIcon.constant = -14
//            bottomConstraintChatIcon.constant = -54
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
        case .al_ahly_sc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Eagle.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
           // view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 20
//            trailingConstraintChatIcon.constant = -20
//            bottomConstraintChatIcon.constant = -54
     //       view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
        case .al_ahli_saudi_fc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Tiger.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
         //   view.transform = CGAffineTransform(scaleX: 0.88, y: 0.88)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
          //  leadingConstraintNotificationIcon.constant = 16
           // trailingConstraintChatIcon.constant = -16
          //  bottomConstraintChatIcon.constant = -48

         //   view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
        case .al_ittihad:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
        //    view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 12
//            trailingConstraintChatIcon.constant = -12
//            bottomConstraintChatIcon.constant = -48
    //        view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .liverpool:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_WalkAlone.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
       //     view.transform = CGAffineTransform(scaleX: 0.87, y: 0.87)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 16
//            trailingConstraintChatIcon.constant = -16
//            bottomConstraintChatIcon.constant = -42
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
//            bottomConstraintClickHere.constant -= 4
            break
            
        case .manchester_united_fc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Devil.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
          //  view.transform = CGAffineTransform(scaleX: 0.91, y: 0.91)
            let norSetView = view.updateData(profileData: profileData)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 18
//            trailingConstraintChatIcon.constant = -18
//            bottomConstraintChatIcon.constant = -38
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer


            break
            
        case .fcb_barcelona:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_FCB.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
          //  view.transform = CGAffineTransform(scaleX: 0.82, y: 0.82)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 16
//            trailingConstraintChatIcon.constant = -16
    //        view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .real_madrid:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Royal.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
         //   view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
           // leadingConstraintNotificationIcon.constant = 12
          //  trailingConstraintChatIcon.constant = -8
     //       view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .juventus_fc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Star.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
          //  view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 10
//            trailingConstraintChatIcon.constant = -14
//            bottomConstraintChatIcon.constant = -38
       //     view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .paris_saint_germain:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Tower.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
           // view.transform = CGAffineTransform(scaleX: 0.81, y: 0.81)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 12
//            trailingConstraintChatIcon.constant = -12
//            bottomConstraintChatIcon.constant = -42
     //       view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
//            bottomConstraintClickHere.constant -= 6

            
        case .al_shabab_fc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Grey_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
          //  view.transform = CGAffineTransform(scaleX: 0.83, y: 0.83)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 16
//            trailingConstraintChatIcon.constant = -16
//            bottomConstraintChatIcon.constant = -42
     //       view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            
        case .ac_milan:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Eagle_Two.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
         //   view.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 18
//            trailingConstraintChatIcon.constant = -18
   //         view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            
        case .al_nassr_fc:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Sword.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
          //  view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 20
//            trailingConstraintChatIcon.constant = -20
//            bottomConstraintChatIcon.constant -= 4
    //        view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
//            leadingConstrainClickHere.constant = -96

            
        case .fc_bayern_munich:
            viewPremiumShields?.isHidden = false
            viewCardView?.isHidden = true
            
            let view = Shield_Spikes.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
          //  view.transform = CGAffineTransform(scaleX: 1, y: 1)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields?.addSubview(view)
//            leadingConstraintNotificationIcon.constant = 8
//            trailingConstraintChatIcon.constant = -8
//            bottomConstraintChatIcon.constant = -42
  //         view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            
            break
        default:
            normalShieldHandling(profileData: profileData)
            break
            
        }
    
        handleChatAndNotificationButton(profileData: profileData)
    }
    
    func handlePremiumShieldNotSetView(view:UIView?){
        
        view?.addTapGesture { _ in
            
            let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
            vc.block = { [weak self] in
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
                self?.apiUserProfileData()
            }
            ez.topMostVC?.present(vc, animated: false)
        }
        
    }
    
    func normalShieldHandling(profileData : ProfileData?){
        
        viewPremiumShields?.isHidden = true
        viewCardView?.isHidden = false
        if (profileData?.clubLinked == nil){
            
            grintaCardView?.playerData = profileData
//            grintaCardView?.shield = ^profileData?.shield
//            grintaCardView?.isFemale = ^profileData?.isFemale
            
        }
        imageProfileLogo?.backgroundColor = UIColor.black
        imageProfileLogo?.image = ^profileData?.grintafyPlus ? #imageLiteral(resourceName: "ic_profile_grintafy_plus") : AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        grintaCardView?.lblName?.text = profileData?.fullName
        grintaClubCardView?.lblName?.text = profileData?.fullName
        
        // Sonu:- Set Shield's bottom Ball Border Colour
        var colorBallBorder = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (^self.profileData?.grintafyPlus ? UIColor(hexString: "#F9C924") : ^self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))) : getCurrentColor
        switch self.journeyType {
        case .Amateur:
            break
        case .KeyPlayer:
            colorBallBorder = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        case .Pro:
            colorBallBorder = #colorLiteral(red: 0.904267132, green: 0.02177387976, blue: 0.04790299289, alpha: 1)
        case .WorldClass:
            colorBallBorder = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
        case .Legend:
            colorBallBorder = #colorLiteral(red: 0.5000674725, green: 0.2771506906, blue: 0.1834410429, alpha: 0.8912938784)
        case .GOAT:
            colorBallBorder = #colorLiteral(red: 0.7937453985, green: 0.2630487084, blue: 0.275916636, alpha: 1)
        default:
            break
        }
        
//        btnChat.borderColor = colorBallBorder
        
        if profileData?.clubLinked != nil && profileData?.grintafyPlus == false{
            
            setClubPlayerGrintaCard() //setting club linked player data
            
        }else if ^profileData?.clubAccount{
            
           // setClubGrintaCardView() // set club player card colors
            
            grintaCardView?.borderLayerColor = ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)?.getIconColor() ?? .green
            imageProfileLogo?.borderColor = ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)?.getIconColor() ?? .green
            
        }else{
            
            grintaCardView?.borderLayerColor = ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)?.getIconColor() ?? .green
            imageProfileLogo?.borderColor = ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)?.getIconColor() ?? .green

        }
        
        grintaCardView?.lblNationality?.text = profileData?.nationality?.emoji
        grintaClubCardView?.lblNationality?.text = profileData?.nationality?.emoji
        
        let dob = profileData?.dob?.stringToFullDateFormat()
        let myAge = ^dob?.yearDifference
        _ = ["\(myAge)", "profileYrs".localized].joined(separator: " ")
        
        lblPositionKeys?.text = L102Language.isRTL ? profileData?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^profileData?._id) : profileData?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^profileData?._id)
//        if (lblPositionKeys?.text == Utility.shared.getNotSet(playerId: ^profileData?._id)){
//            lblPositionKeys?.font = R.font.circularStdBook(size: 14)
//        }else{
//            lblPositionKeys?.font = R.font.circularStdBlack(size: 18)
//        }
        
        
        let ageGroup = checkAgeGroup(age:myAge)
        lblAgeGroup?.text = ageGroup
        let cityStr = (L102Language.isRTL ? profileData?.city?.ar : profileData?.city?.en) ?? ""
        let username = profileData?.userName?.usernameFormat ?? ""
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        grintaCardView?.lblUserName?.text = combinedString
        
        grintaClubCardView?.lblUserName?.text = combinedString
        
        if let imageUrl = profileData?.profilePicUrl?.original {
          //  self.imageViewClub.updateProfileImage(imageUrl)
//            self.imageViewUserProfile.updateProfileImage(imageUrl)
            self.imageViewUserProfile?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            
          //  self.imageViewClub.image = #imageLiteral(resourceName: "ic_place_holder")
            self.imageViewUserProfile?.image = ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
    }
    
    func handleChatAndNotificationButton(profileData : ProfileData?){
        
        let type = ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame) ?? .male
        
        var color = type.getIconColor() //(self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? ((journeyType == .Amateur) ? (^self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))) : journeyType.getBallColor()) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
        
        if (^profileData?.grintafyPlus == false){
            color = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? type.getIconColor() : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
        }
        
        //new color handling according to frame type
        if profileData?.followFeedOf ?? false || profileData?.followJoiner ?? false || profileData?.followCreator ?? false  {
            
//            btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
//            btnEnableNotifications.tintColor = color
//            btnEnableNotifications.backgroundColor = UIColor.black//UIColor.color_bg_new
//            btnEnableNotifications.borderColor = color//(journeyType == .Amateur) ? (/profileData?.isFemale ? UIColor(hexString: "#D04373") : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : journeyType.getBallColor()
        }else {
            
//            btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
//            btnEnableNotifications.tintColor = UIColor.darkGray
//            btnEnableNotifications.backgroundColor = UIColor(hexString: "#1B1C1A")
//            btnEnableNotifications.borderColor = UIColor.darkGray
        }
        
       // btnChat.backgroundColor = UIColor.colorChatBackgroundColor //UIColor(hexString: "#202020") //(self.profileData?.clubLinked?.clubColor ??
        
        let isMe = (otherUserId == UserSingleton.shared.loggedInUser?.data?._id)
//        btnChat.isHidden = isMe
//        btnEnableNotifications.isHidden = isMe
        
        if (^profileData?.clubAccount){
//            btnChat.borderColor = UIColor.colorGrintafyPlusYellow
//            btnChat.tintColor = UIColor.colorGrintafyPlusYellow
        }else{
//            btnChat.borderColor = color
//            btnChat.tintColor = color
        }
        
   
    }
    
    
    @objc func onClickNotSet() {
        // Add your desired action here
        let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//        vc.modalPresentationStyle = .fullScreen
        vc.block = { [weak self] in
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            self?.apiUserProfileData()
        }
        self.present(vc, animated: false)
    }

    
    // Setup Header  Property
    func setUpHeaderViewProperty (profileData : ProfileData?) {
        
        if (^profileData?.dataEnter == false){
            grintaCardView?.subviews.first(where: {$0.tag == 124})?.removeFromSuperview()
            let button = grintaCardView?.addNotSetView()
            if isMyprofile{
                button?.addTarget(self, action: #selector(self.onClickNotSet), for: .touchUpInside)
            }
        }else{
            grintaCardView?.subviews.first(where: {$0.tag == 124})?.removeFromSuperview()
        }
        
        if (isOpenChangeCardPopup){
            isOpenChangeCardPopup = false
            
            if (Utility.shared.guestLogin() == false && UserSingleton.shared.isGrintafyPlusAvail){
                
                ez.runThisAfterDelay(seconds: 0.1) {
                    
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .chooseACard
                    ez.topMostVC?.present(vc, animated: false)
                    
                }
            }
            
        }
        
        lblViews?.text = profileData?.views?.toString
        
        viewCoin?.addTapGesture { [weak self] (gesture) in
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
            self?.pushVC(vc)
        }
        
    //    viewGrantifyPlus.isHidden = ^UserSingleton.shared.discoverhomeData?.constants?.grintafyPlus || UserSingleton.shared.isGrintafyPlusAvail == false
        
        viewGrantifyPlus?.addTapGesture { [weak self] (gesture) in
            //            ez.runThisAfterDelay(seconds: 0.1) {
            //
            //                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            //                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            //                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.profile_visit
            //                ez.topMostVC?.present(vc, animated: false)
            //
            //            }
            
            if (UserSingleton.shared.isGrintafyPlus){
                
                let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubsibedViewController.instantiate()
                vc.modalPresentationStyle = .overFullScreen
                ez.topMostVC?.presentVC(vc)
                
            }else{
                
                
                let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
                vc.modalPresentationStyle = .overFullScreen
                ez.topMostVC?.presentVC(vc)
                
            }
        }
        
        
        self.profileData = profileData
        if (isMyprofile){
            UserSingleton.shared.myProfileData = profileData
            
            if (UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.isGrintafyPlusAvail){
                
//                viewClickHereArabic.isHidden = false
               // viewClickHere.isHidden = false

            }else{
                
              //  viewClickHereArabic.isHidden = true
             //   viewClickHere.isHidden = true

            }
            
        }else{
            
            
            if (^profileData?.grintafyPlus && UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.isGrintafyPlusAvail){
                
//                viewClickHereArabic.isHidden = false
               // viewClickHere.isHidden = false
                
            }else{
                
               // viewClickHereArabic.isHidden = true
              //  viewClickHere.isHidden = true

            }
            
        }

        if (^profileData?.clubAccount && ^profileData?.tvAccount){
           // viewFollowFollowingSection.isHidden = true
            
           // btnInvite.isHidden = true
            subViewStackRating?.isHidden = true
        }
        updateCompleteProfile(profileData:profileData)
 
        setShieldRelatedData(profileData: profileData)
        
        let isMe = (otherUserId == UserSingleton.shared.loggedInUser?.data?._id)
        btnEditProfile?.isHidden = !isMe
        subViewFollowingFollowerButtons?.isHidden = isMe
        btnMore?.isHidden = isMe
        subViewStackRating?.alignment = isMe ? .center : .leading
        
        if let isFollowValue = profileData?.isfollowing {
            
            isFollowing = isFollowValue
            btnProperty(isFollow: isFollowValue)
        }
        
        let peopleCount =  ^profileData?.liveRatedBy?.toString
        let playerRatedCount = ^profileData?.ratedBy?.toString
        let liveRating = ^profileData?.liveRating?.toFloat()
        let rating = ^profileData?.rating?.toFloat()
        
        if L102Language.isRTL {
            lblRatingGLiveCount?.text = "(\(peopleCount))\(String(format: "%.0f", (^(liveRating) * 20)))"
            lblRatingPlayersCount?.text = "(\(playerRatedCount))\(String(format: "%.0f", (^(rating) * 20)))"
        } else {
            lblRatingGLiveCount?.text = "\(String(format: "%.0f", (^(liveRating) * 20)))(\(peopleCount))"
            lblRatingPlayersCount?.text = "\(String(format: "%.0f", (^(rating) * 20)))(\(playerRatedCount))"
        }
        
        
        ratingViewPlayers?.value = CGFloat(rating)
        ratingViewGLive?.value = CGFloat(liveRating)
        
        //Hide the Glive rating if it is zero or Glive Disabled
        mutualRatingUpdate(userData: profileData)
        
        let followingCount = ^profileData?.following
        let followersCount = ^profileData?.followers
        let postCount = ^profileData?.postCount
        
        self.followerCount = followersCount
        
        self.lblPostCount?.text = "\(postCount)"//.colorAttributed(with: "LabelTitle.postsCapital".localized,fontSize: /profileData?.clubAccount ? 14 : 14)
        self.lblFollowingCount?.text = "\(followingCount)"//.colorAttributed(with: "LabelTitle.followingCapital".localized,fontSize: /profileData?.clubAccount ? 14 : 14)
        self.lblFollowerCount?.text = "\(followersCount)"//.colorAttributed(with: "LabelTitle.followersCapital".localized,fontSize: /profileData?.clubAccount ? 14 : 14)
     
        if let coverPicThumbUrl = profileData?.coverPic?.thumbnail , let coverPicOrigUrl = profileData?.coverPic?.original {
            
            self.imageViewCoverPic?.loadImageWithUrl(with: URL(string: coverPicThumbUrl))
            self.imageViewCoverPic?.loadImageWithUrl(with: URL(string: coverPicOrigUrl))
            
        }else{
            
            if (^profileData?.clubAccount) {
                
             //   self.imageViewCoverPic.image = ^profileData?.grintafyPlus ? #imageLiteral(resourceName: "green_cover_image") : #imageLiteral(resourceName: "background")
                let type = (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) ?? .male
                
//                self.imageViewCoverPic.image = ^profileData?.grintafyPlus ? type.getProfileBackgroundImage() : #imageLiteral(resourceName: "non_premium_cover_image")
                
                self.imageViewCoverPic?.image = ^profileData?.grintafyPlus ? type.getProfileBackgroundImage() : #imageLiteral(resourceName: "background_manofthematchNew")

                
                
                
            }else if isMyprofile {
                
                let type = (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) ?? .male
                
            //    self.imageViewCoverPic.image = ^profileData?.grintafyPlus ? type.getProfileBackgroundImage() : #imageLiteral(resourceName: "non_premium_cover_image")
                self.imageViewCoverPic?.image = ^profileData?.grintafyPlus ? type.getProfileBackgroundImage() : #imageLiteral(resourceName: "background_manofthematchNew")
                
            }else {
                
                let type = (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) ?? .male

                self.imageViewCoverPic?.image = ^profileData?.grintafyPlus ? type.getProfileBackgroundImage() : #imageLiteral(resourceName: "background_manofthematchNew")//#imageLiteral(resourceName: "green_cover_image")
                
            }
           
        }
  
    }
    
    func setClubPlayerGrintaCard(){
        
        // Sonu:- Update Club's Player Shields
        grintaCardView?.lblName?.textColor = UIColor.black
        grintaCardView?.lblUserName?.textColor = UIColor.black.withAlphaComponent(0.8)
        var color = getCurrentColor
        var colorCardBorder = getCurrentColor
        switch self.journeyType {
        case .Amateur:
            color = getCurrentColor
            playerCardCenterView?.backgroundColor = colorCardBorder
            grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color

            break
        case .KeyPlayer:
            colorCardBorder = #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8188944777)
            color = .white
            playerCardCenterView?.backgroundColor = colorCardBorder
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .Pro:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
            playerCardCenterView?.backgroundColor = colorCardBorder
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .WorldClass:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
            playerCardCenterView?.backgroundColor = colorCardBorder
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .Legend:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 1)
            playerCardCenterView?.backgroundColor = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8240849743) // colorCardBorder
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .GOAT:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.7937453985, green: 0.2630487084, blue: 0.275916636, alpha: 1)
            playerCardCenterView?.backgroundColor = colorCardBorder
            imageViewBgOfSkills?.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        default:
            
            color = getCurrentColor
            playerCardCenterView?.backgroundColor = colorCardBorder
            grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color

            break
        }
        
        grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color

        
        btnInvite?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
        //            btnInvite.borderColor = color
        //            btnFollow.borderColor = color
        btnChat?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnChat?.borderColor = colorCardBorder
        btnChat?.backgroundColor = UIColor.colorChatBackgroundColor//(self.profileData?.clubLinked?.clubColor ?? /self.profileData?.clubColor).isBlank ? (/self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white)) : getCurrentColor //color
        
//        grintaCardView?.lblName?.textColor = UIColor.black
//        grintaCardView?.lblUserName?.textColor = UIColor.black.withAlphaComponent(0.8)
        grintaCardView?.lblUserName?.font = R.font.circularStdBook(size: 12.0)
        grintaCardView?.lblPosition?.textColor = color
        grintaCardView?.lblSkillSpeed?.textColor = color
        grintaCardView?.lblNationality?.textColor = color
        grintaCardView?.lblSkillGrinta?.textColor = color
        grintaCardView?.lblSkillPassing?.textColor = color
        grintaCardView?.lblSkillStamina?.textColor = color
        grintaCardView?.lblOverallRating?.textColor = color
        grintaCardView?.lblSkillShooting?.textColor = color
        grintaCardView?.lblSkillDribbling?.textColor = color
        grintaCardView?.lblSkillGoalKeeping?.textColor = color
       
        imageProfileLogo?.borderColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder // color
        imageViewClubLinked?.borderColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color
      
        grintaCardView?.backgroundColor = UIColor(hexString: "#202020")
//        playerCardCenterView.backgroundColor = colorCardBorder // color
        self.imageViewClubLinked?.isHidden = false
        
        self.imageViewClubLinked?.loadImageWithUrl(with: URL(string: ^profileData?.clubLinked?.clubProfilePicUrl?.thumbnail))
        
        /*
        if profileData?.followFeedOf ?? false || profileData?.followJoiner ?? false || profileData?.followCreator ?? false  {
            
            btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
            btnEnableNotifications.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//UIColor.black
            btnEnableNotifications.backgroundColor = UIColor(hexString: "#202020")
            
            btnEnableNotifications.borderColor = colorCardBorder//UIColor(hexString: "#202020")
            
        }else {
            
            btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
            btnEnableNotifications.tintColor = UIColor.darkGray
            btnEnableNotifications.backgroundColor = UIColor(hexString: "#202020")
            btnEnableNotifications.borderColor = UIColor.darkGray
        }
        */
        handleChatAndNotificationButton(profileData: profileData)
        
    }
    
    func setClubGrintaCardView(){
//        if /profileData?.clubAccount{

       // segmentedPager.reloadData()
        self.stackViewPlayers.isHidden = false
        self.lblPlayers.text = "\(^profileData?.clubMembers)"

        btnInvite.isHidden = true
        subViewStackRating?.isHidden = true
        
        grintaClubCardView.isHidden = false
        grintaCardView?.isHidden = true
        let color = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
        
        grintaClubCardView?.borderLayerColor = color
        btnInvite.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
            //            btnInvite.borderColor = color
            //            btnFollow.borderColor = color
        btnChat.tintColor = UIColor.colorGrintafyPlusYellow//AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnChat.borderColor = UIColor.colorGrintafyPlusYellow//(self.profileData?.clubLinked?.clubColor ?? /self.profileData?.clubColor).isBlank ? (/self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white)) : getCurrentColor//color
        btnChat.backgroundColor = UIColor.colorChatBackgroundColor//(self.profileData?.clubLinked?.clubColor ?? /self.profileData?.clubColor).isBlank ? (/self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white)) : getCurrentColor //color
//            btnFollow.borderColor = color

            grintaClubCardView?.lblName?.textColor = UIColor.black
            grintaClubCardView?.lblUserName?.textColor = UIColor.black.withAlphaComponent(0.8)
            grintaClubCardView?.lblUserName?.font = R.font.circularStdBook(size: 12.0)
            grintaClubCardView?.lblPosition?.textColor = color
            grintaClubCardView?.lblSkillSpeed?.textColor = color
            grintaClubCardView?.lblNationality?.textColor = color
            grintaClubCardView?.lblSkillGrinta?.textColor = color
            grintaClubCardView?.lblSkillPassing?.textColor = color
            grintaClubCardView?.lblSkillStamina?.textColor = color
            grintaClubCardView?.lblOverallRating?.textColor = color
            grintaClubCardView?.lblSkillShooting?.textColor = color
            grintaClubCardView?.lblSkillDribbling?.textColor = color
            grintaClubCardView?.lblSkillGoalKeeping?.textColor = color
            imageProfileLogo.borderColor = color
            imageViewClubLinked.borderColor = color
            grintaCardView?.backgroundColor = UIColor(hexString: "#202020")
            clubCardCenterView.backgroundColor = color
            self.imageViewClubLinked.isHidden = true
            imageViewBgOfSkills.contentMode = .scaleAspectFill
            
            self.imageViewClubLinked.loadImageWithUrl(with: URL(string: ^profileData?.clubLinked?.clubProfilePicUrl?.thumbnail))
            
            self.handleChatAndNotificationButton(profileData: profileData)

        /*
            if profileData?.followFeedOf ?? false || profileData?.followJoiner ?? false || profileData?.followCreator ?? false  {
                
                btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
                btnEnableNotifications.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//UIColor.black
                btnEnableNotifications.backgroundColor = UIColor(hexString: "#202020")
                btnEnableNotifications.borderColor = color//UIColor(hexString: "#202020")
                
            }else {
                
                btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
                btnEnableNotifications.tintColor = UIColor.darkGray
                btnEnableNotifications.backgroundColor = UIColor(hexString: "#202020")
                btnEnableNotifications.borderColor = UIColor.darkGray
            }
        */
//        }
    }
    
    func checkAgeGroup(age:Int) -> String{
        if age >= 13 && age < 14{
            return "U14"
        }else if age >= 14 && age < 15{
            return "U15"
        }else if age >= 15 && age < 16{
            return "U16"
        }else if age >= 16 && age < 17{
            return "U17"
        }else if age >= 17 && age < 18{
            return "U18"
        }else if age >= 18 && age < 19{
            return "U19"
        }else if age >= 19 && age < 20{
            return "U20"
        }else if age >= 20 && age < 24{
            return "20+"
        }else if age >= 24{
            return "24+"
        }
        return "U13"
    }
    
    private func updateProfileDataInOtherTabs(profileData : Profilemodel?) {
        
        txtBio?.text = profileData?.data?.bio
        
        let userInfo = profileData?.data
    
        var info = userInfo?.info
        
        let dob = userInfo?.dob?.stringToFullDateFormat()
        txtAge?.text = [^dob?.yearDifference.toString].joined()
        txfWeight?.text = [^info?.weight?.toString, "KG".localized].joined()
        txfHeight?.text = [^info?.height?.toString, "cm".localized].joined()
        footSelected = info?.footUsed
     //   btnLeftShoe?.isSelected = info?.footUsed == .left
       // btnRightShoe?.isSelected = info?.footUsed == .right
        if info?.footUsed == .left{
            lblFoot?.text = "Leftt".localized
        }else{
            lblFoot?.text = "Right".localized
        }
       // txtJersey?.text = info?.jersey?.toString == "" ? "0" : info?.jersey?.toString
        txfJerseyNumber?.text = info?.jersey?.toString
        
        
        let imgUrlClub = URL(string : ^info?.favClub?.image)
        btnFavClub?.loadImageWithUrl(with: imgUrlClub, placeholderImage: #imageLiteral(resourceName: "ic_place_holder-1"), options: .highPriority, completed: nil)
        
       // lblFavClub.text = info?.teams?[0].name
        if L102Language.isRTL {
            lblFavClub?.text = info?.favClub?.nameAr
        }
        else{
            lblFavClub?.text = info?.favClub?.nameEn
        }
        selectedClub = info?.favClub
        
        let imgUrlBrand = URL(string : ^info?.favBrand?.image)
        btnFavBrand?.loadImageWithUrl(with: imgUrlBrand, placeholderImage: #imageLiteral(resourceName: "ic_place_holder-1"), options: .highPriority, completed: nil)
        selectedBrand = info?.favBrand
        
        if L102Language.isRTL {
            txtFavBrand?.text = info?.favBrand?.nameAr
        }else{
            txtFavBrand?.text = info?.favBrand?.nameEn
        }
        
        ez.runThisAfterDelay(seconds: 1) { [self] in
            profileStatsSegmentedVC = StoryboardScene.SideMenu.profileStatsSegmentedViewController.instantiate()
            //   vc.gameData = (gameId : "12" , setSelectedIndexAt : 0)//L102Language.isRTL ? (^gameDetailModel?.data?.isStcPay ? 3 - index : 3 - index)  : index)
            //        vc.gameDetails = self.gameDetailModel?.data
            /* self.containerSegmentedView.addSubview(vc.view)
             vc.view.frame = self.containerSegmentedView.bounds */
            
            // Optional: Pass data to the child view controller if needed
            // childVC.someProperty = someValue
            profileStatsSegmentedVC?.profileModel = profileData
            profileStatsSegmentedVC?.otherUserId1 = self.otherUserId ?? ""
            profileStatsSegmentedVC?.clouserMainScroll = {
                self.scrollViewProfile.isScrollEnabled = true
                self.profileStatsSegmentedVC?.profileStatsVC?.scrollViewStats.isScrollEnabled = false
                self.profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = false
              //  if self.isMyprofile == true {
                    self.profileStatsSegmentedVC?.profileDashboardVC?.scrollViewDash.isScrollEnabled = false
                    self.profileStatsSegmentedVC?.profileDashboardVC?.scrollViewSubscription.isScrollEnabled = false
              //  }
            }
            
            self.profileStatsSegmentedVC?.clouserUpdateRating = { [self] rating in
                let playerRatedCount = profileData?.data?.ratedBy?.toString

                if L102Language.isRTL {
                    lblRatingPlayersCount?.text = "(\(playerRatedCount ?? "0"))\(String(format: "%.0f", (^(rating) * 20)))"
                } else {
                    lblRatingPlayersCount?.text = "\(String(format: "%.0f", (^(rating) * 20)))(\(playerRatedCount ?? "0"))"
                }
                
                
                ratingViewPlayers?.value = CGFloat(rating)
                
            }
            
            profileStatsSegmentedVC?.clouserUpdateSegment = {[weak self] value1 in
                self?.scrollViewAnimate(value1)
                self?.statsButtonUIColor(tag: value1)
                
                if value1 == 0 {
                    
                    let isMe = self?.profileModel?.data?._id == ^UserSingleton.shared.loggedInUser?.data?._id
                    if isMe == true{
                        if !(^UserSingleton.shared.menuModal?.dataEnter){
                            self?.containerViewHeightConstraint?.constant = 800
                        }else{
                            self?.containerViewHeightConstraint?.constant = 1100
                        }
                    }else{
                        self?.containerViewHeightConstraint?.constant = 1100
                    }
                }else if value1 == 1{
                    if (self?.profileStatsSegmentedVC?.profilePostVC?.arrayPostVideos?.count ?? 0) == 0{
                        self?.containerViewHeightConstraint?.constant = 800
                    }
                   else if (self?.profileStatsSegmentedVC?.profilePostVC?.arrayPostVideos?.count ?? 0) <= 4{
                        self?.containerViewHeightConstraint?.constant = 1000
                    }else{
                        
                        if let count11 = self?.profileStatsSegmentedVC?.profilePostVC?.arrayPostVideos?.count{
                            
                            if count11 % 2 == 0 {
                                self?.containerViewHeightConstraint?.constant = CGFloat(250 * (count11/2)) + 200
                             } else {
                                 let count12 = count11 + 1
                                 self?.containerViewHeightConstraint?.constant = CGFloat(250 * (count12/2)) + 200
                             }
                        }
                        
                        
//                        self?.containerViewHeightConstraint?.constant = CGFloat(250 * ((self?.profileStatsSegmentedVC?.profilePostVC?.arrayPostVideos?.count ?? 0)/2)) + 450
                    }
                }else if value1 == 2{
                    if ^UserSingleton.shared.menuModal?.gplus?.grintafyPlus || UserSingleton.shared.isGrintafyPlusAvail == false{
                        self?.containerViewHeightConstraint?.constant = 1800
                    }else{
                        self?.containerViewHeightConstraint?.constant = 800
                    }
                }
                
            }
            
            // Add the child view controller to the parent
            if let childVC = profileStatsSegmentedVC{
                self.addChild(childVC)
                // Set the frame of the child view controller's view to match the bounds of the container view
                if let containn = self.containerView{
                    childVC.view.frame = containn.bounds
                    // Add the child's view to the container view
                    self.containerView?.addSubview(childVC.view)
                    // Notify the child view controller
                    childVC.didMove(toParent: self)
                }
            }
        }
        
       // self.containerViewHeightConstraint?.constant = 1100
        
     //   profileStatsViewController.profileModel = profileData
       // profileStatsViewController.setPlayerSkillAndPosition()
        
      //  profileInfoViewController.profileModel = profileData
      //  profileInfoViewController.updateEditInfo()
        
        //        profileInfoViewController.btnCrossGoKnowOptionAction()
      //  profileDashboardViewController.profileModel = profileData
        
//        profileAchievementsViewController
        
    }
    
    private func mutualRatingUpdate(userData: ProfileData?) {
        let canShowGliveRating = GLiveConstants.isGliveEnabled && (userData?.liveRating?.toDouble() != 0)
        
        if canShowGliveRating{
//            heightHeader += 50.0
        }
      //  segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
        
     //   subViewGLiveRating.isHidden = !canShowGliveRating
        if canShowGliveRating {
            guard let playerRating = userData?.rating?.toDouble(), let gliveRating = userData?.liveRating?.toDouble() else {
               // fatalError("Expecting Glive and player rating here.")
                return
            }
            let mutual = ((playerRating + gliveRating) / 2)
            grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(mutual) * 20))
            grintaCardView?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
            let position = L102Language.isRTL ? userData?.positions?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.positions?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
            grintaCardView?.lblPosition?.text = ^userData?.isDeleted ? "--" : position
        }
        else {
            
            if (^userData?.stats?.orgAvgRating != 0 && ^userData?.grintafyPlus && (userData?.packageEnum == .organizer || userData?.packageEnum == .goat)){
                
                let avgRating = (^userData?.rating?.toDouble() + ^userData?.stats?.orgAvgRating)/2.0
                grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                grintaCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "premium_rating")
                let position = L102Language.isRTL ? userData?.positions?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.positions?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
                grintaCardView?.lblPosition?.text = ^userData?.isDeleted ? "--" : position
                
            }else{
                
                let overAllRating = userData?.rating?.toDouble()
                grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(overAllRating) * 20))
                grintaCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small")
                let position = L102Language.isRTL ? userData?.positions?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.positions?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
                grintaCardView?.lblPosition?.text = ^userData?.isDeleted ? "--" : position
                
            }
        }
    }
    
    func btnProperty(isFollow : Bool) {
//        self.btnFollow?.isSelected = isFollow
        let state: UIControl.State = isFollow ? .selected : .normal
        
        self.btnFollow?.setTitle(isFollow ? "string.following".localized : "string.follow".localized, for: .normal)
        
     //   btnFollow.setBackgroundColor(isFollow ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white) : .clear, forState: .normal)
      //  btnFollow.addBorder(width: 1, color: isFollow ? AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white)
      //  btnFollow.setCornerRadius(radius: 13)
    //    btnFollow.setTitleColor(isFollow ? (AppMode.isDarkMode ? UIColor.black : UIColor.black) : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white), for: .normal)

//        if /profileData?.clubAccount || profileData?.clubLinked != nil{
//
//            btnFollow.setBackgroundColor(isFollow ? getCurrentColor : .clear, forState: state)
//            btnFollow.addBorder(width: 1, color: isFollow ? getCurrentColor : getCurrentColor)
//            btnFollow.setCornerRadius(radius: 13)
//            btnFollow.setTitleColor(isFollow ? UIColor.white : getCurrentColor, for: .normal)
//
//        }
        
    }
    
    func btnPropertyInvite (isInvited : Bool) {
        self.btnInvite?.isSelected = isInvited
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func setFollowerCount(count : Int) {
        
        self.followerCount = count
        self.lblFollowerCount?.text = "\(count) " //+ "LabelTitle.followersCapital".localized
    }
    
    //MARK: -  Delegate Mehtod Pager
/*    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        
        var arr = [String]()
        
        //For Videos
//        arr = /profileData?.clubAccount ? ["INFO.".localized,
//                "STATS".localized,
//                "POSTS".localized,
//                "VIDEOS".localized] : ["INFO.".localized,
//                "STATS".localized,
//                "POSTS".localized,
//                "VIDEOS".localized,
//                "DASHBOARD".localized]
        
        
        
        arr = ^profileData?.clubAccount && ^profileData?.tvAccount ? ["GALLERY".localized] : ^profileData?.clubAccount ? ["INFO.".localized,
                                                                                                                        "STATS".localized,
                                                                                                                          "POSTS".localized] : UserSingleton.shared.isShowAchievements ? ["INFO.".localized,
                                                                                                                                              "STATS".localized,
                                                                                                                                              "POSTS".localized,
                                                                                                                                                                                          "DASHBOARD".localized, "ACHIEVEMENTS".localized] : ["INFO.".localized,
                                                                                                                                                                                                                                              "STATS".localized,
                                                                                                                                                                                                                                              "POSTS".localized,
                                                                                                                                                                                                                                              "DASHBOARD".localized]
        
        
        //        arr = ["POSTS".localized,
        //               "STATS".localized,
        //               "DASHBOARD".localized,
        //               "INFO.".localized,
        //        ]
        
        return L102Language.isRTL ? arr.reversed()[index] : arr[index]
        //        return arr[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {
        var alphaColor: CGFloat = 0.1
                
        parallaxHeader.progress
        
        let progress = parallaxHeader.progress
        if (1 - progress) > alphaColor {
            alphaColor = (1 - progress)
        }
        if alphaColor >= 0.6{
            topBar.backgroundColor = #colorLiteral(red: 0.168627451, green: 0.168627451, blue: 0.168627451, alpha: 1).withAlphaComponent(alphaColor)
            topBarGradientView.isHidden = true
        }
        else{
            topBar.backgroundColor = .clear
            topBarGradientView.isHidden = false
        }
        
        
        //        if alphaColor >= 0.5 && segmentedPager.parallaxHeader.height == 500.0 {
        //            bgView?.isHidden = false
        //        }
        
        
        //        topBar.backgroundColor = #colorLiteral(red: 0.168627451, green: 0.168627451, blue: 0.168627451, alpha: 1).withAlphaComponent(alphaColor)
        
        
        //        if alphaColor > 0.8{
        //            topBar.backgroundColor = #colorLiteral(red: 0.168627451, green: 0.168627451, blue: 0.168627451, alpha: 1).withAlphaComponent(alphaColor)
        //        }
        //        else{
        //            topBar.backgroundColor = #colorLiteral(red: 0.168627451, green: 0.168627451, blue: 0.168627451, alpha: 1).withAlphaComponent(0.0)
        //        }
     
    }
    
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        
        if L102Language.isRTL  {
            
            if index == 1{
                profileDashboardViewController.updateEditInfo()
            }

        }
        else{
            
            if index == 3{
                profileDashboardViewController.updateEditInfo()
            }

        }
        
        var controllers = ^profileData?.clubAccount && ^profileData?.tvAccount ? [profilePostViewController] : ^profileData?.clubAccount ? [profileInfoViewController,profileStatsViewController,profilePostViewController] : UserSingleton.shared.isShowAchievements ? [profileInfoViewController,profileStatsViewController,profilePostViewController,profileDashboardViewController, profileAchievementsViewController] : [profileInfoViewController,profileStatsViewController,profilePostViewController,profileDashboardViewController]
        
        if (L102Language.isRTL){
          controllers = controllers.reversed()
        }
        
//        if ((controllers[index] as? ProfilePostsViewController) != nil){
//            debugPrint("Profile post clicked")
//            (controllers[index] as? ProfilePostsViewController)?.firstLoad()
//        }
        
        if ((controllers[index] as? ProfileDashboardVC) != nil){
            debugPrint("Profile dashboard clicked")
            
          //  self.segmentedPager.pager.showPage(at: index, animated: false)
            
        }
        
        print(index)
    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        return ^profileData?.clubAccount && ^profileData?.tvAccount ? 1 : ^profileData?.clubAccount ? 3 : UserSingleton.shared.isShowAchievements ? 5 : 4 // For Achievements
//        return /profileData?.clubAccount ? 3 : 4  //For Videos//profileData?.clubAccount ? 4 : 5
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {
        
//        let controllers = /profileData?.clubAccount ? [profileInfoViewController,
//        profileStatsViewController,
//        profilePostViewController,
//        profileVideosViewController] : [profileInfoViewController,
//        profileStatsViewController,
//        profilePostViewController,
//        profileVideosViewController,
//        profileDashboardViewController]
        
        
        // Sonu:- Adding ProfileAchievementsViewController
        let controllers = ^profileData?.clubAccount && ^profileData?.tvAccount ? [profilePostViewController] : ^profileData?.clubAccount ? [profileInfoViewController,
        profileStatsViewController,profilePostViewController] : UserSingleton.shared.isShowAchievements ? [profileInfoViewController,
        profileStatsViewController,profilePostViewController,profileDashboardViewController, profileAchievementsViewController] : [profileInfoViewController,profileStatsViewController,profilePostViewController,profileDashboardViewController]
                
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
    } */
    
    //MRK: - Api's apiFollow
    
    
    func statsButtonUIColor(tag:Int){
        statsBtnCollection?.forEach({ btn in
            if btn.tag == tag{
                btn.setTitleColor(UIColor.white, for: .normal)
            }else{
                btn.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315), for: .normal)
            }
        })
    }
    
    func apiFollow (isFollow : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: otherUserId, notificationId: nil) , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                self?.delegate?.updateModelForFollowOrFollowing(value: isFollow == "1" , indexPath: self?.indexPath)
                
                // Post Notification to refresh Slide Screen Data
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: (^self?.isFromDiscover ? ["isDiscoverPlayer" : true] : nil))

                NotificationCenter.default.post(name: Notification.Name(rawValue: NotificationNames.playerFollowUnfollow.get()) , object: nil , userInfo: nil)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }
    
    func enableInteraction(enable:Bool){
        
        if let vc = ((((UIApplication.shared.delegate as? AppDelegate)?.window?.rootViewController as? UINavigationController)?.viewControllers.first as? LMRootViewController)){
            
            vc.view.isUserInteractionEnabled = enable
        }
        
    }
    
    //MARK: - Api userProfile
    func apiUserProfileData () {
        
//        let saveotherUserId = UserDefaults.standard.value(forKey: "SaveotherUserId") as? String
//        self.otherUserId = saveotherUserId
        
        let saveotherUserId = UserDefaults.standard.value(forKey: "SaveotherUserId") as? String
        if self.otherUserId != ^UserSingleton.shared.loggedInUser?.data?._id{
            self.otherUserId = saveotherUserId
        }else{
            self.otherUserId = ^UserSingleton.shared.loggedInUser?.data?._id
        }
        
       // enableInteraction(enable: false)
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: HomeEndPoint.userProfileData(playerId: otherUserId ,offset: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                self?.viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0.35)
                
                self?.isLoaderNeeded = false
                
                guard let responses = responseValue  as? Profilemodel else {return}
                
                self?.profileModel = responses
                
//                if (^self?.isMyprofile){
                UserSingleton.shared.framesSequence = responses.data?.frames ?? []
//                }
                // Sonu:- Set Profile Shield Type
                switch responses.data?.info?.shield {
                case 1:
                    self?.journeyType = .Amateur
                    break
                case 2:
                    self?.journeyType = .KeyPlayer
                    break
                case 3:
                    self?.journeyType = .Pro
                    break
                case 4:
                    self?.journeyType = .WorldClass
                    break
                case 5:
                    self?.journeyType = .Legend
                    break
                case 6:
                    self?.journeyType = .GOAT
                    break
                default:
                    self?.journeyType = .None
                }
//                self?.loadPopups(profileData: responses.data) uncomment to run achievement shields achieved
                
                self?.setShieldData()
                self?.updateEditInfo()
                
            //    self?.viewHeader.isHidden = false
//                self?.profilePostViewController.view.isHidden  = false
//                self?.profileStatsViewController.view.isHidden = false
//                self?.profileDashboardViewController.view.isHidden = false
//                self?.profileInfoViewController.view.isHidden = false
                
              //  self?.profileAchievementsViewController.view.isHidden = false // Sonu
              
            //    self?.segmentedPager.segmentedControl.isHidden = false
                
                self?.setUpHeaderViewProperty(profileData : responses.data)
//                self?.viewHeader.isHidden = false
//                self?.viewBlockView.alpha = 0
                
                if (responses.data?.packageEnum == .goat || responses.data?.packageEnum == .organizer){
                    
                    self?.grintaCardView?.imgVerified?.image = (responses.data?.packageEnum == .goat || responses.data?.packageEnum == .organizer) ? UIImage(named: "organizer_verification_badge") : UIImage(named: "ic_verified")
                    self?.grintaCardView?.imgVerified?.isHidden = false
                    
                }else{
                    
                    self?.grintaCardView?.imgVerified?.isHidden = !(^responses.data?.stats?.grintaVerified)
                    
                }
                
//                self?.grintaClubCardView?.imgVerified?.isHidden = !(^responses.data?.stats?.grintaVerified)
                
                let isMe = self?.profileModel?.data?._id == ^UserSingleton.shared.loggedInUser?.data?._id
                if isMe == true{
                    if self?.firstMenu == true{
                        self?.firstMenu = false
                        self?.profileMenuView?.isHidden = false
                    }else{
                        self?.profileMenuView?.isHidden = true
                    }
                }else{
                    self?.profileMenuView?.isHidden = true
                }
                
                self?.updateProfileDataInOtherTabs(profileData: responses)
                self?.statsBtnCollection?.forEach({ btn in
                    
                    let isMe = self?.profileModel?.data?._id == ^UserSingleton.shared.loggedInUser?.data?._id
                    
                    if isMe == true{
                        
                        self?.lblPostText?.text = "PostsMeProfile".localized
                        self?.lblFollowersText?.text = "followersMe".localized
                        self?.lblFollowingText?.text = "followingMe".localized
                        self?.lblViewsText?.text = "ViewsMe".localized
                        
                        
                        self?.lblGetToKnowMeText?.text = "Get to Know Me".localized
                        self?.lblWhoiplayedTextt?.text = "Who I Played For".localized
                        
                        
                        if btn.tag == 0{
                            if !(^UserSingleton.shared.menuModal?.dataEnter){
                                btn.setTitle("Performance".localized, for: .normal)
                            }else{
                                btn.setTitle("Stats".localized, for: .normal)
                            }
                        }else if btn.tag == 1{
                            btn.setTitle("PostsProfileMe".localized, for: .normal)
                        }else if btn.tag == 2{
                         //   btn.isHidden = false
                            btn.setTitle("Dashboard".localized, for: .normal)
                        }
                    }else{
                        self?.lblPostText?.text = "PostsProfile".localized
//                        self?.lblFollowersText?.text = "followersOther".localized
//                        self?.lblFollowingText?.text = "followingOther".localized
                        
                        self?.lblFollowersText?.text = "followersMe".localized
                        self?.lblFollowingText?.text = "followingMe".localized
                        
                        self?.lblGetToKnowMeText?.text = "Get to Know Me Other".localized
                        self?.lblWhoiplayedTextt?.text = "Who I Played For Other".localized
                        
                        if btn.tag == 0{
                            btn.setTitle("StatsOther".localized, for: .normal)
                        }else if btn.tag == 1{
                            btn.setTitle("PostsProfileOther".localized, for: .normal)
                        }else if btn.tag == 2{
                            //btn.isHidden = false
                            btn.setTitle("DashboardOther".localized, for: .normal)
                        }
                    }
                })
                
                if self?.clubPredict == true {
                    self?.profileMenuView?.isHidden = true
                }
                

                self?.updateSkills()
                if (responses.data?.feeds) != nil {

                   // self?.profileAchievementsViewController.playerId = self?.otherUserId ?? "" // Sonu
                }
                
               // self?.profilePostViewController.userId = self?.otherUserId
                if (^self?.isFirstTime){
                 //   self?.profilePostViewController.firstLoad()
                }
                
                if let imageUrl = self?.profileModel?.data?.profilePicUrl?.original {
                  //  self.imageViewClub.updateProfileImage(imageUrl)
        //            self.imageViewUserProfile.updateProfileImage(imageUrl)
                    self?.imageViewUserProfile?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: self?.profileModel?.data?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
                    
                } else {
                    
                  //  self.imageViewClub.image = #imageLiteral(resourceName: "ic_place_holder")
                    self?.imageViewUserProfile?.image = self?.profileModel?.data?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                }
                
                if ^self?.isSetPagerRequired && !(^self?.isFromTryout) && ^self?.scrollToAchievemnt == false && ^self?.profileData?.tvAccount == false && ^self?.profileData?.clubAccount == false{//if ^self?.isSetPagerRequired && !(^self?.isFromTryout) && ^self?.scrollToAchievemnt == false && self?.isFromHome == false && ^self?.profileData?.tvAccount == false{
                    
                    self?.isSetPagerRequired = false
                    
                   // self?.scrollToStats()
                    
                }
                
                guard let weakSelf = self else {
                    return
                }
                if (weakSelf.isMyprofile){
                    
                    if weakSelf.comeFromTab == false{
                        weakSelf.stackViewSettingEdit?.isHidden = true
                        weakSelf.viewBack?.isHidden = false
                        weakSelf.lblViews?.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
                    }else{
                        weakSelf.stackViewSettingEdit?.isHidden = false
                        weakSelf.viewBack?.isHidden = true
                        weakSelf.lblViews?.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
                    }
                    weakSelf.btnEditProfileInfo?.isHidden = true
                    weakSelf.editProfileIconBtn?.isHidden = false
                    weakSelf.btnEditViewHeight?.constant = 0
                    weakSelf.btnEditWhoIPlayedFor?.isHidden = false
                    
                    weakSelf.lblOtherUsername?.isHidden = true
                    weakSelf.btnShareProfile?.isHidden = false
                    
                    weakSelf.viewOtherFollow?.isHidden = true
                    weakSelf.viewOtherTopConstraint?.constant = 0
                    weakSelf.viewOtherFollowHeightConstraint?.constant = 0
                    
                }else{
                    weakSelf.viewGrantifyPlus?.isHidden = true
                    weakSelf.viewCoin?.isHidden = true
                    weakSelf.stackViewSettingEdit?.isHidden = true
                    weakSelf.viewBack?.isHidden = false
                    weakSelf.lblViews?.superview?.isHidden = true
                    weakSelf.btnEditProfileInfo?.isHidden = true
                    weakSelf.editProfileIconBtn?.isHidden = true
                    weakSelf.btnEditViewHeight?.constant = 0
                    weakSelf.btnEditWhoIPlayedFor?.isHidden = true
                    weakSelf.isEditInfoEnabled = false
                    weakSelf.lblOtherUsername?.isHidden = true
                    weakSelf.btnShareProfile?.isHidden = false
                    weakSelf.lblOtherUsername?.text = responses.data?.userName
                    weakSelf.viewOtherFollow?.isHidden = false
                    weakSelf.viewOtherTopConstraint?.constant = 16
                    weakSelf.viewOtherFollowHeightConstraint?.constant = 40
                }
                
//                if (^self?.isScrollToOrganizerSpiderChart){
//                    
//                    self?.scrollToStats(offset: 200)
//                }
//                
                
//                if ^self?.scrollToAchievemnt{
//                    self?.scrollToAcheivement()
//                }
                
                
//                ez.runThisAfterDelay(seconds: 1) {
//                    self?.enableInteraction(enable: true)
//                }
                
//                if (^self?.isOpenMissingSkillsPopup){
//                    self?.isOpenMissingSkillsPopup = false
//                    
//                    if !(^UserSingleton.shared.menuModal?.dataEnter){
//                        self?.onClickNotSet()
//                    }
//                    
//                }
                
                self?.isFirstTime = false
                
                self?.viewBg123?.isHidden = true
                
            case.failure(let str, let msg):
                self?.viewBg123?.isHidden = true
             //   self?.enableInteraction(enable: true)
                if msg == "403" {
                   // self?.hideProfile()
//                    self?.stackViewSettingEdit?.isHidden = true
//                    self?.lblViews?.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
                 //   self?.viewBack.isHidden = false
                    
                    self?.viewBackBlock?.isHidden = false
                    self?.viewBg123?.isHidden = false
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                } else {
                  //  self?.hideProfile()
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
                
               // self?.view.isHidden = false
            }
            }, loader: false)
    }
    
    func loadPopups(profileData: ProfileData?) {
        if profileData?.info?.latestAchievement != nil || (profileData?.info?.latestAchievement?.title != nil && profileData?.info?.latestAchievement?.title != "") {
            let vc2 = StoryboardScene.SideMenu.categoryChangedPopupVC.instantiate()
            vc2.profileData = profileData
//            vc2.isModalInPresentation = true
            vc2.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.present(vc2, animated: false, completion: nil)
        }
        
        if profileData?.info?.latestShield != nil || (profileData?.info?.latestShield?.title != nil && profileData?.info?.latestShield?.title != "") {
            let vc = StoryboardScene.SideMenu.playerShieldChangedPopupVC.instantiate()
            vc.profileData = profileData
            vc.imgVerified = ^grintaCardView?.imgVerified?.isHidden
            vc.journeyType = self.journeyType
//            vc.isModalInPresentation = true
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.present(vc, animated: false, completion: nil)
            
        }
    }
    
    func updateSkills() {
        let obj = profileData?.stats
        
        grintaCardView?.lblSkillSpeed?.text = [(Double(^obj?.speed) ?? 0.0).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        grintaCardView?.lblSkillShooting?.text = [(Double(^obj?.shooting) ?? 0.0).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        grintaCardView?.lblSkillDribbling?.text = [(Double(^obj?.dribbling) ?? 0.0).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        grintaCardView?.lblSkillPassing?.text = [(Double(^obj?.passing) ?? 0.0).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        grintaCardView?.lblSkillStamina?.text = [(Double(^obj?.stamina) ?? 0.0).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        grintaCardView?.lblSkillGrinta?.text = [(Double(^obj?.attitude) ?? 0.0).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        grintaCardView?.lblSkillDefending?.text = [(Double(^obj?.defence) ?? 0.0).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        grintaCardView?.lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ?? 0.0).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^profileData?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            grintaCardView?.lblSkillDribbling?.text = grintaCardView?.lblSkillDefending?.text
            grintaCardView?.lblSkillShooting?.text = grintaCardView?.lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            grintaCardView?.lblSkillDribbling?.text = isDefend ? grintaCardView?.lblSkillDefending?.text : grintaCardView?.lblSkillGoalKeeping?.text
        }
    }
    
    func hideProfile() {
        
        ez.runThisInMainThread { [weak self] in
            
            self?.imageViewCoverPic?.isHidden = true
            self?.imageViewCoverPic?.backgroundColor = UIColor.white
            self?.viewBlockView.alpha = 1
            if let blockView = self?.viewBlockView{
                self?.view.bringSubviewToFront(blockView)
            }
            if let btnBack = self?.btnBack{
                self?.view.bringSubviewToFront(btnBack)
            }
                
        }
    }
    
    //MARK: - Enlarge Images
    func enlargeImage(image : URL? , refernceView : UIView) {
        
        //MARK:- Enlarge Image
        var arrImages = [INSPhotoViewable]()
        guard let imgUrl = image else { return }
        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: nil)
        arrImages.append(img)
        
        
        let currentPhoto = arrImages[0]
        let galleryPreview = INSPhotosViewController(photos:arrImages, initialPhoto: currentPhoto, referenceView: refernceView)
        
        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }
        
        if ez.topMostVC != galleryPreview {
        }
    }
    
    ///MARK:- TO Start Chat with other user
    func initiateChat(_ userId : String ,_  name : String ,_ profilePicURL : String? , _ delegate : DelegateMsgRead? = nil , _ indexPath :  IndexPath? = nil) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.delegate = delegate
        vc.indexPath = indexPath
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        ez.topMostVC?.pushVC(vc)
    }
    
    
    //MARK: - Enlarge Image
    @IBAction func actionShowFullSizeImage(_ sender: UIButton) {
        
        switch sender.tag {
        case 1:
            if  let coverPicOrigUrl = profileData?.coverPic?.original {
                enlargeImage(image : URL(string : coverPicOrigUrl) , refernceView : sender)
            }
            
        case 2 :
            if  let picOrigUrl = profileData?.profilePicUrl?.original {
                enlargeImage(image : URL(string : picOrigUrl) , refernceView : sender)
            }
        default : break
        }
    }
    
    @IBAction func actionInvite(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.DiscoverPlayer.gameListViewController.instantiate()
        vc.playerId = ^otherUserId
        
        
        
        pushVC(vc)
    }
    
    @IBAction func actionSendMsg(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
//        if ((^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && UserSingleton.shared.isGrintafyPlusAvail && ^profileData?.clubAccount){
//
//            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
//            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.chat_club
//            ez.topMostVC?.present(vc, animated: false)
//            return
//        }
        
        
        initiateChat(^otherUserId, ^profileData?.fullName, ^profileData?.profilePicUrl?.original)
    }
    
    @IBAction func actionShareProfile(_ sender: UIButton) {
        
        //        if Utility.shared.guestLogin() {
        //            Utility.shared.showGuestLoginPopUp()
        //            return
        //        }
        
        sender.ownExclusiveTouch()
        
        self.handleShare()
    }
    
    // MARK: - Btn's Action
    @IBAction func actionBtnMore(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: [(L102Language.isRTL ? "حجب" : "Block"), ^self.profileData?.noPushGame ? (L102Language.isRTL ? "تفعيل تنبيهات التمارين" : "Enable Game Notifications".localized) : (L102Language.isRTL ? "ايقاف تنبيهات التمارين" : "Disable Game Notifications".localized)]) { [unowned self] (str) in
            
            if str == (L102Language.isRTL ? "حجب" :"Block".localized) {
                self.blockUser()
            }
            else if str == (L102Language.isRTL ? "ايقاف تنبيهات التمارين" :"Disable Game Notifications".localized) || str == (L102Language.isRTL ? "تفعيل تنبيهات التمارين" :"Enable Game Notifications".localized){
                self.changeGameNotificationSetting()
            }

        }
    }
    
    
    @IBAction func actionFollow(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
       
        
        sender.ownExclusiveTouch()
        
        guard let followerCount = self.followerCount else {return}
        
        if(self.isFollowing == true) {
            
            if (^profileData?.userName == "grintafy" || ^profileData?.userName == "grintafysupport"){
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot unfollow this account".localized, type: .info)
                return
            }
            
            UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToUnfollow".localized, buttonText: "buttonTitle.unfollow".localized) {
                
                self.btnProperty(isFollow : false)
                self.apiFollow(isFollow: "0")
                self.setFollowerCount(count: followerCount - 1)
                self.isFollowing = false
            }
            
        } else {
            self.isFollowing = true
            self.btnProperty(isFollow : true)
            self.apiFollow(isFollow: "1")
            self.setFollowerCount(count: followerCount + 1)
        }
        
    }
    
    @IBAction func actionBack(_ sender: Any) {
        
        
        updateInfoKnowMe.updateKnowMe = true
        
        if isFromTryout{
            
            blockReloadData?()
            
        }
        
        if isMyprofile && !isFromTryout {
            
            self.sideBarController?.showMenuViewController(in: L102Language.currentAppleLanguage() == "en" || L102Language.currentAppleLanguage().lowercased().contains("es") ? .left : .right)
            popVC()
        } else {
            
            popVC()
        }
    }
    
    @IBAction func notificationBtnAction(_ sender: Any) {
        
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let controller = UIAlertController(title: nil, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        
        let action1 = UIAlertAction(title: ^self.profileData?.followFeedOf ? "Turn Off Post Notifications".localized : "Turn On Post Notifications".localized , style: .default, handler: { [weak self] (action) -> Void in
            self?.followUpAPi(flag: .feed, value: !(^self?.profileData?.followFeedOf))
            self?.profileData?.followFeedOf = !(^self?.profileData?.followFeedOf)
        })
        controller.addAction(action1)
        
       /* let action2 = UIAlertAction(title: ^self.profileData?.followJoiningOf ? "Turn Off Live Game Notifications".localized : "Turn On Live Game Notifications".localized , style: .default, handler: {[weak self] (action) -> Void in
            self?.followUpAPi(flag: .game, value: !(^self?.profileData?.followJoiningOf))
            self?.profileData?.followJoiningOf = !(^self?.profileData?.followJoiningOf)
        })
        if GLiveConstants.isGliveEnabled {
            controller.addAction(action2)
        }*/
        
        let action3 = UIAlertAction(title: ^self.profileData?.followJoiner ? "Turn Off Game Join Notifications".localized : "Turn On Game Join Notifications".localized , style: .default, handler: {[weak self] (action) -> Void in
            self?.followUpAPi(flag: .joiner, value: !(^self?.profileData?.followJoiner))
             self?.profileData?.followJoiner = !(^self?.profileData?.followJoiner)
        })
        controller.addAction(action3)
        
        let action4 = UIAlertAction(title: ^self.profileData?.followCreator ? "Turn Off Game Organized Notifications".localized : "Turn On Game Organized Notifications".localized , style: .default, handler: {[weak self] (action) -> Void in
            self?.followUpAPi(flag: .creator, value: !(^self?.profileData?.followCreator))
            self?.profileData?.followCreator = !(^self?.profileData?.followCreator)
        })
        controller.addAction(action4)
        
        let cancel = UIAlertAction(title: "buttonTitle.cancel".localized , style: UIAlertAction.Style.cancel) { (button) -> Void in}
        controller.addAction(cancel)
        
        ez.topMostVC?.present(controller, animated: true) { () -> Void in
            
        }
    }
    
    @IBAction func editProfileAction(_ sender: Any) {
        UserDefaults.standard.set(true, forKey: "PostProfileScreens")
        UserDefaults.standard.synchronize()
        DispatchQueue.main.async{
            let vc = StoryboardScene.SideMenu.editProfileViewController.instantiate()
            vc.delegate = self
            self.pushVC(vc)
        }
    }
    
    func followUpAPi(flag: FollowFlagType, value: Bool) {
        APIManager.shared.request(with: NotificationEndPoint.followUp(userId: ^otherUserId, flag: flag.rawValue, status: value ? "true" : "false"), completion: { [weak self] (response) in
            
            self?.handleFollowUpResponse(response: response, flag: flag, value: value)
            
            }, loader: true)
    }
    
    func handleFollowUpResponse(response: Response, flag: FollowFlagType, value: Bool) {
        
        switch response {
        case .success(_):
            
            self.handleChatAndNotificationButton(profileData: profileData)
            
            /*
            if (profileData?.followFeedOf ?? false) || (profileData?.followJoiner ?? false) || profileData?.followCreator ?? false  {
                
                let color = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? ((journeyType == .Amateur) ? (^self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))) : journeyType.getBallColor()) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
                
                btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
                btnEnableNotifications.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//UIColor.black
                btnEnableNotifications.backgroundColor = UIColor(hexString: "#202020")
                btnEnableNotifications.borderColor = ((journeyType == .Amateur) ? (^self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))) : journeyType.getBallColor())//UIColor(hexString: "#202020")
            }else {
                
                btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
                btnEnableNotifications.tintColor = UIColor.darkGray
                btnEnableNotifications.backgroundColor = UIColor(hexString: "#202020")
                btnEnableNotifications.borderColor = UIColor.darkGray
            }
            */
            
//            if !(profileData?.followFeedOf ?? false) || !(profileData?.followJoiner ?? false) || !(profileData?.followCreator ?? false) {
//                btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile_active_new") , for: .normal)
//            }else {
//                btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile_active_new") , for: .normal)
//            }

            if flag == .feed {
                profileData?.followFeedOf = value
                Alerts.shared.show(alert: Alert.success.getLocalised() , message: value ? "Post Notifications On".localized : "Post Notifications Off".localized, type: .info)
                
            } else if flag == .game {
                profileData?.followJoiningOf = value
                Alerts.shared.show(alert: Alert.success.getLocalised() , message: value ? "Live Game Notifications On".localized : "Live Game Notifications Off".localized, type: .info)
                
            }  else if flag == .joiner {
                profileData?.followJoiner = value
                Alerts.shared.show(alert: Alert.success.getLocalised() , message: value ? "Join Game Notifications On".localized : "Join Game Notifications Off".localized, type: .info)
                
            }  else if flag == .noPush {
                profileData?.noPushGame = value
                Alerts.shared.show(alert: Alert.success.getLocalised() , message: value ? "Game Invite Notify Off".localized : "Game Invite Notify On".localized, type: .info)
                  
            } else {
                profileData?.followCreator = value
                Alerts.shared.show(alert: Alert.success.getLocalised() , message: value ? "Game Organized Notifications On".localized : "Game Organized Notifications Off".localized, type: .info)
            }
            
        case .failure(let str, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    @IBAction func btnEyesClicked(_ sender: UIButton) {
    }
    
    @IBAction func btnOtherActivityDownloadClick(_ sender: UIButton) {
        
    }
    
}


extension ProfileNewViewController {
    
    func blockUser () {
        
        let message = L102Language.isRTL ? "متاكد من حجب اللاعب؟" : "Are you sure you want to block this user?".localized
        
        UtilityFunctions.show(alert: "Confirm".localized , message: message, buttonText: L102Language.isRTL ? "حجب" :"Block".localized) { [unowned self] in
            self.apiBlockUser()
        }
    }
    
    func changeGameNotificationSetting() {
        let message =  ^self.profileData?.noPushGame ? (L102Language.isRTL ? "هل أنت متأكد من تفعيل تنبيهات التمارين لهذا اللاعب؟" : "Are you sure you want to enable game notifications for this player?".localized) : (L102Language.isRTL ? "هل أنت متأكد من ايقاف تنبيهات التمارين  لهذا اللاعب؟" : "Are you sure you want to disable game notifications for this player?".localized)
        
        UtilityFunctions.show(alert: "Confirm".localized , message: message, buttonText: L102Language.isRTL ? "نعم" :"Yes".localized) { [unowned self] in
            self.followUpAPi(flag: .noPush, value: !(^self.profileData?.noPushGame))
        }
    }
    
    //MARK: - Block User
    func apiBlockUser() {
        APIManager.shared.request(with: GameEndPoint.blockPlayer(playerId : otherUserId , isBlock : "true") , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)

                guard let dictRes = responseValue as? NSDictionary else { return }
                if let dict = dictRes["data"] as? Dictionary<AnyHashable, Any> {
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message: ^(dict["customMessage"] as? String), type: .info)
                }
                
                self?.popVC()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: true)
    }
}

extension ProfileNewViewController {
    
    //MARK: - BranchIO Func
    func CreateBranchIOLink(type: String , id : String , txt : String,imageUrl:String? = nil) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        branchUniversalObject.imageUrl = imageUrl
        branchUniversalObject.contentDescription =  "Checkout this link".localized
        //branchUniversalObject.addMetadataKey("type", value: type)
        //branchUniversalObject.addMetadataKey("productId", value: id)
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
        
        //        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        //
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                // Sonu:- Check Type to call share API
                switch type {
                case DeeplinkType.appShare.rawValue, DeeplinkType.userProfileShare.rawValue :
                    self?.apiShare(type: ShareType.AppShare.rawValue)
                    
                case DeeplinkType.feedPage.rawValue, DeeplinkType.postShared.rawValue :
                    self?.apiShare(type: ShareType.FeedShare.rawValue)
                    
                case DeeplinkType.gameShared.rawValue :
                    self?.apiShare(type: ShareType.GameShare.rawValue)
                    
                default:
                    break
                }
                
                var isTxtNeeded = txt != "" ? txt + "\n" : ""
                self?.openShareSheet2(url : isTxtNeeded + url!)
                isTxtNeeded = ""
            }
        }
    }
    
    func openShareSheet2(url : String) {
        
        
        //set up activity view controller
        //                var feedToShare: [Any] = [url]
        //                let view = grintaCardView?.superview
        //
        //
        //                // create an NSData object from myView
        //                let archive = NSKeyedArchiver.archivedData(withRootObject: view)
        //
        //                // create a clone by unarchiving the NSData
        //                let myViewCopy = NSKeyedUnarchiver.unarchiveObject(with: archive) as? UIView
        //
        //
        //                if let img = view?.captureImage()  {
        //
        //                    let myView = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 350))
        //                    myView.backgroundColor = .white
        //
        //                    let imageView = UIImageView.init(x: 0, y: 0, w: 300, h: 350)
        //                    imageView.backgroundColor = .white
        //                    imageView.image = img
        //                    imageView.center = myView.center
        //                    myView.addSubview(/imageView)
        //                    if let imgCOn = myView.captureImage(){
        //                        feedToShare.append(imgCOn)
        //                    }
        //                }
        
        
        var feedToShare: [Any] = []
        
        if ^profileData?.clubAccount{
            
//            if let img = grintaClubCardView?.superview?.captureImage() {
//                feedToShare.append(img)
//            }
            
            if (^profileData?.grintafyPlus && ^profileData?.frame != "gold"){
                
                if let img = viewPremiumShields.subviews.first?.captureImage(){
                    feedToShare.append(img)
                }
                
            }else{
                
                if let img = grintaCardView?.superview?.captureImage(){
                    feedToShare.append(img)
                }
                
            }
            
        }else{
            
            if (^profileData?.grintafyPlus && ^profileData?.frame != "gold"){
                
                if let img = viewPremiumShields.subviews.first?.captureImage(){
                    feedToShare.append(img)
                }
                
            }else{
                
                if let img = grintaCardView?.superview?.captureImage(){
                    feedToShare.append(img)
                }
                
            }
//
//            if let img = grintaCardView?.superview?.captureImage() {
//                feedToShare.append(img)
//            }
        }
        
        feedToShare.append(url)
        
        let activityViewController = UIActivityViewController(activityItems: feedToShare , applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = self.view // so that iPads won't crash
        
        // exclude some activity types from the list (optional)
        activityViewController.excludedActivityTypes = [UIActivity.ActivityType.airDrop, UIActivity.ActivityType.postToFacebook]
        
        ez.runThisInMainThread {
            // present the view controller
            ez.topMostVC?.present(activityViewController, animated: true, completion: nil)
        }
    }
    
//    //MARK:- API Share // Sonu
//    func apiShare(type: String) {
//
//        APIManager.shared.request(with: LoginEndpoint.updateShares(type: type), completion:  { [weak self] (response) in
//
//            switch response {
//            case .success(let responseValue):
//                print(responseValue)
//
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: /str, type: .info)
//            }
//
//        }, loader: false)
//    }
}

extension ProfileNewViewController{
    
    func configurePercentLeftCollectionView(arr: [Any]){
        
    /*    collectionViewPercentage.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight

        if let layout = collectionViewPercentage.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = CGSize(width: 1.0, height: 1.0)
            layout.scrollDirection = .horizontal
            layout.sectionInset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
            layout.minimumLineSpacing = 12
            layout.minimumInteritemSpacing = 12
        }
        
        
        let width = ((UIScreen.main.bounds.width - 48)/2)
        
        dataSourcePercentageLeftCollectionView = CollectionViewDataSource.init(items: arr , collectionView: collectionViewPercentage, cellIdentifier: CellIdentifiers.HashTagCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 32, cellWidth: width, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            
            let cell = cell as? HashTagCollectionViewCell
            cell?.lblTitle.text = (item as? LeftPercent)?.label ?? ""
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            self?.actionLeftPercentage(item: self?.profileData?.info?.leftPercent?[indexPath.row])
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
        })
        
        dataSourcePercentageLeftCollectionView?.sizeForItemAt = { (indexPath)-> CGSize in
            
            
            let cell = self.collectionViewPercentage.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.HashTagCollectionViewCell.rawValue, for: indexPath) as? HashTagCollectionViewCell
            
            let size: CGSize = cell?.contentView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize) ?? CGSize.zero
            return CGSize(width: size.width + 18, height: 32)
            
            
        }
        
        self.collectionViewPercentage?.dataSource = dataSourcePercentageLeftCollectionView
        self.collectionViewPercentage?.delegate   = dataSourcePercentageLeftCollectionView
        self.collectionViewPercentage.reloadData()*/
        
        
//        ez.runThisAfterDelay(seconds: 0.2) {
//            let offsetX6: CGFloat = (/self.collectionViewPercentage?.contentSize.width)
//            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
//
//            if L102Language.isRTL{
//
//                self.collectionViewPercentage?.setContentOffset(CGPoint.init(x: offsetX6, y: 0), animated: true)
//
//            }else{
//
//                self.collectionViewPercentage?.setContentOffset(CGPoint.zero, animated: true)
//
//            }
//        }
        
        
        
    }
    
    func scrollInfoToTop(){
        
        let count = ^profileData?.tvAccount && ^profileData?.clubAccount ? 1 : ^UserSingleton.shared.loggedInUser?.data?.clubAccount ? 3 : 4
        let index = L102Language.isRTL ? count : 0
        
      //  self.segmentedPager.pager.showPage(at: index, animated: false)

        self.view.subviews.forEach { (view) in
            
            if view.isKind(of: MXScrollView.self){
                (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
            }
            
        }
    }
    
//    func scrollPagerViewToTop(){
//
//        self.view.subviews.forEach { (view) in
//            
//            if view.isKind(of: MXScrollView.self){
//                (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
//            }
//            
//        }
//    }
    
    func actionLeftPercentage(item:LeftPercent?){
        
        let type = ENUM_LEFT_PERCENTAGE(rawValue: item?.type ?? 1) ?? .bio
        
        switch type {
        
        case .bio:
                        
            scrollInfoToTop()
            
            ez.runThisAfterDelay(seconds: 0.5) { [weak self] in
                self?.profileInfoViewController.addBio()
            }
            
            break
            
        case .brand:
            
            scrollInfoToTop()

            self.profileInfoViewController.addBrand()
            
            break
        case .club:
            
            scrollInfoToTop()

            self.profileInfoViewController.addClub()

        case .foot:
            
            scrollInfoToTop()
            
        case .height:
            
            scrollInfoToTop()
            
            ez.runThisAfterDelay(seconds: 0.5) { [weak self] in

                self?.profileInfoViewController.addHeight()
            }
            
        case .jersey:
            
            scrollInfoToTop()
            
            ez.runThisAfterDelay(seconds: 0.5) { [weak self] in

                self?.profileInfoViewController.addJersey()
            }
            
        case .phone:
            
            self.showPhonePopup()
            
        case .picture:
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.SideMenu.editProfileViewController.instantiate()
            self.pushVC(vc)
            
            break
            
        case .weight:
            
            scrollInfoToTop()
            ez.runThisAfterDelay(seconds: 0.5) { [weak self] in

                self?.profileInfoViewController.addWeight()
            }
            
        default:
            break
        }
        
    }
    
    @IBAction func profileMenuOptionsClicked(_ sender: UIButton) {
        switch sender.tag {
        case 0: // Settings Clicked
            let vc = StoryboardScene.SideMenu.settingsViewController.instantiate()
            self.pushVC(vc)
        case 1: // G+ Clicked
            pushSubscriptionVC()
        case 2: // Coins Clicked
            UserDefaults.standard.set(true, forKey: "PostProfileScreens")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
            self.pushVC(vc)
        case 3: // Activity Clicked
            pushActivityController()
        default:
            break
        }
    }
    
    @IBAction func closeProfileMenuClicked(_ sender: UIButton) {
        startScrollClose()
      //  profileMenuView.isHidden = true
        checkProfileMenuOpen = true
    }
    
    
    
    func pushActivityController(){
        let vc = StoryboardScene.Play.newGameFixturePlaydetailViewController.instantiate()
          vc.imgViewRectangle?.isHidden = false
          vc.tableViewGameDetail?.backgroundColor = UIColor.clear
          vc.backBtnShow = true
         // vc.getFixturePlayApi()
          vc.checkGame = {  value in
              ez.runThisAfterDelay(seconds: 0.1, after: { [self] in
                  if UserSingleton.isClubAccount == false{
                      if value == 0 {
                        //  self.tabBarController?.selectedIndex = 1
                          self.popVC()
                      }else{
                          if !(^UserSingleton.shared.menuModal?.dataEnter){
                              
                              // Add your desired action here
                              let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
                              vc.block = { [weak self] in
                                  let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                                  ez.topMostVC?.pushVC(vc)
                              }
                              ez.topMostVC?.pushVC(vc)
                              
                          }else{
                              let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                              ez.topMostVC?.pushVC(vc)
                          }
                      }
                  }else{
                      let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                      vc.isFromTryout = true
                      vc.modalPresentationStyle = .fullScreen
                      ez.topMostVC?.presentVC(vc)
                    //  self.pushVC(vc)
                  }
              })
          }
          self.pushVC(vc)
    }
    
    func pushSubscriptionVC(){
        if (UserSingleton.shared.isGrintafyPlus){
            
            let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubsibedViewController.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.presentVC(vc)
            
        }else{
            
            
            let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.presentVC(vc)
            
        }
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

extension ProfileNewViewController:PhoneVerificationPopupDelegate,OTPVerificationPopupDelegate{
    
    func otpVerifiedForEmail(email: String) {
        
    }
    
    func otpSent(countryCode: String, phoneNum: String, isSaudi: Bool, isSTC: Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }

    func otpVerified(countryCode:String,phoneNum:String){
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
        
        self.apiUserProfileData()

    }
    
}


extension ProfileNewViewController:EditProfileViewControllerDelegate{
    
    func editProfileViewControllerDidSave() {
        
        profilePostViewController.refreshPage()
        
    }
    
}

extension ProfileNewViewController:ProfileInfoVCDelegate{
    
    func didClickOnEditBio() {
        
     //   self.scrollPagerViewToTop()
        
    }
    
}

//MARK: - Scroll View Delegates -

extension ProfileNewViewController:UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if  scrollView == scrollViewProfile {
            print("scrollview content y",scrollView.contentOffset.y)
            //   print("topButtonView content y",self.topButtonView.frame.origin.y)
            //   print("bannerView content y",self.bannerView.frame.origin.y)
            
//            let dashScreen = UserDefaults.standard.value(forKey: "DashScreen") as? Bool
//            
//            if dashScreen == true {
//                scrollViewProfile.isScrollEnabled = true
//            }else{
            
            if  openSeeMore == true{
                //1150
                if scrollView.contentOffset.y > 1090 + KExpectedOtherActivityViewHeight + (heightConstraintTableView?.constant ?? 0) + (otherActivityTVHeightConstraint?.constant ?? 0){ //+ (heightConstraintTableView?.constant ?? 0)
                    DispatchQueue.main.async {
                    }
                    self.animatedStatsView?.isHidden = false
                    profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = true
                   /* scrollViewProfile?.isScrollEnabled = false
                    profileStatsSegmentedVC?.profileStatsVC?.scrollViewStats.isScrollEnabled = true
                    profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = true
                    if isMyprofile == true {
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewDash.isScrollEnabled = true
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewSubscription.isScrollEnabled = true
                    }*/
                    //   self.whatOnCV.contentOffset = self.orangeMenuTopCV.contentOffset
                    
                    //                self.whatOnCV.scrollToItem(at: IndexPath(item: 0, section: 0), at: .right, animated: true)
                    //                self.orangeMenuTopCV.scrollToItem(at: IndexPath(item: 0, section: 0), at: .right, animated: true)
                }else{
                    self.animatedStatsView?.isHidden = true
                    scrollViewProfile?.isScrollEnabled = true
                    profileStatsSegmentedVC?.profileStatsVC?.scrollViewStats.isScrollEnabled = false
                    profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = false
                  //  if isMyprofile == true {
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewDash.isScrollEnabled = false
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewSubscription.isScrollEnabled = false
                   // }
                }
            }else{
                if scrollView.contentOffset.y > 598 {
                    self.animatedStatsView?.isHidden = false
                    
                    profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = true

                    
//                    DispatchQueue.main.async {
//                    }
                 /*   scrollViewProfile.isScrollEnabled = false
                    profileStatsSegmentedVC?.profileStatsVC?.scrollViewStats.isScrollEnabled = true
                    profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = true
                    if isMyprofile == true {
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewDash.isScrollEnabled = true
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewSubscription.isScrollEnabled = true
                    }*/
                    //   self.whatOnCV.contentOffset = self.orangeMenuTopCV.contentOffset
                    
                    //                self.whatOnCV.scrollToItem(at: IndexPath(item: 0, section: 0), at: .right, animated: true)
                    //                self.orangeMenuTopCV.scrollToItem(at: IndexPath(item: 0, section: 0), at: .right, animated: true)
                }else{
                    self.animatedStatsView?.isHidden = true
                    scrollViewProfile.isScrollEnabled = true
                    profileStatsSegmentedVC?.profileStatsVC?.scrollViewStats.isScrollEnabled = false
                    profileStatsSegmentedVC?.profilePostVC?.collectionViewPost.isScrollEnabled = false
                  //  if isMyprofile == true {
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewDash.isScrollEnabled = false
                        profileStatsSegmentedVC?.profileDashboardVC?.scrollViewSubscription.isScrollEnabled = false
                  //  }
                }
            }
            
      //  }
            
            
            if(scrollView.contentOffset.y > 0) {
                let percent:CGFloat = (scrollView.contentOffset.y / 75)
                //   self.imageView.alpha = percent;
                
//                let minusPercentage:CGFloat = 1 - percent
//                print("alpha percentage",percent)
//                print("alpha minusPercentage",minusPercentage)
//                let percent1:CGFloat = (scrollView.contentOffset.y / 15)
//             
//                
//                let percent2:CGFloat = (scrollView.contentOffset.y / 35)
//                let minusPercentage2:CGFloat = 1 - percent2
                
            } else {
                
            }
            
            
            

            if scrollView.contentOffset.y > 7{
//                self.rectangleTopImgHeightConstraint.constant = 100
//                self.rectAngleSquareImg.isHidden = false
//                self.btnWhatsapp.isHidden = true
                UIView.animate(withDuration: 0.3, animations: {
                    
            
               
                }) { (finished) in
                  //  self.rectangleTopImg.isHidden = true
                }

                
            }else{
             
            }
            
            
        }
        
        
    }
}

extension Notification.Name {
    static let myNotification = Notification.Name("myNotification")
    static let packageUpdate = Notification.Name("packageUpdate")
    static let battleNotification = Notification.Name("battleNotification")
    static let rushNotification = Notification.Name("rushNotification")
    static let stopPlayerNotification = Notification.Name("stopPlayerNotification")
    static let updateGameTabNotification = Notification.Name("updateGameTabNotification")
    static let updateFixtureTabNotification = Notification.Name("updateFixtureTabNotification")
    static let updateEditGameNotification = Notification.Name("updateEditGameNotification")
    static let updateEditTryoutNotification = Notification.Name("updateEditTryoutNotification")
    static let pushHighlightTabNotification = Notification.Name("pushHighlightTabNotification")
    static let pushPlayScreenNotification = Notification.Name("pushPlayScreenNotification")
    static let notifyScreenUpdateNotification = Notification.Name("notifyScreenUpdateNotification")
    static let notifyAcceptNotification = Notification.Name("notifyAcceptNotification")
    static let notifyRejectUpdateNotification = Notification.Name("notifyRejectUpdateNotification")
    static let notifyGameUpdateNotification = Notification.Name("notifyGameUpdateNotification")
    static let pushPredictionNotification = Notification.Name("pushPredictionNotification")
    static let openGameNotification = Notification.Name("openGameNotification")
    static let openLeagueNotification = Notification.Name("openLeagueNotification")
}
