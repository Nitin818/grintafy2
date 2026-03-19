////
////  HomeTabBarViewController.swift
////  Grintafy
////
////  Created by Aseem 14 on 17/07/17.
////  Copyright © 2017 com.example. All rights reserved.
////
//
//import UIKit
//import EZSwiftExtensions
//import SideMenu
//
//var redDotFeeds:UIView? = nil
//var redDotNotif:UIView? = nil
//
//class HomeTabBarViewController: KBTabBarViewController , UITabBarControllerDelegate  {
//
//    //MARK: - Property
//    var contentView: UIView?
//    var stack: UPStackMenu?
//    var bgView = UIView()
//    var imageTutorial = UIImageView()
//
//
//    var isTwitterAnimationEnable : Bool = false
//    var previousIndex = 0
//    var tabPressCountLibrary = 0
//    var tabPressCountDiscover = 0
//    var tabPressCountProfile = 0
//
//    @IBOutlet weak var frostyTabBar: FrostyTabBar!
//    private var revealingLoaded = false
//
//    var filterData:FeedFilterData?
//    var isProfileEnabled = (UserSingleton.shared.isShowAchievements && UserSingleton.isClubAccount == false && Utility.shared.guestLogin() == false)
//
//    override var selectedIndex: Int {
//        didSet {
//            shiftTheSliderToIndex(selectedIndex)
//            super.selectedIndex = selectedIndex
//        }
//    }
//    override var shouldAutorotate: Bool {
//        return revealingLoaded
//    }
//
//    deinit {
//        debugPrint("deinit ", self.className)
//        NotificationCenter.default.removeObserver(self)
//    }
//
//    func repositionBadge(tab: Int){
//
//       for badgeView in self.tabBarController!.tabBar.subviews[tab].subviews {
//
//           if NSStringFromClass(badgeView.classForCoder) == "_UIBadgeView" {
//              badgeView.layer.transform = CATransform3DIdentity
//              badgeView.layer.transform = CATransform3DMakeTranslation(-17.0, 1.0, 1.0)
//            }
//        }
//
//    }
//
//    override func awakeFromNib() {
//        super.awakeFromNib()
//
//        setTabBarItems()
//        UserSingleton.shared.isAppEnteredToHomePage = true
//    }
//
//    func setTabBarItems(){
//
//        let myTabBarItem1 = (self.tabBar.items?[0])! as UITabBarItem
//        myTabBarItem1.image = UIImage(named: "ic_feeds".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem1.selectedImage = UIImage(named: AppMode.isDarkMode ? "ic_feeds_dark".localized : "ic_feeds_light".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem1.title = ""
//
//
//        let myTabBarItem3 = (self.tabBar.items?[1])! as UITabBarItem
//        myTabBarItem3.image = UIImage(named: "ic_activities".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem3.selectedImage = UIImage(named: AppMode.isDarkMode ? "ic_activities_dark".localized : "ic_activities_light".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        myTabBarItem3.title = ""
//
//         let myTabBarItem2 = (self.tabBar.items?[2])! as UITabBarItem
//        myTabBarItem2.image = UIImage(named: "ic_discover".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem2.selectedImage = UIImage(named: AppMode.isDarkMode ? "ic_discover_dark".localized : "ic_discover_light".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem2.title = ""
//
//
//         let myTabBarItem5 = (self.tabBar.items?[3])! as UITabBarItem
//        if (UserSingleton.isClubAccount || UserSingleton.shared.isShowAchievements == false){
//
//            myTabBarItem5.image = UIImage(named: "ic_profile".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//            myTabBarItem5.selectedImage = UIImage(named: AppMode.isDarkMode ? "ic_profile_dark".localized : "ic_profile_light".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//
//        }else{
//
//            myTabBarItem5.image = UIImage(named: "ic_achievement".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//            myTabBarItem5.selectedImage = UIImage(named: AppMode.isDarkMode ? "ic_achievement_dark".localized : "ic_achievement_light".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        }
//
//        let myTabBarItem6 = (self.tabBar.items?[4])! as UITabBarItem
//        myTabBarItem6.image = UIImage(named: "ic_messages".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        myTabBarItem6.selectedImage = UIImage(named: AppMode.isDarkMode ? "ic_messages_dark".localized : "ic_messages_light".localized)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        myTabBarItem6.title = ""
//
//
////        repositionBadge(tab: 3)
//    }
//
//
//    //MARK: - ViewController LIfeCycle Function
//
//    override func viewDidLoad() {
//
//        super.viewDidLoad()
//
//        setTabBarItems()
//
//        tabBar.items?.forEach({ (obj) in
//
//            obj.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
//            obj.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
//        })
//
//        self.delegate = self
//        self.selectedIndex = UserSingleton.shared.defaultHomeSelectedIndex
//        self.previousIndex = UserSingleton.shared.defaultHomeSelectedIndex
//
//        UserSingleton.shared.defaultHomeSelectedIndex = 2
//        UserSingleton.shared.defaultHomeSelectedIndex = 2
//
//        if isProfileEnabled{
//
//            let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
//
//            setViewControllers([viewControllers![0],viewControllers![1],viewControllers![2],vc,viewControllers![4]], animated: false)
//
//        }else{
//
//            //uncomment to switch position of notification at last and messages at 3rd
//            setViewControllers([viewControllers![0],viewControllers![1],viewControllers![2],viewControllers![4],viewControllers![3]], animated: false)
//
//        }
//
////        self.delegate = self
////        self.selectedIndex = UserSingleton.shared.defaultHomeSelectedIndex
////        self.previousIndex = UserSingleton.shared.defaultHomeSelectedIndex
////
////        UserSingleton.shared.defaultHomeSelectedIndex = 2
////        UserSingleton.shared.defaultHomeSelectedIndex = 2
//
//        self.initialSetUp()
//
//        if !Utility.shared.guestLogin(){
//
//            NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: nil, queue: nil, using: { [weak self] (notif) in
//
//                if ^self?.tabBar.items?.count > 3 {
//
//                    //uncomment to switch badges of messages at last position
////                    self?.tabBar.items?[4].badgeValue = UserSingleton.shared.unreadChatCountStringValue
//
//                    //uncomment to switch position of notification at last and messages at 3rd
//                    self?.tabBar.items?[^self?.isProfileEnabled ? 4 : 3].badgeValue = UserSingleton.shared.unreadChatCountStringValue
//
//
//
//
//                    if (UserSingleton.shared.isShowFeedDot && redDotFeeds == nil){
//
//                        self?.addRedDotAtTabBarItemIndex(index: L102Language.isRTL ? 4 : 0, tag: 0)
//                        redDotFeeds?.isHidden = false
//
//                    }else{
//
//                        redDotFeeds?.isHidden = UserSingleton.shared.isShowFeedDot == false
//
//                    }
//
//                    if (redDotNotif == nil && UserSingleton.shared.isShowAchievements == false){
//
//                        self?.addRedDotAtTabBarItemIndex(index: L102Language.isRTL ? 0 : 4, tag: 1)
//                        redDotNotif?.isHidden = UserSingleton.shared.unreadNotificationCount == 0
//                    }else{
//
//
//                    }
//
//                }
//
//                UIApplication.shared.applicationIconBadgeNumber = 0
//            })
//
//        }
//
//        let unselectedColor = #colorLiteral(red: 0.5, green: 0.5, blue: 0.5, alpha: 1)
//        let selectedColor = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        UITabBarItem.appearance().setTitleTextAttributes([NSAttributedString.Key.foregroundColor : unselectedColor], for: .normal)
//        UITabBarItem.appearance().setTitleTextAttributes([NSAttributedString.Key.foregroundColor : selectedColor], for: .selected)
//        self.tabBarController?.tabBar.isTranslucent = true
//        self.tabBarController?.tabBar.backgroundImage = UIImage.image(with: UIColor.clear)
//        self.tabBarController?.tabBar.backgroundColor = .clear
//        self.frostyTabBar.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.95) : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.95)
//        UserSingleton.shared.tabbarController = self
//    }
//
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//    }
//
//    func addRedDotAtTabBarItemIndex(index: Int , tag : Int) {
//
//
//        let RedDotRadius: CGFloat = 5
//        let RedDotDiameter = RedDotRadius * 2
//
//        let TopMargin:CGFloat = UIScreen.main.bounds.height >= 812 ? 12 : 8
//
//        let TabBarItemCount = CGFloat(self.tabBar.items!.count)
//
//        let HalfItemWidth = view.bounds.width / (TabBarItemCount * 2)
//        var redDot:UIView? = nil
//
//
//        if tag == 0 {
//
//            let xOffset = HalfItemWidth * CGFloat((index * 2) + 1)
//
//            let imageHalfWidth: CGFloat = (self.tabBar.items![index] ).selectedImage!.size.width / 2
//
//            redDot = UIView(frame: CGRect(x: xOffset + (imageHalfWidth - (L102Language.isRTL ? 56 : 12)) , y: TopMargin, width: RedDotDiameter, height: RedDotDiameter))
//
//            redDot?.tag = tag
//            redDot?.backgroundColor = UIColor.red
//            redDot?.layer.cornerRadius = RedDotRadius
//
//            redDotFeeds?.removeFromSuperview()
//            redDotFeeds = redDot
//
//        } else {
//
//            let xOffset = HalfItemWidth * CGFloat((index * 2) + 1)//HalfItemWidth * CGFloat(L102Language.isRTL ? (index) : ((index * 2) + 1))
//
//            let imageHalfWidth: CGFloat = (self.tabBar.items![index] ).selectedImage!.size.width / 2
//            let x = L102Language.isRTL ? 20 : ((xOffset + (imageHalfWidth - (L102Language.isRTL ? 46 : 17))) - 8)
//            redDot = UIView(frame: CGRect(x: x , y: TopMargin, width: RedDotDiameter, height: RedDotDiameter))
//
//            redDot?.tag = tag
//            redDot?.backgroundColor = UIColor.red
//            redDot?.layer.cornerRadius = RedDotRadius
//
//            redDotNotif?.removeFromSuperview()
//            redDotNotif = redDot
//        }
//
//        self.tabBar.addSubview(redDot!)
//    }
//
//
//
//    //MARK: - Initial SetUp
//
//    func initialSetUp() {
//
//        //BackGroundView
//        bgView = UIView(frame: CGRect.zero)
//        bgView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
//        bgView.center = CGPoint(x: view.frame.size.width - 48.0 , y: view.frame.size.height - 104)
//
//        view.addSubview(bgView)
//
//
//        // UItap gesture on background View to close spinner Menu (Stack menu)
//        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.closeStackMenu(tapGestureRecognizer:)))
//        self.bgView.addGestureRecognizer(tapGestureRecognizer)
//
//        let tapGestureRecognizer1 = UITapGestureRecognizer(target: self, action: #selector(self.closeStackMenu(tapGestureRecognizer:)))
//        self.stack?.addGestureRecognizer(tapGestureRecognizer1)
//
//
//        ez.runThisAfterDelay(seconds: isTwitterAnimationEnable ? 2.8 : 0.0) { [weak self] in
//
//            // Spinner Menu
//            if UIDevice().userInterfaceIdiom == .phone {
//                switch UIScreen.main.nativeBounds.height {
//                case 1136:
//                    print("iPhone 5 or 5S or 5C or SE")
//                    self?.contentView = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 40))
//                default:
//                    self?.contentView = UIView(frame: CGRect(x: 0, y: 0, width: 56, height: 56))
//                }
//            }
//
//            self?.contentView?.backgroundColor = UIColor.clear
//            self?.contentView?.layer.cornerRadius = 6.0
//
//            let icon = UIImageView(image: #imageLiteral(resourceName: "ic_add_fab"))
//
//            icon.contentMode = .scaleAspectFill
//            if let frame = (self?.contentView?.frame.insetBy(dx: 0, dy: 8)){
//                icon.frame = frame
//            }
//
//
//            self?.contentView?.addSubview(icon)
//            self?.changeDemo(nil)
//
//            let newUser = false//UserDefaults.standard.bool(forKey: "newUser")
//            if !newUser  {
//                print("Not New User.")
//            } else {
//
//                //TutorialView
//                let topBottomSpace = (UIScreen.main.safeAreaHeightTop + UIScreen.main.safeAreaHeightBottom)
//                let frame =  CGRect(x: 0,
//                                    y: UIScreen.main.safeAreaHeightTop,
//                                    w: Screen.WIDTH,
//                                    h: (L102Language.isRTL ? Screen.HEIGHT + 4 : Screen.HEIGHT) - topBottomSpace)
//                self?.imageTutorial.frame = frame
//                self?.imageTutorial.contentMode = .scaleToFill
//                self?.imageTutorial.scaleImageFrameToWidth(width: (self?.view.frame.width)!)
//                self?.imageTutorial.image = L102Language.isRTL ? UIImage(named: "tutorialX_ar") : UIImage(named: "tutorialX_en")
//
//                let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self?.imageTapped(tapGestureRecognizer:)))
//                self?.imageTutorial.addGestureRecognizer(tapGestureRecognizer)
//                self?.imageTutorial.isUserInteractionEnabled = true
//                self?.view.addSubview((self?.imageTutorial)!)
//            }
//        }
//    }
//
//
//
//    //MARK: - handle Tap Getsure
//    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer) {
//
//        //        if  let vc = self.viewControllers?[0] as? FeedsViewController {
//
//        AdsManager.shared.apiAdvertisement(type: 1.0, fieldId:nil)
//
//        //            vc.apiAdvertisement(type: 1.0, fieldId: nil)
//        //      }
//
//        UserDefaults.standard.set(false, forKey: "newUser")
//
//        UIView.animate(withDuration: 0.25, delay: 0, options: .transitionCrossDissolve, animations: { [weak self] in
//
//            self?.imageTutorial.removeFromSuperview()
//
//        }, completion: nil)
//
//        if let discoverTabVC = self.viewControllers?.first(where: {$0.isKind(of: DiscoverTabNewViewController.self)}) as? DiscoverTabNewViewController{
//
//            discoverTabVC.isFromNewUserSignUp = true
//            discoverTabVC.viewDidLoad()
//
//        }
//
//    }
//
//    @objc func closeStackMenu (tapGestureRecognizer: UITapGestureRecognizer) {
//
//        stack?.closeStack()
//
//        ez.runThisAfterDelay(seconds: 0.25) { [weak self] in
//            self?.animateBG(true)
//        }
//    }
//
//    //MARK: - Button Action
//
//    @IBAction func changeDemo(_ sender: UIButton?) {
//
//        if((stack) == nil){
//            stack?.removeFromSuperview()
//        }
//
//        stack = UPStackMenu(contentView: contentView)
//        let tapGestureRecognizer1 = UITapGestureRecognizer(target: self, action: #selector(self.closeStackMenu(tapGestureRecognizer:)))
//        stack?.addGestureRecognizer(tapGestureRecognizer1)
//        if UIDevice().userInterfaceIdiom == .phone {
//            switch UIScreen.main.nativeBounds.height {
//            case 1136:
//                print("iPhone 5 or 5S or 5C or SE")
//                stack?.center = L102Language.isRTL ? CGPoint(x: 32 , y: view.frame.size.height - (self.tabBar.bounds.size.height + 52)) : CGPoint(x: view.frame.size.width - 32 , y: view.frame.size.height - (self.tabBar.bounds.size.height + 52))
//            default:
//                stack?.center = L102Language.isRTL ? CGPoint(x: 40 , y: view.frame.size.height - (self.tabBar.bounds.size.height + 52)) : CGPoint(x: view.frame.size.width - 40 , y: view.frame.size.height - (self.tabBar.bounds.size.height + 52))
//            }
//        }
//
//        stack?.delegate = self
//
//        let bookField  = UPStackMenuItem(image: #imageLiteral(resourceName: "ic_fab_book"), highlightedImage: nil, title: "buttonTitle.bookAField".localized)
//        let pickUpGame = UPStackMenuItem(image:AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_mygames_wt_s")  : #imageLiteral(resourceName: "ic_fab_game"), highlightedImage: nil, title: "buttonTitle.pickUpGame".localized)
//        let postFeed   = UPStackMenuItem(image: #imageLiteral(resourceName: "ic_fab_post"), highlightedImage: nil, title: "buttonTitle.postFeed".localized)
//        let createTryout = UPStackMenuItem(image: AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_add_tryout") : #imageLiteral(resourceName: "ic_tryout_light_theme") , highlightedImage: nil, title: "Create Tryout".localized)
//
//        let items = UserSingleton.isClubAccount ? [bookField  , createTryout  , postFeed] : [bookField  , pickUpGame  , postFeed]
//
//        items.forEachEnumerated { (idx: Int, item: Any) in
//
//            guard let temp = item as? UPStackMenuItem else {
//                return
//            }
//
//            temp.subviews.forEach { (view) in
//                if let btn = view as? UIButton,btn.imageView?.image != nil{
//
//                    btn.backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.white
//                }
//            }
//            temp.subviews[0].backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.white
//            temp.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black)
//        }
//
//        stack?.animationType = UPStackMenuAnimationType_progressive
//        stack?.stackPosition = UPStackMenuStackPosition_up
//
//        stack?.openAnimationDuration  = 0.4
//        stack?.closeAnimationDuration = 0.4
//
//        items.forEachEnumerated { (idx: Int, item: Any) in
//
//            guard let temp = item as? UPStackMenuItem else {
//                return
//            }
//            temp.labelPosition = L102Language.isRTL ? UPStackMenuItemLabelPosition_right : UPStackMenuItemLabelPosition_left
//        }
//
//        stack?.addItems(items)
//        self.view.addSubview(stack!)
//        stack?.isHidden = self.selectedIndex == 4
//    }
//
//    //MARK: - TabBar delegate
//    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
//        if Utility.shared.guestLogin(),
//            (viewController is ChatLogsViewController || viewController is ProfileViewController) {
//            Utility.shared.showGuestLoginPopUp()
//            shiftTheSliderToIndex(selectedIndex)
//            return false
//        }
//
//        return true
//    }
//
//    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
//
//        if let parentVC: LMRootViewController = self.parent as? LMRootViewController {
//            let shouldSwipe = !((viewController is MyGamesParentViewController) || (viewController is DiscoverTabNewViewController) || (viewController is FeedsViewController))
//            parentVC.leftEdgeGestureRecognizer.isEnabled = shouldSwipe
//            parentVC.rightEdgeGestureRecognizer.isEnabled = shouldSwipe
//            parentVC.panGestureRecognizer.isEnabled = shouldSwipe
//        }
////        self.frostyTabBar.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.95)
//
//
//        if(self.selectedIndex == 0) {
//            previousIndex = self.selectedIndex
//            if viewController is FeedsViewController {
//
//                let tabBarIndex = tabBarController.selectedIndex
//
//                if tabBarIndex == 0{
//
//                    if (^redDotFeeds?.isHidden == false){
//                        tabPressCountLibrary = 2
//                        redDotFeeds?.isHidden = true
//                    }
//
//                    tabPressCountLibrary += 1//tabPressCountLibrary + 1
//
//                    ez.runThisAfterDelay(seconds: 0.2) { [weak self] in
//
//                        self?.tabPressCountLibrary = 0
//
//                    }
//
//                    if tabPressCountLibrary == 2{
//
//                        if UserDefaults.standard.object(forKey: "followingOrForYou") != nil {
//                            if UserDefaults.standard.object(forKey: "followingOrForYou") as! String == "following" {
//                                NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: ["isPostCreated" : true])
//                            }else{
//                                NotificationCenter.default.post(name: NSNotification.Name(rawValue:"refreshForYouFeed"), object: nil)
//                            }
//                        }else{
//                            NotificationCenter.default.post(name: NSNotification.Name(rawValue:"refreshForYouFeed"), object: nil)
//                        }
//
//                        tabPressCountLibrary = 0
//                    }
//                }
//
//            }
//
//
//        } else if let vc = viewController as? DiscoverTabNewViewController {
//
//            if previousIndex == self.selectedIndex {
//
//                tabPressCountDiscover += 1//tabPressCountLibrary + 1
//
//                ez.runThisAfterDelay(seconds: 0.2) { [weak self] in
//
//                    self?.tabPressCountDiscover = 0
//
//                }
//
//                if tabPressCountDiscover == 2{
//
//                    vc.refreshOnTabTapped()
//                    self.tabPressCountDiscover = 0
//                }
//
////                vc.refreshOnTabTapped()
//            } else {
//                previousIndex = self.selectedIndex
//            }
//
//        } else if let vc = viewController as? MyGamesParentViewController {
//            if previousIndex == self.selectedIndex {
////                vc.refreshOnTabTapped()
//            } else {
//                previousIndex = self.selectedIndex
//            }
//            vc.apiGetActivityStatus()
//
//        } else if self.selectedIndex == 3 {
//
//            tabPressCountProfile += 1//tabPressCountLibrary + 1
//
//            ez.runThisAfterDelay(seconds: 0.2) { [weak self] in
//
//                self?.tabPressCountProfile = 0
//
//            }
//
//            previousIndex = self.selectedIndex
//            if let VC = viewController as? NotificationsViewController {
//
//                if !(^redDotNotif?.isHidden) {
//                    //VC.isShowLoader = true
//                    VC.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
//                }
//
//            }else if let VC = viewController as? ProfileViewController {
//
//                VC.btnBack?.isHidden = true
//                VC.isMyprofile = true
//                VC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
//                VC.isFromTryout = false
//                VC.isFromHome = true
//
//                if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
//
//                    VC.scrollToAchievemnt = true
//                    VC.scrollToAcheivement()
//
//                }
//
//                if tabPressCountProfile == 2{
//
//                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
//
//                        VC.scrollToAchievemnt = true
//                        VC.scrollToAcheivement()
//
//                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
//
//                    }else{
//
//                        VC.isMyprofile = true
//                        VC.isFirstTime = true
//                        VC.updateProfile()
//
//                    }
//
//                    self.tabPressCountProfile = 0
//                }
//            }
//
//        } else if(self.selectedIndex == 4) {
//
//            previousIndex = self.selectedIndex
//
//        }
//
//        let animation : CATransition = CATransition()
//        animation.type = CATransitionType.fade
//        animation.duration = 0.25
//        animation.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeIn)
//        self.view.window?.layer .add(animation, forKey: "fadeTransition")
//
//
//        let isShown =  UserDefaults.standard.value(forKey: "profileUpdatePopUp") as? Bool ?? false
//        if !isShown{
//            self.askProfileUpdatePopUp()
//        }
//    }
//
//    func askProfileUpdatePopUp(){
//
//        APIManager.shared.request(with: HomeEndPoint.askProfileUpdatePopUp, completion: { [weak self] (responseValue) in
//
//            guard let self = self else { return }
//
//            switch responseValue{
//
//            case .success(let response):
//
//                let dic = response as? Dictionary<String, Any>
//                let data = dic?["data"] as? Dictionary<String, Any>
//
//                if let shouldShow = data?["popup"] as? Bool{
//
//                    UserDefaults.standard.set(true, forKey: "profileUpdatePopUp")
//
//                    if shouldShow{
//
//                        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
//                        vc.popUpType = .profileUpdate
//                        self.presentVC(vc)
//                    }
//                }
//
//
//            case .failure(let str, _):
//                print("fewf")
//            }
//        }, loader: false)
//    }
//
//}
//
//
//extension HomeTabBarViewController : UPStackMenuDelegate {
//
//    //MARK: - UPStackMenuDelegate Delegate
//
//    func stackMenuWillOpen(_ menu: UPStackMenu!) {
//
//        animateBG(false)
//
//        if self.contentView?.subviews.count == 0 {
//            return
//        }
//    }
//
//    func stackMenuDidClose(_ menu: UPStackMenu!) {
//        animateBG(true)
//    }
//
//    func stackMenu(_ menu: UPStackMenu!, didTouch item: UPStackMenuItem!, at index: UInt) {
//
//        menu.closeStack()
//
//        if Utility.shared.guestLogin() {
//            Utility.shared.showGuestLoginPopUp()
//
//            return
//        }
//
//        switch (index) {
//
//        case 0:
//
//            if (UserSingleton.shared.isShowFieldsInDiscover){
//
//                EventsManager.logEvent(withNameString: "BookAFieldClickedOnMenu", infoDictionary: nil)
//                let vc = StoryboardScene.BookAField.initialScene.instantiate()
//                vc.isFromDiscoverTab = false
//                vc.isRequiredToShowGliveSlots = true
//                pushVC(vc)
//            }else{
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Fields in your country are currently unavailable".localized, type: .info)
//
//            }
//
//        case 1:
//
//            if !(^UserSingleton.shared.menuModal?.dataEnter){
//
//                // Add your desired action here
//                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
////                vc.modalPresentationStyle = .fullScreen
//                vc.block = { [weak self] in
//                    self?.openCreateGame()
//                }
//                self.present(vc, animated: false)
//
//            }else{
//                openCreateGame()
//            }
//
//        case 2 :
//
//            EventsManager.logEvent(withNameString: "PostFeedClickedOnMenu", infoDictionary: nil)
//            let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
//            vc.isFromFav = true
//            pushVC(vc)
//
//        case 3 :
//
//
//
//            EventsManager.logEvent(withNameString: "CreateTryoutClickedOnMenu", infoDictionary: nil)
//            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
//            vc.isFromTryout = true
//            self.pushVC(vc)
//
//
//        default:
//            break
//        }
//    }
//
//    func openCreateGame(){
//
//        EventsManager.logEvent(withNameString: "PickupGameClickedOnMenu", infoDictionary: nil)
//
//        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
//
//        if (clubAccount){
////                let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
//            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
//            vc.isFromTryout = true
//            self.pushVC(vc)
//
//        }else{
//
//            let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
//            self.pushVC(vc)
//
//        }
//    }
//
//    func animateBG(_ close: Bool) {
//
//        UIView.animate(withDuration: 0.25, delay: 0, options: .transitionCrossDissolve, animations: { [weak self] in
//            self?.bgView.alpha = close ? 0.0 : 1.0
//
//        }) {[weak self] (finished) in
//
//            if finished {
//
//                self?.bgView.frame  = close ? .zero : (self?.view.bounds ?? .zero)
//                self?.bgView.center = close ? (self?.stack?.center ?? .zero) : (self?.view.center ?? .zero)
////                self?.bgView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: 1.0, y: 1.0) : CGAffineTransform(scaleX: -1.0, y: 1.0)
//                //btnBack.imageView?.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
//            }
//        }
//        self.view.layoutIfNeeded()
//    }
//}
//
//
//
////extension UITabBarController {
////    func repositionBadgeLayer(_ badgeView: UIView) {
////        if NSStringFromClass(badgeView.classForCoder) == "_UIBadgeView" {
////            badgeView.layer.transform = CATransform3DIdentity
////            badgeView.layer.transform = CATransform3DMakeTranslation(-17.0, 1.0, 1.0)
////        }
////    }
////
////    func repositionBadges(tab: Int? = nil) {
////        if let tabIndex = tab {
////            for badgeView in self.tabBar.subviews[tabIndex].subviews {
////                repositionBadgeLayer(badgeView)
////            }
////        } else {
////            for tabBarSubviews in self.tabBar.subviews {
////                for badgeView in tabBarSubviews.subviews {
////                    repositionBadgeLayer(badgeView)
////                }
////            }
////        }
////    }
////}
