//
//  DiscoverTabViewController.swift
//  Grintafy
//
//  Created by cbl16 on 8/21/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import PullToRefreshKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SideMenu
import AVKit
import ContactsUI
import FirebaseAnalytics

class DiscoverTabViewController: BaseTabViewController,FeedsCellDelegate {
    
    @IBOutlet weak var btnMarketPlace: UIButton!
    func actionPostLikeCommentAndShare(indexpath: IndexPath?, tag: Int?) {
        
    }
    
    @IBOutlet weak var btnGoDown: UIButton!
    
    
    
    func actionViewProfile(id: String?) {
        
    }
    
    func actionFilterBtnPressed(senderTag: Int?) {
        
    }
    
    @IBOutlet weak var lblTitleJoinNow: UILabel!
    @IBOutlet weak var viewJoinNow: UIView!
    
    @IBOutlet weak var lblMarketPlace: UILabel!
    @IBOutlet weak var lblChallengeSubtitle: LabelSubTitle!
    @IBOutlet weak var lblChallengeTitle: LabelRadioTitle!
    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var viewChallenge: UIView!
    
    @IBOutlet weak var widthConstraintTopCard: NSLayoutConstraint!
    @IBOutlet weak var collectionViewAdvertisements: UICollectionView!
    @IBOutlet weak var viewAdvertisements: UIView!
    @IBOutlet weak var viewTryoutCard: UIView!
    @IBOutlet weak var viewTeams: UIView!
    @IBOutlet weak var viewTryout: UIView!
    @IBOutlet weak var collectionViewPlayersToWatch: UICollectionView!
    @IBOutlet weak var viewPlayersToWatch: UIView!
    @IBOutlet weak var collectionViewClubTeams: UICollectionView!
    @IBOutlet weak var collectionViewTryouts: UICollectionView!
    @IBOutlet weak var viewPlayersNearYou: UIView!
    @IBOutlet weak var collectionViewStories: UICollectionView!
    @IBOutlet weak var collectionViewSkills: UICollectionView!
    @IBOutlet weak var collectionViewGoals: UICollectionView!
    @IBOutlet weak var viewSuccessStories: UIView!
    @IBOutlet weak var viewFeaturedSkills: UIView!
    @IBOutlet weak var viewFeaturedGoals: UIView!
    @IBOutlet weak var viewAcademy: UIView!
    @IBOutlet weak var lblAcademies: UILabel!
    @IBOutlet weak var btnAcademy: UIButton!
    @IBOutlet weak var imageViewAcademy: UIImageView!
    @IBOutlet weak var widthConstraintCards: NSLayoutConstraint!
    @IBOutlet weak var viewWorkout: UIView!
    @IBOutlet weak var workoutScroll: UIScrollView!
    //MARK: - Outlets
    @IBOutlet var collectionViewActiveGames: UICollectionView?
    @IBOutlet var collectionViewActivePlayers: UICollectionView?
    @IBOutlet var collectionViewActiveFields: UICollectionView?
    @IBOutlet weak var btnViewAllSkills: UIButton!
    @IBOutlet var collectionViewPopularVideos: UICollectionView?
    @IBOutlet weak var viewActiveGames: UIView!
    @IBOutlet weak var scrollViewDiscover: UIScrollView?
    @IBOutlet weak var btnViewAllGoals: UIButton!
    @IBOutlet var btnViewAllGames: UIButton!
    @IBOutlet var btnViewAllPlayers: UIButton!
    @IBOutlet var btnViewAllFields: UIButton!
    @IBOutlet var btnViewAllVideos: UIButton!
    @IBOutlet var btnViewAllTryouts: UIButton!
    @IBOutlet var btnViewAllPlayerToWatch: UIButton!
    @IBOutlet weak var btnViewAllSuccessStories: UIButton!
    
    
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var vwBg: UIView!
    //    @IBOutlet weak var imgViewProfileImg: GrintafyPlayerCardImageView!
    
    @IBOutlet weak var imageViewTryout: UIImageView!
    @IBOutlet weak var btnTryout: UIButton!
    @IBOutlet weak var lblTryout: UILabel!
    @IBOutlet var btnGetReady: UIButton!
    @IBOutlet weak var imgVwGetReady: UIImageView!
    @IBOutlet weak var lblGetReady: UILabel!
    @IBOutlet var btnGames: UIButton!
    @IBOutlet weak var imgVwGames: UIImageView!
    @IBOutlet weak var lblGames: UILabel!
    @IBOutlet var btnPlayers: UIButton!
    @IBOutlet weak var imgVwPlayers: UIImageView!
    @IBOutlet weak var lblPlayers: UILabel!
    @IBOutlet var btnFields: UIButton!
    @IBOutlet weak var imgVwFields: UIImageView!
    @IBOutlet weak var lblFields: UILabel!
    
    @IBOutlet weak var lblTitleWhatAreYouLookingFor: UILabel!
    @IBOutlet weak var lblTitleActiveGames: UILabel!
    @IBOutlet weak var lblTitlePopularVideos: UILabel!
    @IBOutlet weak var lblTitlePopularPlayers: UILabel!
    
    @IBOutlet weak var viewWorkoutEnabled: UIView!
    @IBOutlet weak var viewPopulaVdes: UIView!
    @IBOutlet weak var btnGamesLeadingConstraint: NSLayoutConstraint!
    
    //MARK:- Properties
    var collectioDataSourceGames: CollectionViewDataSource?
    var collectioDataSourceTryoutGames: CollectionViewDataSource?
    var collectioDataSourcePlayers: CollectionViewDataSource?
    var collectioDataSourceTopPlayers: CollectionViewDataSource?
    var collectioDataSourceClubPlayers: CollectionViewDataSource?
    var collectioDataSourceFields: CollectionViewDataSource?
    var collectioDataSourceVideos: CollectionViewDataSource?
    var collectioDataSourceGoals: CollectionViewDataSource?
    var collectioDataSourceSkills: CollectionViewDataSource?
    var collectioDataSourceSuccessStories: CollectionViewDataSource?
    var collectioDataSourceAdvertisements: CollectionViewDataSource?
    
    var shouldLoadOnLocationUpdate = true
    var shouldShowLoader = true
    var gameCount: Int = 0
    var hasAlreadyLoaded = false
    var pageNo : Double  = 1.0
    var isWorkoutEnabled = false
    var arrPopularVideosList = [Feeds]()
    var arrSuccessStoriesList = [Feeds]()
    var discoverhomeData:DiscoverHomeData?
    var isFirstTime:Bool = true
    
    var showAcademy:Bool = false{
        didSet{
            viewAcademy?.isHidden = !showAcademy
            blockUpdateWidthOfCards?()
        }
    }
    var challenge:Challenge?
    var blockUpdateWidthOfCards:(()->())?
    var isContactSynced:Bool = false
    
    //    var blurEffectView:UIVisualEffectView? = nil
    
    override func setUpTheme() {
        
        viewJoinNow.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#132E20") : UIColor.white
        lblTitleJoinNow.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblTitleJoinNow.text = L102Language.isRTL ? "شارك الان" : "JOIN NOW"
        viewJoinNow.superview?.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#132E20").withAlphaComponent(0.3) : UIColor.white.withAlphaComponent(0.3)
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        imageViewAcademy.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_academy-dark.png") : #imageLiteral(resourceName: "ic_academy-light")
        imageViewTryout.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_tryout.png") : #imageLiteral(resourceName: "ic_tryout.png")
        imgVwGetReady.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_exercise_new.png") : #imageLiteral(resourceName: "ic_exercise_white_new.png")
        imgVwGames.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_games_discover_new.png") : #imageLiteral(resourceName: "ic_games_discover_white_new.png")
        imgVwPlayers.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_players_discover_new.png") : #imageLiteral(resourceName: "ic_players_discover_white_new.png")
        imgVwFields.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_field_discover_new.png") : #imageLiteral(resourceName: "ic_field_discover_white_new.png")
        btnViewAllPlayers.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllGames.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllVideos.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllGoals.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllSkills.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllSuccessStories.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        
        btnViewAllPlayerToWatch?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllTryouts?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        
        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (vwBg.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
        //            .bind({ $0.editProfileTextColor }, to: (lblTitleWhatAreYouLookingFor.rx.textColor))
        //            .bind({ $0.editProfileTextColor }, to: (lblTitleActiveGames.rx.textColor))
        //            .bind({ $0.editProfileTextColor }, to: (lblTitlePopularVideos.rx.textColor))
        //            .bind({ $0.editProfileTextColor }, to: (lblTitlePopularPlayers.rx.textColor))
            .disposed(by: self.disposeBag)
        
        themeService.rx
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnAcademy.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnMarketPlace.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnTryout.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGetReady.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnPlayers.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnFields.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (lblAcademies.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblTryout.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblGetReady.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblGames.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblPlayers.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblMarketPlace.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFields.rx.textColor))
            .disposed(by: self.disposeBag)
        
        lblTitleWhatAreYouLookingFor.textAlignment = L102Language.isRTL ? .right : .left
        
        blockUpdateWidthOfCards = { [weak self] in
            
            //            let moreThan3 = !(/self?.viewWorkout.isHidden) || !(/self?.viewTryout.isHidden) || !(/self?.viewAcademy.isHidden)
            //
            //            self?.widthConstraintTopCard?.constant = moreThan3 ? ((UIScreen.main.bounds.width - (32 + (12 * 2)))/3) - 12 : (UIScreen.main.bounds.width - (32 + (12 * 2)))/3
            
        }
        
        viewChallenge.isHidden = true
        
    }
    
    //MARK: - Life Cycle Functions
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    //    override func viewDidLoad() {
    //        super.viewDidLoad()
    //
    //        let blurEffect = UIBlurEffect(style: UIBlurEffect.Style.dark)
    //        let blurEffectView = UIVisualEffectView(effect: blurEffect)
    //        blurEffectView.frame = view.bounds
    //        blurEffectView.tag = 9
    //        blurEffectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    //        view.addSubview(blurEffectView)
    //
    //        btnGoDown.setTitle("", for: .normal)
    //        btnGoDown.setImage(UIImage.init(named: AppMode.isDarkMode ? "ic_down_arrow" : "ic_arrow_down"), for: .normal)
    //
    //        scrollViewDiscover?.delegate = self
    //
    //        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
    //        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
    //
    //        setUpTheme()
    //
    //        LocationManager.shared.delegate = self
    //
    //        onViewDidLoad()
    //
    //        appDel?.checkPendingRating()
    //
    //        footerRefreshStories()
    ////        self.footerRefresh()
    //        setTabBarIcon()
    //
    //        NotificationCenter.default.addObserver(self, selector: #selector(self.checkForRegistrationMissingDetails), name: NSNotification.Name(rawValue: "CONFIRM_DETAILS"), object: nil)
    //
    //        checkForLocationPermissoion()
    //
    //    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        //        setTabBarIcon()
        
    }
    
    
    func setTabBarIcon(){
        
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "ic_discover".localized
        let darkImageName = "ic_discover_dark".localized
        let lightImageName = "ic_discover_light".localized
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        Analytics.logEvent("open_discover_page", parameters: nil)
        
        
        redDotNotification?.isHidden = UserSingleton.shared.unreadNotificationCount == 0
        
        //        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "FEED_SWIPE_GESTURE"), object: nil, userInfo: ["value":false])
        
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        
        
        if L102Language.isRTL{
            let offsetWorkout = (^workoutScroll.contentSize.width - ^workoutScroll.frame.size.width)
            workoutScroll.setContentOffset(CGPoint.init(x: offsetWorkout, y: 0), animated: true)
            btnViewAllGames.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllPlayers.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllFields.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllVideos.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllTryouts.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllPlayerToWatch.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllGoals.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllSkills.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllSuccessStories.transform = CGAffineTransform(scaleX: -1, y: 1)
            
        }else {
            btnViewAllGames.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllPlayers.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllFields.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllVideos.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllTryouts.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllPlayerToWatch.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllGoals.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllSkills.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllSuccessStories.transform = CGAffineTransform(scaleX: 1, y: 1)
            
        }
        if hasAlreadyLoaded {
            //            reorderAndRefresh()
        } else {
            hasAlreadyLoaded = true
        }
        
        //        apiAcademyStatus()
        
        
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
        
        //        if isContactSynced == false{
        //
        //            self.syncContacts()
        //
        //        }
        //        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0 , execute: {
        //            self.rearrangeScreentoRTL()
        //        })
        
        //        openWhatsNew()
    }
    
    @IBAction func didTapGoDown(_ sender: Any) {
        
        let bottomOffset = CGPoint(x: 0, y: (^scrollViewDiscover?.contentSize.height - ^scrollViewDiscover?.bounds.size.height) + 56)
        scrollViewDiscover?.setContentOffset(bottomOffset, animated: true)
        
    }
    
    
    @IBAction func actionOpenSuccessStories(_ sender: Any) {
        
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.arrDataSource = self.collectioDataSourceSuccessStories?.items as! [Feeds]
        //                vc.pageNo = Int(self?.pageNo ?? 1.0)
        vc.selectedIndex = 0
        vc.pageNo = 1
        vc.isComingFromVC = IsComingFrom.successStories
        self.pushVC(vc)
        
    }
    
    
    //Header Refresh for Table View for post request
    func tableViewHeaderRefresh(_ table: UIScrollView?) {
        
        //        let header = table?.setUpHeaderRefresh { [weak self] in
        //
        //
        //
        //            self?.isFirstTime = true
        //
        //            self?.arrSuccessStoriesList = []
        //            self?.pageNo = 1
        //            table?.resetFooterToDefault()
        ////            self?.getHomeData()
        //            Task.detached {
        //                unowned let selfRef = self
        //                await selfRef.getHomeData()
        //            }
        //
        //            ez.dispatchDelay(0.8, closure: {
        //                table?.endHeaderRefreshing()})
        //        }
        //
        //        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        //        header?.imageRenderingWithTintColor = true
        //        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        //        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }
    
    func rearrangeScreentoRTL() {
        
        
        
        if L102Language.isRTL {
            let offsetX1: CGFloat = (^collectionViewActiveGames?.contentSize.width - ^collectionViewActiveGames?.frame.size.width)
            //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
            collectionViewActiveGames?.setContentOffset(CGPoint.init(x: offsetX1, y: 0), animated: true)
            
            let offsetX5: CGFloat = (^collectionViewTryouts?.contentSize.width - ^collectionViewTryouts?.frame.size.width)
            //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
            collectionViewTryouts?.setContentOffset(CGPoint.init(x: offsetX5, y: 0), animated: true)
            
            
            let offsetX2: CGFloat = (^collectionViewActivePlayers?.contentSize.width - (^collectionViewActivePlayers?.frame.size.width + (^collectioDataSourcePlayers?.items?.count > 2 ? UIScreen.main.bounds.width/3 - 20 : 0)))
            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
            collectionViewActivePlayers?.setContentOffset(CGPoint.init(x: offsetX2, y: 0), animated: true)
            
            
            let offsetX7: CGFloat = (^collectionViewPlayersToWatch?.contentSize.width - ^collectionViewPlayersToWatch?.frame.size.width - (^collectioDataSourceTopPlayers?.items?.count > 2 ? UIScreen.main.bounds.width/3 - 20 : 0))
            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
            collectionViewPlayersToWatch?.setContentOffset(CGPoint.init(x: offsetX7, y: 0), animated: true)
            
            
            
            let offsetX6: CGFloat = (^collectionViewClubTeams?.contentSize.width - ^collectionViewClubTeams?.frame.size.width - (^collectioDataSourceClubPlayers?.items?.count > 2 ? UIScreen.main.bounds.width/3 - 18 : 0))
            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
            collectionViewClubTeams?.setContentOffset(CGPoint.init(x: offsetX6, y: 0), animated: true)
            
            
            let offsetWorkout = (^workoutScroll.contentSize.width - ^workoutScroll.frame.size.width)
            workoutScroll.setContentOffset(CGPoint.init(x: offsetWorkout, y: 0), animated: true)
            let offsetX3: CGFloat = (^collectionViewActiveFields?.contentSize.width - ^collectionViewActiveFields?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewActiveFields?.setContentOffset(CGPoint.init(x: offsetX3, y: 0), animated: true)
            let offsetX4: CGFloat = (^collectionViewPopularVideos?.contentSize.width - ^collectionViewPopularVideos?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewPopularVideos?.setContentOffset(CGPoint.init(x: offsetX4, y: 0), animated: true)
            
            
            let offse1tX4: CGFloat = (^collectionViewStories?.contentSize.width - ^collectionViewStories?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewStories?.setContentOffset(CGPoint.init(x: offse1tX4, y: 0), animated: true)
            
            let offse2tX4: CGFloat = (^collectionViewSkills?.contentSize.width - ^collectionViewSkills?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewSkills?.setContentOffset(CGPoint.init(x: offse2tX4, y: 0), animated: true)
            
            let offse3tX4: CGFloat = (^collectionViewGoals?.contentSize.width - ^collectionViewGoals?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewGoals?.setContentOffset(CGPoint.init(x: offse3tX4, y: 0), animated: true)
            
            
            let offse3tX5: CGFloat = (^collectionViewAdvertisements?.contentSize.width - ^collectionViewAdvertisements?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewAdvertisements?.setContentOffset(CGPoint.init(x: offse3tX5, y: 0), animated: true)
            
            btnViewAllGames.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllPlayers.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllFields.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllVideos.transform = CGAffineTransform(scaleX: -1, y: 1)
            
            
        } else {
            
            collectionViewActiveGames?.setContentOffset(.zero, animated: true)
            collectionViewActiveFields?.setContentOffset(.zero, animated: true)
            collectionViewPopularVideos?.setContentOffset(.zero, animated: true)
            collectionViewTryouts?.setContentOffset(.zero, animated: true)
            collectionViewAdvertisements?.setContentOffset(.zero, animated: true)
            
            collectionViewActivePlayers?.setContentOffset(CGPoint.init(x: ^collectioDataSourcePlayers?.items?.count > 2 ? UIScreen.main.bounds.width/3 - 20 : 0, y: 0), animated: true)
            collectionViewPlayersToWatch?.setContentOffset(CGPoint.init(x: ^collectioDataSourceTopPlayers?.items?.count > 2 ? UIScreen.main.bounds.width/3 - 20 : 0, y: 0), animated: true)
            collectionViewClubTeams?.setContentOffset(CGPoint.init(x: ^collectioDataSourceClubPlayers?.items?.count > 2 ? UIScreen.main.bounds.width/3 - 18 : 0, y: 0), animated: true)
            
            
            collectionViewStories?.setContentOffset(.zero, animated: true)
            collectionViewSkills?.setContentOffset(.zero, animated: true)
            collectionViewGoals?.setContentOffset(.zero, animated: true)
            
            btnViewAllGames.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllPlayers.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllFields.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllVideos.transform = CGAffineTransform(scaleX: 1, y: 1)
            
        }
        
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        btnLiveGames?.isHidden = !(GLiveConstants.isGliveEnabled && /discoverhomeData?.gliveGames)
    }
    
    func refreshOnTabTapped() {
        //shouldShowLoader = true
        self.isFirstTime = true
        DispatchQueue.main.async { [weak self] in
            guard let self = self else {return}
            self.scrollViewDiscover?.setContentOffset(.zero, animated: false)
        }
        
        reorderAndRefresh()
        
        
    }
    
    func reorderAndRefresh() {
        
        //        self.getHomeData()
        Task.detached {
            unowned let selfRef = self
            await selfRef.getHomeData()
        }
        //        self.apiAcademyStatus()
        
        
        
        //        self.syncContacts()
        
        //        scrollViewDiscover?.setContentOffset(.zero, animated: true)
        //        if L102Language.isRTL {
        //            let offsetX1: CGFloat = (/collectionViewActiveGames?.contentSize.width - /collectionViewActiveGames?.frame.size.width)
        //            //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
        //            collectionViewActiveGames?.setContentOffset(CGPoint.init(x: offsetX1, y: 0), animated: true)
        //            let offsetX2: CGFloat = (/collectionViewActivePlayers?.contentSize.width - /collectionViewActivePlayers?.frame.size.width)
        //            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
        //            collectionViewActivePlayers?.setContentOffset(CGPoint.init(x: offsetX2, y: 0), animated: true)
        //            let offsetWorkout = (/workoutScroll.contentSize.width - /workoutScroll.frame.size.width)
        //            workoutScroll.setContentOffset(CGPoint.init(x: offsetWorkout, y: 0), animated: true)
        //            let offsetX3: CGFloat = (/collectionViewActiveFields?.contentSize.width - /collectionViewActiveFields?.frame.size.width)
        //            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
        //            collectionViewActiveFields?.setContentOffset(CGPoint.init(x: offsetX3, y: 0), animated: true)
        //            let offsetX4: CGFloat = (/collectionViewPopularVideos?.contentSize.width - /collectionViewPopularVideos?.frame.size.width)
        //            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
        //            collectionViewPopularVideos?.setContentOffset(CGPoint.init(x: offsetX4, y: 0), animated: true)
        //
        //
        //            let offse1tX4: CGFloat = (/collectionViewStories?.contentSize.width - /collectionViewStories?.frame.size.width)
        //            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
        //            collectionViewStories?.setContentOffset(CGPoint.init(x: offse1tX4, y: 0), animated: true)
        //
        //            let offse2tX4: CGFloat = (/collectionViewSkills?.contentSize.width - /collectionViewSkills?.frame.size.width)
        //            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
        //            collectionViewSkills?.setContentOffset(CGPoint.init(x: offse2tX4, y: 0), animated: true)
        //
        //            let offse3tX4: CGFloat = (/collectionViewGoals?.contentSize.width - /collectionViewGoals?.frame.size.width)
        //            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
        //            collectionViewGoals?.setContentOffset(CGPoint.init(x: offse2tX4, y: 0), animated: true)
        //
        //
        //        } else {
        //            collectionViewActiveGames?.setContentOffset(.zero, animated: true)
        //            collectionViewActivePlayers?.setContentOffset(.zero, animated: true)
        //            collectionViewActiveFields?.setContentOffset(.zero, animated: true)
        //            collectionViewPopularVideos?.setContentOffset(.zero, animated: true)
        //
        //            collectionViewStories?.setContentOffset(.zero, animated: true)
        //            collectionViewSkills?.setContentOffset(.zero, animated: true)
        //            collectionViewGoals?.setContentOffset(.zero, animated: true)
        //        }
    }
    
    //MARk:- Function Refresh footer
    
    //    func footerRefresh() {
    //
    //        _ = collectionViewPopularVideos?.setUpRightRefresh { [weak self] in
    //
    //            //MARK:- Change title pullToRefresh
    //
    //            self?.pageNo += 1.0
    //
    //            guard let page = self?.pageNo else {return}
    //            self?.apiGetVideos(pageNo: page)
    //
    //            print("yesss")
    //            ez.dispatchDelay(0.8, closure: {
    //                self?.collectionViewPopularVideos?.endFooterRefreshing()
    //            })
    //
    //            }.SetUp { (footer) in
    //                footer.setText("", mode: RefreshKitLeftRightText.releaseToAction)
    //                footer.setText("", mode: RefreshKitLeftRightText.scrollToAction)
    //        }
    //
    //    }
    
    func footerRefreshStories() {
        
        collectionViewStories.removeSideRefresh(at: .right)
        
        let right = DefaultRefreshRight.right()
        right.setText("", mode: .scrollToAction)
        right.setText("", mode: .releaseToAction)
        
        right.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        right.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        right.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        
        collectionViewStories.configSideRefresh(with: right, container: self, at: .right) { [weak self] in
            
            self?.pageNo += 1.0
            
            guard let page = self?.pageNo else {return}
            self?.apiGetVideos(pageNo: page)
            
        }
        
        
        //        _ = collectionViewStories?.setUpRightRefresh { [weak self] in
        //
        //            //MARK:- Change title pullToRefresh
        //
        //            self?.pageNo += 1.0
        //
        //            guard let page = self?.pageNo else {return}
        //            self?.apiGetVideos(pageNo: page)
        //
        //            print("yesss")
        ////            ez.dispatchDelay(0.8, closure: {
        ////                self?.collectionViewStories?.endFooterRefreshing()
        ////            })
        //
        //            }.SetUp { (footer) in
        //                footer.setText("", mode: RefreshKitLeftRightText.releaseToAction)
        //                footer.setText("", mode: RefreshKitLeftRightText.scrollToAction)
        //        }
        
    }
    
    @IBAction func didTapActiveTryout(_ sender: UIButton) {
        
        moveToTryout()
        
    }
    
    @IBAction func didTapPlayersToWatch(_ sender: UIButton) {
        
        let  topVC = StoryboardScene.SideMenu.topViewController.instantiate()
        topVC.titleNav = "eliteTopMan".localized
        topVC.topListViewController.isFromDiscover = true
        topVC.isFromDiscover = true
        topVC.type = .Motm
        self.pushVC(topVC)
    }
    
    @IBAction func btnActionAcademies(_ sender: UIButton) {
        
        moveToAcademy()
    }
    
    //MARK:- Show Games Listings
    @IBAction func btnActionGames(_ sender: UIButton) {
        
        if sender == btnTryout{
            moveToTryout()
        }else{
            EventsManager.logEvent(withNameString: "DiscoverGamesIconTapped", infoDictionary: nil)
            moveToGames()
        }
        
    }
    
    @IBAction func didTapChallenge(_ sender: Any) {
        
        let vc = StoryboardScene.Challenge.challengeLandingViewController.instantiate()
        vc.challenge = challenge
        
        self.pushVC(vc)
        
        //        let vc = StoryboardScene.New.paymentHistoryViewController.instantiate()
        //
        //        self.pushVC(vc)
        
    }
    
    //MARK:- Show Fields Listings
    @IBAction func btnActionFields(_ sender: UIButton) {
        EventsManager.logEvent(withNameString: "DiscoverFieldsIconTapped", infoDictionary: nil)
        moveToFields()
    }
    
    //MARK:- Show Players Listings
    @IBAction func btnActionPlayer(_ sender: UIButton) {
        
        //        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
        //        vc.popUpType = .profileUpdate
        //        vc.bookingConfirmedText =  "self.popUpMsg"
        //        self.presentVC(vc)
        
        
        //        guard let vc = R.storyboard.gLive.liveGameStreamingViewController() else {return}
        ////        vc.gameId = id
        //        pushVC(vc)
        
        EventsManager.logEvent(withNameString: "DiscoverPlayersIconTapped", infoDictionary: nil)
        moveToPlayers()
    }
    
    @IBAction func btnActionWorkout(_ sender: Any) {
        EventsManager.logEvent(withNameString: "DiscoverWorkoutIconTapped", infoDictionary: nil)
        moveToWorkouts()
        
    }
    
    
}

//MARK:- Custom Functions
extension DiscoverTabViewController {
    
    ///MARK:- onViewDidLoad
    @objc func onViewDidLoad() {
        
        self.tableViewHeaderRefresh(scrollViewDiscover)
        viewWorkoutEnabled.isHidden = false
        
        configureCollectionViewTopPlayers()
        configureCollectionViewForGames()
        configureCollectionViewCLubPlayers()
        configureCollectionViewForTryouts()
        configureCollectionViewForPlayers()
        configureCollectionViewForFields()
        configureCollectionViewAdverisements()
        //        configureCollectionViewForVideos()
        configureCollectionViewGoals()
        configureCollectionViewSkills()
        configureCollectionViewSuccessStories()
        //        self.getHomeData()
    }
    
    func setWorkout(){
        
        viewWorkout.isHidden = !isWorkoutEnabled
        //        viewTryoutCard.isHidden = !(UserSingleton.shared.isTryoutEnabled ?? false)
        
        blockUpdateWidthOfCards?()
        
        
        //        if isWorkoutEnabled{
        //            viewWorkout.isHidden = false
        ////            viewWorkoutEnabled.isHidden = false
        ////            btnGamesLeadingConstraint.constant = self.btnGetReady.frame.size.width + 12
        //            btnGetReady.isHidden = false
        //            imgVwGetReady.isHidden = false
        //            lblGetReady.isHidden = false
        //        }else{
        //            viewWorkout.isHidden = true
        ////            viewWorkoutEnabled.isHidden = false //true
        ////            btnGamesLeadingConstraint.constant = 0
        //            btnGetReady.isHidden = true
        //            imgVwGetReady.isHidden = true
        //            lblGetReady.isHidden = true
        //        }
    }
}

//MARK:- TableView Configure and Handling Functions
extension DiscoverTabViewController {
    
    func configureCollectionViewForVideos() {
        
        collectionViewPopularVideos?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectioDataSourceVideos = CollectionViewDataSourceDiscover(items: arrPopularVideosList, collectionView: collectionViewPopularVideos, cellIdentifier: CellIdentifiers.PopularVideosCell.rawValue, headerIdentifier: "", cellHeight: 214, cellWidth: 136, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? PopularVideosCell, let item  = item as? Feeds, let indexPath = indexPath {
                //                cell.modelData = item
                //                cell.delegate = self
                cell.configureCell(model: item, indexPath: indexPath)
                cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.arrDataSource = self?.collectioDataSourceVideos?.items as! [Feeds]
            vc.selectedIndex = indexPath.row
            //                vc.pageNo = Int(self?.pageNo ?? 1.0)
            vc.isComingFromVC = IsComingFrom.discoverPopularVideos
            self?.pushVC(vc)
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewPopularVideos?.delegate   = collectioDataSourceVideos
        collectionViewPopularVideos?.dataSource = collectioDataSourceVideos
        
    }
    
    func configureCollectionViewGoals() {
        
        collectionViewGoals?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectioDataSourceGoals = CollectionViewDataSourceDiscover(items: arrPopularVideosList, collectionView: collectionViewGoals, cellIdentifier: CellIdentifiers.PopularVideosCell.rawValue, headerIdentifier: "", cellHeight: 214, cellWidth: 136, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? PopularVideosCell, let item  = item as? Feeds, let indexPath = indexPath {
                //                cell.modelData = item
                //                cell.delegate = self
                cell.configureCell(model: item, indexPath: indexPath)
                cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.arrDataSource = self?.collectioDataSourceGoals?.items as! [Feeds]
            vc.selectedIndex = indexPath.row
            //                vc.pageNo = Int(self?.pageNo ?? 1.0)
            vc.isComingFromVC = IsComingFrom.featuredGoal
            self?.pushVC(vc)
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewGoals?.delegate   = collectioDataSourceGoals
        collectionViewGoals?.dataSource = collectioDataSourceGoals
        
    }
    
    func configureCollectionViewSkills() {
        
        collectionViewSkills?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectioDataSourceSkills = CollectionViewDataSourceDiscover(items: arrPopularVideosList, collectionView: collectionViewSkills, cellIdentifier: CellIdentifiers.PopularVideosCell.rawValue, headerIdentifier: "", cellHeight: 214, cellWidth: 136, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? PopularVideosCell, let item  = item as? Feeds, let indexPath = indexPath {
                //                cell.modelData = item
                //                cell.delegate = self
                cell.configureCell(model: item, indexPath: indexPath)
                cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.arrDataSource = self?.collectioDataSourceSkills?.items as! [Feeds]
            vc.selectedIndex = indexPath.row
            //                vc.pageNo = Int(self?.pageNo ?? 1.0)
            vc.isComingFromVC = IsComingFrom.featuredSkill
            self?.pushVC(vc)
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewSkills?.delegate   = collectioDataSourceSkills
        collectionViewSkills?.dataSource = collectioDataSourceSkills
        
    }
    
    func actionViewMore(model:Advertisement){
        let url  = URL(string: model.url ?? "" )
        
        if let URL = url,UIApplication.shared.canOpenURL(URL) {
            
            self.apiNewAdsClick(modelAds: model)
            
            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                
                _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                
            }else{
                
                
                UIApplication.shared.open(url!, options: [:], completionHandler: nil)
            }
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
        }
    }
    
    func apiNewAdsClick(modelAds : Advertisement) {
        
        APIManager.shared.request(with:  NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: modelAds.viewId ?? ""), completion: {
            (response) in
            
            switch response {
            case .success(_):
                print("success")
                //                guard let url  = URL(string: modelAds.url ?? "www.google.com") else { return }
                //
                //                if UIApplication.shared.canOpenURL(url) {
                //                    UIApplication.shared.openURL(url)
                //                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func configureCollectionViewAdverisements() {
        
        collectionViewAdvertisements?.registerNibCollectionCell(nibName: CellIdentifiers.AdvertisementDiscoverCollectionViewCell.rawValue)
        
        collectioDataSourceAdvertisements = CollectionViewDataSourceDiscover(items: [], collectionView: collectionViewAdvertisements, cellIdentifier: CellIdentifiers.AdvertisementDiscoverCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 168, cellWidth: UIScreen.main.bounds.width - 32, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? AdvertisementDiscoverCollectionViewCell {
                
                cell.modelAds = item as? Advertisement
                cell.delegate = self
                cell.index = indexPath
                cell.layer.cornerRadius = 4
                cell.layer.masksToBounds = true
                
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewAdvertisements?.delegate   = collectioDataSourceAdvertisements
        collectionViewAdvertisements?.dataSource = collectioDataSourceAdvertisements
        
    }
    
    func configureCollectionViewSuccessStories() {
        
        collectionViewStories?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectioDataSourceSuccessStories = CollectionViewDataSourceDiscover(items: arrSuccessStoriesList, collectionView: collectionViewStories, cellIdentifier: CellIdentifiers.PopularVideosCell.rawValue, headerIdentifier: "", cellHeight: 198, cellWidth: 136, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? PopularVideosCell, let item  = item as? Feeds, let indexPath = indexPath {
                //                cell.modelData = item
                //                cell.delegate = self
                //                cell.configureCell(model: item, indexPath: indexPath)
                
                cell.imageViewBgPic?.sd_setImage(with: URL.init(string: ^item.activityImage?[0].thumbnail), placeholderImage: UIImage(color: #colorLiteral(red: 25/255, green: 25/255, blue: 25/255, alpha: 1)), options: .highPriority, completed: nil)
                
                cell.imageViewPlayerPic.isHidden = true
                cell.lblSuccessStoryTitle?.text = item.textFeed
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                
                cell.placeHolderType = .players
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.arrDataSource = self?.collectioDataSourceSuccessStories?.items as! [Feeds]
            vc.selectedIndex = indexPath.row
            //                vc.pageNo = Int(self?.pageNo ?? 1.0)
            vc.isComingFromVC = IsComingFrom.successStories
            self?.pushVC(vc)
            
            //                self?.play(identifier: (self?.collectioDataSourceSuccessStories?.items?[indexPath.item] as? Feeds)?.activityImage?.first?.original ?? "")
            //                let vc = StoryboardScene.Home.itemsViewController.instantiate()
            //                vc.arrDataSource = self?.collectioDataSourceSuccessStories?.items as! [Feeds]
            //                vc.selectedIndex = indexPath.row
            //                vc.pageNo = Int(self?.pageNo ?? 1.0)
            //                vc.isComingFromVC = IsComingFrom.newDiscoverVideos
            //                self?.pushVC(vc)
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewStories?.delegate   = collectioDataSourceSuccessStories
        collectionViewStories?.dataSource = collectioDataSourceSuccessStories
        
    }
    
    func play(identifier:String){
        //        UIApplication.shared.beginIgnoringInteractionEvents()
        let videoURL = URL(string: identifier)
        let player = AVPlayer(url: videoURL!)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
        
    }
    
    func configureCollectionViewForGames() {
        
        collectionViewActiveGames?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectioDataSourceGames = CollectionViewDataSourceDiscover(items: nil, collectionView: collectionViewActiveGames, cellIdentifier: CellIdentifiers.DiscoverGameMapCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 180, cellWidth: Screen.WIDTH - 60, configureCellBlock: {[weak self] (cell, item, indexPath) in
            
            if let cell: DiscoverGameMapCollectionViewCell = cell as? DiscoverGameMapCollectionViewCell, let item:DiscoverGameData = item as? DiscoverGameData {
                cell.indexPath  = indexPath
                cell.item = item
                cell.delegate = self
                cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
                
                cell.btnGameOption?.setTitle(title, for: .normal)
                //                cell.btnGameOption?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
                
                //                themeService.rx
                //                    .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOption?.rx.borderColor)!))
                //                    .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOption?.rx.backgroundColor)!))
                //                    .disposed(by: self!.disposeBag)
                
                
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .games
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
                
                cell.btnUpper.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
                cell.btnLower.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
                cell.imgIcon.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_games_discover_new.png") : #imageLiteral(resourceName: "ic_games_discover_white_new.png")
                
                themeService.rx
                    .bind({ $0.discoverCreateGameBackgoundColor }, to: (cell.vwBg.rx.backgroundColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblAroundYou.rx.textColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblOr.rx.textColor))
                    .bind({ $0.headerProfilePicBorderColor }, to: (cell.btnUpper.rx.borderColor))
                    .bind({ $0.editProfileButtonBackgroundColor }, to: (cell.btnUpper.rx.backgroundColor))
                    .disposed(by: self!.disposeBag)
                
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            if let model = item as? DiscoverGameData {
                print(model.keyType)
                var key: GameSectionType? = self?.getGameType(keyType : model.keyType)
                if ^model.isCreator {
                    key = .Created
                }
                EventsManager.logEvent(withNameString: "ActiveGameTapped", infoDictionary: [ "gameName" : ^model.title])
                
                self?.apiGetGameDetails(gameId: model._id , gameType: key, isCreator: ^model.isCreator ? "true" : "false")
            }
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectioDataSourceGames?.sizeForItemAt = { [weak self] (indexPath)-> CGSize in
            
            
            if self?.collectioDataSourceGames?.items?[indexPath.row] as? DiscoverPlaceholderItem != nil {
                
                return CGSize(width: Screen.WIDTH - 66, height: 180)
                
            }else{
                
                return CGSize(width:Screen.WIDTH - 60 , height: 180)
                
            }
            
            
        }
        
        collectionViewActiveGames?.delegate   = collectioDataSourceGames
        collectionViewActiveGames?.dataSource = collectioDataSourceGames
        
    }
    
    func configureCollectionViewForTryouts() {
        
        let layout = (collectionViewTryouts.collectionViewLayout as? UICollectionViewFlowLayout)
        layout?.sectionInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 16)
        
        collectionViewTryouts?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectionViewTryouts?.register(UINib.init(nibName: "TryoutCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.TryoutCollectionViewCell.rawValue)
        
        collectioDataSourceTryoutGames = CollectionViewDataSourceDiscover(items: nil, collectionView: collectionViewTryouts, cellIdentifier: CellIdentifiers.TryoutCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 224, cellWidth: Screen.WIDTH - 48, configureCellBlock: {[weak self] (cell, item, indexPath) in
            
            if let cell: TryoutCollectionViewCell = cell as? TryoutCollectionViewCell, let item:DiscoverGameData = item as? DiscoverGameData {
                //                cell.indexPath = indexPath
                cell.item = item
                cell.delegate = self
                
                //                playerView.selectedMaxValue = CGFloat(joined)
                cell.playerCountView?.maxValue = CGFloat(^item.playersNeeded)
                cell.playerCountView?.selectedMaxValue = CGFloat(^item.joined)
                //                cell.delegate = self
                //                cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1 || ^item.keyType == 5) ? "Withdraw".localized : "Join".localized
                
                cell.btnGameOptions?.setTitle(title, for: .normal)
                cell.btnGameOptions?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
                
                themeService.rx
                    .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOptions?.rx.borderColor)!))
                    .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOptions?.rx.backgroundColor)!))
                    .disposed(by: self!.disposeBag)
                
                
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                
                cell.placeHolderType = .tryout
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
                
                cell.btnUpper.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
                cell.btnLower.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
                
                
                themeService.rx
                    .bind({ $0.discoverCreateGameBackgoundColor }, to: (cell.vwBg.rx.backgroundColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblAroundYou.rx.textColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblOr.rx.textColor))
                    .bind({ $0.headerProfilePicBorderColor }, to: (cell.btnUpper.rx.borderColor))
                    .bind({ $0.editProfileButtonBackgroundColor }, to: (cell.btnUpper.rx.backgroundColor))
                    .disposed(by: self!.disposeBag)
                
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            if let model = item as? DiscoverGameData {
                print(model.keyType)
                var key: GameSectionType? = self?.getGameType(keyType : model.keyType)
                if ^model.isCreator {
                    key = .Created
                }
                EventsManager.logEvent(withNameString: "ActiveGameTapped", infoDictionary: [ "gameName" : ^model.title])
                
                self?.apiGetGameDetails(gameId: model._id , gameType: key, isCreator: ^model.isCreator ? "true" : "false")
            }
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectioDataSourceTryoutGames?.sizeForItemAt = { [weak self] (indexPath)-> CGSize in
            
            
            if self?.collectioDataSourceTryoutGames?.items?[indexPath.row] as? DiscoverPlaceholderItem != nil {
                
                return CGSize(width: Screen.WIDTH - 56 , height: 206)
                
            }else{
                
                return CGSize(width:Screen.WIDTH - 56 , height: 232)
                
            }
            
            
        }
        
        collectionViewTryouts?.delegate   = collectioDataSourceTryoutGames
        collectionViewTryouts?.dataSource = collectioDataSourceTryoutGames
        
    }
    
    func configureCollectionViewTopPlayers() {
        
        collectionViewPlayersToWatch.clipsToBounds = false
        
        collectionViewPlayersToWatch?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        collectionViewPlayersToWatch?.register(UINib.init(nibName: "GrintaCardsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.GrintaCardsCollectionViewCell.rawValue)
        
        collectioDataSourceTopPlayers = CollectionViewDataSourceDiscover(items: nil, collectionView: collectionViewPlayersToWatch, cellIdentifier: CellIdentifiers.GrintaCardsCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 260, cellWidth: 180, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? GrintaCardsCollectionViewCell, let item  = item as? PlayerData, let indexPath = indexPath {
                
                cell.configureGrintaCard(obj: item, indexPath: indexPath,isTopPlayers:true)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            if  let model =  item as? PlayerData  {
                EventsManager.logEvent(withNameString: "ActivePlayerTapped", infoDictionary: [ "playerName" : ^model.fullName])
                self?.openOtherUserProfile(model: model , indexPath : indexPath)
            }
            
        }, willDisplayCell: { [weak self] (indexPath) in
            
            //                guard let item = self?.collectioDataSourceTopPlayers?.items?[indexPath.row],let cell = self?.collectionViewPlayersToWatch?.cellForItem(at: indexPath) else {return}
            //
            //                if let cell = cell as? GrintaCardsCollectionViewCell, let item  = item as? PlayerData {
            //
            //                    cell.configureGrintaCard(obj: item, indexPath: indexPath,isTopPlayers:true)
            //
            //                } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
            //                    cell.placeHolderType = .players
            //                    cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
            //                    cell.delegate = self
            //                }
            
            self?.updateCellsLayout(collectionView: self?.collectionViewPlayersToWatch)
            
        }, scrollViewDelegate:{ [weak self] (scrollView) in
            
            self?.updateCellsLayout(collectionView: self?.collectionViewPlayersToWatch)
            
        })
        
        collectionViewPlayersToWatch?.delegate   = collectioDataSourceTopPlayers
        collectionViewPlayersToWatch?.dataSource = collectioDataSourceTopPlayers
        
        
        
    }
    
    func updateCellsLayout(collectionView:UICollectionView?)  {
        
        let centerX = ^collectionView?.contentOffset.x + (^collectionView?.frame.size.width)/2
        
        for cell in collectionView?.visibleCells ?? [] {
            
            cell.layoutIfNeeded()
            
            var offsetX = centerX - cell.center.x
            if offsetX < 0 {
                offsetX *= -1
            }
            //            cell.transform = CGAffineTransform.identity
            let offsetPercentage = offsetX / (self.view.bounds.width * 1.5)
            let scaleX = 0.95-offsetPercentage
            cell.transform = CGAffineTransform(scaleX: scaleX, y: scaleX)
        }
    }
    
    func configureCollectionViewForPlayers() {
        
        //        let inset = (self.view.size.width - 210)/2   // 230 is Cell width
        //        collectionViewActivePlayers?.contentInset = UIEdgeInsets.init(top: 0, left: inset, bottom: 0, right: inset)
        //
        collectionViewActivePlayers?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        collectionViewActivePlayers?.register(UINib.init(nibName: "GrintaCardsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.GrintaCardsCollectionViewCell.rawValue)
        collectioDataSourcePlayers = CollectionViewDataSourceDiscover(items: nil, collectionView: collectionViewActivePlayers, cellIdentifier: CellIdentifiers.GrintaCardsCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 260, cellWidth: 180, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? GrintaCardsCollectionViewCell, let item  = item as? PlayerData, let indexPath = indexPath {
                
                cell.configureGrintaCard(obj: item, indexPath: indexPath)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            if  let model =  item as? PlayerData  {
                EventsManager.logEvent(withNameString: "ActivePlayerTapped", infoDictionary: [ "playerName" : ^model.fullName])
                self?.openOtherUserProfile(model: model , indexPath : indexPath)
            }
            
        }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
            
            self?.updateCellsLayout(collectionView: self?.collectionViewActivePlayers)
            
        })
        
        collectionViewActivePlayers?.delegate   = collectioDataSourcePlayers
        collectionViewActivePlayers?.dataSource = collectioDataSourcePlayers
        
    }
    
    func configureCollectionViewCLubPlayers() {
        
        collectionViewClubTeams?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        collectionViewClubTeams?.register(UINib.init(nibName: "GrintaCardsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.GrintaCardsCollectionViewCell.rawValue)
        collectioDataSourceClubPlayers = CollectionViewDataSourceDiscover(items: nil, collectionView: collectionViewClubTeams, cellIdentifier: CellIdentifiers.GrintaCardsCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 260, cellWidth: 180, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? GrintaCardsCollectionViewCell, let item  = item as? PlayerData, let indexPath = indexPath {
                
                cell.configureClubCard(obj: item)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.isWorkoutEnabled = self?.isWorkoutEnabled ?? false
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            if  let model =  item as? PlayerData  {
                
                EventsManager.logEvent(withNameString: "ActivePlayerTapped", infoDictionary: [ "playerName" : ^model.fullName])
                self?.openOtherUserProfile(model: model , indexPath : indexPath)
                
            }
            
        }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
            
            self?.updateCellsLayout(collectionView: self?.collectionViewClubTeams)
        })
        
        collectionViewClubTeams?.delegate   = collectioDataSourceClubPlayers
        collectionViewClubTeams?.dataSource = collectioDataSourceClubPlayers
        
    }
    
    func configureCollectionViewForFields() {
        collectionViewActiveFields?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectioDataSourceFields = CollectionViewDataSourceDiscover(items: nil, collectionView: collectionViewActiveFields, cellIdentifier: CellIdentifiers.PopularFieldCell.rawValue, headerIdentifier: "", cellHeight: 184.0, cellWidth: Screen.WIDTH - 60, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let self = self else {return}
            
            if let cell = cell as? PopularFieldCell, let item = item as? FieldsData, let indexPath = indexPath {
                cell.delegate = self
                cell.configureCell(model: item, indexPath: indexPath)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .fields
                cell.isWorkoutEnabled = self.isWorkoutEnabled
                cell.delegate = self
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            if  let model =  item as? FieldsData , let vcSelf =  self {
                let date =  self?.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString])
                
                EventsManager.logEvent(withNameString: "ActiveFieldTapped", infoDictionary: [ "fieldName" : ^model.name])
                
                self?.getFieldDetails(grpId: ^model.fieldId , index: indexPath.row , dates : date ,  isFromDiscoverTab : true , bookingDetail: (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil), delegate: vcSelf , indexPath : indexPath, isHideBottomBtn: false) // definition in Base Class
            }
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewActiveFields?.delegate   = collectioDataSourceFields
        collectionViewActiveFields?.dataSource = collectioDataSourceFields
        
    }
}

extension DiscoverTabViewController: PlayerListTableViewCellDelegate, FieldCellDelegate {
    //MARK: - open User Profile
    func openOtherUserProfile(model: PlayerData? , indexPath : IndexPath?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = model?._id
        vc.delegate = self
        vc.indexPath = indexPath
        self.pushVC(vc)
    }
    
    func inviteAndFollowPlayer(type : Int? , model : PlayerData? , indexPath: IndexPath?) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if type == 0 {
            
            guard let indexPath = indexPath else {return}
            guard let players = collectioDataSourcePlayers?.items, let model = players[indexPath.item] as? PlayerData else {return}
            
            if model.isFollowing == true {
                
                UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToUnfollow".localized, buttonText: "buttonTitle.unfollow".localized) { [weak self] in
                    
                    model.isFollowing = false
                    //                    self?.tableViewDiscoverPlayer.reloadRows(at: [indexPath], with: .none)
                    self?.collectioDataSourcePlayers?.items = players
                    self?.collectionViewActivePlayers?.reloadData()
                    self?.apiFollow(isFollow :  "0", otherUserId: model._id)
                }
                
            } else {
                
                model.isFollowing = true
                
                //                tableViewDiscoverPlayer.reloadRows(at: [indexPath], with: .none)
                collectioDataSourcePlayers?.items = players
                collectionViewActivePlayers?.reloadData()
                self.apiFollow(isFollow : "1" , otherUserId: model._id)
            }
            
        }else if type == 2 { //Share User Profile
            
            guard let userID = model?._id else  {return}
            GIFLoader.shared.showGIFLoaderXib()
            let text = L102Language.isRTL ? "سلام، شوف الملف الرياضي للاعب هذا في قرنتافاي ، شكله لعيب! ممكن نطلبه يلعب معنا تمرين او مباراه عبر التطبيق✊🏼" : "Hey, check out this player’s profile on Grintafy, we could invite him for a pickup game through the app , he seems good ✊🏼"
            self.CreateBranchIOLink(type: DeeplinkType.userProfileShare.rawValue , id : userID, txt: text)
            
        }else {
            
            let vc = StoryboardScene.DiscoverPlayer.gameListViewController.instantiate()
            vc.playerId = model?._id
            pushVC(vc)
        }
    }
    
    func actionLikeAndShare(indexpath: IndexPath?, tag: Int?) {
        
        guard let indexPath = indexpath else {return}
        
        if let model = self.collectioDataSourceFields?.items?[indexPath.item] as? FieldsData  {
            
            switch tag {
            case 1?:
                self.handleFieldsLikeFeature(indexPath : indexPath , model : model)
                
            case 2?:
                self.handleShare(indexPath : indexPath , model : model)
                
            default: break
            }
        }
    }
    
    // MARK: - Handle Fields Feature - Like  Share
    func handleFieldsLikeFeature (indexPath  : IndexPath , model : FieldsData) {
        
        
        let isLiked = model.isLiked == true ? "false" : "true"
        guard let model = self.collectioDataSourceFields?.items?[indexPath.item] as? FieldsData else {return}
        model.isLiked = isLiked.toBool()
        apiLikeField(isLike : isLiked , fieldId: model.fieldId)
    }
    
    // Field share feature
    func handleShare(indexPath  : IndexPath , model : FieldsData) {
        
        guard let fieldId = model.fieldId else {return}
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.fieldShared.rawValue , id : fieldId, txt: ^model.name)
    }
}

//MARK:- Button Actions
extension DiscoverTabViewController {
    
    //MARK:- Show Chat
    @IBAction func btnActionShowChat(_ sender: Any) {
        showChatVC()
    }
    
    func moveToMarketPlace(){
        
        Analytics.logEvent("discover_marketplace", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_marketplace", infoDictionary: nil)
        
    }
    
    func moveToGames() {
        
        Analytics.logEvent("discover_games", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_games", infoDictionary: nil)
        
        
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.isWorkoutEnabled = self.isWorkoutEnabled
        vc.isHaveAnyGliveGame = (^self.discoverhomeData?.gliveGames)
        if isWorkoutEnabled{
            vc.selectedIndex = 1
        }else{
            vc.selectedIndex = 0
            
        }
        pushVC(vc)
    }
    
    func moveToTryout() {
        
        Analytics.logEvent("discover_tryout", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_tryout", infoDictionary: nil)
        
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        //        vc.isTryout = true
        vc.isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
        vc.isWorkoutEnabled = self.isWorkoutEnabled
        if isWorkoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
            
        }
        pushVC(vc)
    }
    
    func moveToPlayers() {
        
        Analytics.logEvent("discover_players", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_players", infoDictionary: nil)
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isWorkoutEnabled = self.isWorkoutEnabled
        if isWorkoutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 4
        }else if isWorkoutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else{
            vc.selectedIndex = 2
        }
        
        pushVC(vc)
    }
    
    func moveToWorkouts() {
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.selectedIndex = 0
        vc.isWorkoutEnabled = self.isWorkoutEnabled
        pushVC(vc)
    }
    
    func moveToAcademy() {
        
        Analytics.logEvent("discover_academies", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_academies", infoDictionary: nil)
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.selectedIndex = 5
        pushVC(vc)
        
    }
    
    func moveToFields() {
        
        Analytics.logEvent("discover_fields", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_fields", infoDictionary: nil)
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        if isWorkoutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else if isWorkoutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
        
        vc.isWorkoutEnabled = self.isWorkoutEnabled
        pushVC(vc)
    }
    
    @IBAction func openActiveGames(_ sender: UIButton) {
        moveToGames()
    }
    
    @IBAction func openPopularPlayers(_ sender: UIButton) {
        moveToPlayers()
    }
    
    @IBAction func openPopularFields(_ sender: UIButton) {
        moveToFields()
    }
    
    @IBAction func openPopularVideos(_ sender: UIButton) {
        //        let tabBarController = UIApplication.shared.keyWindow?.rootViewController as! HomeTabBarViewController
        //        tabBarController.selectedIndex = 0
        //        var homeTabVC    : HomeTabBarViewController?
        //        homeTabVC    = StoryboardScene.Home.homeTabBarViewController.instantiate()
        //        homeTabVC?.selectedIndex = 0
        
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.arrDataSource = sender.tag == 1 ? self.collectioDataSourceGoals?.items as! [Feeds] :  self.collectioDataSourceSkills?.items as! [Feeds]
        vc.selectedIndex = 0
        vc.pageNo = Int(self.pageNo)
        vc.isComingFromVC = sender.tag == 1 ? IsComingFrom.featuredGoal : IsComingFrom.featuredSkill
        self.pushVC(vc)
        
        //        self.tabBarController?.selectedIndex = 0
    }
    
    @IBAction func createAGameAction(_ sender: Any) {
        moveToGames()
    }
    
    @IBAction func exploreOtherCities(_ sender: Any) {
        moveToGames()
    }
    
    @IBAction func inviteFriendsAction(_ sender: Any) {
        moveToPlayers()
    }
    
    @IBAction func exploreOtherPlayers(_ sender: Any) {
        moveToPlayers()
    }
    
    @IBAction func exploreOtherFields(_ sender: Any) {
        moveToFields()
    }
    
    @IBAction func exploreOtherFieldsAction(_ sender: Any) {
        moveToFields()
    }
}

//MARK:- API Functions
extension DiscoverTabViewController: LocationManagerDelegate {
    
    func syncContacts(){
        
        isContactSynced = true
        
        if Utility.shared.guestLogin() {
            return
        }
        
        debugPrint("synced contacts....................")
        
        var fetchedContacts = [ContactsData]()
        
        let contacts = self.getContactFromCNContact()
        for contact in contacts {
            
            //                print(contact.middleName)
            //                print(contact.familyName)
            //                print(contact.givenName)
            for ContctNumVar: CNLabeledValue in contact.phoneNumbers {
                if let fulMobNumVar  = ContctNumVar.value as? CNPhoneNumber {
                    //let countryCode = fulMobNumVar.value(forKey: "countryCode") get country code
                    if let MccNamVar = fulMobNumVar.value(forKey: "digits") as? String {
                        
                        
                        fetchedContacts.append(ContactsData(contact: MccNamVar, name: ^contact.givenName.isEmpty ? nil : ^contact.givenName))
                        
                    }
                }
            }
        }
        
        
        
        var newContacts = [ContactsData]()
        var deletedContacts = [ContactsData]()
        
        let oldSaveContactsList = UserSingleton.shared.contacts?.contacts ?? []
        
        var isNeedToSendContactsToServer = false
        fetchedContacts.forEachEnumerated { (index, contact) in
            
            if !(^oldSaveContactsList.contains(where: {$0.mobileNo == ^contact.mobileNo})){
                
                isNeedToSendContactsToServer = true
                
            }
            
            newContacts.append(contact)
            
        }
        
        oldSaveContactsList.forEachEnumerated({ (index, contact) in
            
            if !(^fetchedContacts.contains(where: {$0.mobileNo == ^contact.mobileNo})){
                
                isNeedToSendContactsToServer = true
                
            }
            
        })
        
        
        if (!isNeedToSendContactsToServer){
            return
        }
        //
        
        //
        //        let removedContacts = UtilityFunctions.convertArrayIntoJson(array: deletedContacts.map({/$0.mobileNo}) )
        //
        //        if (/removedContacts?.isEmpty && /newContacts.isEmpty){
        //            return
        //        }
        
        APIManager.shared.request(with: LoginEndpoint.syncContacts(removeContacts: nil, contacts: newContacts.toJSONString()), completion: { [weak self] (response) in
            DispatchQueue.main.async { [weak self] in
                self?.handleHomeDataResponse(response: response)
                self?.shouldShowLoader = false
            }
        }, loader: false)
        
        
        UserSingleton.shared.contacts = Contacts(contacts: fetchedContacts)
        
    }
    
    func locationDenied() {
        
        if shouldLoadOnLocationUpdate{
            LocationManager.shared.delegate = nil
            self.shouldLoadOnLocationUpdate = false
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            
            //            self.getHomeData()
            Task.detached {
                unowned let selfRef = self
                await selfRef.getHomeData()
            }
        }
        
    }
    
    func didUpdatelocation() {
        
        
        //        debugPrint("new location update  ------------")
        
        if shouldLoadOnLocationUpdate{
            
            
            //            ez.runThisAfterDelay(seconds: 2) {
            //
            //
            
            LocationManager.shared.delegate = nil
            self.shouldLoadOnLocationUpdate = false
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            
            Task.detached {
                unowned let selfRef = self
                await selfRef.getHomeData()
            }
            //                self.getHomeData()
            //                self.apiUpdateLocation()
            //            }
            
        }
    }
    
    @objc func getHomeData() async {
        
        self.view.viewWithTag(9)?.removeFromSuperview()
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        APIManager.shared.request(with: DiscoverPlayerEndPoint.discoverHomeV2(offset: String(format:"%i", dateOffset), lat: lat, lng: lng,noPromo: UserSingleton.shared.isCameFromNotification), completion: { [weak self] (response) in
            DispatchQueue.main.async { [weak self] in
                
                self?.handleHomeDataResponse(response: response)
                self?.shouldShowLoader = false
                
            }
        }, loader: shouldShowLoader)
    }
    
    func handleHomeDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            
            
            guard let homeData = data as? DiscoverHomeData else {
                return
            }
            
            self.discoverhomeData = homeData
            UserSingleton.shared.discoverhomeData = self.discoverhomeData
            
            gameCount = homeData.gameCount
            self.isWorkoutEnabled = homeData.showWorkouts
            self.btnLiveGames?.isHidden = !(GLiveConstants.isGliveEnabled && /self.discoverhomeData?.gliveGames)
            
            UserSingleton.shared.isWorkOutEnabled = homeData.showWorkouts
            UserSingleton.shared.isTryoutEnabled = true//homeData.showTryOut
            UserSingleton.shared.isPhoneRequiredPopup = homeData.gamePopup
            UserSingleton.shared.isConfirmDetails = homeData.skip
            
            UserSingleton.shared.isHideRating = homeData.hideRating
            UserSingleton.shared.isSummaryRating = homeData.summaryRating
            UserSingleton.shared.vatPercent = homeData.vatPercent
            
            UserSingleton.shared.isAcademiesEnabled = ^homeData.showAcademy
            self.showAcademy = ^homeData.showAcademy
            
            UserDefaults.standard.set(self.isWorkoutEnabled, forKey: "workoutEnable")
            self.setWorkout()
            
            var advertisements:[Any] = homeData.ads ?? []
            collectioDataSourceAdvertisements?.items = advertisements
            collectionViewAdvertisements.reloadData()
            viewAdvertisements.isHidden = advertisements.isEmpty
            
            //Games-----------
            var games: [Any] = homeData.games ?? []
            
            var nearbyGamesEndIndex = homeData.games?.filter() { /$0.distance <= Constants.farGameDistance }.count ?? 0
            nearbyGamesEndIndex = nearbyGamesEndIndex < 0 ? 0 : nearbyGamesEndIndex
            
            if games.count != nearbyGamesEndIndex || games.isEmpty {
                games.insert(DiscoverPlaceholderItem(), at: nearbyGamesEndIndex)
            }
            
            collectioDataSourceGames?.items = games
            collectionViewActiveGames?.reloadData()
            //------------------------
            
            
            //Tryouts-----------
            var tryoutGames: [Any] = homeData.tryoutData ?? []
            
            var nearbyTryoutGamesEndIndex = homeData.tryoutData?.filter() { /$0.distance <= Constants.farTryoutDistance }.count ?? 0
            nearbyTryoutGamesEndIndex = nearbyTryoutGamesEndIndex < 0 ? 0 : nearbyTryoutGamesEndIndex
            if tryoutGames.count != nearbyTryoutGamesEndIndex || tryoutGames.isEmpty {
                tryoutGames.insert(DiscoverPlaceholderItem(), at: nearbyTryoutGamesEndIndex)
            }
            
            collectioDataSourceTryoutGames?.items = tryoutGames
            collectionViewTryouts?.reloadData()
            
            let layout = (collectionViewTryouts.collectionViewLayout as? UICollectionViewFlowLayout)
            layout?.sectionInset = UIEdgeInsets(top: 0, left: nearbyTryoutGamesEndIndex == 0 ? 20 : 10, bottom: 0, right: nearbyTryoutGamesEndIndex == tryoutGames.count - 1 ? 20 : 16)
            //--------------------------
            
            
            
            //            var videos: [Any] = homeData.videos ?? []
            //            var nearbyVideosEndIndex = homeData.videos?.filter() { /$0.distance <= Constants.farGameDistance }.count ?? 0
            //            nearbyPlayersEndIndex = nearbyPlayersEndIndex < 0 ? 0 : nearbyPlayersEndIndex
            //            if players.count != nearbyPlayersEndIndex || players.isEmpty {
            //                players.insert(DiscoverPlaceholderItem(), at: nearbyPlayersEndIndex)
            //            }
            
            //            self.arrPopularVideosList = videos as! [Feeds]
            self.viewPopulaVdes.isHidden = true// self.arrPopularVideosList.count <= 0 ? true : false
            self.collectioDataSourceVideos?.items = self.arrPopularVideosList
            
            collectioDataSourceSkills?.items = homeData.featuredSkills
            collectionViewSkills?.reloadData()
            
            collectioDataSourceGoals?.items = homeData.featuredGoals
            collectionViewGoals?.reloadData()
            
            self.arrSuccessStoriesList = homeData.successStories ?? []
            
            collectioDataSourceSuccessStories?.items = arrSuccessStoriesList
            collectionViewStories?.reloadData()
            
            if (arrSuccessStoriesList.count > 2){
                self.footerRefreshStories()
            }else{
                self.collectionViewStories.removeSideRefresh(at: .right)
            }
            
            //            collectionViewPopularVideos?.reloadData()
            
            
            var fields: [Any] = homeData.fields ?? []
            var nearbyFieldsEndIndex = homeData.fields?.filter() { /$0.distance <= Constants.farGameDistance }.count ?? 0
            nearbyFieldsEndIndex = nearbyFieldsEndIndex < 0 ? 0 : nearbyFieldsEndIndex
            if fields.count != nearbyFieldsEndIndex || fields.isEmpty {
                fields.insert(DiscoverPlaceholderItem(), at: nearbyFieldsEndIndex)
            }
            collectioDataSourceFields?.items = fields
            collectionViewActiveFields?.reloadData()
            
            viewFeaturedGoals.isHidden = (homeData.featuredGoals ?? []).isEmpty
            viewTeams.isHidden = (homeData.clubData ?? []).isEmpty
            viewTryout.isHidden = (homeData.tryoutData ?? []).isEmpty
            viewSuccessStories.isHidden = (homeData.successStories ?? []).isEmpty
            viewFeaturedSkills.isHidden = (homeData.featuredSkills ?? []).isEmpty
            viewPlayersToWatch.isHidden = (homeData.topPlayers ?? []).isEmpty
            viewPlayersNearYou.isHidden = (homeData.players ?? []).isEmpty
            
            
            if self.isFirstTime{
                
                self.collectionViewClubTeams?.alpha = 0
                self.collectionViewActivePlayers?.alpha = 0
                self.collectionViewPlayersToWatch?.alpha = 0
                
                //Players----------
                var players: [Any] = homeData.players ?? []
                collectioDataSourcePlayers?.items = players
                collectionViewActivePlayers?.reloadData()
                //-------------------
                
                collectioDataSourceTopPlayers?.items = homeData.topPlayers
                collectionViewPlayersToWatch?.reloadData()
                
                collectioDataSourceClubPlayers?.items = homeData.clubData
                collectionViewClubTeams?.reloadData()
                
                ez.runThisAfterDelay(seconds: 0.01) { [weak self] in
                    guard let self = self else {return}
                    
                    self.rearrangeScreentoRTL()
                    self.updateCellsLayout(collectionView: self.collectionViewActivePlayers)
                    self.updateCellsLayout(collectionView: self.collectionViewClubTeams)
                    self.updateCellsLayout(collectionView: self.collectionViewPlayersToWatch)
                    
                    UIView.animate(withDuration: 0.8) {
                        
                        self.collectionViewClubTeams?.alpha = 1
                        self.collectionViewActivePlayers?.alpha = 1
                        self.collectionViewPlayersToWatch?.alpha = 1
                        
                    }
                    
                }
                
                ez.runThisAfterDelay(seconds: 0.5) { [weak self] in
                    
                    guard let self = self else {return}
                    
                    self.updateCellsLayout(collectionView: self.collectionViewActivePlayers)
                    self.updateCellsLayout(collectionView: self.collectionViewClubTeams)
                    self.updateCellsLayout(collectionView: self.collectionViewPlayersToWatch)
                    
                }
                
            }
            
            self.setForChallege()
            
            
            self.isFirstTime = false
            
            //            && UserSingleton.shared.isPromoOpenedOnce == false
            
            
            if (self.discoverhomeData?.survey?._id != nil){
                
                //                self.openSurvay(survey: self.discoverhomeData?.survey)
                
            }else if (self.discoverhomeData?.promo?._id != nil &&                 UserSingleton.shared.isCameFromNotification == false){
                
                //                UserSingleton.shared.isPromoOpenedOnce = true
                //                self.openPromo(data: self.discoverhomeData?.promo)
                
            }
            
            UserSingleton.shared.isCameFromNotification = false
            
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    
    //    func openPromo(data:PromoData2?){
    //
    //        if ez.topMostVC is STCPayPopupViewController {
    //            return
    //        }
    //
    //        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
    //        vc.popUpType = PopType.promo
    //        vc.popupData = data
    //        vc.blockDataUpdate = { [weak self] (_) in
    //
    //            let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
    //            vc.isGames = true
    //            vc.isWorkoutEnabled = false
    //            vc.isHaveAnyGliveGame = (/UserSingleton.shared.discoverhomeData?.gliveGames)
    //            vc.isOpenOnlineGames = true
    //            vc.selectedIndex = 0
    //            ez.topMostVC?.pushVC(vc)
    //
    //            UserSingleton.shared.currentSelectedPromoId = data?._id
    //
    //        }
    //        ez.topMostVC?.presentVC(vc)
    //
    //    }
    
    //MRK: - Api's apiFollow
    func apiFollow (isFollow : String? , otherUserId : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: otherUserId, notificationId: nil) , completion: { (response) in
            
            switch response {
                
            case .success(_):
                // Post Notification to refresh Slide Screen Data
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
    }
    
    // Api Fields Like
    func apiLikeField (isLike : String? , fieldId: String?) {
        
        APIManager.shared.request(with: BookAFieldEndPoint.likeFields(fieldId: fieldId, isLike: isLike) , completion: { [weak self] (response) in
            switch response {
                
            case .success(_): break
                
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
    }
    
    func apiAcademyStatus () {
        
        APIManager.shared.request(with: BookAFieldEndPoint.academyStatus , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseData):
                
                guard let data = responseData as? AcademyListModel else {return}
                
                UserSingleton.shared.isAcademiesEnabled = ^data.detailData?.showAcademy
                self?.showAcademy = ^data.detailData?.showAcademy
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
    }
    
    func apiGetVideos(pageNo: Double) {
        
        APIManager.shared.request(with: LoginEndpoint.getSuccessStories(pageNo: pageNo), completion: { [weak self] (response) in
            
            guard let self = self else {return}
            
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ProfileVideosModel, let list = responses.data?.successStories, !list.isEmpty else {
                    if self.pageNo > 1 {
                        self.pageNo -= 1
                    }
                    return
                }
                
                list.forEach({ (element) in
                    
                    self.arrSuccessStoriesList.append(element as! Feeds)
                    
                })
                
                //                self.collectioDataSourceVideos?.items = self.arrPopularVideosList
                //                self.collectioDataSourceSkills?.items = self.arrPopularVideosList
                //                self.collectioDataSourceGoals?.items = self.arrPopularVideosList
                self.collectioDataSourceSuccessStories?.items = self.arrSuccessStoriesList
                //                self.collectionViewPopularVideos?.reloadData()
                self.collectionViewStories?.reloadData()
                //                self.collectionViewSkills?.reloadData()
                //                self.collectionViewGoals?.reloadData()
                
                
            case.failure(let str, let msg):
                if self.pageNo > 1 {
                    self.pageNo -= 1
                }
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
    }
    
}

extension DiscoverTabViewController {
    
    //MARK: - APIs Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        //MARK:- Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            guard let self = self else {return}
            
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                  // let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    vc.isFromDiscover = true
                    self.pushVC(vc)
                    
                } else {
               //     let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                   // let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                //    vc.gameId = response.data?._id
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    vc.isFromDiscover = true
                    self.pushVC(vc)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
}

extension DiscoverTabViewController: GameDetailViewControllerDelegate, ProfileVcDelegate , fieldDetailViewControllerDelegate ,DelegateShareGamePlayer, DiscoverPlaceholderDelegate,DelegateShareGame  {
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, id: String?, gameDate: String?, time: String?, title: String?) {
        
        guard let gameId = id , let type = type  else {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let date = gameDate?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego🔥🔥🔥? ?\n•\n\(^title)\nOn \(^date) \(^time)\n Haz clic en el enlace y ver \nQuién está jugando 👥 \nUbicación 🗺 \nCompartir 💵 \nDespués del juego, puedes ... \nPuntuar a los jugadores con los que jugaste ⭐ \nVotar por el jugador del partido 🥇 \nSubir la tarjeta de puntuación del juego y las estadísticas ⚽ \nSubir videos de tus goles o imágenes 🎥📸 \n • \n • \nMuéstranos tu Grinta 🔥 "
        
        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^title) \n التاريخ و الوقت: \(^date) \(^time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date & Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^title, date: ^date, time: ^time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
        //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/title)\n\(/date) \(/time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/title)\nOn \(/date) \(/time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        self.CreateBranchIOLink(type: type.rawValue , id : gameId, txt: ^text)
    }
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, gameData: DiscoverGameData?) {
        
        guard let indexPth = indexPath , let type = type else {return}
        switch type {
            
        case .gameShared:
            
            guard let gameData = self.collectioDataSourceGames?.items?[indexPth.row] as? DiscoverGameData else {return}
            GIFLoader.shared.showGIFLoaderXib()
            let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";
            
            let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
            
            let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
            
            let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"")
            
            let text = L102Language.isSpanish ? spanishMsg : msg
            
            //            let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
            self.CreateBranchIOLink(type: type.rawValue , id : ^gameData._id, txt: ^text)
            
        case .userProfileShare:
            
            guard let gameData = self.collectioDataSourcePlayers?.items?[indexPth.row] as? PlayerData else {return}
            GIFLoader.shared.showGIFLoaderXib()
            let text = L102Language.isRTL ? "سلام، شوف الملف الرياضي للاعب هذا في قرنتافاي ، شكله لعيب! ممكن نطلبه يلعب معنا تمرين او مباراه عبر التطبيق✊🏼" : "Hey, check out this player’s profile on Grintafy, we could invite him for a pickup game through the app , he seems good ✊🏼"
            self.CreateBranchIOLink(type: DeeplinkType.userProfileShare.rawValue , id : ^gameData._id, txt: text)
            
        default: break
        }
        
    }
    
    //MARK:- SHaare APP
    func shareApp() {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        self.handleShare()
        
    }
    
    
    // post share feature
    func handleShare() {
        
        //        guard let userID = otherUserId else  {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let text = ^L102Language.isRTL ? "لازم تحمل تطبيق قرنتافاي- اول منصة اجتماعية للاعبي الكرة الغير محترفين.أحجز ملعبك🏟. العب تمرينك⚽. اتكلم عن كورتك 🗣. وابني ملفك الكروي✊🏼" : "You got to download Grintafy- the first social platform for amateur footballers. Book🏟.Ball⚽. Brag🗣. And build your football CV✊🏼"
        self.CreateBranchIOLink(type: DeeplinkType.appShare.rawValue , id : "", txt: text)
    }
    
    
    func fieldLike(indexPath: IndexPath, isLiked: Bool?) {
        
    }
    
    
    func updateModelForFollowOrFollowing(value: Bool, indexPath: IndexPath?) {
        
    }
    
    func updateGameListModel(gameIdFromDiscoverGame: String?) {
        
    }
    
    func getContactFromCNContact() -> [CNContact] {
        
        let contactStore = CNContactStore()
        let keysToFetch = [
            CNContactFormatter.descriptorForRequiredKeys(for: .fullName),
            CNContactGivenNameKey,
            CNContactMiddleNameKey,
            CNContactFamilyNameKey,
            CNContactEmailAddressesKey,
            CNContactPhoneNumbersKey
        ] as [Any]
        
        //Get all the containers
        var allContainers: [CNContainer] = []
        do {
            allContainers = try contactStore.containers(matching: nil)
        } catch {
            print("Error fetching containers")
        }
        
        var results: [CNContact] = []
        
        // Iterate all containers and append their contacts to our results array
        for container in allContainers {
            
            let fetchPredicate = CNContact.predicateForContactsInContainer(withIdentifier: container.identifier)
            
            do {
                let containerResults = try contactStore.unifiedContacts(matching: fetchPredicate, keysToFetch: keysToFetch as! [CNKeyDescriptor])
                results.append(contentsOf: containerResults)
                
            } catch {
                print("Error fetching results for container")
            }
        }
        
        return results
    }
}

extension DiscoverTabViewController{
    
    @objc func checkForRegistrationMissingDetails(){
        
        if (UserSingleton.shared.isConfirmDetails){
            
            UserSingleton.shared.isConfirmDetails = false
            
            let vc = StoryboardScene.LoginAndSignup.AcademyRegisterPopupVC.instantiate()
            vc.popUpType = .registrationConfirmDetails
            self.presentVC(vc)
            
        }
        
    }
    
}

//MARK:- CHallenge Module
extension DiscoverTabViewController{
    
    
    func setForChallege(){
        
        //        self.challenge = Challenge()
        //        self.challenge?._id = "611deaa352690a4938d136e6"
        //        self.challenge?.title = "Corner Goal Challenge"
        //        self.challenge?.description = "Powered by grintafit"
        //        self.challenge?.logo = "https://cdn-assets.grintafy.com/feedCategory/605c14f8c27e2534fc9d61a9_dark_inactive.png"
        
        
        if (discoverhomeData?.challenge == nil){
            
            viewChallenge.isHidden = true
            
        }else{
            
            challenge = discoverhomeData?.challenge
            
            UserSingleton.shared.challenge = challenge
            
            lblChallengeTitle.text = ^self.discoverhomeData?.challenge?.title
            lblChallengeSubtitle.text = ^self.discoverhomeData?.challenge?.description
            imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^self.discoverhomeData?.challenge?.logo?.darkMode : ^self.discoverhomeData?.challenge?.logo?.lightMode,placeHolderImage: nil)
            
            viewChallenge.isHidden = false
            
        }
    }
    
}

extension DiscoverTabViewController:UIScrollViewDelegate{
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        debugPrint(scrollView.contentOffset.y)
        
        if (scrollView.contentOffset.y + scrollView.frame.size.height >= scrollView.contentSize.height){
            
            btnGoDown.isHidden = true
            
        }else{
            
            btnGoDown.isHidden = false
        }
        
        
        self.updateCellsLayout(collectionView: self.collectionViewActivePlayers)
        self.updateCellsLayout(collectionView: self.collectionViewClubTeams)
        self.updateCellsLayout(collectionView: self.collectionViewPlayersToWatch)
    }
    
}

extension DiscoverTabViewController{
    
    func checkForLocationPermissoion() {
        
        //        if CLLocationManager.locationServicesEnabled() {
        
        switch(CLLocationManager.authorizationStatus()) {
            
        case .restricted, .denied:
            
            print("Location services denied")
            shouldLoadOnLocationUpdate = false
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            
            //                getHomeData()
            Task.detached {
                unowned let selfRef = self
                await selfRef.getHomeData()
            }
            
        case .authorizedAlways, .authorizedWhenInUse:
            
            debugPrint("latitude in permission check",LocationManager.shared.latitude)
            shouldLoadOnLocationUpdate = false
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            
            //                getHomeData()
            Task.detached {
                unowned let selfRef = self
                await selfRef.getHomeData()
            }
            
        case .notDetermined:
            
            
            debugPrint("latitude in permission not determined")
            break
        }
        //        } else {
        //            print("Location services are not enabled")
        //        }
    }
    
    //MARK: - updateDeviceToken
    func apiUpdateLocation () {
        
        APIManager.shared.request(with:  LoginEndpoint.updateLocation(lat: Locations.lat.getLoc().toDouble(), lng: Locations.longitutde.getLoc().toDouble()) , completion: { (response) in
            switch response {
                
            case .success(_): break
                
            case.failure(_): break
            }
        }, loader: false)
    }
}

////MARK: -  Survay
//extension DiscoverTabViewController:SurvayViewControllerDelegate{
//
//    func openSurvay(survey:Survey?){
//
//        if ez.topMostVC is SurvayViewController {
//            return
//        }
//
//        let vc = StoryboardScene.Popups.survayViewController.instantiate()
//        vc.survey = survey
//        vc.delegate = self
//        ez.topMostVC?.present(vc, animated: false, completion: nil)
//
//    }
//
//    func didCompleteSurvey() {
//
//        if (self.discoverhomeData?.promo?._id != nil){
//
////            UserSingleton.shared.isPromoOpenedOnce = true
////            self.openPromo(data: self.discoverhomeData?.promo)
////            self.checkPopups()
//
//        }
//
//    }
//
//
//
//
//}
