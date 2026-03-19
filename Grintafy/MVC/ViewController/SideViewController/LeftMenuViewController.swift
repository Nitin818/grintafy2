//
//  LeftMenuViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import MessageUI
//import Branch
import BranchSDK
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SideMenu

extension Notification.Name {
    
    public static let updateUserImageInBaseTab = Notification.Name(rawValue: NotificationNames.updateUserImageInBaseTab.get())
}


class LeftMenuViewController: BaseViewController {
    
    //MARK:- Outlet
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var viewPremiumShield: UIView!
    @IBOutlet weak var lblStreak: UILabel!
    @IBOutlet weak var stackViewStreak: UIStackView!
    @IBOutlet weak var tableViewLeftMenu: UITableView!
    @IBOutlet weak var lblFullName: UILabel!
    @IBOutlet weak var imageViewProfilePic: UIImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblRatePeopelCount: UILabel!
    @IBOutlet weak var lblFollowerCount: UILabel!
    @IBOutlet weak var lblNationality: UILabel!
    @IBOutlet weak var lblOverAllRating: UILabel?
    @IBOutlet weak var lblPosition: UILabel?
    @IBOutlet weak var imgOverAllRatingStar: UIImageView?
    @IBOutlet weak var playerWidthConstaint: NSLayoutConstraint?
    @IBOutlet weak var gliveWidthConstaint: NSLayoutConstraint?
    @IBOutlet weak var lblFollowingCount: UILabel!
    @IBOutlet weak var ratingViewUser: HCSStarRatingView!
    @IBOutlet weak var ratingViewGLive: HCSStarRatingView!
    @IBOutlet var lblRatingPlayersCount: UILabel!
    @IBOutlet var lblFollowerTitle: UILabel!
    @IBOutlet var subViewGLiveRating: UIView!
    @IBOutlet var vwPentagonCard: GrintafyPentagonCard!
    @IBOutlet var imgPlayerShieldWorldClass: UIImageView!
    @IBOutlet var imgPlayerShieldFront: UIImageView!
    @IBOutlet var imgPlayerShieldLarge: UIImageView!
    @IBOutlet var imgPlayerShield: UIImageView!
    @IBOutlet var viewBGPlayerName: UIView!
    @IBOutlet weak var imgVerified: UIImageView!
    @IBOutlet weak var lblShieldType: UILabel?
    @IBOutlet weak var imgShieldIcon: UIImageView?
    @IBOutlet weak var viewShieldType: UIView?
    @IBOutlet weak var lblAgeGroup: UILabel?
    @IBOutlet weak var imgAgeGroup: UIImageView?
    
    //MARK: - variables
    var shieldType: JourneyType = .None
    var hasAlreadyLoaded = false
    var LeftMenuDataSource : LeftMenuTableDataSource?
    var leftMenuModel : MenuUserData?{
        didSet{
            lblStreak?.text = leftMenuModel?.streak?.toString()//?.roundedWithAbbreviations
            stackViewStreak.isHidden = true//UserSingleton.isClubAccount || /leftMenuModel?.streak == 0
        }
    }
    var isHomeSelected = true
    var selectedIndex = 0
    let disposeBag = DisposeBag()

    //MARK: - ViewControllers
    var profileFeedVC    : ProfileViewController?
//    var mainPageViewController    : MainPageViewController?
    var homeTabVC    : HomeTabBarViewController?
    var profileVC    : ProfileNewViewController?
    var settingVC    : SettingsViewController?
    var promotionVC  : PromotionsNewViewController?
    var paymentHistory  : PaymentHistoryViewController?
    var LikedFiledVC : LikedFieldsViewController?
    var eliteVC      : TheEliteViewController?
    var displayModeVC:ChangeLanguageViewController?
    var profileMenuNavigationController:OwnSideMenuNavigationController?
    var galleryMenuNavigationController:OwnSideMenuNavigationController?
    var navigationControllerHomeTab:UINavigationController?
    
    var currentFeed:Feeds?
    
    func setUpTheme() {
        
        ratingViewGLive.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) //RatingStarColor.blue.colour
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
//        vwPentagonCard.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
//        themeService.rx
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (vwPentagonCard.rx.borderColor))
//            .disposed(by: self.disposeBag)

    }

    deinit {
        debugPrint("Deinit ",self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.reloadApp), name: NSNotification.Name(rawValue: "SWITCH_TO_HOME"), object: nil)
    
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "Update_Swipe_Gesture"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(updateSwipeGesture(notification:)), name: Notification.Name("Update_Swipe_Gesture"), object: nil)


        setUpTheme()

//        NotificationCenter.default.addObserver(forName: NSNotification.Name.init(rawValue: "FEED_SWIPE_GESTURE"), object: nil, queue: nil) { (notification) in
//
//            if let data = notification.userInfo as? [String:Bool]{
//
//                SideMenuManager.default.rightMenuNavigationController?.enableSwipeToDismissGesture = data["value"] ?? false
//                SideMenuManager.default.leftMenuNavigationController?.enableSwipeToDismissGesture = data["value"] ?? false
//
//            }
//
//        }
        
        // Do any additional setup after loading the view.
        self.intialSetUp()
        configureTableView()
        
        
        //Manage text of Arabic
        playerWidthConstaint?.constant = L102Language.isRTL ? 80.0 : 50.0
        gliveWidthConstaint?.constant = L102Language.isRTL ? 80.0 : 50.0
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if L102Language.isRTL {
            imgPlayerShield.transform = CGAffineTransform(scaleX: -1, y: 1)
            imgPlayerShieldLarge.transform = CGAffineTransform(scaleX: -1, y: 1)
            imgPlayerShieldFront.transform = CGAffineTransform(scaleX: -1, y: 1)
            imgPlayerShieldWorldClass.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
      
       
    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
      
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if (hasAlreadyLoaded){
            
            self.apiHomeSlideScreenData()
            
        }
        tableViewLeftMenu.reloadData()
        handleShield()
    }
    
    func addFeedProfileVC(userId:Feeds?){
                
        self.currentFeed = userId
        
        let profileFeedVC1 =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        profileFeedVC1.otherUserId = userId?.createdById
        
        if (userId?.createdById ?? "").isBlank || userId?.advertisementData != nil || userId?.feedType == "TOTM" || userId?.feedType == "TOTW" || userId?.feedType == "TOTM" || userId?.feedType == "suggestion" || userId?.feedType == "Location" {
            
            if L102Language.isRTL{

                SideMenuManager.default.leftMenuNavigationController = nil

            }else{

                SideMenuManager.default.rightMenuNavigationController = nil
                
            }
            
        }else{
            
            let isGuestLogin = Utility.shared.guestLogin()
            
            let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
            if tutorialMenu == false{
                
                if L102Language.isRTL {
                    
                    SideMenuManager.default.leftMenuNavigationController = profileMenuNavigationController
                    profileMenuNavigationController?.setViewControllers([profileFeedVC1], animated: false)
                    
                    
                    
                    SideMenuManager.default.rightMenuNavigationController = isGuestLogin ? nil : galleryMenuNavigationController
                    
                    
                }else{
                    
                    SideMenuManager.default.rightMenuNavigationController = profileMenuNavigationController
                    profileMenuNavigationController?.setViewControllers([profileFeedVC1], animated: false)
                    
                    SideMenuManager.default.leftMenuNavigationController = isGuestLogin ? nil : galleryMenuNavigationController
                    
                }
            }
            
            profileMenuNavigationController?.enableSwipeToDismissGesture = true
            galleryMenuNavigationController?.enableSwipeToDismissGesture = true
            
        }
        
        
    }
    
    func intialSetUp () {

        NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, queue: nil) { [weak self] (notification) in
            
            guard let self = self else {return}
            
            if let userInfo = notification.userInfo as? [String:Feeds] {
                
                //For Swipe feature
                self.addFeedProfileVC(userId: userInfo["feed"])
                
            }else{ // Refreshing when come from disappear
               
                self.addFeedProfileVC(userId: self.currentFeed)
            }
            
        }
        
        stackViewStreak.addTapGesture { _ in
            
            debugPrint("Yes")
            UtilityFunctions.showWithOk(alert: "Grintafy Streak".localized, message: "Appears next to the number of days that you have opened the Application. if you don't open the App for 3 days you will lose your Grintafy Streak.".localized, buttonTitle: "Ok".localized) {
                
            }
            
        }
        
        stackViewStreak.isHidden = UserSingleton.isClubAccount
        
        subViewGLiveRating.isHidden = !GLiveConstants.isGliveEnabled
//        mainPageViewController = StoryboardScene.Home.mainPageViewController.instantiate()
        
        homeTabVC    = StoryboardScene.Home.homeTabBarViewController.instantiate()
//        profileFeedVC = StoryboardScene.SideMenu.profileViewController.instantiate()
        profileVC    =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        settingVC    = StoryboardScene.SideMenu.settingsViewController.instantiate()
        promotionVC  = StoryboardScene.New.promotionsNewViewController.instantiate()
        paymentHistory  = StoryboardScene.New.paymentHistoryViewController.instantiate()
        LikedFiledVC = StoryboardScene.SideMenu.likedFieldsViewController.instantiate()
       // eliteVC         =  StoryboardScene.SideMenu.eliteViewController.instantiate()
        displayModeVC = StoryboardScene.SideMenu.changeLanguageViewController.instantiate()
    
//        mainPageViewController?.orderedViewControllers.append(settingVC!)
        
        //For Swipe feature
        setupFeedSlideFromRightFeature()
       
//        mainPageViewController?.orderedViewControllers.append(profileFeedVC!)
        
        if let model = UserSingleton.shared.loggedInUser?.data {

            imageViewProfilePic.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.thumbnail ?? ""), placeholderImage: model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder") ,options: .highPriority) {[weak self] (img, error, cacheType, url) in
                self?.imageViewProfilePic.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.original ?? ""), placeholderImage: (img != nil ? img : model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")), options: .highPriority, completed: nil)
            }
            
            lblFullName.text = model.fullName
            imgOverAllRatingStar?.image = GLiveConstants.isGliveEnabled ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small")
            imageViewProfilePic.addTapGesture { [weak self] (_) in
                self?.actionViewFullImg()
            }
            
            //Change
            let dob = model.dob?.stringToFullDateFormat()
            let myAge = ^dob?.yearDifference
            let ageGroup = checkAgeGroup(age:myAge)
            lblAgeGroup?.text = ageGroup
            
        }
        
        lblRatePeopelCount.addTapGesture { [weak self] (_) in
            self?.actionRatedByGLive()
        }
        lblRatingPlayersCount.addTapGesture { [weak self] (_) in
            self?.actionRatedByPeople()
        }
        
        if L102Language.isRTL {
            ratingViewUser.transform = CGAffineTransform(scaleX: -1, y: 1)
            ratingViewGLive.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
//        apiHomeSlideScreenData()
        
        // Add observer to on Slide Screen Data
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .refreshSlideScreenData, object: nil)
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
    
    func setupFeedSlideFromRightFeature(){

        let profileFeedVC =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        let galleryVC = StoryboardScene.Feed.galleryMainViewController.instantiate()
        galleryVC.isFromCreatePost = true
        galleryMenuNavigationController = OwnSideMenuNavigationController(rootViewController: galleryVC)
        profileMenuNavigationController = OwnSideMenuNavigationController(rootViewController: profileFeedVC)
        
        SideMenuManager.default.rightMenuNavigationController = L102Language.isRTL ? galleryMenuNavigationController : profileMenuNavigationController
        
        SideMenuManager.default.leftMenuNavigationController = L102Language.isRTL ? profileMenuNavigationController : galleryMenuNavigationController
        
        let isGuestLogin = Utility.shared.guestLogin()
        
        if isGuestLogin{
            
            if L102Language.isRTL{
                
                SideMenuManager.default.rightMenuNavigationController = nil
                
            }else{
                
                SideMenuManager.default.leftMenuNavigationController = nil
            }
            
        }
        
        profileMenuNavigationController?.allowPushOfSameClassTwice = false
        profileMenuNavigationController?.dismissOnPush = false
        profileMenuNavigationController?.dismissOnPresent = false
        profileMenuNavigationController?.presentationStyle = .viewSlideOutMenuIn
        profileMenuNavigationController?.menuWidth = UIScreen.main.bounds.width
        profileMenuNavigationController?.leftSide = false
        profileMenuNavigationController?.navigationBar.isHidden = true
        profileMenuNavigationController?.navigationBar.isTranslucent = false
        
        galleryMenuNavigationController?.allowPushOfSameClassTwice = false
        galleryMenuNavigationController?.dismissOnPush = false
        galleryMenuNavigationController?.dismissOnPresent = false
        galleryMenuNavigationController?.presentationStyle = .viewSlideOutMenuIn
        galleryMenuNavigationController?.menuWidth = UIScreen.main.bounds.width
        galleryMenuNavigationController?.leftSide = false
        galleryMenuNavigationController?.navigationBar.isHidden = true
        galleryMenuNavigationController?.navigationBar.isTranslucent = false
        
        SideMenuManager.default.addPanGestureToPresent(toView: self.navigationController!.view)
        SideMenuManager.default.addScreenEdgePanGesturesToPresent(toView: self.navigationController!.view)
        
        SideMenuManager.default.leftMenuNavigationController?.enableSwipeToDismissGesture = false
        SideMenuManager.default.rightMenuNavigationController?.enableSwipeToDismissGesture = false
        
    }
    
    func setSideMenuData (model : MenuUserData?) {
        
        let dob = model?.dob?.stringToFullDateFormat()
        let myAge = ^dob?.yearDifference
        let ageGroup = checkAgeGroup(age:myAge)
        lblAgeGroup?.text = ageGroup
        
        imageViewProfilePic.backgroundColor = #colorLiteral(red: 0.3019607843, green: 0.3019607843, blue: 0.3019607843, alpha: 1)
        if let user = UserSingleton.shared.loggedInUser {
            if user.data?.profilePicURL?.original?.isBlank ?? true, !(model?.profilePicUrl?.original?.isBlank ?? true) {
                user.data?.profilePicURL = ProfilePicUrl(thumbnail: model?.profilePicUrl?.original, original: model?.profilePicUrl?.thumbnail)
                UserSingleton.shared.loggedInUser = user
                NotificationCenter.default.post(name: .updateUserImageInBaseTab , object: nil , userInfo: nil)
            }
            imageViewProfilePic.loadImageWithUrl(with: URL.init(string: user.data?.profilePicURL?.thumbnail ?? ""), placeholderImage: ^UserSingleton.shared.loggedInUser?.data?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), options: .highPriority) {[weak self] (img, error, cacheType, url) in
                self?.imageViewProfilePic.loadImageWithUrl(with: URL.init(string: user.data?.profilePicURL?.original ?? ""), placeholderImage: (img != nil ? img : ^UserSingleton.shared.loggedInUser?.data?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")), options: .highPriority, completed: nil)
            }
            lblFullName.text = user.data?.fullName
        }
        subViewGLiveRating.isHidden = !GLiveConstants.isGliveEnabled
        if (UserSingleton.shared.isLangChange ?? false) == false {
            NotificationCenter.default.post(name: .updateUserImageInBaseTab , object: nil , userInfo: nil)
        }
        
        if let userName = model?.userName {
            let peopleCount =  ^model?.liveRatedBy?.toString
            let playerRatedCount = ^model?.ratedBy?.toString
            
            let liveRating = ^model?.liveRating?.toDouble()
            let rating = ^model?.rating?.toDouble()
            
            let username = ^userName.usernameFormat
            lblUserName.text = username
           
            if L102Language.isRTL {
                lblRatePeopelCount.text = "(\(peopleCount))\(String(format: "%.0f", (^(liveRating) * 20)))"
                lblRatingPlayersCount.text = "(\(playerRatedCount))\(String(format: "%.0f", (^(rating) * 20)))"
            } else {
                lblRatePeopelCount.text = "\(String(format: "%.0f", (^(liveRating) * 20)))(\(peopleCount))"
                lblRatingPlayersCount.text = "\(String(format: "%.0f", (^(rating) * 20)))(\(playerRatedCount))"
            }
        }
        
        lblFollowerCount.text   = model?.followers?.toString
        lblFollowingCount.text  = model?.following?.toString
        lblFollowerTitle.text = ^model?.followers == 1 ? "FOLLOWER".localized : "FOLLOWERS".localized
        
        let liveRating = ^model?.liveRating?.toDouble()
        ratingViewUser.value = CGFloat(^model?.rating?.toDouble())
        ratingViewGLive.value = CGFloat(liveRating)
        
        if liveRating == 0.0{
            subViewGLiveRating.isHidden = true
        }
        
        tableViewLeftMenu.reloadRows(at: [IndexPath(row : 2 , section: 0)], with: .none)
        
        if let playerRating = model?.rating?.toDouble(), let gliveRating = model?.liveRating?.toDouble(), GLiveConstants.isGliveEnabled {
           
            var average = ((playerRating + gliveRating) / 2)
            lblOverAllRating?.text = String(format: "%.0f", (^(average) * 20))
            if gliveRating == 0.0{
                
                if (^model?.orgAvgRating != 0 && ^model?.grintafyPlus && (model?.packageEnum == .organizer || model?.packageEnum == .goat)){
                    
                    let avgRating = (playerRating + ^model?.orgAvgRating)/2.0
                    lblOverAllRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                    imgOverAllRatingStar?.image = #imageLiteral(resourceName: "premium_rating")
                    
                }else{
                    
                    imgOverAllRatingStar?.image = #imageLiteral(resourceName: "ic_star_small")
                    lblOverAllRating?.text = String(format: "%.0f", (^(playerRating) * 20))
                    
                }
            }
        }
        else {
            
            if (^model?.orgAvgRating != 0 && ^model?.grintafyPlus && (model?.packageEnum == .organizer || model?.packageEnum == .goat)){
                
                let avgRating = (^model?.rating?.toDouble() + ^model?.orgAvgRating)/2.0
                lblOverAllRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                imgOverAllRatingStar?.image = #imageLiteral(resourceName: "premium_rating")
                
            }else{
                
                let average = model?.rating?.toFloat()
                lblOverAllRating?.text = String(format: "%.0f", (^(average) * 20))
            }
        }
        
        let userdata = UserSingleton.shared.loggedInUser?.data
        let cc =  userdata?.nationalityCC ?? "SA"
        let country = Country.countryBy(countryCode: cc)
        lblNationality.text = CountryPicker.shared.getCountryObj(country)?.emoji
        
        if let position = leftMenuModel?.position {
            lblPosition?.text = L102Language.isRTL ? position.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userdata?._id) : position.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userdata?._id)
        }else if let position = userdata?.position {
            lblPosition?.text = L102Language.isRTL ? position.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userdata?._id) : position.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userdata?._id)
        }
        
//        if (lblPosition?.text == Utility.shared.getNotSet(playerId: ^userdata?._id)){
//            lblPosition?.font = R.font.circularStdBook(size: 10)
//        }else{
//            lblPosition?.font = R.font.circularStdBlack(size: 18)
//        }
        
//        let HEADER_HEIGHT = 100
//        tableViewLeftMenu.tableHeaderView?.frame.size = CGSize(width: tableViewLeftMenu.frame.width, height: CGFloat(HEADER_HEIGHT))
        
        view.layoutIfNeeded()
    }
    
    
    // MARK: - homeSlideScreen
    func apiHomeSlideScreenData () {
    
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
            
//            shouldLoadOnLocationUpdate = true
        }
        
        APIManager.shared.request(with:  HomeEndPoint.homeSlideScreen(lat: lat , lng : lng) , completion: {
            [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let sideMenuData = responseValue  as? SideMenuModel else {return}
                
                guard let menuModel: MenuUserData = sideMenuData.data else {return}
                self?.leftMenuModel = menuModel
                                
                let data = UserSingleton.shared.loggedInUser
                data?.data?.frame = menuModel.frame
                UserSingleton.shared.loggedInUser = data
                
                self?.hasAlreadyLoaded = true
                
                switch menuModel.shield {
                case 1:
                    self?.shieldType = .Amateur
                case 2:
                    self?.shieldType = .KeyPlayer
                case 3:
                    self?.shieldType = .Pro
                case 4:
                    self?.shieldType = .WorldClass
                case 5:
                    self?.shieldType = .Legend
                case 6:
                    self?.shieldType = .GOAT
                default:
                    self?.shieldType = .None
                }
                
                self?.lblAgeGroup?.isHidden = true
                self?.imgAgeGroup?.isHidden = true
                self?.viewShieldType?.isHidden = true //uncomment to run label of achievement
                self?.lblShieldType?.text = ^menuModel.journey?.title
                self?.imgShieldIcon?.loadImageWithUrl(with: URL(string: ^menuModel.journey?.logo))
                
                switch self?.shieldType {
                case .Amateur:
                    self?.imgPlayerShield.isHidden = true
                    self?.imgPlayerShieldLarge.isHidden = true
                    self?.imgPlayerShieldFront.isHidden = true
                    self?.imgPlayerShieldWorldClass.isHidden = true
                    
                    self?.lblAgeGroup?.isHidden = false
                    self?.imgAgeGroup?.isHidden = false
                    self?.viewShieldType?.isHidden = UserSingleton.shared.isShowAchievements == false //uncomment to run label of achievement
                    break
                case .KeyPlayer:
                    self?.imgPlayerShield.image = UIImage (named: "key_player_sidepanel")
                    self?.imgPlayerShield.isHidden = false
                    self?.imgPlayerShieldLarge.isHidden = true
                    self?.imgPlayerShieldFront.isHidden = true
                    self?.imgPlayerShieldWorldClass.isHidden = true
                    self?.viewBGPlayerName.backgroundColor = #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164)
                    
                    self?.lblAgeGroup?.isHidden = false
                    self?.imgAgeGroup?.isHidden = false
                    self?.viewShieldType?.isHidden = UserSingleton.shared.isShowAchievements == false //uncomment to run label of achievement
                case .Pro:
                    self?.imgPlayerShieldLarge.image = UIImage (named: "pro_sidepanel")
                    self?.imgPlayerShieldLarge.isHidden = false
                    self?.imgPlayerShield.isHidden = true
                    self?.imgPlayerShieldFront.isHidden = true
                    self?.imgPlayerShieldWorldClass.isHidden = true
                    self?.viewBGPlayerName.backgroundColor = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
                    
                    self?.lblAgeGroup?.isHidden = false
                    self?.imgAgeGroup?.isHidden = false
                    self?.viewShieldType?.isHidden = UserSingleton.shared.isShowAchievements == false //uncomment to run label of achievement
                case .WorldClass:
                    self?.imgPlayerShieldLarge.image = UIImage (named: "world_class_sidepanel")
                    self?.imgPlayerShield.isHidden = true
                    self?.imgPlayerShieldLarge.isHidden = true
                    self?.imgPlayerShieldFront.isHidden = true
                    self?.imgPlayerShieldWorldClass.isHidden = false
                    self?.viewBGPlayerName.backgroundColor = #colorLiteral(red: 0.4510033312, green: 0.4510033312, blue: 0.4510033312, alpha: 1)
                    
                    self?.lblAgeGroup?.isHidden = false
                    self?.imgAgeGroup?.isHidden = false
                    self?.viewShieldType?.isHidden = UserSingleton.shared.isShowAchievements == false //uncomment to run label of achievement
                case .Legend:
                    self?.imgPlayerShield.image = UIImage (named: "legend_sidepanel")
                    self?.imgPlayerShield.isHidden = false
                    self?.imgPlayerShieldLarge.isHidden = true
                    self?.imgPlayerShieldFront.isHidden = true
                    self?.imgPlayerShieldWorldClass.isHidden = true
                    self?.viewBGPlayerName.backgroundColor = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8235766267)
                    
                    self?.lblAgeGroup?.isHidden = false
                    self?.imgAgeGroup?.isHidden = false
                    self?.viewShieldType?.isHidden = UserSingleton.shared.isShowAchievements == false //uncomment to run label of achievement
                case .GOAT:
                    self?.imgPlayerShield.image = UIImage (named: "ic_king")
                    self?.imgPlayerShield.isHidden = false
                    self?.imgPlayerShieldLarge.isHidden = true
                    self?.imgPlayerShieldFront.isHidden = false
                    self?.imgPlayerShieldWorldClass.isHidden = true
                    self?.viewBGPlayerName.backgroundColor = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
                    
                    self?.lblAgeGroup?.isHidden = false
                    self?.imgAgeGroup?.isHidden = false
                    self?.viewShieldType?.isHidden = UserSingleton.shared.isShowAchievements == false//uncomment to run label of achievement
                default:
                    self?.imgPlayerShield.isHidden = true
                    self?.imgPlayerShieldLarge.isHidden = true
                    self?.imgPlayerShieldFront.isHidden = true
                    self?.imgPlayerShieldWorldClass.isHidden = true
                    
                    self?.lblAgeGroup?.isHidden = true
                    self?.imgAgeGroup?.isHidden = true
                    self?.viewShieldType?.isHidden = true//uncomment to run label of achievement
                    break
                }
                
                self?.viewShieldType?.isHidden = UserSingleton.isClubAccount || UserSingleton.shared.isShowAchievements == false//uncomment to run label of achievement
                if ((menuModel.packageEnum == .goat || menuModel.packageEnum == .organizer)){
                    self?.imgVerified.image = (menuModel.packageEnum == .goat || menuModel.packageEnum == .organizer) ? UIImage(named: "organizer_verification_badge") : UIImage(named: "ic_verified")
                    self?.imgVerified.isHidden = false
                }else{
                    self?.imgVerified.isHidden = !menuModel.grintaVerified
                }
               // UserSingleton.shared.menuModal = menuModel
                UserSingleton.shared.isGliveEnabled = menuModel.isGliveEnbled
                self?.setSideMenuData(model : sideMenuData.data)
                UserSingleton.shared.unreadChatCount = menuModel.unreadChats
                UserSingleton.shared.isShowFeedDot = menuModel.feedDot ?? false
                NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: menuModel.unreadChats)
                
                
                if UserSingleton.shared.isShowAchievements && (menuModel.achievementSeen == false && UserSingleton.isClubAccount == false){
                  //  self?.openWhatsNew()
                }
                
                self?.tableViewLeftMenu.reloadData()
                self?.configureTableView()

                self?.handleShield()
               
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }
    
    func handleShield(){
        
        imageViewLogo.backgroundColor = UIColor.black
        imageViewLogo?.image = ^self.leftMenuModel?.grintafyPlus ? #imageLiteral(resourceName: "GrintafyPlus") : AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imageViewLogo?.borderColor = ENUM_SHIELDS_NEW(rawValue: ^self.leftMenuModel?.frame)?.getIconColor() ?? .green
        
        
        viewPremiumShield.subviews.forEach { view in
            if (view.isKind(of: Sidemenu_Shield_Base.self)){
                view.removeFromSuperview()
            }
        }
        
        let frame = ^UserSingleton.shared.loggedInUser?.data?.frame
        switch (ENUM_SHIELDS_NEW(rawValue: frame)){
            
        case .al_ittihad:
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            
            let view = Shield_Lion_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 1.87)
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
        case .al_ahli_saudi_fc:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Tiger_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
        case .al_ahly_sc:
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Eagle_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 1.9)
            view.transform = CGAffineTransform(scaleX: 0.82, y: 0.82)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
        case .zamalek_sc:
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Archer_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 1.9)
            view.transform = CGAffineTransform(scaleX: 0.83, y: 0.83)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
        case .al_hilal_sfc:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Shark_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 1.9)
            view.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
        case .liverpool:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_WalkAlone_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2.1)
            view.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
        case .manchester_united_fc:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Devil_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)/2,y: (viewPremiumShield.frame.size.height)/2.1)
            view.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
        case .fcb_barcelona:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_FCB_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2.1)
            view.transform = CGAffineTransform(scaleX: 0.84, y: 0.84)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
            
        case .real_madrid:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Royal_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2.1)
            view.transform = CGAffineTransform(scaleX: 0.78, y: 0.78)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
            
        case .juventus_fc:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Star_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
            
        case .paris_saint_germain:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Tower_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2.1)
            view.transform = CGAffineTransform(scaleX: 0.78, y: 0.78)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
        case .al_shabab_fc:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Grey_Lion_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2.1)
            view.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
        case .ac_milan:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Eagle_Two_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 1.9)
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
        case .al_nassr_fc:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Sword_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
        case .fc_bayern_munich:
            
            vwPentagonCard.isHidden = true
            viewPremiumShield.isHidden = false
            imageViewLogo.isHidden = true
            let view = Shield_Spikes_Sidemenu.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShield.frame.size.width)  / 2,y: (viewPremiumShield.frame.size.height) / 2.1)
            view.transform = CGAffineTransform(scaleX: 1, y: 1)
            view.updateData(model: self.leftMenuModel)
            viewPremiumShield.addSubview(view)
            
            break
            
        default:
            
            vwPentagonCard.isHidden = false
            viewPremiumShield.isHidden = true
            imageViewLogo.isHidden = false
            self.vwPentagonCard.shieldType = self.shieldType
            self.vwPentagonCard.border.strokeColor = ENUM_SHIELDS_NEW(rawValue: ^self.leftMenuModel?.frame)?.getIconColor().cgColor
//            self.vwPentagonCard.shield = ^UserSingleton.shared.loggedInUser?.data?.shield
//            self.vwPentagonCard.isFemale = ^UserSingleton.shared.loggedInUser?.data?.isFemale
            break
            
        }
        

         
    }
    
    private func openWhatsNew(){
        
        let vc = StoryboardScene.SideMenu.whatsNewViewController.instantiate()
        vc.popUpType = PopType.whatsNew
        vc.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(vc)
        
    }
    
    func onLogout(){
        
        UserSingleton.shared.unreadChatCount = 0
        UserDefaults.standard.set(false, forKey: Keys.isGuestLogin.rawValue)
        UserDefaults.standard.set(false, forKey: "profileUpdatePopUp")

        UserDefaults.standard.removeObject(forKey: "GrintafyUser")
        UserDefaults.standard.removeObject(forKey: "Contacts")
        SocketIOManager.sharedInstance.disconnectSocketOnLogout()
        if let appdelegate =  UIApplication.shared.delegate as? AppDelegate {
            appdelegate.logout()
            //TO DO Phase 3
            if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
                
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
                NotificationCenter.default.removeObserver(vc.leftVc?.displayModeVC as Any)
                
                vc.leftVc?.homeTabVC?.selectedIndex = 3
                vc.leftVc?.homeTabVC?.setViewControllers([], animated:false)
                
                vc.leftVc = nil
                vc.leftVc?.homeTabVC = nil
                vc.leftVc?.settingVC = nil
                vc.leftVc?.displayModeVC = nil
                vc.leftVc?.profileVC = nil
                vc.leftVc?.promotionVC = nil
                vc.leftVc?.paymentHistory = nil
                vc.leftVc?.LikedFiledVC = nil
                vc.contentViewController = nil
                redDotFeeds = nil
                redDotNotif = nil
            }

        }
        
    }
    
    func apiLogout() {
        
        APIManager.shared.request(with: LoginEndpoint.playerLogOut , completion: { [weak self] (response) in
            
            switch response {
            case .success(_):

                self?.onLogout()
                
                break
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    //MARK:- Configure LeftMenu TableView
    
    func configureTableView() {
        
        var allTitles = SideBar.all()
        var allIcons = SideBar.allIcons()
    
        
        LeftMenuDataSource = LeftMenuTableDataSource(items: allTitles , tableView: tableViewLeftMenu, cellIdentifier: CellIdentifiers.LeftMenuTableViewCell.rawValue, configureCellBlock: {[weak self] (cell, item, indexpath) in
            
             let cell = cell as? LeftMenuTableViewCell
            
            
             cell?.lblTitle.text = (item as? String)?.localized
            
            
            
           
             cell?.contentView.backgroundColor = .clear
            
            
            if L102Language.isRTL {
                cell?.lblTitle.textAlignment = .right
                
            }else {
                cell?.lblTitle.textAlignment = .left
            }
            
            if let value = indexpath?.row {
            
                cell?.lblBadgeCount.isHidden = value != SideBar.Promotions.index
                
                if ^self?.leftMenuModel?.promoCount == 0 {
                    cell?.lblBadgeCount.isHidden = true
                }
                
                cell?.lblBadgeCount.text = ^self?.leftMenuModel?.promoCount?.toString
                cell?.separator.isHidden = value != SideBar.Contact.index
                cell?.separator.backgroundColor = #colorLiteral(red: 0.2274509804, green: 0.2274509804, blue: 0.2274509804, alpha: 1) //UIColor(red:1, green:1, blue:1, alpha:0.2)
                cell?.lblTitle.font = (value >= SideBar.Contact.index) ? UIFont(name: AppFontName.meduim.get(), size: 14) : UIFont(name: AppFontName.meduim.get(), size: 16)
               // cell?.lblTitle.textColor = (value >= SideBar.Contact.index) ? UIColor(red:0.13, green:0.13, blue:0.13, alpha:0.3) : UIColor(red:0.13, green:0.13, blue:0.13, alpha:1)
                
//                cell?.lblTitle.textColor = (value >= SideBar.Contact.index) ? UIColor(red:1, green:1, blue:1, alpha:0.7) : .white
                
                if (^indexpath?.row == 0 && UserSingleton.shared.isGrintafyPlusAvail){
                    cell?.lblTitle.setGrintafyPlusGradient()
                    
                    if (UserSingleton.shared.menuModal == nil){
                        
                        cell?.lblRenew.isHidden = true

                    }else{
                        cell?.lblRenew.isHidden = (UserSingleton.shared.menuModal?.gplus?.grintafyPlusSince != nil && ^UserSingleton.shared.menuModal?.gplus?.grintafyPlus == false) == false
                    }

                }else{
                    cell?.lblRenew.isHidden = true
                    cell?.lblTitle.textColor = UIColor.white
                }
                
                cell?.imgView.image = allIcons[value]
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
//            let isGuestLogin = Utility.shared.gue
            let cell = self?.tableViewLeftMenu.cellForRow(at: indexPath) as? LeftMenuTableViewCell
            
           
            self?.selectedIndex = indexPath.row
            let isGuestLogin = Utility.shared.guestLogin()
            if isGuestLogin && (indexPath.row == SideBar.Profile.index ||  indexPath.row == SideBar.ShareApp.index || indexPath.row == SideBar.MyBookings.index || indexPath.row == SideBar.Promotions.index || indexPath.row == SideBar.Likedfields.index || indexPath.row == SideBar.PaymentHistory.index) {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            cell?.contentView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            switch (indexPath.row) {
                
            case SideBar.Home.index : // home
                self?.switchHome()
                
            case SideBar.Profile.index: //  my Profile
                
                if (UserSingleton.shared.isConfirmDetails){
                    
//                    NotificationCenter.default.post(name: NSNotification.Name(rawValue: "CONFIRM_DETAILS"), object: nil, userInfo: nil)
                    self?.checkForRegistrationMissingDetails()
                    break
                }else{
                    
                    self?.isHomeSelected = false
                    self?.profileVC?.isMyprofile = true
                    self?.profileVC?.isFirstTime = true
                    self?.profileVC?.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                    self?.sideBarController.contentViewController = self?.profileVC
                    
                    ez.runThisAfterDelay(seconds: 0.2) {
                    
                        self?.apiProfileForcePopupCheck()
                        
                    }
                    
                    
                }
                
            case SideBar.Achievements.index: //  my Profile
                
                if (UserSingleton.shared.isConfirmDetails){
                    
//                    NotificationCenter.default.post(name: NSNotification.Name(rawValue: "CONFIRM_DETAILS"), object: nil, userInfo: nil)
                    self?.checkForRegistrationMissingDetails()
                    break
                }else{
                    
                    self?.isHomeSelected = false;
                    self?.profileVC?.isMyprofile = true
                    self?.profileVC?.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                    self?.profileVC?.isFromTryout = false
                    self?.profileVC?.scrollToAchievemnt = true
                    self?.profileVC?.scrollToAcheivement()
                    self?.sideBarController.contentViewController = self?.profileVC
                    
                }
                
            case SideBar.TheElite.index: // the elite
                
                if let vc = R.storyboard.sideMenu.topRatingsViewController() {
                    self?.pushVC(vc)
                }
                
            case SideBar.Promotions.index: // Promotion VC
                
                if Utility.shared.guestLogin() {
                    Utility.shared.showGuestLoginPopUp()
                    return
                }
                
                self?.isHomeSelected = false
                self?.sideBarController.contentViewController = self?.promotionVC
                
            case SideBar.Wallet.index: // Promotion VC
                break
//                if Utility.shared.guestLogin() {
//                    Utility.shared.showGuestLoginPopUp()
//                    return
//                }
//
//                self?.isHomeSelected = false
//                self?.sideBarController.contentViewController = self?.promotionVC
                
            case SideBar.PaymentHistory.index: // Promotion VC
                
                if Utility.shared.guestLogin() {
                    Utility.shared.showGuestLoginPopUp()
                    return
                }
                
                self?.isHomeSelected = false
                self?.sideBarController.contentViewController = self?.paymentHistory
                self?.paymentHistory?.apiTransactionsList(pageNo: 1, search: nil, type: "game")

            case SideBar.TopRanking.index:
              break
//                if   let vc = self?.eliteVC{
//                    self?.pushVC(vc)
//                }
                
            case SideBar.MyBookings.index:

                if Utility.shared.guestLogin() {
                    Utility.shared.showGuestLoginPopUp()
                    return
                }
                
                let vc = StoryboardScene.Feed2.bookingViewController.instantiate()
                    self?.pushVC(vc)
                
                
            case SideBar.Likedfields.index: // Liked Fields
                
                if Utility.shared.guestLogin() {
                    Utility.shared.showGuestLoginPopUp()
                    return
                }
                self?.sideBarController.contentViewController = self?.LikedFiledVC
                self?.LikedFiledVC?.arrLikedFields = []
                self?.LikedFiledVC?.pageNo = 1
                self?.LikedFiledVC?.apiLikedFields(pageNo: 1)
                self?.isHomeSelected = false

            case SideBar.Settings.index: // setting
                self?.sideBarController.contentViewController = self?.settingVC
                self?.isHomeSelected = false


            case SideBar.Contact.index: // contact us
                
                if let vc = R.storyboard.sideMenu.contactUsViewController() {
                    self?.pushVC(vc)
                }
                
            case SideBar.ShareApp.index: //Share App
                self?.shareApp()

            case SideBar.Logout.index:
                self?.actionLogout()
                
            case SideBar.GrintafyPlus.index:
                
                cell?.contentView.backgroundColor = UIColor.clear
                if Utility.shared.guestLogin() {
                    Utility.shared.showGuestLoginPopUp()
                    return
                }
                                                
//                if (IAPManager.shared.isAlreadySubscriptionPurchased && UserSingleton.shared.isGrintafyPlus == false){
//
//                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Susbcription is already brought on another account".localized, type: .info)
//                    return
//                }
                
//                if (UserSingleton.shared.isGrintafyPlus){
//
//                    let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubsibedViewController.instantiate()
//                    vc.modalPresentationStyle = .overFullScreen
//                    ez.topMostVC?.presentVC(vc)
//
//                }else{
//
                    EventsManager.logEvent(withNameString: "side_menu_grintafy_plus", infoDictionary: nil)
                    
                    let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
                    vc.modalPresentationStyle = .overFullScreen
                    ez.topMostVC?.presentVC(vc)
                    
//                }
                
                
                
            default: break
            }
            
            self?.sideBarController.hideMenuViewController(true)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [weak self] in
                self?.tableViewLeftMenu.reloadData()
            })
            
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
            
            
        } , viewforHeaderInSection: nil)
    
        tableViewLeftMenu.delegate   = LeftMenuDataSource
        tableViewLeftMenu.dataSource = LeftMenuDataSource
        tableViewLeftMenu.reloadData()
    }
    
    @objc func switchHome(){
        
        let value = self.isHomeSelected
        


        if !value {
            
            if let vc = self.homeTabVC?.viewControllers?[0] as? FeedsViewController {
                vc.isShowLoader = false
            }

            self.sideBarController.contentViewController = self.homeTabVC
        }
        
        self.homeTabVC?.selectedIndex = 0
        
    }
    
    func openProfile(){
        
        self.isHomeSelected = false
        self.profileVC?.isMyprofile = true
        self.profileVC?.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
        self.sideBarController.contentViewController = self.profileVC
        
    }
    
    func checkForRegistrationMissingDetails() {
        
        if (UserSingleton.shared.isConfirmDetails){
            
            UserSingleton.shared.isConfirmDetails = false
            
            let vc = StoryboardScene.LoginAndSignup.AcademyRegisterPopupVC.instantiate()
            vc.popUpType = .registrationConfirmDetails
            vc.delegate = self
            self.presentVC(vc)
            
        }
        
    }
    
    func apiProfileForcePopupCheck() {
        
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.profilePopup(placement: "profile"), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let self = self else { return }
                guard let data = responseValue as? ProfilePopupData else {return}
            
                
                if ^data.popup{
                    UserSingleton.shared.confirmProfilePopupData = data
                    let vc = StoryboardScene.MarketPlace.profileForcePopupViewController.instantiate()
                    vc.popUpType = .campRegisterConfirmDetails
                    vc.profilePopupData = data
                    ez.topMostVC?.presentVC(vc)
                    UserSingleton.shared.confirmProfilePopupData = nil

                }
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    //MARK:- SHaare APP
    func shareApp() {
        
//        if Utility.shared.guestLogin() {
//            Utility.shared.showGuestLoginPopUp()
//            return
//        }
        self.handleShare()
        
    }
    
    
    // post share feature
    func handleShare() {
        
//        guard let userID = otherUserId else  {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let text = ^L102Language.isRTL ? "لازم تحمل تطبيق قرنتافاي- اول منصة اجتماعية للاعبي الكرة الغير محترفين.أحجز ملعبك🏟. العب تمرينك⚽. اتكلم عن كورتك 🗣. وابني ملفك الكروي✊🏼" : "You got to download Grintafy- the first social platform for amateur footballers. Book🏟.Ball⚽. Brag🗣. And build your football CV✊🏼"
        self.CreateBranchIOLink(type: DeeplinkType.appShare.rawValue , id : "", txt: text)
    }
    
    
//
//    //MARK: - BranchIO Func
//    override func CreateBranchIOLink(type: String , id : String , txt : String) {
//
//        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
//        branchUniversalObject.title = "Grintafy"
//
//        branchUniversalObject.contentDescription =  "Checkout this link"
//        branchUniversalObject.addMetadataKey("type", value: type)
//        branchUniversalObject.addMetadataKey("productId", value: id)
//
//        let linkProperties: BranchLinkProperties = BranchLinkProperties()
//        linkProperties.feature = "sharing"
//        linkProperties.channel = "facebook"
//
//        //        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
//        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
//        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
//        //
//        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
//
//            if error == nil {
//
//                GIFLoader.shared.hideGIFLoaderXib()
//
//                var isTxtNeeded = txt != nil ? txt + "\n" : ""
//                self?.openShareSheet(url : isTxtNeeded + url! )
//                isTxtNeeded = ""
//            }
//        }
//    }
//
//    func openShareSheet(url : String) {
//
//        //set up activity view controller
//        let feedToShare = [url]
//        let activityViewController = UIActivityViewController(activityItems: feedToShare , applicationActivities: nil)
//        activityViewController.popoverPresentationController?.sourceView = self.view // so that iPads won't crash
//
//        // exclude some activity types from the list (optional)
//        activityViewController.excludedActivityTypes = [UIActivityType.airDrop, UIActivityType.postToFacebook]
//
//        ez.runThisInMainThread {
//            // present the view controller
//            self.present(activityViewController, animated: true, completion: nil)
//        }
//    }
    
    //MARK: - Mail Composer
    
//    func plotMailComposerForContactUs() {
//
//        let mailComposeViewController = configuredMailComposeViewController()
//        if MFMailComposeViewController.canSendMail() {
//            self.present(mailComposeViewController, animated: true, completion: nil)
//
//        } else {
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.deviceDoesnotSupprtEmail".localized, type: .info)
//        }
//    }
//
//    func configuredMailComposeViewController() -> MFMailComposeViewController {
//        let mailComposerVC = MFMailComposeViewController()
//        mailComposerVC.mailComposeDelegate = self // Extremely important to set the --mailComposeDelegate-- property, NOT the --delegate-- property
//
//        mailComposerVC.setToRecipients(["info@grintafy.com"])
//        return mailComposerVC
//    }
//
//
//    // MARK: - MFMailComposeViewControllerDelegate Method
//    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
//        controller.dismiss(animated: true, completion: nil)
//    }
    
    //MARK: - IBAction RatedBy People List

    func actionRatedByPeople() {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.ratingByPeopleViewController.instantiate()
        pushVC(vc)
    }
    
    func actionRatedByGLive() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.ratingByPeopleViewController.instantiate()
        vc.loadListType = .gLive
        pushVC(vc)
    }
   
    func actionViewFullImg() {
        
        if let url = URL(string : leftMenuModel?.profilePicUrl?.original ?? "") {
            enlargeImage(image : url , refernceView : imageViewProfilePic)
        }
    }
    
    //MARK: - IBAction actionFollowers
    
    @IBAction func actionFollowers(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if let followers = self.leftMenuModel?.followers {
            let vc = StoryboardScene.SideMenu.followersListViewController.instantiate()
            vc.listCount = followers
            vc.profileData =  (anotherProfile : false , userId : UserSingleton.shared.loggedInUser?.data?._id)
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            navigationController.viewControllers = [vc]
            navigationController.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(navigationController)
//            presentVC(vc)

//            pushVC(vc)
        }
    }
    
    //MARK: - IBAction actionFollowing
    
    @IBAction func didTapLanguage(_ sender: Any) {
        
        if let vc = R.storyboard.sideMenu.changeLanguageViewController() {
            self.pushVC(vc)
        }
    }
    
    @IBAction func actionFollowing(_ sender: UIButton) {
        
        
        if let following = self.leftMenuModel?.following {
            
            let vc = StoryboardScene.SideMenu.followersListViewController.instantiate()
            vc.listCount = following
            vc.isFollowing = true
            vc.profileData =  (anotherProfile : false , userId : UserSingleton.shared.loggedInUser?.data?._id)
//            presentVC(vc)
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            navigationController.viewControllers = [vc]
            navigationController.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(navigationController)

//            pushVC(vc)
        }
    }
    
    //MARK: - IBAction actionLogout
    func actionLogout() {
        
        self.sideBarController.hideMenuViewController(true)
        
        Alerts.shared.showAlertWithActionBlock(title: "alertTitle.sureToLogout".localized , message: "", actionTitle: "alertTitle.logout".localized, viewController: self) { [weak self] in
            
            UserSingleton.shared.isShowGrintafyPlusActiveLabel = false
            if !Utility.shared.guestLogin(){
                self?.apiLogout()
            }else{
                self?.onLogout()
            }

        }
    }
    
    
    //MARK : - Function Notification Recieved  to refresh Slide Screen Data
    @objc func notificationReceived (_ notification: Notification) {
//        if hasAlreadyLoaded {
            apiHomeSlideScreenData()
//
//        } else {
//            hasAlreadyLoaded = true
//        }
    }
    @IBAction func actionLogout(_ sender: Any) {
        
        self.actionLogout()
        
    }
    
    @IBAction func actionDisplayMode(_ sender: Any) {
        
        AppMode.currentAppMode() != "light" ? self.changeAppMode(mode: "light") : self.changeAppMode(mode: "dark")
        UserDefaults.standard.set(false, forKey: "isGLiveEnabled")

    
//        self.displayModeVC?.isComingFromVC = IsComingFrom.changeAppMode
//        self.displayModeVC?.isFromLeftMenu = true
//        self.sideBarController.contentViewController = self.displayModeVC
//        self.isHomeSelected = false
//        self.sideBarController.hideMenuViewController(true)
//
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: {
//            self.tableViewLeftMenu.reloadData()
//        })
    }
    
    @IBAction func didTapMail(_ sender: UIButton) {
        
        if let vc = R.storyboard.sideMenu.contactUsViewController() {
            self.pushVC(vc)
        }
    }
    
    @IBAction func didTapShare(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        self.shareApp()
        
    }
    @IBAction func didTapSettings(_ sender: UIButton) {
   
        //todo premium account
        self.sideBarController.contentViewController = self.settingVC
        self.isHomeSelected = false
        self.sideBarController.hideMenuViewController(true)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: { [weak self] in
            self?.tableViewLeftMenu.reloadData()
        })
        
    }
    
    
    @objc func updateSwipeGesture(notification: Notification) {
        
        let profileFeedVC1 =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        profileFeedVC1.otherUserId = currentFeed?.createdById
        
        
        if (currentFeed?.createdById ?? "").isBlank || currentFeed?.advertisementData != nil || currentFeed?.feedType == "TOTM" || currentFeed?.feedType == "TOTW" || currentFeed?.feedType == "TOTM" || currentFeed?.feedType == "suggestion" || currentFeed?.feedType == "Location" {
            
            if L102Language.isRTL{

                SideMenuManager.default.leftMenuNavigationController = nil

            }else{

                SideMenuManager.default.rightMenuNavigationController = nil
                
            }
            
        }else{
            
            let isGuestLogin = Utility.shared.guestLogin()
            
            if L102Language.isRTL {
                
                SideMenuManager.default.leftMenuNavigationController = profileMenuNavigationController
                profileMenuNavigationController?.setViewControllers([profileFeedVC1], animated: false)
                
                
                SideMenuManager.default.rightMenuNavigationController = isGuestLogin ? nil : galleryMenuNavigationController
                
                
            }else{
                
                SideMenuManager.default.rightMenuNavigationController = profileMenuNavigationController
                profileMenuNavigationController?.setViewControllers([profileFeedVC1], animated: false)
                
                SideMenuManager.default.leftMenuNavigationController = isGuestLogin ? nil : galleryMenuNavigationController
                
            }
        }
    }
    
    @objc override func reloadApp() {
        redDotNotif = nil
        redDotFeeds = nil
        //TO DO Phase 3
          if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
              
              UserDefaults.standard.setValue(true, forKey: "setCenterTabButton")
              UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
              UserDefaults.standard.setValue(true, forKey: "checkChildTab")
              UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
              UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
              UserDefaults.standard.removeObject(forKey:  "checkIndexx")
              UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
              UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
              UserDefaults.standard.synchronize()
              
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
          
     //     self.tabBarController?.tabBar.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.95) : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.95)
          
          if #available(iOS 13.0, *) {
              let tag = 3848245
              
              let keyWindow = UIApplication.shared.connectedScenes
                  .map({$0 as? UIWindowScene})
                  .compactMap({$0})
                  .first?.windows.first
              
                keyWindow?.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            
              if let statusBar = keyWindow?.viewWithTag(tag) {
                  
                  statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                  
              }else{
                  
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

extension LeftMenuViewController:CustomPopUpViewControllerDelegate {
    
    func didConfirmedDetails() {
        
        self.openProfile()
        
    }
    
}



