//
//  ProfileViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 20/08/17.
//  Copyright © 2017 com.example. All rights reserved.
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

enum JourneyType:Int { // Player Shield Type by Sonu
    case None = 0
    case Amateur = 1
    case KeyPlayer = 2
    case Pro = 3
    case WorldClass = 4
    case Legend = 5
    case GOAT = 6
    
    func getFullImage()-> String{
        
        switch self{
            
        case .WorldClass:
            return "shield_world_class_full"
        case .Pro:
            return "shield_pro_full"
        case .Legend:
            return "shield_legend_full"
        case .KeyPlayer:
            return "shield_key_full"
        case .GOAT:
            return "shield_goat_full"
        default:
            return ""
            break
            
        }
        
    }
    
    func shieldBackground()-> String{
        
        switch self{
            
        case .WorldClass:
            return "ic_world_class_bg"
        case .Pro:
            return "ic_pro_bg"
        case .Legend:
            return "legend"
        case .KeyPlayer:
            return "ic_key_player_bg"
        case .GOAT:
            return "ic_goat_inner_background"
        default:
            return ""
            break
            
        }
        
    }
    
    func getBorderColor()-> UIColor?{
        
        switch self{
            
        case .WorldClass:
            return #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
        case .Pro:
            return #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
        case .Legend:
            return #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 1)
        case .KeyPlayer:
            return #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        case .GOAT:
            return #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
        default:
            return nil
            
        }
        
    }
    
    func centerViewColor()-> UIColor?{
        
        switch self{
            
        case .WorldClass:
            return #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
        case .Pro:
            return #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
        case .Legend:
            return #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8235766267)
        case .KeyPlayer:
            return #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164)
        case .GOAT:
            return #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
        default:
            return nil
            
        }
        
    }
    
    func getBallColor()-> UIColor?{
        
        switch self {
        
        case .KeyPlayer:
            return #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        case .Pro:
            return #colorLiteral(red: 0.904267132, green: 0.02177387976, blue: 0.04790299289, alpha: 1)
        case .WorldClass:
            return #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
        case .Legend:
            return #colorLiteral(red: 0.5000674725, green: 0.2771506906, blue: 0.1834410429, alpha: 0.8912938784)
        case .GOAT:
            return #colorLiteral(red: 0.7937453985, green: 0.2630487084, blue: 0.275916636, alpha: 1)
            
        case .Amateur:
            
            return AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        default:
            return nil
            break
        }
        
    }
    
    func getUserNameTextColor()-> UIColor?{
        
        switch self {
        
        case .KeyPlayer:
            return .lightGray
        case .Pro:
            return .lightGray
        case .WorldClass:
            return .white
        case .Legend:
            return .white
        case .GOAT:
            return #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 0.7432577055)
        default:
            return .lightGray
            break
        }
        
    }
    
    
}
extension Notification.Name {
    
    public static let refreshSlideScreenData = Notification.Name(rawValue: NotificationNames.refreshSlideScreenData.get())
}

protocol ProfileVcDelegate{
    func updateModelForFollowOrFollowing(value : Bool , indexPath : IndexPath?)
}

extension ProfileVcDelegate {
    func updateModelForFollowOrFollowing(value : Bool , indexPath : IndexPath?) {
    }
}

protocol ShareProfile {
    func shareProfile(type: String , id : String , txt : String)
}

enum ENUM_LEFT_PERCENTAGE:Int{
    case picture = 1,phone = 2,weight = 3,height = 4,foot = 5,club = 6,jersey = 7,brand = 8,bio = 9
}

class ProfileViewController: MXSegmentedPagerController , ProfilePostsViewControllerDelegate, ProfileVideosVCDelegate  {
    
    @IBOutlet weak var bottomConstraintClickHere: NSLayoutConstraint!
    @IBOutlet weak var leadingConstrainClickHere: NSLayoutConstraint!
    @IBOutlet weak var viewClickHereArabic: UIView!
    @IBOutlet weak var viewClickHere: UIView!
    @IBOutlet weak var bottomConstraintChatIcon: NSLayoutConstraint!
    @IBOutlet weak var trailingConstraintChatIcon: NSLayoutConstraint!
    @IBOutlet weak var leadingConstraintNotificationIcon: NSLayoutConstraint!
    @IBOutlet weak var viewsParent: UIStackView!
    @IBOutlet weak var viewPremiumShields: UIView!
    @IBOutlet weak var lblViews: UILabel!
    @IBOutlet weak var viewFollowFollowingSection: UIStackView!
    @IBOutlet weak var viewFollowInviteSection: UIView!
    @IBOutlet weak var heightConstraintTopHeading: NSLayoutConstraint!
    @IBOutlet weak var lblCompleteProfile: UILabel!
    @IBOutlet weak var viewPercentage: LinearProgressView!
    @IBOutlet weak var lblPercentage: UILabel!
    @IBOutlet weak var collectionViewPercentage: UICollectionView!
    
    @IBOutlet weak var viewCardView: UIView!
    @IBOutlet weak var stackViewPlayers: UIStackView!
    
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
    
    @IBOutlet weak var btnFollow: UIButton!
    ///Like RB , CF
    @IBOutlet weak var lblPositionKeys: UILabel?
    @IBOutlet weak var imageViewUserProfile: UIImageView!
    @IBOutlet weak var imageViewCoverPic: UIImageView!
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
    
    // Sonu
    @IBOutlet weak var imageViewShieldFront: UIImageView!
    @IBOutlet weak var imageViewLargeShieldBack: UIImageView!
    @IBOutlet weak var imageViewShieldBack: UIImageView!
    @IBOutlet weak var imageViewCrown: UIImageView!
    @IBOutlet weak var imageViewShieldBottomLeft: UIImageView!
    @IBOutlet weak var imageViewShieldBottomRight: UIImageView!
    @IBOutlet weak var playerCardCenterView: UIView!
    
    
    @IBOutlet weak var lblAgeGroup: UILabel!
    
    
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
    
    
    //MARK: - Property
    var journeyType: JourneyType = .Amateur // define profile shield
    
    var otherUserId : String?
    var isFollowing = false
    var profilePostViewController  =  StoryboardScene.SideMenu.profilePostsViewController.instantiate()
    var profileStatsViewController =  StoryboardScene.SideMenu.profileStatsViewController.instantiate()
    var profileDashboardViewController =  StoryboardScene.SideMenu.profileDashboardVC.instantiate()
    var profileInfoViewController  =  StoryboardScene.SideMenu.profileInfoVC.instantiate()
//    var profileVideosViewController  =  StoryboardScene.SideMenu.profileVideosVC.instantiate()
    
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
    var isFirstTime = true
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
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: ((vwInfoPopUp?.rx.backgroundColor)!))
            
            .bind({ $0.backgroundColor }, to: ((vwInfoPopUpTop?.rx.backgroundColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblwhatDoesTis.rx.textColor))

            .bind({ $0.backgroundColor }, to: ((vwInfoPopUpMonthly?.rx.backgroundColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAvgGame.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblBasedOnDAta.rx.textColor))

            .bind({ $0.backgroundColor }, to: ((vwInfoPopUpMonthly?.rx.backgroundColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAvgGame.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblBasedOnDAta.rx.textColor))

            .bind({ $0.backgroundColor }, to: ((vwInfoPopUpPerGame?.rx.backgroundColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAvgRating.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblYOuPlay.rx.textColor))

            .bind({ $0.backgroundColor }, to: ((vwInfoPopUpFavDay?.rx.backgroundColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblFavDay.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblWeTrack.rx.textColor))

            .bind({ $0.backgroundColor }, to: ((vwInfoPopUpWeek?.rx.backgroundColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblTOW.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblDoYOuPlay.rx.textColor))

            .disposed(by: self.disposeBag)


    }
    
    var getCurrentColor:UIColor{
        get{
            let color = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
            return color
        }
    }
    
    var dataSourcePercentageLeftCollectionView:CollectionViewDataSource?

    deinit {
        debugPrint("Deinit ",self.className)
    }

    
    //MARK : - ViewController LifeCycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        setTabBarIcon()
        
        setupNotifications()
        
        setUpTheme()
        
        self.initialSetUp()

        btnInvite.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white , for: .normal)
        
        btnInvite.borderColor = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
//        btnFollow.borderColor = color

        segmentedPager.parallaxHeader.view?.backgroundColor = .black
        
        segmentedPager.segmentedControl.segmentWidthStyle = .dynamic
        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 10)
            
        
        profilePostViewController.delegate = self
        
        ez.runThisAfterDelay(seconds: 0.5, queue: .main) {
            self.bgView?.addTopInsideCurveLayer()
        }
        
        //Manage text of Arabic
        playerWidthConstaint?.constant = L102Language.isRTL ? 80.0 : 50.0
        gliveWidthConstaint?.constant = L102Language.isRTL ? 80.0 : 50.0

        imageViewCoverPic.addTapGesture { (_) in
            self.enlargeImage(image: self.profileData?.coverPic?.original?.url,
                              refernceView: self.imageViewCoverPic)
        }
        imageViewUserProfile.addTapGesture { (_) in
            self.enlargeImage(image: self.profileData?.profilePicUrl?.original?.url,
                              refernceView: self.imageViewUserProfile)
        }
        heightConstraintTopHeading?.constant = 84 + UIScreen.main.safeAreaHeightTop
        topConstraintShadowView?.constant = UIScreen.main.safeAreaHeightTop
        // Do any additional setup after loading the view.
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissInfoView))
        tap.numberOfTapsRequired = 1
        self.infoView.addGestureRecognizer(tap)
        
        self.view.isHidden = false
        
        if self.isFromHome{
            btnBack.isHidden = true
        }

        
        if L102Language.isRTL {
            self.imageViewShieldFront.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewCrown.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewLargeShieldBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomLeft.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomRight.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "UPDATE_ACHIEVEMENTS"), object: nil)

        NotificationCenter.default.addObserver(self, selector: #selector(self.updateAchievements), name: NSNotification.Name(rawValue: "UPDATE_ACHIEVEMENTS"), object: nil)

        viewClickHere.addTapGesture { _ in
            
            if (Utility.shared.guestLogin()){
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .chooseACard
            ez.topMostVC?.present(vc, animated: false)
            
        }
        
        viewClickHereArabic.addTapGesture { _ in
            
            if (Utility.shared.guestLogin()){
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .chooseACard
            ez.topMostVC?.present(vc, animated: false)
            
        }
        
    }
        
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarItem.title = "Profile".localized

//        (self.tabBarController as? HomeTabBarViewController)?.stack?.isHidden = true
   
        if self.isFromHome{
            btnBack.isHidden = true
        }

        DispatchQueue.main.async { [weak self] in
            self?.apiUserProfileData()
            self?.setUpBlockView()
        }
        
        self.setShieldData()
        
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.switchToInfo), name: NSNotification.Name(rawValue: "SWITCH_TO_INFO"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.addTeam), name: NSNotification.Name(rawValue: "ADD_TEAM"), object: nil)
    
       
//        profileAchievementsViewController.updateData()
        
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
        self.tabBarItem.title = ""
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "SWITCH_TO_INFO"), object: nil)
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "ADD_TEAM"), object: nil)

    }
    
    @objc func switchToInfo(){
//        self.scrollToInfo(delay: 0.0)
        
        let indxToScroll = (L102Language.isRTL ? 4 : 0)
        //        ez.runThisAfterDelay(seconds: delay, after: {
        self.segmentedPager.pager.showPage(at: indxToScroll, animated: false)
        //        })
    }
    
    @objc func addTeam(){
        self.profileInfoViewController.btnEditWhoIPlayedForAction(UIButton())
    }
    
    @objc func updateAchievements(){
        self.profileAchievementsViewController.updateData(loaderNeeded: true, delay: 0.0)
    }
    
    func setShieldData() {
        // Sonu:- Set shield data
        grintaCardView?.lblUserName?.textColor = .lightGray // UIColor.black.withAlphaComponent(0.8)
        var color = getCurrentColor
        switch self.journeyType {
        case .Amateur:
            imageViewBgOfSkills.isHidden = false
            break
        case .KeyPlayer:
            color = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            playerCardCenterView.backgroundColor = #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164)
//            playerCardCenterView.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills.isHidden = true
        case .Pro:
            color = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
            playerCardCenterView.backgroundColor = color // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164) // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.5237050514)
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills.isHidden = true
        case .WorldClass:
            color = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
            playerCardCenterView.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills.isHidden = true
        case .Legend:
            color = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 1) // #colorLiteral(red: 0.4911762373, green: 0.3463919638, blue: 0.355595598, alpha: 0.7835509418)
            playerCardCenterView.backgroundColor = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8235766267) // color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills.isHidden = true
        case .GOAT:
            color = #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
            grintaCardView?.lblUserName?.textColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 0.7432577055)
            playerCardCenterView.backgroundColor = color
            imageViewBgOfSkills.isHidden = true
        default:
            imageViewBgOfSkills.isHidden = false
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
    
    func setTabBarIcon(){
        
       
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        if (UserSingleton.isClubAccount || UserSingleton.shared.isShowAchievements == false){
            
            let normalImageName = "profileUnSelectNewTab".localized
            let darkImageName = "profileSelectNewTab".localized
            let lightImageName = "profileSelectNewTab".localized
            self.tabBarItem.image = UIImage(named: normalImageName)
            self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
            let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
            self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
            self.tabBarItem.title = ""
            
        }else{
            let normalImageName = "profileUnSelectNewTab".localized
            let darkImageName = "profileSelectNewTab".localized
            let lightImageName = "profileSelectNewTab".localized
//            let normalImageName = "ic_achievement".localized
//            let darkImageName = "ic_achievement_dark".localized
//            let lightImageName = "ic_achievement_light".localized
            self.tabBarItem.image = UIImage(named: normalImageName)
            self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
            let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
            self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
            self.tabBarItem.title = ""
            
        }
        
      
    }
    
    func scrollToInfo(delay:Double = 1.0){
        
        if (^self.profileData?.clubAccount && ^self.profileData?.tvAccount){
            return
        }
        
        
        let indxToScroll = (L102Language.isRTL && !isFromTryout ? 3 : L102Language.isRTL && isFromTryout ? 4 : 0)
        ez.runThisAfterDelay(seconds: delay, after: { [weak self] in
            
            guard let self = self else {return}
            
            self.segmentedPager.pager.showPage(at: indxToScroll, animated: false)
        })
        
    }
    
    func scrollToAcheivement(){
        
        if (^self.profileData?.clubAccount && ^self.profileData?.tvAccount){
            return
        }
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
            self.segmentedPager.pager.showPage(at: indxToScroll, animated: true)
            self.scrollToAchievemnt = false
        }
        
        
        //        })
        
    }
    
    func scrollToStats(offset:Double? = nil){
    
        if (^profileData?.clubAccount && ^profileData?.tvAccount){
            return
        }
        
        let indxToScroll = (L102Language.isRTL ? (^profileData?.clubAccount ? 1 : 3) : 1)
        
        if isMyprofile {
            
            ez.runThisAfterDelay(seconds: 1.0, after: { [weak self] in
                
                guard let self = self else {return}
                
                self.segmentedPager.pager.showPage(at: indxToScroll, animated: true)
                
                if (offset != nil){
                    
                    ez.runThisAfterDelay(seconds: 0.5, after: { [weak self] in
                        self?.view.subviews.forEach { (view) in
                            
                            if view.isKind(of: MXScrollView.self){
                                (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: ^offset), animated: true)
                            }
                            
                        }
                    })
                }
                
            })
            
            
        } else {
            
            self.segmentedPager.pager.showPage(at: indxToScroll, animated: true)
            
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
        
        self.viewHeader.isHidden = false
        subViewFollowingFollowerButtons?.isHidden = true
        
        // handle App Ads Feature
        let adsManager = AdsManager.shared
        
        if adsManager.isShowProfileAds {
            adsManager.isShowProfileAds = false
            adsManager.apiAdvertisement(type: 3 , fieldId: nil)
        }
        
        if L102Language.isRTL {
            ratingViewPlayers.transform = CGAffineTransform(scaleX: -1, y: 1)
            ratingViewGLive.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            viewPercentage.transform = CGAffineTransform(scaleX: -1, y: 1)

        }
        
        ratingViewGLive.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        // Parallax Header
        segmentedPager.pager.backgroundColor = UIColor.black
        segmentedPager.parallaxHeader.view = viewHeader
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        
        _ = 580.0
        let height = isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount) ? (624.0) : 540
        heightHeader = 624.0//height
      
        segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
        
        //          segmentedPager.parallaxHeader.height = 535// + UIScreen.main.safeAreaHeightTop
        
        segmentedPager.parallaxHeader.contentView.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
        
        segmentedPager.parallaxHeader.mode = .topFill
        segmentedPager.parallaxHeader.minimumHeight = topBar.frame.height + UIScreen.main.safeAreaHeightTop
        segmentedPager.bounces = false
        
        segmentedPager.segmentedControl.selectionIndicatorHeight = 1.0
        segmentedPager.segmentedControl.selectionIndicatorEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: -2, right: 0)
        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
        segmentedPager.segmentedControl.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
        
        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white.withAlphaComponent(0.44) , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
        segmentedPager.segmentedControl.selectionIndicatorColor = #colorLiteral(red: 0.99, green: 0.2, blue: 0.1, alpha: 1)
        
        segmentedPager.segmentedControl.segmentWidthStyle = .dynamic
        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top:0, left: 10, bottom: 0, right: 10)
        
        segmentedPager.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) //UIColor.KoyomiColor.appDefaultBgColor
        
        gestureHandler()
        
        viewHeader.isHidden = true
        profilePostViewController.view.isHidden  = true
        profileStatsViewController.view.isHidden = true
        
        profileAchievementsViewController.view.isHidden = true // Sonu
        
        profileDashboardViewController.view.isHidden = true
        profileInfoViewController.view.isHidden = true
        profileInfoViewController.delegate = self
        
        segmentedPager.segmentedControl.isHidden = true
        
        configurePercentLeftCollectionView(arr: profileData?.info?.leftPercent ?? [])
        
        if (isMyprofile){
            lblViews.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
        }else{
            lblViews.superview?.isHidden = true
        }
        
        
    }
    
    @objc func dismissInfoView() {
        self.infoView.isHidden = true
    }
    
    @objc func userLoggedIn(){
        self.infoView.isHidden = false
        let window = UIApplication.shared.keyWindow!
        self.infoView.frame = window.frame
        self.view.addSubview(self.infoView)
    }
    
    @objc func reSetHeaderHeight(){
        topBar.backgroundColor = #colorLiteral(red: 0.168627451, green: 0.168627451, blue: 0.168627451, alpha: 1)

        if segmentedPager.parallaxHeader.height == 520.0{
            
            segmentedPager.parallaxHeader.height = topBar.frame.height + UIScreen.main.safeAreaHeightTop
        }
        else if segmentedPager.parallaxHeader.height == topBar.frame.height + UIScreen.main.safeAreaHeightTop {
            bgView?.isHidden = false
            
            segmentedPager.parallaxHeader.height = 520.0
        }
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
        
        lblFollowingCount.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            
            self.showFollowFollowersList(isfollowing : true , listCount :  self.profileData?.following ?? 0)
        }
        
        lblFollowerCount.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            
            self.showFollowFollowersList(isfollowing : false , listCount :  self.profileData?.followers ?? 0)
        }
        
        lblViews.addTapGesture { [weak self]  (gesture) in
            
            guard let self = self else {return}
            var views = ^(^self.lblViews.text).toInt()
            
            if (views == 0){
                return
            }
            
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
            
            heightHeader = 456
          
            segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
            
        }else{
            
            heightHeader = height
          
            segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
            
        }
        
        if (isMyprofile){
            lblViews.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
        }else{
            lblViews.superview?.isHidden = true
        }
        
        if (isFirstTimeApi){
            
            self.view.subviews.forEach { (view) in
                
                if view.isKind(of: MXScrollView.self){
                    (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: -1200), animated: true)
                }
                
            }
            
            isFirstTimeApi = false
        }
        
        if (^UserSingleton.shared.loggedInUser?.data?.clubAccount){
            
            lblPercentage.isHidden = true
            collectionViewPercentage.isHidden = true
            viewPercentage.isHidden = true
            lblCompleteProfile.isHidden = true
            
        }
        
        
        lblPercentage.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
        collectionViewPercentage.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
        viewPercentage.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
        lblCompleteProfile.isHidden = !(isMyprofile && !(^UserSingleton.shared.loggedInUser?.data?.clubAccount))
    
        if (isMyprofile){
            
            if ((profileData?.info?.leftPercent ?? []).isEmpty){
                lblPercentage.isHidden = true
                collectionViewPercentage.isHidden = true
                viewPercentage.isHidden = true
                lblCompleteProfile.isHidden = true
            }
            
        }
        
//        let array = [LeftPercent(label: "Age"),LeftPercent(label: "Bio"),LeftPercent(label: "Club"),LeftPercent(label: "Abcd")]
//
//        configurePercentLeftCollectionView(arr: array)
//
        configurePercentLeftCollectionView(arr: profileData?.info?.leftPercent ?? [])
        lblPercentage.text = ^profileData?.info?.profilePercent?.toString + "%"
        lblCompleteProfile.text = ^profileData?.info?.profilePercent == 100 ? "Your profile is 100% complete".localized : "Complete your profile".localized
        viewPercentage.barColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)).withAlphaComponent(0.15)
        viewPercentage.trackColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        viewPercentage.animationDuration = 0.2
        viewPercentage.progressLinear = Float(profileData?.info?.profilePercent ?? 0)
        
        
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
        
        
        if ^profileData?.clubAccount { // Hide new shields for Club
            self.grintaCardView?.imageViewShieldBack.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
//            self.grintaCardView?.viewShieldType?.isHidden = true//uncomment to run label of achievement
        }else {
            // Update shields
            self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 0.388083262)
            switch self.journeyType {
            case .Amateur:
//                self.grintaCardView?.viewShieldType?.isHidden = false//uncomment to run label of achievement
                self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
                self.grintaCardView?.imageViewShieldBack.isHidden = true
                self.imageViewShieldFront.isHidden = true
                self.imageViewShieldBack.isHidden = true
                self.imageViewLargeShieldBack.isHidden = true
                self.imageViewShieldBottomLeft.isHidden = true
                self.imageViewShieldBottomRight.isHidden = true
                self.imageViewCrown.isHidden = true
            case .KeyPlayer:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_key_player_bg")
                self.imageViewShieldFront.image = UIImage (named: "ic_fr_nosheild_key_player")
                self.imageViewShieldBack.image = UIImage (named: "ic_bg_nosheild_key_player")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewShieldBack.isHidden = false
                self.imageViewShieldFront.isHidden = false
                self.imageViewLargeShieldBack.isHidden = true
                self.imageViewShieldBottomLeft.isHidden = true
                self.imageViewShieldBottomRight.isHidden = true
                self.imageViewCrown.isHidden = true
            case .Pro:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_pro_bg")
                self.imageViewLargeShieldBack.image = UIImage (named: "ic_bg_nosheild_pro")
//                self.imageViewShieldBack.image = UIImage (named: "ic_bg_nosheild_pro")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewLargeShieldBack.isHidden = false
                self.imageViewShieldBottomLeft.isHidden = true
                self.imageViewShieldBottomRight.isHidden = true
                self.imageViewShieldBack.isHidden = true
                self.imageViewShieldFront.isHidden = true
                self.imageViewCrown.isHidden = true
            case .WorldClass:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_world_class_bg")
                self.imageViewShieldFront.image = UIImage (named: "world_class_light")
                self.imageViewLargeShieldBack.image = UIImage (named: "ic_bg_nosheild_world_class")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewLargeShieldBack.isHidden = false
                self.imageViewShieldFront.isHidden = false
                self.imageViewShieldBottomLeft.isHidden = false
                self.imageViewShieldBottomRight.isHidden = false
                self.imageViewShieldBack.isHidden = true
                self.imageViewCrown.isHidden = true
            case .Legend:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_bg_legendNew")
//                self.imageViewShieldFront.image = UIImage (named: "insideLegendDemoFront")
                self.imageViewLargeShieldBack.image = UIImage (named: "ic_bg_nosheild_legend")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewLargeShieldBack.isHidden = false
                self.imageViewShieldBottomLeft.isHidden = true
                self.imageViewShieldBottomRight.isHidden = true
                self.imageViewShieldBack.isHidden = true
                self.imageViewShieldFront.isHidden = true
                self.imageViewCrown.isHidden = true
            case .GOAT:
                self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_goat_inner_background")
                self.imageViewShieldFront.image = UIImage (named: "ic_goat_fr_nosheild")
                self.imageViewShieldBack.image = UIImage (named: "ic_goat_bg_nosheild")
                self.grintaCardView?.imageViewShieldBack.isHidden = false
                self.imageViewShieldFront.isHidden = false
                self.imageViewShieldBack.isHidden = false
                self.imageViewCrown.isHidden = false
                self.imageViewLargeShieldBack.isHidden = true
                self.imageViewShieldBottomLeft.isHidden = true
                self.imageViewShieldBottomRight.isHidden = true
            default:
                self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
                self.grintaCardView?.imageViewShieldBack.isHidden = true
                self.imageViewShieldFront.isHidden = true
                self.imageViewShieldBack.isHidden = true
                self.imageViewLargeShieldBack.isHidden = true
                self.imageViewShieldBottomLeft.isHidden = true
                self.imageViewShieldBottomRight.isHidden = true
                self.imageViewCrown.isHidden = true
//                self.grintaCardView?.viewShieldType?.isHidden = true
//                self.grintaCardView?.viewShieldType?.isHidden = false//uncomment to run label of achievement
            }
        }
    }
    
    func setShieldRelatedData(profileData : ProfileData?){
        
        viewPremiumShields.subviews.forEach { view in
            if (view.isKind(of: Shield_Base.self)){
                view.removeFromSuperview()
            }
        }
        
        let type = (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) ?? .male
        switch type{
            
        case .al_hilal_sfc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Shark.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 1.154, y: 1.14)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 16
            trailingConstraintChatIcon.constant = -12
            bottomConstraintChatIcon.constant = -42
   //         view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
            leadingConstrainClickHere.constant = -110

            break
        case .zamalek_sc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Archer.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.87, y: 0.87)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 14
            trailingConstraintChatIcon.constant = -14
            bottomConstraintChatIcon.constant = -54
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
        case .al_ahly_sc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Eagle.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 20
            trailingConstraintChatIcon.constant = -20
            bottomConstraintChatIcon.constant = -54
       //     view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
        case .al_ahli_saudi_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Tiger.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.88, y: 0.88)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 16
            trailingConstraintChatIcon.constant = -16
            bottomConstraintChatIcon.constant = -48

       //     view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
        case .al_ittihad:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 12
            trailingConstraintChatIcon.constant = -12
            bottomConstraintChatIcon.constant = -48
        //    view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .liverpool:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_WalkAlone.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.87, y: 0.87)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 16
            trailingConstraintChatIcon.constant = -16
            bottomConstraintChatIcon.constant = -42
       //     view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
            bottomConstraintClickHere.constant -= 4
            break
            
        case .manchester_united_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Devil.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.91, y: 0.91)
            let norSetView = view.updateData(profileData: profileData)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 18
            trailingConstraintChatIcon.constant = -18
            bottomConstraintChatIcon.constant = -38
     //       view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer


            break
            
        case .fcb_barcelona:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_FCB.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.82, y: 0.82)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 16
            trailingConstraintChatIcon.constant = -16
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .real_madrid:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Royal.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 12
            trailingConstraintChatIcon.constant = -8
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .juventus_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Star.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 10
            trailingConstraintChatIcon.constant = -14
            bottomConstraintChatIcon.constant = -38
    //        view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            break
            
        case .paris_saint_germain:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Tower.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.81, y: 0.81)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 12
            trailingConstraintChatIcon.constant = -12
            bottomConstraintChatIcon.constant = -42
       //     view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
            bottomConstraintClickHere.constant -= 6

            
        case .al_shabab_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Grey_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.83, y: 0.83)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 16
            trailingConstraintChatIcon.constant = -16
            bottomConstraintChatIcon.constant = -42
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            
        case .ac_milan:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Eagle_Two.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 18
            trailingConstraintChatIcon.constant = -18
        //    view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            
        case .al_nassr_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Sword.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 20
            trailingConstraintChatIcon.constant = -20
            bottomConstraintChatIcon.constant -= 4
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
            leadingConstrainClickHere.constant = -96

            
        case .fc_bayern_munich:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            
            let view = Shield_Spikes.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 1, y: 1)
            let norSetView = view.updateData(profileData: profileData)
            handlePremiumShieldNotSetView(view:norSetView)
            viewPremiumShields.addSubview(view)
            leadingConstraintNotificationIcon.constant = 8
            trailingConstraintChatIcon.constant = -8
            bottomConstraintChatIcon.constant = -42
    //        view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            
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
        
        viewPremiumShields.isHidden = true
        viewCardView.isHidden = false
        if (profileData?.clubLinked == nil){
            
            grintaCardView?.playerData = profileData
//            grintaCardView?.shield = ^profileData?.shield
//            grintaCardView?.isFemale = ^profileData?.isFemale
            
        }
        imageProfileLogo.backgroundColor = UIColor.black
        imageProfileLogo.image = ^profileData?.grintafyPlus ? #imageLiteral(resourceName: "GrintafyPlus") : AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        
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
            
            setClubGrintaCardView() // set club player card colors
            
        }else{
            
            grintaCardView?.borderLayerColor = ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)?.getIconColor() ?? .green
            imageProfileLogo.borderColor = ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)?.getIconColor() ?? .green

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
        lblAgeGroup.text = ageGroup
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
            self.imageViewClub.updateProfileImage(imageUrl)
//            self.imageViewUserProfile.updateProfileImage(imageUrl)
            self.imageViewUserProfile.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            
            self.imageViewClub.image = #imageLiteral(resourceName: "ic_place_holder")
            self.imageViewUserProfile.image = ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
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
            
            btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
            btnEnableNotifications.tintColor = color
            btnEnableNotifications.backgroundColor = UIColor.black//UIColor.color_bg_new
            btnEnableNotifications.borderColor = color//(journeyType == .Amateur) ? (/profileData?.isFemale ? UIColor(hexString: "#D04373") : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : journeyType.getBallColor()
        }else {
            
            btnEnableNotifications.setImage( #imageLiteral(resourceName: "ic_notification_profile") , for: .normal)
            btnEnableNotifications.tintColor = UIColor.darkGray
            btnEnableNotifications.backgroundColor = UIColor(hexString: "#1B1C1A")
            btnEnableNotifications.borderColor = UIColor.darkGray
        }
        
        btnChat.backgroundColor = UIColor.colorChatBackgroundColor //UIColor(hexString: "#202020") //(self.profileData?.clubLinked?.clubColor ??
        
        let isMe = (otherUserId == UserSingleton.shared.loggedInUser?.data?._id)
        btnChat.isHidden = isMe
        btnEnableNotifications.isHidden = isMe
        
        if (^profileData?.clubAccount){
            btnChat.borderColor = UIColor.colorGrintafyPlusYellow
            btnChat.tintColor = UIColor.colorGrintafyPlusYellow
        }else{
            btnChat.borderColor = color
            btnChat.tintColor = color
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
        
        lblViews.text = profileData?.views?.toString
        
        self.profileData = profileData
        if (isMyprofile){
            UserSingleton.shared.myProfileData = profileData
            
            if (UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.isGrintafyPlusAvail){
                
//                viewClickHereArabic.isHidden = false
                viewClickHere.isHidden = false

            }else{
                
                viewClickHereArabic.isHidden = true
                viewClickHere.isHidden = true

            }
            
        }else{
            
            
            if (^profileData?.grintafyPlus && UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.isGrintafyPlusAvail){
                
//                viewClickHereArabic.isHidden = false
                viewClickHere.isHidden = false
                
            }else{
                
                viewClickHereArabic.isHidden = true
                viewClickHere.isHidden = true

            }
            
        }

        if (^profileData?.clubAccount && ^profileData?.tvAccount){
            viewFollowFollowingSection.isHidden = true
            
            btnInvite.isHidden = true
            subViewStackRating?.isHidden = true
        }
        updateCompleteProfile(profileData:profileData)
 
        setShieldRelatedData(profileData: profileData)
        
        let isMe = (otherUserId == UserSingleton.shared.loggedInUser?.data?._id)
        btnEditProfile.isHidden = !isMe
        subViewFollowingFollowerButtons?.isHidden = isMe
        btnMore.isHidden = isMe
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
            lblRatingGLiveCount.text = "(\(peopleCount))\(String(format: "%.0f", (^(liveRating) * 20)))"
            lblRatingPlayersCount.text = "(\(playerRatedCount))\(String(format: "%.0f", (^(rating) * 20)))"
        } else {
            lblRatingGLiveCount.text = "\(String(format: "%.0f", (^(liveRating) * 20)))(\(peopleCount))"
            lblRatingPlayersCount.text = "\(String(format: "%.0f", (^(rating) * 20)))(\(playerRatedCount))"
        }
        
        
        ratingViewPlayers.value = CGFloat(rating)
        ratingViewGLive.value = CGFloat(liveRating)
        
        //Hide the Glive rating if it is zero or Glive Disabled
        mutualRatingUpdate(userData: profileData)
        
        let followingCount = ^profileData?.following
        let followersCount = ^profileData?.followers
        let postCount = ^profileData?.postCount
        
        self.followerCount = followersCount
        
        
        self.lblPostCount.text = "\(postCount)"//.colorAttributed(with: "LabelTitle.postsCapital".localized,fontSize: /profileData?.clubAccount ? 14 : 14)
        self.lblFollowingCount.text = "\(followingCount)"//.colorAttributed(with: "LabelTitle.followingCapital".localized,fontSize: /profileData?.clubAccount ? 14 : 14)
        self.lblFollowerCount.text = "\(followersCount)"//.colorAttributed(with: "LabelTitle.followersCapital".localized,fontSize: /profileData?.clubAccount ? 14 : 14)
     
        if let coverPicThumbUrl = profileData?.coverPic?.thumbnail , let coverPicOrigUrl = profileData?.coverPic?.original {
            
            self.imageViewCoverPic.loadImageWithUrl(with: URL(string: coverPicThumbUrl))
            self.imageViewCoverPic.loadImageWithUrl(with: URL(string: coverPicOrigUrl))
            
        }else{
            
            if (^profileData?.clubAccount) {
                
             //   self.imageViewCoverPic.image = ^profileData?.grintafyPlus ? #imageLiteral(resourceName: "green_cover_image") : #imageLiteral(resourceName: "background")
                
            }else if isMyprofile {
                
                let type = (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) ?? .male
                
                self.imageViewCoverPic.image = ^profileData?.grintafyPlus ? type.getProfileBackgroundImage() : #imageLiteral(resourceName: "non_premium_cover_image")
                
            }else {
                
                let type = (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) ?? .male

              ///  self.imageViewCoverPic.image = ^profileData?.grintafyPlus ? type.getProfileBackgroundImage() : #imageLiteral(resourceName: "green_cover_image")
                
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
            playerCardCenterView.backgroundColor = colorCardBorder
            grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color

            break
        case .KeyPlayer:
            colorCardBorder = #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8188944777)
            color = .white
            playerCardCenterView.backgroundColor = colorCardBorder
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .Pro:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
            playerCardCenterView.backgroundColor = colorCardBorder
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .WorldClass:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
            playerCardCenterView.backgroundColor = colorCardBorder
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .Legend:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 1)
            playerCardCenterView.backgroundColor = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8240849743) // colorCardBorder
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        case .GOAT:
            color = .white
            colorCardBorder = #colorLiteral(red: 0.7937453985, green: 0.2630487084, blue: 0.275916636, alpha: 1)
            playerCardCenterView.backgroundColor = colorCardBorder
            imageViewBgOfSkills.isHidden = true
            grintaCardView?.lblName?.textColor = UIColor.white
        default:
            
            color = getCurrentColor
            playerCardCenterView.backgroundColor = colorCardBorder
            grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color

            break
        }
        
        grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color

        
        btnInvite.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
        //            btnInvite.borderColor = color
        //            btnFollow.borderColor = color
        btnChat.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnChat.borderColor = colorCardBorder
        btnChat.backgroundColor = UIColor.colorChatBackgroundColor//(self.profileData?.clubLinked?.clubColor ?? /self.profileData?.clubColor).isBlank ? (/self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white)) : getCurrentColor //color
        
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
       
        imageProfileLogo.borderColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder // color
        imageViewClubLinked.borderColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : colorCardBorder  // color
      
        grintaCardView?.backgroundColor = UIColor(hexString: "#202020")
//        playerCardCenterView.backgroundColor = colorCardBorder // color
        self.imageViewClubLinked.isHidden = false
        
        self.imageViewClubLinked.loadImageWithUrl(with: URL(string: ^profileData?.clubLinked?.clubProfilePicUrl?.thumbnail))
        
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

        segmentedPager.reloadData()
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
        profileStatsViewController.profileModel = profileData
        profileStatsViewController.setPlayerSkillAndPosition()
        
        profileInfoViewController.profileModel = profileData
        profileInfoViewController.updateEditInfo()
        
        //        profileInfoViewController.btnCrossGoKnowOptionAction()
        profileDashboardViewController.profileModel = profileData
        
//        profileAchievementsViewController
        
    }
    
    private func mutualRatingUpdate(userData: ProfileData?) {
        let canShowGliveRating = GLiveConstants.isGliveEnabled && (userData?.liveRating?.toDouble() != 0)
        
        if canShowGliveRating{
//            heightHeader += 50.0
        }
        segmentedPager.parallaxHeader.height = CGFloat(heightHeader)
        
        subViewGLiveRating.isHidden = !canShowGliveRating
        if canShowGliveRating {
            guard let playerRating = userData?.rating?.toDouble(), let gliveRating = userData?.liveRating?.toDouble() else {
               // fatalError("Expecting Glive and player rating here.")
                return
            }
            let mutual = ((playerRating + gliveRating) / 2)
            grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(mutual) * 20))
            grintaCardView?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            
            if (^userData?.stats?.orgAvgRating != 0 && ^userData?.grintafyPlus && (userData?.packageEnum == .organizer || userData?.packageEnum == .goat)){
                
                let avgRating = (^userData?.rating?.toDouble() + ^userData?.stats?.orgAvgRating)/2.0
                grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                grintaCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "premium_rating")
                
            }else{
                
                let overAllRating = userData?.rating?.toDouble()
                grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(overAllRating) * 20))
                grintaCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small")
                
            }
        }
    }
    
    func btnProperty(isFollow : Bool) {
//        self.btnFollow?.isSelected = isFollow
        let state: UIControl.State = isFollow ? .selected : .normal
        
        self.btnFollow.setTitle(isFollow ? "string.following".localized : "string.follow".localized, for: .normal)
        
        btnFollow.setBackgroundColor(isFollow ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white) : .clear, forState: .normal)
        btnFollow.addBorder(width: 1, color: isFollow ? AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white)
        btnFollow.setCornerRadius(radius: 13)
        btnFollow.setTitleColor(isFollow ? (AppMode.isDarkMode ? UIColor.black : UIColor.black) : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white), for: .normal)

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
        self.lblFollowerCount.text = "\(count) " //+ "LabelTitle.followersCapital".localized
    }
    
    //MARK: -  Delegate Mehtod Pager
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        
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
            
            self.segmentedPager.pager.showPage(at: index, animated: false)
            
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
    }
    
    //MRK: - Api's apiFollow
    
    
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
        
        
        enableInteraction(enable: false)
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: HomeEndPoint.userProfileData(playerId: otherUserId ,offset: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                
                self?.isLoaderNeeded = false
                
                guard let responses = responseValue  as? Profilemodel else {return}
                
                
                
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
                
                self?.viewHeader.isHidden = false
                self?.profilePostViewController.view.isHidden  = false
                self?.profileStatsViewController.view.isHidden = false
                self?.profileDashboardViewController.view.isHidden = false
                self?.profileInfoViewController.view.isHidden = false
                
                self?.profileAchievementsViewController.view.isHidden = false // Sonu
              
                self?.segmentedPager.segmentedControl.isHidden = false
                
                self?.setUpHeaderViewProperty(profileData : responses.data)
                self?.viewHeader.isHidden = false
                self?.viewBlockView.alpha = 0
                
                if (responses.data?.packageEnum == .goat || responses.data?.packageEnum == .organizer){
                    
                    self?.grintaCardView?.imgVerified?.image = (responses.data?.packageEnum == .goat || responses.data?.packageEnum == .organizer) ? UIImage(named: "organizer_verification_badge") : UIImage(named: "ic_verified")
                    self?.grintaCardView?.imgVerified?.isHidden = false
                    
                }else{
                    
                    self?.grintaCardView?.imgVerified?.isHidden = !(^responses.data?.stats?.grintaVerified)
                    
                }
                
                self?.grintaClubCardView?.imgVerified?.isHidden = !(^responses.data?.stats?.grintaVerified)
                
                
                self?.updateProfileDataInOtherTabs(profileData: responses)
                

                self?.updateSkills()
                if (responses.data?.feeds) != nil {

                    self?.profileAchievementsViewController.playerId = self?.otherUserId ?? "" // Sonu
                }
                
                self?.profilePostViewController.userId = self?.otherUserId
                if (^self?.isFirstTime){
                    self?.profilePostViewController.firstLoad()
                }
                
                if ^self?.isSetPagerRequired && !(^self?.isFromTryout) && ^self?.scrollToAchievemnt == false && ^self?.profileData?.tvAccount == false && ^self?.profileData?.clubAccount == false{//if ^self?.isSetPagerRequired && !(^self?.isFromTryout) && ^self?.scrollToAchievemnt == false && self?.isFromHome == false && ^self?.profileData?.tvAccount == false{
                    
                    self?.isSetPagerRequired = false
                    
                    self?.scrollToStats()
                    
                }
                
                if (^self?.isScrollToOrganizerSpiderChart){
                    
                    self?.scrollToStats(offset: 200)
                }
                
                
                if ^self?.scrollToAchievemnt{
                    self?.scrollToAcheivement()
                }
                
                
                ez.runThisAfterDelay(seconds: 1) {
                    self?.enableInteraction(enable: true)
                }
                
                if (^self?.isOpenMissingSkillsPopup){
                    self?.isOpenMissingSkillsPopup = false
                    
                    if !(^UserSingleton.shared.menuModal?.dataEnter){
                        self?.onClickNotSet()
                    }
                    
                }
                
                self?.isFirstTime = false
                
            case.failure(let str, let msg):
                
                self?.enableInteraction(enable: true)
                if msg == "403" {
                    self?.hideProfile()
                    
                } else {
                    self?.hideProfile()
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
                
                self?.view.isHidden = false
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
        
        let action2 = UIAlertAction(title: ^self.profileData?.followJoiningOf ? "Turn Off Live Game Notifications".localized : "Turn On Live Game Notifications".localized , style: .default, handler: {[weak self] (action) -> Void in
            self?.followUpAPi(flag: .game, value: !(^self?.profileData?.followJoiningOf))
            self?.profileData?.followJoiningOf = !(^self?.profileData?.followJoiningOf)
        })
        if GLiveConstants.isGliveEnabled {
            controller.addAction(action2)
        }
        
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
}


extension ProfileViewController {
    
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

extension ProfileViewController {
    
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
            
            if let img = grintaClubCardView?.superview?.captureImage() {
                feedToShare.append(img)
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

extension ProfileViewController{
    
    func configurePercentLeftCollectionView(arr: [Any]){
        
        collectionViewPercentage.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight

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
        self.collectionViewPercentage.reloadData()
        
        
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
        
        self.segmentedPager.pager.showPage(at: index, animated: false)

        self.view.subviews.forEach { (view) in
            
            if view.isKind(of: MXScrollView.self){
                (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
            }
            
        }
    }
    
    func scrollPagerViewToTop(){

        self.view.subviews.forEach { (view) in
            
            if view.isKind(of: MXScrollView.self){
                (view as? MXScrollView)?.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
            }
            
        }
    }
    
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

extension ProfileViewController:PhoneVerificationPopupDelegate,OTPVerificationPopupDelegate{
    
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

extension UIView {
    
    func addTopInsideCurveLayer() {
        let path = UIBezierPath()
        let width = ez.screenWidth
        let height = frame.size.height
        path.move(to: CGPoint(x: 0, y: 0))
        path.addQuadCurve(to: CGPoint(x: width, y: 0.0),
                          controlPoint: CGPoint(x: width / 2, y: 100.0))
        path.addLine(to: CGPoint(x: width, y: height))
        path.addLine(to: CGPoint(x: 0, y: height))
        path.close()
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = path.cgPath
        
        // apply other properties related to the path
        shapeLayer.strokeColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
        shapeLayer.fillColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1).cgColor
        layer.mask = shapeLayer
    }
}


extension String {
    func colorAttributed(with: String,fontSize:CGFloat = 14) -> NSAttributedString {
        let fullString = [self, with].joined(separator: " ")
        let attributedString = NSMutableAttributedString(string: fullString)
        attributedString.addAttributes([NSAttributedString.Key.font: R.font.circularStdBold(size: fontSize)!], range: NSRange(location: 0, length: fullString.count))
        attributedString.addAttributes([NSAttributedString.Key.foregroundColor: UIColor.white], range: NSRange(location: 0, length: self.count))
        attributedString.addAttributes([NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)], range: NSRange(location: self.count + 1/*space*/, length: with.count))
        return attributedString
    }
}


extension ProfileViewController:EditProfileViewControllerDelegate{
    
    func editProfileViewControllerDidSave() {
        
        profilePostViewController.refreshPage()
        
    }
    
}

extension ProfileViewController:ProfileInfoVCDelegate{
    
    func didClickOnEditBio() {
        
        self.scrollPagerViewToTop()
        
    }
    
}

