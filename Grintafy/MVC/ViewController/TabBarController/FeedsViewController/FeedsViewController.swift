//
//  FeedsViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit
import EZSwiftExtensions
import ObjectMapper
//import Branch
import BranchSDK
import AVKit
import AVFoundation
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SideMenu
import FirebaseAnalytics
import GSPlayer

class FeedsViewController :  BaseTabViewController, FeedPageView , FeedsCellDelegate , CommentViewControllerDelegate , SuggestionCellDelegate, ChallengeDetailDelegate, DisableCustomSwipeBack {
    
    
    func presentAllFeed(_ feed: [Feeds], count: Int) {
        
//        let footerRefreshView = Utility.GetRefreshFooterView()
//        feedsNewTV.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
////            self?.pageNumberFeed += 1
////            self?.presenter.updatefetchFeeds(pgNo: self?.pageNumberFeed ?? 1)
//        }
        
        self.totalFeeds  = count
        homeNewfeeds = feed
      
        // ✅ reset player state
        FeedVideoManager.shared.reset()
        self.feedsNewTV.reloadData()
        
        
        DispatchQueue.main.async {

              guard self.homeNewfeeds.count > 0 else { return }

              // ✅ scroll to top
              self.feedsNewTV.setContentOffset(.zero, animated: false)

              // OR
              // self.feedsNewTV.scrollToRow(at: IndexPath(row: 0, section: 0),
              //                            at: .top,
              //                            animated: false)

          }
        
        // 🔥 preload first videos immediately
        self.preloadInitialVideos()
        
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5)  { [self] in
//            feedsNewTV.reloadData()
//        }
        
//        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
//        if tutorialMenu == nil{
//            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//                let cells = feedsNewTV.visibleCells.first
//                if let cell = cells as? FeedTVCell{
//                    cell.viewPlayIcon.isHidden = false
//                    cell.mediaPlayerView.pause()
//                    cell.mediaPlayerView.pause(reason: .userInteraction)
//                }
//            }
//        }
        
//        self.pageNumber += 1
//        presenter.updatefetchFeeds(pgNo: self.pageNumber)
    }
    
    func presentInitialFeed(_ feed: Feeds, count: Int) {
        self.totalFeeds  = count

//        redDotFeeds?.isHidden = true

        //for first present page
        if feed.feedType != "survey" &&  feed.feedType != "quiz"  && feed.feedType != "clubNews" &&  feed.feedType != "clubStanding" {
         //   apiViewFeed(feed: feed)
        }
      /*  controllers.forEach({ vc in
            (vc as? FeedViewController)?.handleDelayTimerInvalidate()
        })*/
        NotificationCenter.default.post(name: Notification.Name("NotificationAutoTutorialIdentifier"), object: nil)
      
      /*  if let firstPage = controllers.first as? FeedViewController {
            firstPage.feed = feed
            firstPage.index = 0
            firstPage.pageType = .foryou
            firstPage.initializeFeed()
            handleThumbnail(feed: firstPage.feed, vc: firstPage)
            firstPage.delegate = self
            firstPage.horizontalCallBack = { [weak self] isScrollEn in
                self?.scrollDisableEnable(isScrollEnable: isScrollEn)
            }
            
            if feed.feedType == "acceptChallenge" {
                firstPage.handleDelayTimerChallenge()
            }
            //this will only work if it first feed is video
            //we called this here because we want to play video for first automatically on load
            //next video play call on scrolling but for first it required manually
            setViewControllers([firstPage], direction: .forward, animated: false, completion: nil)
            stopVideoForNotVisible(currentVC: controllers.first!)
            firstPage.mediaPlayerView.pause()
            NotificationCenter.default.post(name: Notification.Name("NotificationAutoTutorialIdentifier"), object: nil)*/
        }

    
    func updatedFeedCount(count: Int) {
      //  self.totalFeeds  = count
    }
    
   /* func paginationAllFeed(_ feed: [Feeds], count: Int) {
        if totalFeeds != count {
            self.totalFeeds  = count
            homeNewfeeds = feed
            feedsNewTV.reloadData()
        }else{
            noFeedData = true
        }
    }*/
    
    func paginationAllFeed(_ newFeeds: [Feeds], count: Int) {

        guard !newFeeds.isEmpty else {
            noFeedData = true
            return
        }

        // ✅ prevent duplicate insert
        let startIndex = homeNewfeeds.count

        // ✅ update data FIRST
        homeNewfeeds.append(contentsOf: newFeeds)
        totalFeeds = count

        let endIndex = homeNewfeeds.count

        // ✅ create indexPaths AFTER append
        let indexPaths = (startIndex..<endIndex).map {
            IndexPath(row: $0, section: 0)
        }

        DispatchQueue.main.async {

            // 🔥 fallback safety
            guard self.feedsNewTV.numberOfRows(inSection: 0) == startIndex else {

                // mismatch → reload safely
                self.feedsNewTV.reloadData()
                return
            }

            self.feedsNewTV.insertRows(at: indexPaths, with: .none)
        }
    }
    
    func emptyNoData() {
        noFeedData = true
    }
    
    
    //MARK: - Outlet
    
    @IBOutlet weak var imageViewRedFilter: UIImageView!
    @IBOutlet weak var tableViewFeeds: UITableView!
    @IBOutlet weak var viewBackgroundPlaceHolder: UIView!
    @IBOutlet var collectionViewLiveGames: UICollectionView!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var segmentControlTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var GLiveBtnTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var containerViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var collectionVwLiveGamesTopConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var containerView: UIView?
    @IBOutlet weak var viewSlider: UIView?
    @IBOutlet  var btnCollectionSegments: [UIButton]?
    @IBOutlet var dotView: UIView!
    @IBOutlet weak var btnGLive: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnCreatePost: UIButton!
    @IBOutlet weak var imgVwRedDotGlive: UIImageView!
    
    @IBOutlet weak var btnFollowing: UIButton!
    @IBOutlet weak var btnForYou: UIButton!
    @IBOutlet weak var buttonPlus: UIButton!
    @IBOutlet weak var labelCoinCount: UILabel!
    @IBOutlet weak var viewCoins: UIView!
    @IBOutlet weak var viewBtnVideoBattelWidhConsraint: NSLayoutConstraint!
    @IBOutlet weak var viewContainerMenuTabFeed: UIView!
    
    @IBOutlet weak var feedsNewTV: UITableView!
    @IBOutlet weak var battleNewTV: UITableView!
    
    @IBOutlet weak var viewTabFeedBt: UIView!
    @IBOutlet weak var btnFeedsFilter: UIButton!
    
    //MARK: - Property
    var shouldShowLoader = true
    var currentVisiblePage:FeedViewController?
    var flag = 1 //newUI
    var feedDataSource : FeedsTableDataSource?
    var homeFeedsModal : HomeFeedsModel?
    var liveGamesDataSource : CollectionViewDataSourceLiveGames?
    
    var arrDataSource  = [Feeds]()
    var advertisement:Advertisement?
    var isFooterSetUp = false
    var pageNumber : Int = 1
    var totalFeeds: Int?
    var pageNumberFeed :Int = 1
    var delayTimer: Timer?
    var feedsAdsModel : Feeds?
    var adsData = [Feeds]()
    var isShowAds = true
    var isShowLoader = true
    var noFeedData = false
    var noBattleData = false
    var feedDataFirst = true
    var battleDataFirst = true
    var feedPageNo = 0.0
    var battlePageNo = 0.0
    var scrollToBottom = false
    var postCreated = false
    var viewedIndexes: Set<Int> = []
    var currentPlayingIndex: Int = -1
    var selectedCityId: String?
    var selectedFilter: Int?
    var selectedTomTowId: String?
    var selectedTomCreatedOn: String?
    var selectedTowCreatedOn: String?
    var selectedAgeGroup = [Int]()
    var selectedAgeGroupString: String?
    var arrCityListing = [LanguageHandlerString]()
    var selectedIndexPath : IndexPath?
    
    var isSwipeUp = true
    var checkFirstMenuFeedTab = true
    var isLoadingList = false
    
    var point : CGPoint?
    var selectedIndex:Int = 1
    var explorationResultIndex : Int?
    let segmentControllerHome = SJSegmentedViewController()
    lazy var feedForYouController = StoryboardScene.Feed2.feedPageViewController.instantiate()
    lazy var feedFollowingController = StoryboardScene.Feed2.feedFollowingPageViewController.instantiate()
    
    lazy var controllerFeedd = StoryboardScene.Feed2.feedViewController.instantiate()
    
    var visibleCell:FeedTVCell?
    var willDisplayVisibleCell:FeedTVCell?
    
    var visibleBattleCell:FeedTVCell?
    var willDisplayVisibleBattleCell:FeedTVCell?
    
    var childVCFeedd = StoryboardScene.Play.newtabMiddleViewController.instantiate()
    var segmentViewDataSource:SegmentViewDataSource? {
        didSet {
            segmentControllerHome.delegate = segmentViewDataSource
            segmentControllerHome.segmentBackgroundColor = #colorLiteral(red: 0.09803921569, green: 0.09803921569, blue: 0.09803921569, alpha: 1)
            segmentControllerHome.segmentedScrollViewColor = #colorLiteral(red: 0.09803921569, green: 0.09803921569, blue: 0.09803921569, alpha: 1)
            segmentControllerHome.segmentedScrollView.isDirectionalLockEnabled = true
            segmentControllerHome.segmentedScrollView.isScrollEnabled = false
            
        }
    }
    var featuredVideosArr = [FeaturedVideos]()
    var liveGamesArr = [DiscoverGameData]()
    var liveAndFeaturedVideos : Array<Any> = []
    var selectedSegment:Int?
    var isOpen:Bool = false
    var reuseFeedPageControllers:[UIViewController] = []
    var reuseBattlesFeedPageControllers:[UIViewController] = []
    var filterData:FeedFilterData?{
        didSet {
            
            imageViewRedFilter.isHidden = filterData == nil
            feedForYouController.updateFilters(filterData: filterData)
            feedFollowingController.updateFilters(filterData: filterData)
        }
    }
    var delegate:FeedViewControllerDelegate?
    fileprivate var presenter: FeedPagePresenterProtocol!
    fileprivate var homeNewfeeds: [Feeds] = []
    fileprivate var homeNewBattle: [Feeds] = []
    
    fileprivate var presenterBattle: FeedPagePresenterProtocol2!
    var totalBattleFeeds: Int?
    var pageNumberBattle : Int = 1
    var observerPushBattle: NSObjectProtocol?
    var observerStopPlayer: NSObjectProtocol?
    var typeFilter = "videos"
    var adsShow = false
    var currentIndex = 4587538
    
    deinit {
        debugPrint("Deinit ",self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    override func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        btnCreatePost.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_cam_new") : #imageLiteral(resourceName: "ic_cam_feeds_white"), for: .normal)
        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.view.backgroundColor = UIColor.black
        
        themeService.rx
        //            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: ((viewSlider?.rx.backgroundColor)!))
            .disposed(by: self.disposeBag)
        
    }
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
//        SideMenuManager.default.leftMenuNavigationController?.enableTapToDismissGesture = false
//        SideMenuManager.default.rightMenuNavigationController?.enableTapToDismissGesture = false
//        SideMenuManager.default.leftMenuNavigationController?.customInteractivePopGestureRecognizer?.isEnabled = false
//        self.pageNumber = 1
//        UserDefaults.standard.set("foryou", forKey: "followingOrForYou")
//        presenter = FeedPagePresenter(view: self)
//        presenter.setFilterData(filterData: self.filterData)
        
        if let observer = observerPushBattle {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        if let observer = observerStopPlayer {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerPushBattle = NotificationCenter.default.addObserver(forName: .battleNotification, object: nil, queue: .main) { [weak self] notification in
            self?.battleDeepLinkSwitch(notification)
        }
  
        observerStopPlayer = NotificationCenter.default.addObserver(forName: .stopPlayerNotification, object: nil, queue: .main) { [weak self] notification in
            let cells = self?.feedsNewTV?.visibleCells.first
            if let cell = cells as? FeedTVCell{
                cell.viewPlayIcon.isHidden = false
                cell.mediaPlayerView?.pause()
                cell.mediaPlayerView?.pause(reason: .userInteraction)
                cell.mediaPlayerView?.pause(reason: .hidden)
            }
            
            if let cellFeedss = self?.willDisplayVisibleCell{
                cellFeedss.viewPlayIcon.isHidden = false
                cellFeedss.mediaPlayerView?.pause()
                cellFeedss.mediaPlayerView?.pause(reason: .userInteraction)
                cellFeedss.mediaPlayerView?.pause(reason: .hidden)
            }
            
            let cells1 = self?.battleNewTV?.visibleCells.first
            if let cell = cells1 as? FeedTVCell{
                cell.viewPlayIcon.isHidden = false
                cell.mediaPlayerView?.pause()
                cell.mediaPlayerView?.pause(reason: .userInteraction)
                cell.mediaPlayerView?.pause(reason: .hidden)
            }
            
            if let cellFeedss = self?.willDisplayVisibleBattleCell{
                cellFeedss.viewPlayIcon.isHidden = false
                cellFeedss.mediaPlayerView?.pause()
                cellFeedss.mediaPlayerView?.pause(reason: .userInteraction)
                cellFeedss.mediaPlayerView?.pause(reason: .hidden)
            }
        }
        
        
         presenter = FeedPagePresenter(view: self)
        presenter.viewDidLoad(type: typeFilter)
        
        
        presenterBattle = FeedPagePresenter2(view: self)
        presenterBattle?.viewDidLoad()
        
        meDotApi()
      //  getHomeData()
  //      getHomeData1()
   //     intantiateReuseFeedControllersForPaging()
     //   intantiateReuseBattlesFeedControllersForPaging()
        
        tableViewFeeds.tableHeaderView?.frame = .zero
        feedsNewTV.register(UINib(nibName: "FeedTVCell", bundle: nil), forCellReuseIdentifier: "FeedTVCell")
        battleNewTV.register(UINib(nibName: "FeedTVCell", bundle: nil), forCellReuseIdentifier: "FeedTVCell")
        self.feedsNewTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)
        self.battleNewTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)

//        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
//            self.noFeedData = false
//        }
        
       // if !list.isEmpty{
            
//            let footerRefreshView = Utility.GetRefreshFooterView()
//            feedsNewTV.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
//                self?.pageNumberFeed += 1
//                self?.presenter.updatefetchFeeds(pgNo: self?.pageNumberFeed ?? 1)
//            }
        //}
        
        if L102Language.isRTL{
            viewBtnVideoBattelWidhConsraint?.constant = 100
        }
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        self.tabBarController?.tabBar.layer.borderWidth = 0
        self.tabBarController?.tabBar.clipsToBounds = true
        self.tabBarController?.tabBar.shadowImage = UIImage.image(with: UIColor.clear)
        
        setUpTheme()
        
        if flag == 1 {
            self.bottomConstraint?.constant = UIDevice.current.hasNotch ? -83 : -48
        }
        
        intialSetUp()
        onViewDidLoad()
        
        setTabBarIcon()
        
        NotificationCenter.default.addObserver(forName: Notification.Name("StopVideo"), object: nil, queue: nil) { [weak self] notification in
            if let userInfo = notification.userInfo as? [String:Bool],let isResume = userInfo["isResume"], isResume{
                self?.resume()
            }else{
                self?.pause()
            }
        }
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: NotificationNames.updateCoins.get()), object: nil)
        NotificationCenter.default.addObserver(forName: Notification.Name(rawValue: NotificationNames.updateCoins.get()), object: nil, queue: nil) { [weak self] notification in
            self?.handleGcoins()
        }
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationPausePlayer"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedPausePlayerNotification(notification:)), name: Notification.Name("NotificationPausePlayer"), object: nil)
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationPlayPlayer"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedPlayPlayerNotification(notification:)), name: Notification.Name("NotificationPlayPlayer"), object: nil)
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationFeedIdentifier"), object: nil)
        
//        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedFeedNotification(notification:)), name: Notification.Name("NotificationFeedIdentifier"), object: nil)
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationFeed1Identifier"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedFeed1Notification(notification:)), name: Notification.Name("NotificationFeed1Identifier"), object: nil)
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationFeed2Identifier"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedFeed2Notification(notification:)), name: Notification.Name("NotificationFeed2Identifier"), object: nil)
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationplayVideoIdentifier"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedPlayVideoNotification(notification:)), name: Notification.Name("NotificationplayVideoIdentifier"), object: nil)
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationFeedCloseIdentifier"), object: nil)

        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedFeedCloseNotification(notification:)), name: Notification.Name("NotificationFeedCloseIdentifier"), object: nil)
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "feedForYouSelected"), object: nil)

        
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: NSNotification.Name(rawValue: "feedForYouSelected"), object: nil)
        
        
        grintafyPlusIcon.addTapGesture { _ in
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            if (UserSingleton.isClubAccount){
                return
            }
            
            EventsManager.logEvent(withNameString: "feed_g_plus_top", infoDictionary: nil)
            
            let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.presentVC(vc)
            
        }
        
//        SideMenuManager.default.leftMenuNavigationController?.interactivePopGestureRecognizer?.isEnabled = false
//        SideMenuManager.default.rightMenuNavigationController?.interactivePopGestureRecognizer?.isEnabled = false
//        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false


  
        
        

    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
//        SideMenuManager.default.leftMenuNavigationController?.interactivePopGestureRecognizer?.isEnabled = false
//        SideMenuManager.default.rightMenuNavigationController?.interactivePopGestureRecognizer?.isEnabled = false
//        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
//        if let parentVC: LMRootViewController = self.parent as? LMRootViewController {
//            parentVC.leftEdgeGestureRecognizer.isEnabled = false
//            parentVC.rightEdgeGestureRecognizer.isEnabled = false
//        }
//        
//        if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
//            vc.leftEdgeGestureRecognizer.view?.isUserInteractionEnabled = false
//            vc.rightEdgeGestureRecognizer.view?.isUserInteractionEnabled = false
//        }
    }
    
    func preloadInitialVideos() {

        guard !homeNewfeeds.isEmpty else { return }

        var urls: [URL] = []

        for i in 0..<min(3, homeNewfeeds.count) {

            let feed = homeNewfeeds[i]

            if let media = feed.activityImage?.first,
               media.isVideo,
               let urlString = media.original,
               !urlString.isEmpty,
               let url = URL(string: urlString) {

                urls.append(url)
            }

            else if let adMedia = feed.advertisementData?.media?.first,
                    adMedia.isVideo,
                    let urlString = adMedia.original,
                    !urlString.isEmpty,
                    let url = URL(string: urlString) {

                urls.append(url)
            }

            else if let urlString = feed.challengeThumbnail,
                    !urlString.isEmpty,
                    let url = URL(string: urlString) {

                urls.append(url)
            }
        }

        guard !urls.isEmpty else { return }

        VideoPreloadManager.shared.set(waiting: urls)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setTabBarIcon()
        
    }
    
    func meDotApi(){
        APIManager.shared.request(with: HomeEndPoint.meDot, completion: { [weak self] (response) in
            self?.handleMeDotCountResponse(response: response)
            }, loader: false)
    }
    
    func handleDelayTimerChallenge(feed:Feeds,selectedIndexPath : IndexPath?) {
        handleDelayTimerInvalidate()
        
        let timeChallengeVote = feed.voteTime
        guard let challengeVoteTime = timeChallengeVote?.stringToFullDateFormatForChat() else {return}
        let currentDatefirst = Date()
        if challengeVoteTime < currentDatefirst || timeChallengeVote ?? "" == "" {
            return
        }
        delayTimer =  Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { [weak self] (Timer) in
            guard let weakSelf = self else {return}
            if feed.feedType == "acceptChallenge" {
                let selectedFeedTap = UserDefaults.standard.value(forKey: "SelectedFeedTap") as? Int
                if selectedFeedTap != 0 {
                    if Utility.shared.guestLogin() {
                      //  Utility.shared.showGuestLoginPopUp()
                        return
                    }
                    let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
                    vc.feedID = feed._id
                    vc.openFromFeedBattle = false
                    //                vc.feed = weakSelf.feed
                    vc.selectedIndexPath = selectedIndexPath
                    vc.delegate = weakSelf
                    ez.topMostVC?.pushVC(vc)
                }
            }
            
        }
    }
    
    func handleDelayTimerInvalidate() {
        delayTimer?.invalidate()
    }
    
    func handleMeDotCountResponse(response: Response) {
        switch response {
        case .success(let data):
//            guard let unreadCountData = data as? ChatCountData else { return }
//            UserSingleton.shared.unreadChatCount = unreadCountData.count
            guard let unreadCountData = data as? DotStatus else { return }
          //  UserSingleton.shared.isShowChatDot = unreadCountData.dot
          // NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: unreadCountData.dot)
            if unreadCountData.dot == true{
                NotificationCenter.default.post(name: Notification.Name("NotificationRedDot"), object: nil)
            }else{
               // NotificationCenter.default.post(name: Notification.Name("NotificationBlackDot"), object: nil)
            }
            
        case .failure(let errorMsg, _):
            if errorMsg != "cancelled" { //not if cancelled
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            }
        }
    }
    
    @objc func methodOfReceivedPlayVideoNotification(notification: Notification) {
        resume()
    }
    
    @objc func methodOfReceivedPausePlayerNotification(notification: Notification) {
        let cells = feedsNewTV.visibleCells.first
        if let cell = cells as? FeedTVCell{
            cell.viewPlayIcon.isHidden = false
            cell.mediaPlayerView?.pause()
            cell.mediaPlayerView?.pause(reason: .userInteraction)
        }
     
        let cells1 = battleNewTV.visibleCells.first
        if let cell = cells1 as? FeedTVCell{
            cell.viewPlayIcon.isHidden = false
            cell.mediaPlayerView?.pause()
            cell.mediaPlayerView?.pause(reason: .userInteraction)
        }
    }
    
    @objc func methodOfReceivedPlayPlayerNotification(notification: Notification) {
        let cells = feedsNewTV.visibleCells.first
        if let cell = cells as? FeedTVCell{
            cell.viewPlayIcon.isHidden = true
            cell.mediaPlayerView?.resume()
        }
     
//        let cells1 = battleNewTV.visibleCells.first
//        if let cell = cells1 as? FeedTVCell{
//            cell.viewPlayIcon.isHidden = false
//            cell.mediaPlayerView?.pause()
//            cell.mediaPlayerView?.pause(reason: .userInteraction)
//        }
    }
    
    @objc func methodOfReceivedFeed1Notification(notification: Notification) {
        childVCFeedd.countTutorial = 2
        childVCFeedd.viewDidLoad()
    }
    
    @objc func methodOfReceivedFeed2Notification(notification: Notification) {
        childVCFeedd.countTutorial = 3
        childVCFeedd.viewDidLoad()
    }
    
    @objc func methodOfReceivedFeedCloseNotification(notification: Notification) {
        viewContainerMenuTabFeed.isHidden = true
        //resume()
    }
    
    @objc func pause(){
        
//        feedForYouController.currentVisiblePage?.pause()
//        feedFollowingController.currentVisiblePage?.pause()
    }
    
    @objc func resume(){
        let selectedSubMenu = UserDefaults.standard.value(forKey: "SelectedSubMenu") as? Bool
        if selectedSubMenu == nil{
//            feedForYouController.currentVisiblePage?.resume()
//            feedFollowingController.currentVisiblePage?.resume()
        }
    }
    
    func intantiateReuseFeedControllersForPaging(){
        
        let vc = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc)
        
        let vc1 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc1.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc1)
        
        let vc2 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc2.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc2)
        
        let vc3 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc3.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc3)
        
        let vc4 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc4.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc4)
        
        let vc5 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc5.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc5)
        
        let vc6 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc6.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc6)
        
        let vc7 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc7.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc7)
        
        
        let vc8 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc8.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc8)
        
        
        let vc9 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        vc9.view.frame = UIScreen.main.bounds
        
        reuseFeedPageControllers.append(vc9)
        
        feedForYouController.controllers = reuseFeedPageControllers
        feedForYouController.delegateFeed = self
        feedForYouController.horizontalCallBack = { [weak self] isScrollEnable in
            self?.buttonPlus.isHidden = !isScrollEnable
            self?.viewCoins.isHidden = !isScrollEnable
        }
        
        self.viewCoins.isHidden = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
    }
    
    func intantiateReuseBattlesFeedControllersForPaging(){
        
//        let vc = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc)
//        
//        let vc1 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc1.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc1)
//
//        
//        let vc2 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc2.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc2)
//        
//        
//        let vc3 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc3.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc3)
//
//        
//        let vc4 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc4.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc4)
//        
//        let vc5 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc5.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc5)
//        
//        let vc6 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc6.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc6)
//        
//        let vc7 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc7.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc7)
//        
//        
//        let vc8 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc8.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc8)
//        
//        
//        let vc9 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
//        vc9.view.frame = UIScreen.main.bounds
//        
//        reuseBattlesFeedPageControllers.append(vc9)
//
//        
//        feedFollowingController.controllers = reuseBattlesFeedPageControllers
    }
    
    func setTabBarIcon(){
        
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "VideoCamera".localized//"FeedUnSelectNewTab".localized
        let darkImageName = "HighlightSelectedNewIcons".localized
        let lightImageName = "HighlightSelectedNewIcons".localized
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        
        let attributesUnselected = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 10),NSAttributedString.Key.foregroundColor: UIColor.white]
        self.tabBarItem.setTitleTextAttributes(attributesUnselected as [NSAttributedString.Key : Any], for: .normal)
        self.tabBarItem.title = "Highlight".localized
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        (SideMenuManager.default.leftMenuNavigationController)?.enableSwipeToDismissGesture = true
        
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool

        self.tabBarItem.title = "Highlight".localized
        
        
        
        if let indexPath = feedsNewTV.indexPathsForVisibleRows?.first,
           let cell = feedsNewTV.cellForRow(at: indexPath) as? FeedTVCell {
            cell.viewPlayIcon.isHidden = true
            FeedVideoManager.shared.attach(to: cell.mediaViewContainer)
            FeedVideoManager.shared.resume()
        }
        
        
       // resume()
        
//        if tutorialMenu == nil {
//            let cells = feedsNewTV?.visibleCells.first
//            if let cell = cells as? FeedTVCell{
//              //  cell.viewPlayIcon.isHidden = false
//              //  cell.mediaPlayerView.pause()
//              //  cell.mediaPlayerView.pause(reason: .userInteraction)
//            }
//            
//            let cells1 = battleNewTV?.visibleCells.first
//            if let cell = cells1 as? FeedTVCell{
//                cell.viewPlayIcon.isHidden = false
//                cell.mediaPlayerView?.pause()
//                cell.mediaPlayerView?.pause(reason: .userInteraction)
//            }
//            
//        }else{
            
            let selectedFeedTap = UserDefaults.standard.value(forKey: "SelectedFeedTap") as? Int

            
            let cells = feedsNewTV?.visibleCells.first
            if let cell = cells as? FeedTVCell{
                cell.viewPlayIcon?.isHidden = true
                if selectedFeedTap != 0{
                    let adscreen = UserDefaults.standard.value(forKey: "adscreen") as? Bool
                    if adscreen != true{
                        cell.mediaPlayerView?.resume()
                    }
                   // cell.mediaPlayerView?.resume()
                }
            }
            
            let cells1 = battleNewTV?.visibleCells.first
            if let cell = cells1 as? FeedTVCell{
                cell.viewPlayIcon?.isHidden = true
                if postCreated == false{
                    postCreated = false
                 //   cell.mediaPlayerView?.resume()
                    let adscreen = UserDefaults.standard.value(forKey: "adscreen") as? Bool
                    if adscreen != true{
                        cell.mediaPlayerView?.resume()
                    }
                }
               
            }
        
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            let cells = feedsNewTV?.visibleCells.first
            if let cell = cells as? FeedTVCell{
                cell.viewPlayIcon?.isHidden = true
                if selectedFeedTap != 0{
                    let adscreen = UserDefaults.standard.value(forKey: "adscreen") as? Bool
                    if adscreen != true{
                        cell.mediaPlayerView?.resume()
                    }

                   // cell.mediaPlayerView?.resume()
                }
            }
            
            let cells1 = battleNewTV?.visibleCells.first
            if let cell = cells1 as? FeedTVCell{
                cell.viewPlayIcon?.isHidden = true
                if postCreated == false{
                    postCreated = false
                 //   cell.mediaPlayerView?.resume()
                    let adscreen = UserDefaults.standard.value(forKey: "adscreen") as? Bool
                    if adscreen != true{
                        cell.mediaPlayerView?.resume()
                    }

                }
            }
            
//            UserDefaults.standard.removeObject(forKey: "adscreen")
//            UserDefaults.standard.synchronize()
        }
            
      //  }
        
        let stopVideoplayy = UserDefaults.standard.value(forKey: "StopVideoplayy") as? Bool
        if stopVideoplayy == true{
            UserDefaults.standard.removeObject(forKey: "StopVideoplayy")
            UserDefaults.standard.synchronize()
            let cells = feedsNewTV?.visibleCells.first
            if let cell = cells as? FeedTVCell{
                cell.viewPlayIcon?.isHidden = false
                cell.mediaPlayerView?.pause()
                cell.mediaPlayerView?.pause(reason: .userInteraction)
                cell.mediaPlayerView?.pause(reason: .hidden)
            }
            
            let cells1 = battleNewTV?.visibleCells.first
            if let cell = cells1 as? FeedTVCell{
                cell.viewPlayIcon?.isHidden = false
                cell.mediaPlayerView?.pause()
                cell.mediaPlayerView?.pause(reason: .userInteraction)
                cell.mediaPlayerView?.pause(reason: .hidden)
            }
            
            
            pause()
        }else{
            
            if tutorialMenu != nil{
                let cells = feedsNewTV?.visibleCells.first

                if let cell = cells as? FeedTVCell{
                    cell.viewPlayIcon?.isHidden = true
                    //                cell.mediaPlayerView.pause()
                    //                cell.mediaPlayerView.pause(reason: .userInteraction)
                }
            }
        }
        
       //meDotApi()
        Analytics.logEvent("open_feeds_page", parameters: nil)
        
        
        redDotNotification?.isHidden = UserSingleton.shared.unreadNotificationCount == 0
        
        
        //        (SideMenuManager.default.leftMenuNavigationController) = nil
        //        (SideMenuManager.default.rightMenuNavigationController) = nil
        
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":""])
        UserDefaults.standard.set(true, forKey: "isInFeedView")
        
        if flag == 1{
            self.tabBarController?.tabBar.backgroundColor = .clear
            self.tabBarController?.tabBar.layer.borderWidth = 0
            self.tabBarController?.tabBar.clipsToBounds = true
            self.tabBarController?.tabBar.shadowImage = UIImage.image(with: UIColor.clear)
            
            if #available(iOS 13.0, *) {
                let tag = 3848245
                
                let keyWindow = UIApplication.shared.connectedScenes
                    .map({$0 as? UIWindowScene})
                    .compactMap({$0})
                    .first?.windows.first
                
                if let statusBar = keyWindow?.viewWithTag(tag) {
                    statusBar.backgroundColor = .clear
                } else {
                    let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                    let statusBarView = UIView(frame: height)
                    statusBarView.tag = tag
                    statusBarView.layer.zPosition = 999999
                    statusBarView.backgroundColor = .clear
                    keyWindow?.addSubview(statusBarView)
                    
                }
                
            }else{
                UIApplication.shared.statusBarStyle = .lightContent
                let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
                statusBar.backgroundColor = .clear
            }
        }
        self.isOpen = false
      //  getCurrentLiveGames()
        handleGcoins()
        if(LocationManager.shared.latitude == 0 || LocationManager.shared.longitude == 0) {
            self.checkForLocationPermissoion(isShowAdds : false)
        }
        btnLiveGames?.isHidden = true
        //  btnLiveGames?.isHidden = !GLiveConstants.isGliveEnabled
        
        let battleDeepLinkSwitch1 = UserDefaults.standard.value(forKey: "battleDeepLinkSwitch") as? Bool
        if battleDeepLinkSwitch1 == true{
            UserDefaults.standard.removeObject(forKey: "battleDeepLinkSwitch")
            UserDefaults.standard.synchronize()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
               self.changeBattleSection()
            }
            
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        FeedVideoManager.shared.pause()
        (SideMenuManager.default.leftMenuNavigationController) = nil
        (SideMenuManager.default.rightMenuNavigationController) = nil
        
        let cells = feedsNewTV.visibleCells.first
        if let cell = cells as? FeedTVCell{
            cell.mediaPlayerView?.pause(reason: .userInteraction)
            cell.mediaPlayerView?.pause(reason: .hidden)
            //cell.mediaPlayerView?.isMuted = true
           // cell.removePlayer()
           // cell.mediaPlayerView.pause()
          //  cell.mediaPlayerView.pause(reason: .userInteraction)
        }
        
        if let cellFeedss = willDisplayVisibleCell{
            cellFeedss.mediaPlayerView?.pause(reason: .userInteraction)
            cellFeedss.mediaPlayerView?.pause(reason: .hidden)

        }
        
    
     
        let cells1 = battleNewTV.visibleCells.first
        if let cell = cells1 as? FeedTVCell{
            cell.mediaPlayerView?.pause(reason: .userInteraction)
            cell.mediaPlayerView?.pause(reason: .hidden)
          //  cell.mediaPlayerView?.isMuted = true
            //cell.removePlayer()
           // cell.mediaPlayerView.pause()
           // cell.mediaPlayerView.pause(reason: .userInteraction)
        }
        if let cellBattless = willDisplayVisibleBattleCell{
            cellBattless.mediaPlayerView?.pause(reason: .userInteraction)
            cellBattless.mediaPlayerView?.pause(reason: .hidden)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            let cells = feedsNewTV.visibleCells.first
            if let cell = cells as? FeedTVCell{
                cell.mediaPlayerView?.pause(reason: .userInteraction)
                cell.mediaPlayerView?.pause(reason: .hidden)
                //cell.mediaPlayerView?.isMuted = true
               // cell.removePlayer()
               // cell.mediaPlayerView.pause()
              //  cell.mediaPlayerView.pause(reason: .userInteraction)
            }
            
            if let cellFeedss = willDisplayVisibleCell{
                cellFeedss.mediaPlayerView?.pause(reason: .userInteraction)
                cellFeedss.mediaPlayerView?.pause(reason: .hidden)

            }
            
        
         
            let cells1 = battleNewTV.visibleCells.first
            if let cell = cells1 as? FeedTVCell{
                cell.mediaPlayerView?.pause(reason: .userInteraction)
                cell.mediaPlayerView?.pause(reason: .hidden)
              //  cell.mediaPlayerView?.isMuted = true
                //cell.removePlayer()
               // cell.mediaPlayerView.pause()
               // cell.mediaPlayerView.pause(reason: .userInteraction)
            }
            if let cellBattless = willDisplayVisibleBattleCell{
                cellBattless.mediaPlayerView?.pause(reason: .userInteraction)
                cellBattless.mediaPlayerView?.pause(reason: .hidden)
            }
        }
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
       // self.tabBarItem.title = ""
        FeedVideoManager.shared.pause()
        pause()
//        if let visibleacaelll = feedsNewTV.visibleCells.c as? FeedTVCell{
//            
//        }
        
        let cells = feedsNewTV.visibleCells.first
        if let cell = cells as? FeedTVCell{
            cell.mediaPlayerView?.pause(reason: .userInteraction)
            cell.mediaPlayerView?.pause(reason: .hidden)
            //cell.mediaPlayerView?.isMuted = true
           // cell.removePlayer()
           // cell.mediaPlayerView.pause()
          //  cell.mediaPlayerView.pause(reason: .userInteraction)
        }
        
        
        if let cellFeedss = willDisplayVisibleCell{
            cellFeedss.mediaPlayerView?.pause(reason: .userInteraction)
            cellFeedss.mediaPlayerView?.pause(reason: .hidden)

        }
     
        let cells1 = battleNewTV.visibleCells.first
        if let cell = cells1 as? FeedTVCell{
            cell.mediaPlayerView?.pause(reason: .userInteraction)
            cell.mediaPlayerView?.pause(reason: .hidden)
          //  cell.mediaPlayerView?.isMuted = true
            //cell.removePlayer()
           // cell.mediaPlayerView.pause()
           // cell.mediaPlayerView.pause(reason: .userInteraction)
        }
            
        if let cellBattless = willDisplayVisibleBattleCell{
            cellBattless.mediaPlayerView?.pause(reason: .userInteraction)
            cellBattless.mediaPlayerView?.pause(reason: .hidden)
        }
        
        UserDefaults.standard.set(false, forKey: "isInFeedView")
        
        if flag == 1{
            
           // self.tabBarController?.tabBar.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.95) : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.95)
            //            self.tabBarController?.tabBar.layer.borderWidth = .25
           // self.tabBarController?.tabBar.clipsToBounds = false
            //            self.tabBarController?.tabBar.shadowImage = UIImage.image(with: UIColor.clear)
            
            if #available(iOS 13.0, *) {
                let tag = 3848245
                
                let keyWindow = UIApplication.shared.connectedScenes
                    .map({$0 as? UIWindowScene})
                    .compactMap({$0})
                    .first?.windows.first
                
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
        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        
    }
    
    
    //MARK:-  Methods
    func intialSetUp() {
        
        if UIDevice().userInterfaceIdiom == .phone {
            switch UIScreen.main.nativeBounds.height {
            case 1136, 1334:
                print("iPhone 5 or 5S or 5C or SE iPhone 6/6S/7/8")
                collectionVwLiveGamesTopConstraint.constant = UIDevice.current.hasNotch ? 90 : 70
                self.segmentControlTopConstraint?.constant = 10//56
                self.GLiveBtnTopConstraint?.constant = 10
            default:
                self.segmentControlTopConstraint?.constant = 40//84
                collectionVwLiveGamesTopConstraint.constant = UIDevice.current.hasNotch ? 90 : 70
            }
        }
        
        
        btnCreatePost.isHidden = true
        btnGLive.isHidden = true//^UserSingleton.shared.showLiveStream == false
        imgVwRedDotGlive.isHidden = btnGLive.isHidden
        UserDefaults.standard.set(btnGLive.isHidden, forKey: "isBtnGLiveHidden")
        viewBackgroundPlaceHolder.isHidden = true
        //        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .feedCreatedNotificationKey, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodCallWhenVideosPresent(_:)), name: Notification.Name("featured_videos_present"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodCallWhenFeedReadPresent(_:)), name: Notification.Name("feedReadExists"), object: nil)
        
        let newUser =  UserDefaults.standard.bool(forKey: "newUser")
        
        if !newUser {
            ez.runThisAfterDelay(seconds: 2.4, after: { [weak self] in
                self?.checkForLocationPermissoion(isShowAdds : true)
            })
        }
        
        apiGetAllCities(shouldOpenList: false)
        
        configureCollectionViewLiveGames()
        handleGcoins()
        
        //MARK: - Get Live games
        // getCurrentLiveGames()
    }
    
    
    
    func handleGcoins() {
        
        
        
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
        let numberValue = formatPoints(num: coinsValue ?? 0)

      //  let coinsValue1 = coinsValue?.roundedWithAbbreviations
      //  labelCoinCount.text = numberValue
        
        let sepearteValue = coinsValue?.delimiter
        labelCoinCount.text = "\(sepearteValue ?? "0")"
      //  labelCoinCount.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")"
        
//        var dummyValue = 1000000
//        //let num = formatPoints(num: dummyValue)
//        let final = dummyValue.delimiter
//        print(final)
    }
    
    //MARK: - Configure Feeds TableView
    var storedOffset = [Int:CGFloat]()
    var collapsedIndices = [Int:Bool]()
    
    @IBAction func actionGcoins(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
        vc.paymentCallBack = { [weak self] in
            self?.handleGcoins()
        }
        self.pushVC(vc)
    }
    
    @IBAction func didTapFilter(_ sender: UIButton) {
        
        let vc = StoryboardScene.Feed2.feedsFilterNewVC.instantiate()
        vc.applyFilterClouser = { [self] in
            typeFilter = "filter"
            presenter.viewDidLoad(type: typeFilter)
        }
        vc.resetFilterClouser = { [self] in
            typeFilter = "videos"
            presenter.viewDidLoad(type: typeFilter)
        }
        
        vc.modalPresentationStyle = .overCurrentContext
        self.presentVC(vc)
//        let vc = StoryboardScene.New.feedFilterViewController.instantiate()
//        vc.modalPresentationStyle = .overCurrentContext
//        vc.filterData = self.filterData
//        vc.isFromMainFeed = true
//        vc.callBackFilterUpdate = { (filterData) in
//            self.filterData = filterData
//            
//        }
//        self.presentVC(vc)
        
    }
    
    @IBAction func actionPlus(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            self.redirectToGallery(str: "club",isFromClub: true)
            return
        }
//        let vc = StoryboardScene.ClubV2.ClubVc.instantiate()
//        self.pushVC(vc)
//        return
        let arrayShowOptions = ["feed.createnewpost".localized,"feed.createnewchallenge".localized]
    /*    UtilityFunctions.showActionSheetWithStringButtons(tintColor:true,buttons: arrayShowOptions) {[weak self] (str) in
            self?.redirectToGallery(str: str)
           
        }*/
        
        self.redirectToGallery(str: "feed.createnewpost".localized)
    /*    let vc = StoryboardScene.Chat.chatLogsPlusViewController.instantiate()
        vc.clouserCreateApi = { [self] value in
           
            self.redirectToGallery(str: value)
        }
        vc.comeFrom = "feeds"
        vc.modalPresentationStyle = .overCurrentContext
        self.presentVC(vc)*/

        
    }
    
    func redirectToGallery(str:String,isFromClub:Bool=false) {
        let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
        vc.blockPostCreated = { [weak self] (isVideoUploaded) in
            guard let _ = self else {return}
            self?.postCreated = true
            NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
        }
        if isFromClub {
            vc.isFromCreatePost = true
            vc.isFromPostChallenge = false
        } else {
            vc.isFromCreatePost =  str == "feed.createnewpost".localized ? true : false
            vc.isFromPostChallenge = str == "feed.createnewpost".localized ? false : true
        }
        self.pushVC(vc)
    }
    
    var addedAdsIds = [String]()
    
    
    //MARK: - HomeFeeds Api
    func apiHomeFeeds(router : Router) {
        
        
    }
    
    func showAdPopup(model:Advertisement){
        
        if ^ez.topMostVC?.isKind(of: NewPopupAdVC.self){
            return
        }
        
        let vc = StoryboardScene.LoginAndSignup.newPopupAdViewController.instantiate()
        
        vc.modalPresentationStyle = .overFullScreen
        vc.modelAds = model
        ez.topMostVC?.presentVC(vc)
    }
    
    // Api Like
    func apiLikeANDDeleteFeeds (router : Router) {
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                
                guard let self = self else { return }
                
                self.setTableViewBgView()
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    
                    if router.route == APIConstants.deletePost {
                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: router.route != APIConstants.likeFeeds)
    }
    
    func apiLikeANDDeleteFeeds1(router : Router) {
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            guard let _ = self else{return}
            switch response {
                
            case .success(let responses):
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    
                    if router.route == APIConstants.deletePost {
                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                    }
//                    self?.getCoinDetail(isLoader: false)
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: router.route != APIConstants.likeFeeds)
    }
    
    //MARK: - Api Ads CLick
    
    func apiNewAdsClick(modelAds : Advertisement) {
        
        Analytics.logEvent("feed_ad_click", parameters: nil)
        
        APIManager.shared.request(with:  NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: modelAds.viewId ?? ""), completion: { [weak self]
            (response) in
            
            guard let self = self else { return }
            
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
    
    func apiAdsClick(modelAds : Feeds) {
        
        APIManager.shared.request(with:  NotificationEndPoint.clicAds(adId: modelAds.adsId) , completion: {
            (response) in
            
            switch response {
            case .success(_):
                
                guard let url  = URL(string: modelAds.webUrl ?? "www.google.com") else { return }
                
                if UIApplication.shared.canOpenURL(url) {
                   // UIApplication.shared.openURL(url)
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(url)
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    //MARK: -  Header Refresh
    func headerRefresh () {
        
        let header = ElasticRefreshHeader()
        //        _ = self.segmentControllerHome.segmentControllers.
        
        
        _ = self.tableViewFeeds.setUpHeaderRefresh(header) { [weak self] in
            
            self?.pageNumber = 1
            self?.isFooterSetUp = false
            self?.getCurrentLiveGames()
            self?.arrDataSource = [Feeds]()
            self?.apiHomeFeeds(router: HomeEndPoint.homeFeeds(pageNo: 1))
        }
        
    }
    
    //MARK: - Refresh Footer
    func footerRefresh() {
        
        let footer = tableViewFeeds.setUpFooterRefresh { [weak self] in
            
            //MARK: - Change title pullToRefresh
            self?.pageNumber += 1
            
            if let index = self?.pageNumber  {
                self?.apiHomeFeeds(router: HomeEndPoint.homeFeeds(pageNo: index))
            }
            
        }.SetUp { (footer) in
            
            footer.setText(" ", mode: .pullToRefresh)
            footer.setText("loading...", mode: .refreshing)
        }
        
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    
    // MARK: - Feeds Cell Delegate &  View Other Profile
    func actionFilterBtnPressed(senderTag: Int?) {
        selectedTowCreatedOn = arrDataSource[senderTag ?? 0].feedType == "TOTW" ? arrDataSource[senderTag ?? 0].createdOn : nil
        selectedTomCreatedOn = arrDataSource[senderTag ?? 0].feedType == "TOTM" ? arrDataSource[senderTag ?? 0].createdOn : nil
        
        let vc: TopRatingsFilterVC = StoryboardScene.SideMenu.topRatingsFilterVC.instantiate()
        vc.selectedAgeGroup = arrDataSource[senderTag ?? 0].selectedAgeGroup ?? [0]
        vc.selectedCityId = arrDataSource[senderTag ?? 0].selectedCityId
        vc.selectedTowCreatedOn = self.selectedTowCreatedOn
        vc.selectedTomCreatedOn = self.selectedTomCreatedOn
        vc.selectedTomTowId = arrDataSource[senderTag ?? 0]._id
        vc.arrCityListing = self.arrCityListing
        vc.delegate = self
        pushVC(vc)
    }
    
    func actionPostLikeCommentAndShare(indexpath : IndexPath? , tag : Int?) {
        
        guard let indexPath = indexpath else {return}
        
        if let model = self.feedDataSource?.items?[indexPath.row] as? Feeds  {
            
            switch tag {
                
            case 1?:
                self.handleFeedsLikeFeature(indexPath : indexPath , model : model)
                
            case 2?:
                self.handleCommentFeature(indexPath : indexPath , model : model)
                
            case 3?:
                self.handleShare(indexPath: indexPath, model: model)
                
            case 4?:
                
                let vc = StoryboardScene.SideMenu.followersListViewController.instantiate()
                vc.feedId = model._id
                vc.listCount = ^model.likes
                //                self.pushVC(vc)
                let navigationController = UINavigationController.init()
                navigationController.isNavigationBarHidden = true
                navigationController.viewControllers = [vc]
                navigationController.modalPresentationStyle = .fullScreen
                ez.topMostVC?.presentVC(navigationController)
                
                
            default: break
            }
        }
    }
    
    func actionViewMore(model:Advertisement){
        let url  = URL(string: model.url ?? "" )
        
        if let URL = url,UIApplication.shared.canOpenURL(URL) {
            
            self.apiNewAdsClick(modelAds: model)
            
            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                
                _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                
            }else{
                
                //    self.apiCall()
                UIApplication.shared.open(url!, options: [:], completionHandler: nil)
            }
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
        }
    }
    
    func deletePost (indexPath : IndexPath? ,type: String) {
        
        guard let indexPath = indexPath else {return}
        
        if let model = self.feedDataSource?.items?[indexPath.row]  as? Feeds {
            guard let postId = model._id else {return}
            
            self.apiLikeANDDeleteFeeds(router: HomeEndPoint.deletePost(postId: postId , type: type))
        }
        
        if type == "0" {
            self.arrDataSource.remove(at: indexPath.row)
            self.feedDataSource?.items?.remove(at: indexPath.row)
            self.tableViewFeeds.reloadData()
        }
    }
    
    func deletePost1 (indexPath : IndexPath? ,type: String) {
        
      /*  guard let postId = feed._id else {return}
        self.apiLikeANDDeleteFeedss(router: HomeEndPoint.deletePost(postId: postId , type: type))
        
        if type == "0" {
            
            if ^(UserDefaults.standard.object(forKey: "followingOrForYou") as? String) == "following" {
                NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: ["isPostCreated" : true])
            }else{
                NotificationCenter.default.post(name: NSNotification.Name(rawValue:"refreshForYouFeed"), object: nil)
            }
            
            if shouldBackBtnHide {
                //                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "videoDeletedFromFeed"), object: nil, userInfo: ["feedId":feed._id])
                delegate?.feedViewControllerDeleteFeed(feedId: ^feed._id)
                
                self.popVC()
            }
        }*/
    }
    
    // View Other Profile
    func actionViewProfile(id : String?) {
        
        guard let userId = id else {return}
        self.openOtherUserProfile(userId: userId)
    }
    
    func actionVideo(url : URL?) {
        
        guard let urlVideo = url  else { return}
        
        let player = AVPlayer(url: urlVideo)
        let playerViewController = AVPlayerViewController()
        
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        
        playerViewController.player = player
        player.play()
        
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
    }
    
    // MARK: - Handle Feeds Feature - Like , Comment , Share
    func handleFeedsLikeFeature (indexPath  : IndexPath , model : Feeds) {
        
        let isLiked = model.isLikedPost == true ? "false" : "true"
        
        if indexPath.row >= self.arrDataSource.count {
            return
        }
        
        let model = self.arrDataSource[indexPath.row]
        model.isLikedPost = isLiked.toBool()
        
        if var countLike = model.likes {
            
            countLike += (isLiked == "true") ? 1 : -1
            model.likes = countLike
        }
        if let cell = tableViewFeeds.cellForRow(at: indexPath) as? FeedTableViewCell {
            cell.likeCountUpdate(selected: isLiked == "true")
        }
        if let cell = tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell {
            cell.likeCountUpdate(selected: isLiked == "true")
        }
        
        apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: model._id, isLike: isLiked))
        //        tableViewFeeds.reloadRows(at: [indexPath], with: .none)
    }
    
    // comment Feature
    func handleCommentFeature (indexPath  : IndexPath , model : Feeds) {
        
        let vc = StoryboardScene.Home2.commentsViewController.instantiate()
        vc.postId = model._id
        vc.delegate = self
        vc.indexPath = indexPath
        
        pushVC(vc)
    }
    
    // post share feature
    func handleShare(indexPath  : IndexPath , model : Feeds) {
        
        guard let postId = model._id else  {return}
        GIFLoader.shared.showGIFLoaderXib()
        EventsManager.logEvent(withNameString: "SharingFeed", infoDictionary: nil)
        
        var type = DeeplinkType.postShared.rawValue
        var textMsg = ^model.textFeed
        let arr = arrCityListing.filter({$0._id == ^self.selectedCityId})
        let selectedAgeGroupp = selectedAgeGroup.sorted(by: <)
        let selectedAgeGroupArray = selectedAgeGroupp.map{"u \($0)"}
        let str = selectedAgeGroupp.first != 0 ? self.convertArrayIntoJsonForFilterShare(array: selectedAgeGroupArray) : nil
        
        if model.feedType == "TOTM" {
            type = DeeplinkType.totm.rawValue
            let cell = self.tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell
            let image = cell?.getCardImage() ?? UIImage()
            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed
            textMsg = ^IndividualFilterText(rawValue: ^model.selectedFilter)?.tomMessage(city: L102Language.isRTL ?  ^arr.first?.ar : ^arr.first?.en, age: ^str)
            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)
            return
        } else if model.feedType == "TOTW" {
            type = DeeplinkType.totw.rawValue
            let cell = self.tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell
            let image = cell?.getCardImage() ?? UIImage()
            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed
            textMsg = ^IndividualFilterText(rawValue: ^model.selectedFilter)?.towMessage(city: L102Language.isRTL ?  ^arr.first?.ar : ^arr.first?.en, age: ^str)
            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)
            return
        }
        
        self.CreateBranchIOLink(type: type , id : postId, txt: textMsg)
    }
    
    func CreateBranchIOLink1(type: String , id : String , txt : String, mediaType : String) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        branchUniversalObject.contentDescription =  "Checkout this link".localized
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
        
        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        //
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                if mediaType == "Image" || mediaType == "Video" || mediaType == "image" || mediaType == "video" {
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
                }
                
                var isTxtNeeded = txt != "" ? txt + "\n" : ""
                self?.openShareSheet(url : isTxtNeeded + url! )
                isTxtNeeded = ""
            }
        }
    }
    
    //MARK: - BranchIO Func
    func createTeamCardBranchLink(type: String , id : String , txt : String,image:UIImage) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        
        branchUniversalObject.contentDescription =  "Checkout this link"
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")//.addMetadataKey("type", value: type)
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")//.addMetadataKey("productId", value: id)
        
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
                
                var isTxtNeeded = txt != nil ? txt + "\n" : ""
                self?.openShareSheet(url : isTxtNeeded + url!,image:image )
                isTxtNeeded = ""
            }
        }
    }
    
    func openShareSheet(url : String,image:UIImage) {
        
        var feedToShare: [Any] = []
        feedToShare.append(image)
        feedToShare.append(url)
        
        let activityViewController = UIActivityViewController(activityItems: feedToShare , applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = self.view // so that iPads won't crash
        
        // exclude some activity types from the list (optional)
        activityViewController.excludedActivityTypes = [UIActivity.ActivityType.airDrop, UIActivity.ActivityType.postToFacebook]
        
        ez.runThisInMainThread {
            // present the view controller
            ez.topMostVC?.present(activityViewController, animated: true, completion: nil)
        }
        
        
        //                let text = "This is the text...."
        //                let image = UIImage(named: "ic_galry_bottom")
        //                let myWebsite = URL(string:"https://stackoverflow.com/users/4600136/mr-javed-multani?tab=profile")
        //                let shareAll = [text , image! , myWebsite as Any] as [Any]
        //                let activityViewController = UIActivityViewController(activityItems: shareAll, applicationActivities: nil)
        //                activityViewController.popoverPresentationController?.sourceView = self.view
        //                self.present(activityViewController, animated: true, completion: nil)
        
    }
    
    //MARK: - `CommentViewControllerDelegate`
    func postComment(commentArray: [CommentList], indexPath: IndexPath , commentCount : Int) {
        if indexPath.row >= self.arrDataSource.count {
            return
        }
        let model = self.arrDataSource[indexPath.row]
        model.commentList = commentArray
        model.comments = commentCount
        
        if  let model1 = self.feedDataSource?.items?[indexPath.row] as? Feeds {
            model1.commentList = commentArray
            model1.comments = commentCount
        }
        
        self.tableViewFeeds.reloadRows(at: [indexPath], with: .automatic)
    }
    
    //MARK: - Function Notification Recieved
    @objc func notificationReceived(_ notification: Notification) {
      //  self.selectedIndex = 1
       // onViewDidLoad()
        
        let selectedFeedTap = UserDefaults.standard.value(forKey: "SelectedFeedTap") as? Int
        
        if selectedFeedTap != 0{
            presenter = FeedPagePresenter(view: self)
            presenter.viewDidLoad(type: typeFilter)
        }else{
            presenterBattle = FeedPagePresenter2(view: self)
            presenterBattle?.viewDidLoad()
        }
    }
    
    func apiCall() {
        ez.runThisAfterDelay(seconds: 0.15) { [weak self] in
            
            self?.arrDataSource = []
        }
        scrollHomeFeeds()
    }
    
    //MARK: - TableViewCell SuggestionList Delegate
    func removeSuggestionListCell(indexPath : IndexPath) {
        
        self.arrDataSource.remove(at: indexPath.row)
        self.feedDataSource?.items = self.arrDataSource
        self.tableViewFeeds.reloadData()
    }
    
    func openOtherUserProfile(userId: String?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }
    
    //MARK: - custom func - Scroll Feeds to first index
    func scrollHomeFeeds() {
        
        if (self.arrDataSource.count != 0) {
            
            self.tableViewFeeds.contentOffset = .zero
        }
    }
    
    //MARK: - Btn Action of PlaceHolderView
    @IBAction func actionChat(_ sender: UIButton) {
        showChatVC()
    }
    
    @IBAction func btnPlusAction() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.Feed.createPostViewController.instantiate()
        pushVC(vc)
    }
    
    //MARK: - Btn Action of PlaceHolderView
    @IBAction func actionCreateFeedOrFollowPlayer(_ sender: UIButton) {
        
        if sender.tag == 1 {
            
            btnPlusAction()
            
        } else {
            
            let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
            //            vc.selectedIndex = 2
            if UserSingleton.shared.isWorkOutEnabled && ^UserSingleton.shared.isTryoutEnabled{
                vc.selectedIndex = 4
            }else if UserSingleton.shared.isWorkOutEnabled || ^UserSingleton.shared.isTryoutEnabled{
                vc.selectedIndex = 3
            }else{
                vc.selectedIndex = 2
            }
            pushVC(vc)
        }
        
    }
    
    //og tags website header og image og url og desc
    // branch io
    
    func configureCollectionViewLiveGames() {
        
        let items:[Any] = []
        
        if !GLiveConstants.isGliveEnabled {
            lblTitle.text = L102Language.isRTL ? "الفيديوهات المقترحة" : "Featured videos".localized
        }else {
            lblTitle.text = L102Language.isRTL ? "مجتمعي" : "Live Matches".localized
        }
        
        collectionViewLiveGames.register(UINib(nibName: "FeaturedVideoCVCell", bundle: nil), forCellWithReuseIdentifier: "FeaturedVideoCVCell")
        
        let nib = UINib(nibName: "FeedExploreFooterView", bundle: nil)
        collectionViewLiveGames.register(nib, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "FeedExploreFooterView")
        
        collectionViewLiveGames.register(UINib(nibName: "FeedExploreFooterView", bundle: nil), forCellWithReuseIdentifier: "FeedExploreFooterView")
        
        
        liveGamesDataSource = CollectionViewDataSourceLiveGames(items: liveGamesDataSource?.items, collectionView: collectionViewLiveGames, cellIdentifier: "FeaturedVideoCVCell", headerIdentifier: "FeedExploreFooterView", cellHeight: 112.0, cellWidth: (ez.screenWidth/2 ), configureCellBlock: { (cell, item, indexPath) in
            
            
            if let cell = cell as? FeaturedVideoCVCell , let item = item as?  FeaturedVideos {
                cell.item = item
            }
            
            if let cell = cell as? FeaturedVideoCVCell, let data = item as? DiscoverGameData {
                cell.gameData = data
            }
            
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            if indexPath.row > (self?.liveGamesArr.count ?? 1)-1 {
                
                self?.play(identifier: (self?.liveGamesDataSource?.items?[indexPath.row] as! FeaturedVideos).url ?? "")
                
            } else {
                
                
            }
            
            
            
        }, willDisplayCell: { (indexPath) in
            
        },scrollViewDelegate: nil, headerSize:CGSize(width: 0.0, height: 0.0))
        
        
        collectionViewLiveGames.delegate = liveGamesDataSource
        collectionViewLiveGames.dataSource = liveGamesDataSource
        collectionViewLiveGames.reloadData()
        
    }
    
    //MARK: - Api current live games
    func getCurrentLiveGames() {
        let loc = LocationManager.shared.currentLoc?.coordinate
        
        APIManager.shared.request(with: GLiveEndPoint.currentLiveGames(lat: loc?.latitude ?? 0, lng: loc?.longitude ?? 0), completion: {[weak self] (response) in
            self?.handleLiveGames(response: response)
        }, loader: false)
    }
    
    func handleLiveGames(response: Response) {
        switch response {
            
        case .success(let responseValue):
            guard let gameData = responseValue as? GLiveGames else { return }
            liveAndFeaturedVideos.removeAll()
            liveGamesArr.removeAll()
            
            let liveGames = gameData.games
            UserSingleton.shared.isGliveEnabled = gameData.isGliveEnabled
            
            btnLiveGames?.isHidden = true
            
            if ^liveGames?.isEmpty || !(GLiveConstants.isGliveEnabled) {
                tableViewFeeds.tableHeaderView?.frame = .zero
            } else {
                tableViewFeeds.contentOffset = .zero
                self.btnGLive.isHidden = ^UserSingleton.shared.showLiveStream == false //false unhide this code to run glive
                UserDefaults.standard.set(self.btnGLive.isHidden, forKey: "isBtnGLiveHidden")
                self.imgVwRedDotGlive.isHidden = self.btnGLive.isHidden//false //uncomment code to run glive red dot
                self.btnCreatePost.isHidden = self.btnGLive.isHidden //this button is not in use but it used for space for glive button when go up down
                
                liveGamesArr += liveGames!
                
                
                liveAndFeaturedVideos += liveGamesArr
                if !(^liveGamesArr.isEmpty){
                    liveAndFeaturedVideos += ["Explore"]
                }
                liveAndFeaturedVideos += featuredVideosArr
                liveGamesDataSource?.items = liveAndFeaturedVideos
                self.configureCollectionViewLiveGames()
                
                if !(^liveGamesArr.isEmpty) && !self.isOpen{
                    if self.isSwipeUp{
                        self.btnActionUpDown(btnGLive)
                        self.isOpen = true
                    }
                }
                
                self.isOpen = true
            }
            
            self.tableViewFeeds.endHeaderRefreshing()
            self.tableViewFeeds.endFooterRefreshing()
            
        case.failure(let str, let msg):
            if liveGamesDataSource?.items?.isEmpty ?? true { tableViewFeeds.tableHeaderView?.frame = .zero }
            debugPrint(^str)
            //Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
        }
    }
}

extension FeedsViewController {
    
    func apiViewFeed (feed: Feeds) {
        
//        if feed.localIsViewed{ //if already viewed
//            return
//        }
//
//        feed.localIsViewed = true
        
        APIManager.shared.request(with: HomeEndPoint.viewFeed(feedId: feed._id, createdOn: feed.createdOn, feedType: feed.feedType == "TOTM" || feed.feedType == "TOTW" ? "system" : "user") , completion: {  (response) in
            
            switch response {
                
            case .success(_):
                print("success")
                
            case.failure(let str, _):
                print(^str)
            }
            }, loader: false)
        
    }
    
}

extension FeedsViewController:FeedPageView2{
    func presentInitialBattleFeed(_ feed: Feeds, count: Int) {
        print(feed)
        
        self.totalBattleFeeds  = count
      //  homeNewBattle = feed
     //   NotificationCenter.default.post(name: Notification.Name("NotificationAutoTutorialIdentifier"), object: nil)
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
        if tutorialMenu == nil{
//            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//                let cells1 = battleNewTV.visibleCells.first
//                if let cell = cells1 as? FeedTVCell{
//                  //  cell.viewPlayIcon.isHidden = false
//                 //   cell.mediaPlayerView.pause()
//                 //   cell.mediaPlayerView.pause(reason: .userInteraction)
//                }
//            }
        }
    }
    
    func updatedBattleFeedCount(count: Int) {
        print(count)
    }
    
    func emptyBattleNoData() {
        print("nodata")
        noBattleData = true
    }
    
    func presentAllBattleFeed(_ feed: [Feeds], count: Int) {
        self.totalBattleFeeds  = count
        homeNewBattle = feed
        battleNewTV.reloadData()
    }
    
    func paginationAllBattleFeed(_ feed: [Feeds], count: Int) {
        
        if totalBattleFeeds != count {
            self.totalBattleFeeds  = count
            homeNewBattle = feed
            battleNewTV.reloadData()
        }else{
            noBattleData = true
        }
    }

}

// MARK: - Feed Page delegate
extension FeedsViewController:FeedPageVcDelegate {
    func voteCoinUpdate() {
        handleGcoins()
    }
    
}


extension FeedsViewController: TopRatingFilterDelegate {
    func filterSelected(selectedCityId: String?, selectedAgeGroup: [Int], selectedTomTowId: String?,selectedTomCreatedOn:String?,selectedTowCreatedOn:String?,selectedFilter:Int?) {
        self.selectedTomCreatedOn = selectedTomCreatedOn
        self.selectedTowCreatedOn = selectedTowCreatedOn
        self.selectedTomTowId = selectedTomTowId
        self.selectedCityId = selectedCityId
        self.selectedAgeGroup = selectedAgeGroup
        self.selectedFilter = selectedFilter
        let selectedAgeGroupArray = selectedAgeGroup.map{"\($0)"}
        //        self.selectedAgeGroupString = "\(selectedAgeGroupArray)"
        if self.selectedAgeGroup.first != 0{ self.selectedAgeGroupString = self.convertArrayIntoJsonIncludingRemovalOfBackslash(array: selectedAgeGroupArray) }
        else { self.selectedAgeGroupString = "[]" }
        self.selectedCityId = selectedCityId
        
        filterTeamDataApi()
        
    }
    
    func filterTeamDataApi() {
        
        APIManager.shared.request(with: GameEndPoint.filterTeamData(cityId: selectedCityId, ageGroup: selectedAgeGroupString, totmDate: self.selectedTomCreatedOn, totwDate: self.selectedTowCreatedOn, _id: self.selectedTomTowId), completion: { [weak self] (response) in
            
            self?.handleTopRanking(response: response)
            
        }, loader: true)
        
    }
    
    func handleTopRanking(response: Response) {
        
        switch response {
            
        case .success(let data):
            guard let obj = data as? FilterTeamDataResponse else { return }
            
            let index = self.arrDataSource.firstIndex(where: {$0._id == obj._id})
            if index != nil {
                self.arrDataSource[index!].team = obj.team
                self.arrDataSource[index!].orderedTeam = obj.team
                self.arrDataSource[index!].selectedAgeGroup = self.selectedAgeGroup
                self.arrDataSource[index!].selectedCityId = self.selectedCityId
                self.arrDataSource[index!].selectedFilter = selectedFilter
            }
            tableViewFeeds.reloadData()
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func apiGetAllCities(shouldOpenList: Bool) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getAllCites , completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                guard var arr = responses.data else {return}
                
                let model = LanguageHandlerString.init()
                model._id = nil
                model.ar = "الكل"
                model.en = "All"
                
                arr.insert(model, at: 0)
                self?.arrCityListing = arr
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: shouldOpenList)
    }
}


extension FeedsViewController {
    
    @IBAction func btnActionUpDown(_ sender: UIButton) {
        
        isSwipeUp ? swipeDown() : swipeUp()
        DispatchQueue.main.asyncAfter(deadline: .now()) { [weak self] in
            
            //            NotificationCenter.default.post(name: NSNotification.Name("swipe_button_pressed"), object: self.isSwipeUp ? true : false)
            self?.feedForYouController.currentVisiblePage?.methodCallWhenChapterSwipeBtnPressed(isOpen: ^self?.isSwipeUp ? true : false)
        //    self?.feedFollowingController.currentVisiblePage?.methodCallWhenChapterSwipeBtnPressed(isOpen: ^self?.isSwipeUp ? true : false)
            
            //todo feed
            //this is used to reload page of current selected
            //            if let selectedSegment = self.selectedSegment{
            //                self.scrollViewAnimate(^(self.btnCollectionSegments?[selectedSegment])!)
            //            }
            
        }
        
    }
    
    func swipeUp(){
        
        if UIDevice().userInterfaceIdiom == .phone {
            switch UIScreen.main.nativeBounds.height {
            case 1136:
                print("iPhone 5 or 5S or 5C or SE")
                swipe(val : UIDevice.current.hasNotch ? -83 : -48, upOrDown: "up")
            case 1334:
                print("iPhone 6/6S/7/8")
                swipe(val : UIDevice.current.hasNotch ? -83 : -48, upOrDown: "up")
            case 1920, 2208:
                print("iPhone 6+/6S+/7+/8+")
                swipe(val : UIDevice.current.hasNotch ? -83 : -48, upOrDown: "up")
            default:
                swipe(val : UIDevice.current.hasNotch ? -83 : -48, upOrDown: "up")
            }
        }
        
        
        isSwipeUp = true
        
       // btnGLive.setImage(#imageLiteral(resourceName: "ic_g_live_new"), for: .normal)
    }
    
    func swipeDown(){
        
        if UIDevice().userInterfaceIdiom == .phone {
            switch UIScreen.main.nativeBounds.height {
            case 1136:
                print("iPhone 5 or 5S or 5C or SE")
                swipe(val : UIDevice.current.hasNotch ? -356 : -271, upOrDown: "down")
            case 1334:
                print("iPhone 6/6S/7/8")
                swipe(val : UIDevice.current.hasNotch ? -356 : -271, upOrDown: "down")
            case 1920, 2208:
                print("iPhone 6+/6S+/7+/8+")
                swipe(val : UIDevice.current.hasNotch ? -356 : -271, upOrDown: "down")
            default:
                swipe(val : UIDevice.current.hasNotch ? -356 : -223, upOrDown: "down")
            }
        }
        
        isSwipeUp = false
      //  btnGLive.setImage(#imageLiteral(resourceName: "ic_g_live_active_new"), for: .normal)
        
    }
    
    func swipe(val : CGFloat, upOrDown: String){
        
        
        UIView.animate(withDuration: 0.5, animations: { [weak self] in
            
            guard let self = self else { return }
            
            self.bottomConstraint?.constant = upOrDown == "up" ? val : UIDevice.current.hasNotch ? -83 : -48
            
            
            self.containerViewHeightConstraint?.constant = UIDevice.current.hasNotch ? val + 83 : val + 48
            
            if UIDevice().userInterfaceIdiom == .phone {
                switch UIScreen.main.nativeBounds.height {
                    
                case 1136:
                    
                    print("iPhone 5 or 5S or 5C or SE")
                    self.segmentControlTopConstraint?.constant = upOrDown == "up" ? -16 : 32
                    self.GLiveBtnTopConstraint?.constant = upOrDown == "up" ? 75 : 20
                    
                case 1334:
                    
                    self.segmentControlTopConstraint?.constant = upOrDown == "up" ? -16 : 32
                    self.GLiveBtnTopConstraint?.constant = upOrDown == "up" ? 75 : 20
                    
                default:
                    
                    self.segmentControlTopConstraint?.constant = upOrDown == "up" ? 84 : 32
                    self.GLiveBtnTopConstraint?.constant = upOrDown == "up" ? 96 : 20
                    
                    
                }
            }
            
            self.lblTitle.isHidden = self.isSwipeUp ? false :true
            
            self.view.layoutIfNeeded()
        })
    }
    
}

extension FeedsViewController {
    //MARK:- Custom Functions
    
    ///MARK:- onViewDidLoad
    func onViewDidLoad() {
        setupSegments()
    }
    
    //MARK:- To Setup Initial Segments
    func setupSegments() {
        
//        setupSegmentView(segments: [feedFollowingController])
        setupPagination(selectedIndex)
        segmentControllerHome.view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        segmentControllerHome.segmentedScrollView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        segmentControllerHome.disableScrollOnContentView = true
    }
    
//    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//        let pageCGFloat = scrollView.contentOffset.y / scrollView.bounds.height
//        let pageIndexInt = pageCGFloat.rounded(.toNearestOrAwayFromZero)
//        print("scroll did endScroll",pageIndexInt)
//    }
    
 
    
     func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
           // Determine the currently visible cell after scrolling
         
         if scrollView == feedsNewTV {
             if let indexPath = feedsNewTV.indexPathsForVisibleRows?.first {
                 visibleCell = feedsNewTV.cellForRow(at: indexPath) as? FeedTVCell
                 
                 print("indexTable",indexPath.row)
                 let feeddData123 = homeNewfeeds[indexPath.row]
                 
                 if feeddData123.feedType == nil{
                     UserDefaults.standard.set(true, forKey: "adscreen")
                     UserDefaults.standard.synchronize()
                 }else{
                     UserDefaults.standard.removeObject(forKey: "adscreen")
                     UserDefaults.standard.synchronize()
                 }
                 
                 NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":feeddData123])
             }
         }else if scrollView == battleNewTV{
             if let indexPath = battleNewTV.indexPathsForVisibleRows?.first {
                 willDisplayVisibleBattleCell = battleNewTV.cellForRow(at: indexPath) as? FeedTVCell
                 
                 print("indexTable",indexPath.row)
                 let feeddData = homeNewBattle[indexPath.row]
                 
                 NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":feeddData])
             }
             
         }
         
        /* if scrollView == feedsNewTV {
           if let indexPath = feedsNewTV.indexPathsForVisibleRows?.first {
                visibleCell = feedsNewTV.cellForRow(at: indexPath) as? FeedTVCell
                   
                   print("indexTable",indexPath.row)
               let feeddData123 = homeNewfeeds[indexPath.row]

               NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":feeddData123])

                   if indexPath.row == 0 {
//                       if visibleCell.mediaPlayerView != nil{
//                           visibleCell.removePlayer()
//                       }
//                       visibleCell.mediaPlayerView?.pause()
//                       visibleCell.viewPlayIcon.isHidden = false
                       
                   }
           
               
                   if indexPath.row == 1{
                       
                       
                   if willDisplayVisibleCell != nil {
                       willDisplayVisibleCell?.removePlayer()
                   }
                       
                   let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                   
                   
                   
                   // let i = IndexPath(row: indexPath.row-1, section: 0)
                   //     guard let cell = tableView.cellForRow(at: i) as? FeedTVCell else { return }
                   
//                   if scrollView == feedsNewTV {
                      // DispatchQueue.main.asyncAfter(deadline: .now() + 0) { [self] in
                           if homeNewfeeds.count > 0{
                               
                               if visibleCell?.mediaPlayerView != nil{
                                   visibleCell?.removePlayer()
                               }
                               
                               let feeddData = homeNewfeeds[indexPath.row]
                               visibleCell?.viewChallengeDetails?.isHidden = true
                               switch (feeddData.feedType) {
                               case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                                   
                                   
                                   
                                   
                                   if tutorialMenu != nil {
                                       // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                       //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                                       // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                       // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                       //   }
                                       
                                       if let url = URL(string: ^feedData1.original) {
                                           
                                           visibleCell?.configure(with: url)
                                           
                                           
                                       }
                                       
                                       
                                   }else{
                                       //   (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                       visibleCell?.mediaPlayerView?.pause()
                                       visibleCell?.viewPlayIcon.isHidden = false
                                       
                                   }
                                   visibleCell?.incrementViewsCount(feedData: feeddData)
                                   apiViewFeed(feed: feeddData)
                                   
                                   
                               case "Challenge" ,"challenge":
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   if tutorialMenu != nil {
                                       //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                       //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                       //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                       if let url = URL(string: ^feedData1.original) {
                                           
                                           visibleCell?.configure(with: url)
                                           
                                           
                                       }
                                   }else{
                                       //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                       visibleCell?.mediaPlayerView?.pause()
                                       visibleCell?.viewPlayIcon.isHidden = false
                                       
                                   }
                                   visibleCell?.incrementViewsCount(feedData: feeddData)
                                   apiViewFeed(feed: feeddData)
                                   
                                   
                               case "TOTM", "TOTW":
                                   visibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                                   
                               case "ScoreCard":
                                   visibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                                   
                               case "Text":
                                   visibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "AcceptChallenge", "acceptChallenge", "Result":
                                   
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   
                                   if ^feedData1.isVideo{
                                       
                                       //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                       
                                       if let url = URL(string: ^feeddData.challengeThumbnail){
                                           //                    mediaPlayerView.isAutoReplay = false
                                           
                                           // }
                                           
                                           if visibleCell?.mediaPlayerView != nil{
                                               visibleCell?.mediaPlayerView = nil
                                           }
                                           
                                           
                                           if tutorialMenu != nil {
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                               
                                               
                                               //  if let url = URL(string: ^feedData1.original) {
                                               
                                               visibleCell?.configure(with: url)
                                               
                                               
                                               //  }
                                               
                                           }else{
                                               //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               visibleCell?.mediaPlayerView?.pause()
                                               visibleCell?.viewPlayIcon.isHidden = false
                                           }
                                           visibleCell?.imageViewMedia.isHidden = false
                                           visibleCell?.incrementViewsCount(feedData: feeddData)
                                           
                                           apiViewFeed(feed: feeddData)
                                           
                                       } else {
                                           if let url = URL(string: ^feedData1.original){
                                               
                                               
                                               
                                               
                                               if tutorialMenu != nil {
                                                   //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                   //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                   //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                   
                                                   //if let url = URL(string: ^feedData1.original) {
                                                   
                                                   visibleCell?.configure(with: url)
                                                   
                                                   
                                                   //  }
                                                   
                                               }else{
                                                   // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                   visibleCell?.mediaPlayerView?.pause()
                                                   visibleCell?.viewPlayIcon.isHidden = false
                                               }
                                               
                                               visibleCell?.imageViewMedia.isHidden = true
                                               
                                               
                                               visibleCell?.incrementViewsCount(feedData: feeddData)
                                               apiViewFeed(feed: feeddData)
                                               
                                               //                        mediaPlayerView.play(for:  url)
                                           }
                                           
                                           
                                       }
                                       
                                       
                                       
                                   }else{
                                       
                                       if visibleCell?.mediaPlayerView?.state == .playing{
                                           visibleCell?.mediaPlayerView?.pause()
                                           visibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                           visibleCell?.viewPlayIcon.isHidden = true
                                       }
                                       visibleCell?.imageViewMedia.isHidden = false
                                       visibleCell?.viewPlayIcon.isHidden = true
                                   }
                                   
                                   handleDelayTimerChallenge(feed: feeddData, selectedIndexPath: IndexPath(row: indexPath.item, section: 0))
                                   
                               case "survey":
                                   visibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "quiz":
                                   visibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "grintafy","club":
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   
                                   if ^feedData1.isVideo {
                                       var feedUrl = ^feedData1.original
                                       //                if index <= 19 {
                                       //                    feedUrl = arrayDummyVideo[index]
                                       //                }
                                       if let url = URL(string: feedUrl) {
                                           
                                           if tutorialMenu != nil {
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                               
                                               //  if let url = URL(string: ^feedData1.original) {
                                               
                                               visibleCell?.configure(with: url)
                                               
                                               
                                               //  }
                                               
                                           }else{
                                               //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               visibleCell?.mediaPlayerView?.pause()
                                               visibleCell?.viewPlayIcon.isHidden = false
                                           }
                                           
                                           visibleCell?.incrementViewsCount(feedData: feeddData)
                                           apiViewFeed(feed: feeddData)
                                       }
                                       
                                   }else{
                                       
                                       if visibleCell?.mediaPlayerView?.state == .playing{
                                           visibleCell?.mediaPlayerView?.pause()
                                           visibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                           visibleCell?.viewPlayIcon.isHidden = true
                                       }
                                       visibleCell?.viewPlayIcon.isHidden = true
                                   }
                                   
                               case "clubNews":
                                   visibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "clubStanding":
                                   visibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               default:
                                   
//                                   visibleCell?.viewPlayIcon.isHidden = true
//                                   visibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                   
                                   
                                 //  guard let feedData1 = feeddData.activityImage?.first else {return}
                                   
                                   guard let feedData1 = feeddData.advertisementData?.media?.first else {return}

                                   
                                   if ^feedData1.isVideo{
                                       
                                       //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                    
                                       if let url = URL(string: ^feedData1.original){
                                           //                    mediaPlayerView.isAutoReplay = false
                                           
                                           // }
                                           
                                           if visibleCell?.mediaPlayerView != nil{
                                               visibleCell?.mediaPlayerView = nil
                                           }
                                           
                                           
                                           if tutorialMenu != nil {
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                               
                                               
                                               //  if let url = URL(string: ^feedData1.original) {
                                               
                                               visibleCell?.configureAds(with: url)
                                               
                                               
                                               //  }
                                               
                                           }else{
                                               //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               visibleCell?.mediaPlayerView?.pause()
                                               visibleCell?.viewPlayIcon.isHidden = false
                                           }
                                           visibleCell?.imageViewMedia.isHidden = false
                                           visibleCell?.incrementViewsCount(feedData: feeddData)
                                           
                                           apiViewFeed(feed: feeddData)
                                           
                                       } else {
                                           if let url = URL(string: ^feedData1.original){
                                               
                                               
                                               
                                               
                                               if tutorialMenu != nil {
                                                   //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                   //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                   //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                   
                                                   //if let url = URL(string: ^feedData1.original) {
                                                   
                                                   visibleCell?.configureAds(with: url)
                                                   
                                                   
                                                   //  }
                                                   
                                               }else{
                                                   // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                   visibleCell?.mediaPlayerView?.pause()
                                                   visibleCell?.viewPlayIcon.isHidden = false
                                               }
                                               
                                               visibleCell?.imageViewMedia.isHidden = true
                                               
                                               
                                               visibleCell?.incrementViewsCount(feedData: feeddData)
                                               apiViewFeed(feed: feeddData)
                                               
                                               //                        mediaPlayerView.play(for:  url)
                                           }
                                           
                                           
                                       }
                                       
                                       
                                       
                                   }else{
                                       
                                       if visibleCell?.mediaPlayerView?.state == .playing{
                                           visibleCell?.mediaPlayerView?.pause()
                                           visibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                           visibleCell?.viewPlayIcon.isHidden = true
                                       }
                                       visibleCell?.imageViewMedia.isHidden = false
                                       visibleCell?.viewPlayIcon.isHidden = true
                                       
                                   }
                                   
                                   
                                   
                                   
                                   
                                   
                                   
                                   
                                 /*  guard let feedData1 = feeddData.activityImage?.first else {return}
                                   
                                   if ^feedData1.isVideo{
                                       
                                       
                                       if tutorialMenu != nil {
                                           //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                           //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                           //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                           
                                           if let url = URL(string: ^feedData1.original) {
                                               
                                               visibleCell?.configure(with: url)
                                               
                                               
                                           }
                                       }else{
                                           //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                           visibleCell?.mediaPlayerView?.pause()
                                           visibleCell?.viewPlayIcon.isHidden = false
                                       }
                                       
                                       
                                       visibleCell?.incrementViewsCount(feedData: feeddData)
                                       apiViewFeed(feed: feeddData)
                                       
                                   }else{
                                       visibleCell?.viewPlayIcon.isHidden = true
                                       
                                       if visibleCell?.mediaPlayerView?.state == .playing{
                                           visibleCell?.mediaPlayerView?.pause()
                                           visibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                           visibleCell?.viewPlayIcon.isHidden = true
                                       }
                                       
                                   }*/
                                   
                               }
                               
                               
                           }
                      // }
                   }
               
           }
         }else{
             
             
             
             if let indexPath = battleNewTV.indexPathsForVisibleRows?.first {
                 visibleBattleCell = battleNewTV.cellForRow(at: indexPath) as? FeedTVCell
                 
                 print("indexTable",indexPath.row)
                 
                 if indexPath.row == 1{
                     
                     if willDisplayVisibleBattleCell != nil {
                         willDisplayVisibleBattleCell?.removePlayer()
                     }
                     
                     let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                     
                     
                     
                     // let i = IndexPath(row: indexPath.row-1, section: 0)
                     //     guard let cell = tableView.cellForRow(at: i) as? FeedTVCell else { return }
                     
                     //                   if scrollView == feedsNewTV {
                     DispatchQueue.main.async { [self] in
                         
                         if homeNewBattle.count > 0{
                             let feeddData = homeNewBattle[indexPath.row]
                             visibleBattleCell?.viewChallengeDetails.isHidden = true
                             switch (feeddData.feedType) {
                             case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                                 guard let feedData1 = feeddData.activityImage?.first else {return}
                                 //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                                 
                                 
                                 
                                 if tutorialMenu != nil {
//                                     (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                     (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                     (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                     
                                     
                                     
                                     if let url = URL(string: ^feedData1.original) {
                                         
                                         visibleBattleCell?.configure(with: url)
                                         
                                         
                                     }
                                     
                                     
                                 }else{
                                   //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                     visibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                     visibleCell?.viewPlayIcon.isHidden = false
                                 }
                                 
                                 visibleCell?.incrementViewsCount(feedData: feeddData)
                                 apiViewFeed(feed: feeddData)
                                 
                             case "Challenge" ,"challenge":
                                 guard let feedData1 = feeddData.activityImage?.first else {return}
                                 
                                 
                                 
                                 if tutorialMenu != nil {
//                                     (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                     (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                     (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                     
                                     if let url = URL(string: ^feedData1.original) {
                                         visibleBattleCell?.configure(with: url)
                                     }
                                 }else{
                                    // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                     visibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                     visibleCell?.viewPlayIcon.isHidden = false
                                 }
                                 
                                 visibleCell?.incrementViewsCount(feedData: feeddData)
                                 apiViewFeed(feed: feeddData)
                                 
                                 //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                                 //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                 //                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                 
                             case "TOTM", "TOTW":
                                 break
                                 
                                 
                             case "ScoreCard":
                                 break
                                 
                                 
                             case "Text":
                                 break
                                 
                             case "AcceptChallenge", "acceptChallenge", "Result":
                                 
                                 guard let feedData1 = feeddData.activityImage?.first else {return}
                                 
                                 //  if ^feedData1.isVideo{
                                 
                                 visibleBattleCell?.mediaPlayerView?.pause()
                                 visibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                 //  (cell as? FeedTVCell)?.mediaPlayerView?.isMuted = true
                                 //  (cell as? FeedTVCell)?.mediaPlayerView?.isAutoReplay = false
                                 
                                 visibleBattleCell?.viewPlayIcon.isHidden = true
                                 visibleBattleCell?.incrementViewsCount(feedData: feeddData)
                                 apiViewFeed(feed: feeddData)
                                 //  }
                                 visibleBattleCell?.viewChallengeDetails.isHidden = false
                                 visibleBattleCell?.handleChallengeDetails(feedData: feeddData)
                                 
       
                                 
                                 //  (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                                 //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                 // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                 
                             case "survey":
                                 break
                                 
                             case "quiz":
                                 break
                                 
                             case "grintafy","club":
                                 guard let feedData1 = feeddData.activityImage?.first else {return}
                                 
                                 if ^feedData1.isVideo {
                                     var feedUrl = ^feedData1.original
                                     //                if index <= 19 {
                                     //                    feedUrl = arrayDummyVideo[index]
                                     //                }
                                     if let url = URL(string: feedUrl) {
                                         
                                         
                                         if tutorialMenu != nil {
//                                             (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                             (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                             (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                             
                                          //   if let url = URL(string: ^feedData1.original) {
                                                 visibleBattleCell?.configure(with: url)
                                            // }
                                             
                                         }else{
                                           //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                             visibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                             visibleBattleCell?.viewPlayIcon.isHidden = false
                                         }
                                         
                                         visibleBattleCell?.incrementViewsCount(feedData: feeddData)
                                         apiViewFeed(feed: feeddData)
                                         
                                     }
                                     
                                 }else{
                                     
                                     if visibleBattleCell?.mediaPlayerView?.state == .playing{
                                         visibleBattleCell?.mediaPlayerView?.pause()
                                         visibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                                         visibleBattleCell?.viewPlayIcon.isHidden = true
                                     }
                                 }
                                 
                             case "clubNews":
                                 break
                                 
                             case "clubStanding":
                                 break
                                 
                             default:
                                 
                                 visibleBattleCell?.viewPlayIcon.isHidden = true
                                 visibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                                 
                               /*  guard let feedData1 = feeddData.activityImage?.first else {return}
                                 
                                 if ^feedData1.isVideo{
                                     
                                     
                                     if tutorialMenu != nil {
//                                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                         
                                         if let url = URL(string: ^feedData1.original) {
                                             visibleBattleCell?.configure(with: url)
                                         }
                                     }else{
                                        // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                         visibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                         visibleBattleCell?.viewPlayIcon.isHidden = false
                                     }
                                     
                                     visibleBattleCell?.incrementViewsCount(feedData: feeddData)
                                     apiViewFeed(feed: feeddData)
                                     
                                 }else{
                                     
                                     if visibleBattleCell?.mediaPlayerView?.state == .playing{
                                         visibleBattleCell?.mediaPlayerView?.pause()
                                         visibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                                         visibleBattleCell?.viewPlayIcon.isHidden = true
                                     }
                                     
                                 }*/
                                 
                             }
                         }
                     }
                 }
                 
             }
             

           }*/
       }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        let offsetY = scrollView.contentOffset.y
           let contentHeight = scrollView.contentSize.height

           if offsetY > contentHeight - scrollView.frame.size.height {

               print("loadSaved")
             
               
               // increments the number of the page to request
             //  indexOfPageToRequest += 1

               // call your API for more data
              // loadSaved(indexOfPageToRequest)

               // tell the table view to reload with the new data
              // self.tableView.reloadData()
           }
        
//        let pageNo = scrollView.currentPage
//        
//        print(pageNo)
        
        let pageCGFloat = scrollView.contentOffset.y / scrollView.bounds.height
        let pageIndexInt = pageCGFloat.rounded(.toNearestOrAwayFromZero)
       // print("scroll did scroll",pageIndexInt)
        
      /*  if pageIndexInt == 0 {
            
            if let indexPath = feedsNewTV.indexPathsForVisibleRows?.first {
                
                
                if let visibleCell = feedsNewTV.cellForRow(at: indexPath) as? FeedTVCell {
                    
                    print("indexTable",indexPath.row)
                    
                    let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                    
                    
                    // let i = IndexPath(row: indexPath.row-1, section: 0)
                    //     guard let cell = tableView.cellForRow(at: i) as? FeedTVCell else { return }
                    
                    if scrollView == feedsNewTV {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0) { [self] in
                            if homeNewfeeds.count > 0{
                                
                                if visibleCell.mediaPlayerView != nil{
                                    visibleCell.removePlayer()
                                }
                                
                                let feeddData = homeNewfeeds[indexPath.row]
                                visibleCell.viewChallengeDetails?.isHidden = true
                                switch (feeddData.feedType) {
                                case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                                    
                                    
                                    
                                    
                                    if tutorialMenu != nil {
                                        // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                                        // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        //   }
                                        
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                            visibleCell.configure(with: url)
                                            
                                            
                                        }
                                        
                                        
                                    }else{
                                        //   (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        visibleCell.mediaPlayerView?.pause()
                                        visibleCell.viewPlayIcon.isHidden = false
                                        
                                    }
                                    visibleCell.incrementViewsCount(feedData: feeddData)
                                    apiViewFeed(feed: feeddData)
                                    
                                    
                                case "Challenge" ,"challenge":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    if tutorialMenu != nil {
                                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                            visibleCell.configure(with: url)
                                            
                                            
                                        }
                                    }else{
                                        //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        visibleCell.mediaPlayerView?.pause()
                                        visibleCell.viewPlayIcon.isHidden = false
                                        
                                    }
                                    visibleCell.incrementViewsCount(feedData: feeddData)
                                    apiViewFeed(feed: feeddData)
                                    
                                    
                                case "TOTM", "TOTW":
                                    visibleCell.viewPlayIcon.isHidden = true
                                    
                                    
                                    
                                case "ScoreCard":
                                    visibleCell.viewPlayIcon.isHidden = true
                                    
                                    
                                    
                                case "Text":
                                    visibleCell.viewPlayIcon.isHidden = true
                                    
                                    
                                case "AcceptChallenge", "acceptChallenge", "Result":
                                    
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    
                                    if ^feedData1.isVideo{
                                        
                                        //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                        
                                        if let url = URL(string: ^feeddData.challengeThumbnail){
                                            //                    mediaPlayerView.isAutoReplay = false
                                            
                                            // }
                                            
                                            if visibleCell.mediaPlayerView != nil{
                                                visibleCell.mediaPlayerView = nil
                                            }
                                            
                                            
                                            if tutorialMenu != nil {
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                
                                                
                                                //  if let url = URL(string: ^feedData1.original) {
                                                
                                                visibleCell.configure(with: url)
                                                
                                                
                                                //  }
                                                
                                            }else{
                                                //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                visibleCell.mediaPlayerView?.pause()
                                                visibleCell.viewPlayIcon.isHidden = false
                                            }
                                            visibleCell.imageViewMedia.isHidden = false
                                            visibleCell.incrementViewsCount(feedData: feeddData)
                                            
                                            apiViewFeed(feed: feeddData)
                                            
                                        } else {
                                            if let url = URL(string: ^feedData1.original){
                                                
                                                
                                                
                                                
                                                if tutorialMenu != nil {
                                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                    //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                    
                                                    //if let url = URL(string: ^feedData1.original) {
                                                    
                                                    visibleCell.configure(with: url)
                                                    
                                                    
                                                    //  }
                                                    
                                                }else{
                                                    // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                    visibleCell.mediaPlayerView?.pause()
                                                    visibleCell.viewPlayIcon.isHidden = false
                                                }
                                                
                                                visibleCell.imageViewMedia.isHidden = true
                                                
                                                
                                                visibleCell.incrementViewsCount(feedData: feeddData)
                                                apiViewFeed(feed: feeddData)
                                                
                                                //                        mediaPlayerView.play(for:  url)
                                            }
                                            
                                            
                                        }
                                        
                                        
                                        
                                    }else{
                                        
                                        if visibleCell.mediaPlayerView?.state == .playing{
                                            visibleCell.mediaPlayerView?.pause()
                                            visibleCell.mediaPlayerView?.pause(reason: .hidden)
                                            visibleCell.viewPlayIcon.isHidden = true
                                        }
                                        visibleCell.imageViewMedia.isHidden = false
                                        visibleCell.viewPlayIcon.isHidden = true
                                    }
                                    
                                    
                                    
                                case "survey":
                                    visibleCell.viewPlayIcon.isHidden = true
                                    
                                    
                                case "quiz":
                                    visibleCell.viewPlayIcon.isHidden = true
                                    
                                    
                                case "grintafy","club":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    
                                    if ^feedData1.isVideo {
                                        var feedUrl = ^feedData1.original
                                        //                if index <= 19 {
                                        //                    feedUrl = arrayDummyVideo[index]
                                        //                }
                                        if let url = URL(string: feedUrl) {
                                            
                                            if tutorialMenu != nil {
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                
                                                //  if let url = URL(string: ^feedData1.original) {
                                                
                                                visibleCell.configure(with: url)
                                                
                                                
                                                //  }
                                                
                                            }else{
                                                //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                visibleCell.mediaPlayerView?.pause()
                                                visibleCell.viewPlayIcon.isHidden = false
                                            }
                                            
                                            visibleCell.incrementViewsCount(feedData: feeddData)
                                            apiViewFeed(feed: feeddData)
                                        }
                                        
                                    }else{
                                        
                                        if visibleCell.mediaPlayerView?.state == .playing{
                                            visibleCell.mediaPlayerView?.pause()
                                            visibleCell.mediaPlayerView?.pause(reason: .hidden)
                                            visibleCell.viewPlayIcon.isHidden = true
                                        }
                                        visibleCell.viewPlayIcon.isHidden = true
                                    }
                                    
                                case "clubNews":
                                    visibleCell.viewPlayIcon.isHidden = true
                                    
                                    
                                case "clubStanding":
                                    visibleCell.viewPlayIcon.isHidden = true
                                    
                                    
                                default:
                                    
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    
                                    if ^feedData1.isVideo{
                                        
                                        
                                        if tutorialMenu != nil {
                                            //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                            //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                            //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                            
                                            if let url = URL(string: ^feedData1.original) {
                                                
                                                visibleCell.configure(with: url)
                                                
                                                
                                            }
                                        }else{
                                            //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                            visibleCell.mediaPlayerView?.pause()
                                            visibleCell.viewPlayIcon.isHidden = false
                                        }
                                        
                                        
                                        visibleCell.incrementViewsCount(feedData: feeddData)
                                        apiViewFeed(feed: feeddData)
                                        
                                    }else{
                                        visibleCell.viewPlayIcon.isHidden = true
                                        
                                        if visibleCell.mediaPlayerView?.state == .playing{
                                            visibleCell.mediaPlayerView?.pause()
                                            visibleCell.mediaPlayerView?.pause(reason: .hidden)
                                            visibleCell.viewPlayIcon.isHidden = true
                                        }
                                        
                                    }
                                    
                                }
                                
                                
                            }
                        }
                    }else{
                        
                        /* DispatchQueue.main.async { [self] in
                         
                         if homeNewBattle.count > 0{
                         let feeddData = homeNewBattle[indexPath.row]
                         (cell as? FeedTVCell)?.viewChallengeDetails.isHidden = true
                         switch (feeddData.feedType) {
                         case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                         guard let feedData1 = feeddData.activityImage?.first else {return}
                         //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                         
                         
                         
                         if tutorialMenu != nil {
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         }else{
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = false
                         }
                         
                         (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                         apiViewFeed(feed: feeddData)
                         
                         case "Challenge" ,"challenge":
                         guard let feedData1 = feeddData.activityImage?.first else {return}
                         
                         
                         
                         if tutorialMenu != nil {
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         }else{
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = false
                         }
                         
                         (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                         apiViewFeed(feed: feeddData)
                         
                         //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                         //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         //                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         
                         case "TOTM", "TOTW":
                         break
                         
                         
                         case "ScoreCard":
                         break
                         
                         
                         case "Text":
                         break
                         
                         case "AcceptChallenge", "acceptChallenge", "Result":
                         
                         guard let feedData1 = feeddData.activityImage?.first else {return}
                         
                         //  if ^feedData1.isVideo{
                         
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         //  (cell as? FeedTVCell)?.mediaPlayerView?.isMuted = true
                         //  (cell as? FeedTVCell)?.mediaPlayerView?.isAutoReplay = false
                         
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                         apiViewFeed(feed: feeddData)
                         //  }
                         (cell as? FeedTVCell)?.viewChallengeDetails.isHidden = false
                         (cell as? FeedTVCell)?.handleChallengeDetails(feedData: feeddData)
                         
                         
                         
                         
                         /*  if ^feedData1.isVideo{
                          
                          //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                          
                          if let url = URL(string: ^feeddData.challengeThumbnail){
                          //                    mediaPlayerView.isAutoReplay = false
                          
                          // }
                          
                          (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                          (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                          (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                          
                          } else {
                          if let url = URL(string: ^feedData1.original){
                          
                          
                          (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                          (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                          (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                          
                          //                        mediaPlayerView.play(for:  url)
                          }
                          }
                          
                          
                          
                          }else{
                          
                          if (cell as? FeedTVCell)?.mediaPlayerView?.state == .playing{
                          (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                          (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .hidden)
                          (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                          }
                          }*/
                         
                         
                         
                         
                         
                         
                         
                         
                         //  (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                         //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                         // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         
                         case "survey":
                         break
                         
                         case "quiz":
                         break
                         
                         case "grintafy","club":
                         guard let feedData1 = feeddData.activityImage?.first else {return}
                         
                         if ^feedData1.isVideo {
                         var feedUrl = ^feedData1.original
                         //                if index <= 19 {
                         //                    feedUrl = arrayDummyVideo[index]
                         //                }
                         if let url = URL(string: feedUrl) {
                         
                         
                         if tutorialMenu != nil {
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         }else{
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = false
                         }
                         
                         (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                         apiViewFeed(feed: feeddData)
                         
                         }
                         
                         }else{
                         
                         if (cell as? FeedTVCell)?.mediaPlayerView?.state == .playing{
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .hidden)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         }
                         }
                         
                         case "clubNews":
                         break
                         
                         case "clubStanding":
                         break
                         
                         default:
                         
                         guard let feedData1 = feeddData.activityImage?.first else {return}
                         
                         if ^feedData1.isVideo{
                         
                         
                         if tutorialMenu != nil {
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         }else{
                         (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = false
                         }
                         
                         (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                         apiViewFeed(feed: feeddData)
                         
                         }else{
                         
                         if (cell as? FeedTVCell)?.mediaPlayerView?.state == .playing{
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                         (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .hidden)
                         (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                         }
                         
                         }
                         
                         }
                         }
                         }*/
                    }
                    
                    //cell.mediaPlayerView.play(for: <#T##URL#>)
                    
                    /* DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [self] in
                     if tableView.visibleCells.contains(cell) {
                     if cell is FeedTVCell{
                     if homeNewfeeds.count > 0 {
                     let feeddData = homeNewfeeds[indexPath.row]
                     if feeddData.feedType == "Media" || feeddData.feedType == "featuredGoals" || feeddData.feedType == "featuredSkill" || feeddData.feedType == "successStory" || feeddData.feedType == "ambassadorVideo"{
                     // controllerFeedd.playVideo()
                     }else{
                     //  controllerFeedd.stopVideo()
                     }
                     }
                     }
                     }
                     }*/
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                }
                
                
                
                
            }
            
            
        } */
        
        if scrollView == feedsNewTV{
            if noFeedData == false{
                if pageIndexInt == 6.0 {
                    if feedDataFirst == true{
                        feedDataFirst = false
                        feedPageNo = 6.0
                        self.pageNumberFeed += 1
                        self.presenter.updatefetchFeeds(pgNo: self.pageNumberFeed, type: typeFilter)
                    }
                }else{
                    if pageIndexInt == feedPageNo + 10.0{
                        feedPageNo = feedPageNo + 10.0
                        self.pageNumberFeed += 1
                        self.presenter.updatefetchFeeds(pgNo: self.pageNumberFeed, type: typeFilter)
                    }
                }
            }
        }else{
            if noBattleData == false{
                if pageIndexInt == 6.0 {
                    if battleDataFirst == true{
                        battleDataFirst = false
                        battlePageNo = 6.0
                        self.pageNumberBattle += 1
                        self.presenterBattle.updatefetchFeeds(pgNo: self.pageNumberBattle)
                    }
                }else{
                    if pageIndexInt == battlePageNo + 10.0{
                        battlePageNo = battlePageNo + 10.0
                        self.pageNumberBattle += 1
                        self.presenterBattle.updatefetchFeeds(pgNo: self.pageNumberBattle)
                    }
                }
            }
            
            
            
        }
    }
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        
        
        if sender.tag == 0 {
            
            feedFollowingController.controllers = reuseBattlesFeedPageControllers
            
            feedForYouController.currentVisiblePage?.stopVideo()
            feedForYouController.currentVisiblePage = nil
            feedForYouController.setViewControllers([UIViewController()], direction: .forward, animated: false)
            feedForYouController.controllers = []
            
            UserDefaults.standard.set("following", forKey: "followingOrForYou")
            UserDefaults.standard.set(false, forKey: "ifFirstTimeFetchingFollowingFeed")
            NotificationCenter.default.post(name: Notification.Name("feedFollowingSelected"),object:nil)
            self.dotView.isHidden = true
            
            
        }else {
            
         /*   feedForYouController.controllers = reuseFeedPageControllers
            
          //  feedFollowingController.currentVisiblePage?.stopVideo()
            feedFollowingController.currentVisiblePage = nil
            feedFollowingController.setViewControllers([UIViewController()], direction: .forward, animated: false)
            feedFollowingController.controllers = []
            
            UserDefaults.standard.set("foryou", forKey: "followingOrForYou")
            NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)*/
            
        }
        
        //        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        
        UIView.animate(withDuration: 0.25) { [weak self] in
            self?.point = self?.viewSlider?.center
            self?.point?.x = (sender.center.x)
            self?.viewSlider?.center = (self?.point!)!
        }
        btnCollectionSegments?.forEach() {$0.setTitleColor($0.tag == sender.tag ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :  #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)}
        self.viewSlider?.layoutIfNeeded()
    }
    
    func setupPagination( _ index : Int? ) {
        
        imageViewRedFilter.isHidden = filterData == nil
        
        //        if (index == 0){ //following
        //
        //            feedFollowingController.updateFilters(filterData: filterData)
        //
        //        }else{ //for you
        //
        //            feedForYouController.updateFilters(filterData: filterData)
        //
        //        }
        
        self.scrollViewAnimate( ^(self.btnCollectionSegments?[^index])!)
        selectedSegment = index ?? 0
        
        let temp = index
        segmentControllerHome.setSelectedSegmentAt(^temp , animated: false)
    }
    
    //MARK: - Segment View DataSource
    func setupSegmentView(segments: Array<UIViewController>?) {
        
        segmentViewDataSource = SegmentViewDataSource(segmentController: segmentControllerHome, containerView: containerView, segments: segments, segmentViewHeight: 0, segmentTitleFont: UIFont.boldSystemFont(ofSize: 16), segmentTitleColor:#colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.4760541524), selectedSegmentTitleFont: UIFont.boldSystemFont(ofSize: 16), selectedSegmentTitleColor: #colorLiteral(red: 0.3149277866, green: 0.4704856277, blue: 0.6754546762, alpha: 1), selectedSegmentBarHeight: 2, segmentShadow: SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear , radius: 0, opacity: 0) , selectedIndex: { (index) in
            
        }, movedToSegment: { [weak self] (viewController, sjSegmentTab, index) in
            
            //            guard let totalSegments = self?.segmentControllerHome.segments.count else {return}
            //            let temp = ^L102Language.isRTL ? totalSegments - index - 1 : index
            //            self?.explorationResultIndex =  temp
            
            //            if self?.selectedIndex != index {
            //                self?.selectedIndex = index
            //                self?.scrollViewAnimate( ^(self?.btnCollectionSegments?[^index])!)
            //            }
            
        })
    }
    
    @IBAction func btnActnSegmentChanged(_ sender: UIButton) {
        UserDefaults.standard.set(sender.tag, forKey: "SelectedFeedTap")
        UserDefaults.standard.synchronize()
        if sender.tag == 0 {
            //pause()
            btnFeedsFilter?.isHidden = true
            feedForYouController.currentVisiblePage?.pause()
            containerView?.isHidden = true
            feedsNewTV?.isHidden = true
            battleNewTV?.isHidden = false
            let cells = feedsNewTV.visibleCells.first
            if let cell = cells as? FeedTVCell{
               // cell.mediaPlayerView.pause()
                cell.mediaPlayerView?.pause(reason: .userInteraction)
            }
            
            let cells1 = battleNewTV.visibleCells.first
            if let cell = cells1 as? FeedTVCell{
                cell.mediaPlayerView?.resume()
            }
            
        }else{
            btnFeedsFilter?.isHidden = false
            feedFollowingController.currentVisiblePage?.pause()
            containerView?.isHidden = true
            feedsNewTV?.isHidden = false
            battleNewTV?.isHidden = true
            let cells = feedsNewTV.visibleCells.first
            if let cell = cells as? FeedTVCell{
                cell.mediaPlayerView?.resume()
            }
            
            let cells1 = battleNewTV.visibleCells.first
            if let cell = cells1 as? FeedTVCell{
               // cell.mediaPlayerView.pause()
                cell.mediaPlayerView?.pause(reason: .userInteraction)
            }
        }
        setupPagination(sender.tag)
    }
    
    func battleDeepLinkSwitch(_ notification: Notification) {
        UserDefaults.standard.set(0, forKey: "SelectedFeedTap")
        UserDefaults.standard.synchronize()
        feedForYouController.currentVisiblePage?.pause()
        containerView?.isHidden = true
        feedsNewTV?.isHidden = true
        battleNewTV?.isHidden = false
        let cells = feedsNewTV.visibleCells.first
        if let cell = cells as? FeedTVCell{
           // cell.mediaPlayerView.pause()
            cell.mediaPlayerView?.pause(reason: .userInteraction)
        }
        
        if let cellFeedss = willDisplayVisibleCell{
            cellFeedss.mediaPlayerView?.pause(reason: .userInteraction)
        }
        
        let cells1 = battleNewTV.visibleCells.first
        if let cell = cells1 as? FeedTVCell{
            cell.mediaPlayerView?.resume()
        }
        
        if let cellBattless = willDisplayVisibleBattleCell{
            cellBattless.mediaPlayerView?.resume()
        }
        
        setupPagination(0)
    }
    
    func changeBattleSection(){
        UserDefaults.standard.set(0, forKey: "SelectedFeedTap")
        UserDefaults.standard.synchronize()
        feedForYouController.currentVisiblePage?.pause()
        containerView?.isHidden = true
        feedsNewTV?.isHidden = true
        battleNewTV?.isHidden = false
        btnFeedsFilter?.isHidden = true
        let cells = feedsNewTV.visibleCells.first
        if let cell = cells as? FeedTVCell{
           // cell.mediaPlayerView.pause()
            cell.mediaPlayerView?.pause(reason: .userInteraction)
        }
        
        let cells1 = battleNewTV.visibleCells.first
        if let cell = cells1 as? FeedTVCell{
            cell.mediaPlayerView?.resume()
        }
        setupPagination(0)
    }
    
}

extension FeedsViewController {
    
    @objc func methodCallWhenFeedReadPresent(_ notification:Notification){
        self.dotView.isHidden = true
    }
    
    @objc func methodCallWhenVideosPresent(_ notification:Notification){
        featuredVideosArr.removeAll()
        liveAndFeaturedVideos.removeAll()
        
        let arrayObject =  notification.object as! [FeaturedVideos]
        featuredVideosArr += arrayObject
        
        liveAndFeaturedVideos += liveGamesArr
        
        if !(^liveGamesArr.isEmpty){
            liveAndFeaturedVideos += ["Explore"]
        }
        
        liveAndFeaturedVideos += featuredVideosArr
        liveGamesDataSource?.items = liveAndFeaturedVideos
        
        self.btnGLive.isHidden = ^UserSingleton.shared.showLiveStream == false//false //unhide this to run live games
        UserDefaults.standard.set(self.btnGLive.isHidden, forKey: "isBtnGLiveHidden")
        self.imgVwRedDotGlive.isHidden = self.btnGLive.isHidden
        self.btnCreatePost.isHidden = self.btnGLive.isHidden
        
        self.configureCollectionViewLiveGames()
        
        if !(^liveGamesArr.isEmpty) && !self.isOpen{
            self.isOpen = true
            if self.isSwipeUp{
                self.btnActionUpDown(btnGLive)
            }
        }
    }
    
    func play(identifier:String){
        
        let vc = StoryboardScene.New.youtubePlayerViewController.instantiate()
        vc.id = identifier
        self.topMostControler()?.present(vc, animated: true, completion: nil)
        
        //        UIApplication.shared.beginIgnoringInteractionEvents()
        //        XCDYouTubeClient.default().getVideoWithIdentifier(identifier) { (video, error) in
        //            UIApplication.shared.endIgnoringInteractionEvents()
        //
        //            guard error == nil else {
        //                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /error?.localizedDescription, type: .info)
        //
        //                return
        //            }
        //            AVPlayerViewControllerManager.shared.lowQualityMode = true
        //            AVPlayerViewControllerManager.shared.video = video
        //            self.topMostControler()?.present(AVPlayerViewControllerManager.shared.controller, animated: true) {
        //                AVPlayerViewControllerManager.shared.controller.player?.play()
        //            }
        //        }
        
    }
    
    func topMostControler() -> UIViewController? {
        
        guard let window = UIApplication.shared.keyWindow else {return nil}
        var topController: UIViewController = window.rootViewController!
        while (topController.presentedViewController != nil) {
            topController = topController.presentedViewController!
        }
        return topController
    }
    
}

// MARK: - Custom Methods
extension FeedsViewController {
    func handleDiscoverDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            
            guard let homeData = data as? DiscoverHomeData else {
                return
            }
            self.setConstants(homeData: homeData)
            
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func handleDiscoverDataResponse1(response: Response) {
        
        switch response {
        case .success(let data):
            
            
            guard let sideMenuData = data  as? SideMenuModel else {return}
            
            guard let menuModel: MenuUserData = sideMenuData.data else {return}
            
            UserSingleton.shared.menuModal = menuModel
          /*  let vc = StoryboardScene.Registration.bioMetricPopUpViewController.instantiate()
            vc.modalPresentationStyle = .overCurrentContext
            self.presentVC(vc)*/
            if UserSingleton.shared.menuModal?.biometricPopup == true{
                ez.runThisAfterDelay(seconds: 0.5) {
                    if (BioMetricAuthenticator.shared.faceIDAvailable() || BioMetricAuthenticator.shared.touchIDAvailable()){
                        let vc = StoryboardScene.Registration.bioMetricPopUpViewController.instantiate()
                        vc.modalPresentationStyle = .overCurrentContext
                        self.presentVC(vc)
                    }
                }
            }
                
                guard let homeData = data as? DiscoverHomeData else {
                    return
                }
                
                // if (self.pageNo == 1){
                
                //                self.discoverhomeData = homeData
//                UserSingleton.shared.discoverhomeData = self.discoverhomeData
//                
//               // self.isFirstTime = false
//                self.setConstants(homeData: homeData)
//                self.checkPopups()
                
         //   }
            
          //  self.setTableData(homeData: homeData)

            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
        
    }
    
    func setConstants(homeData:DiscoverHomeData){
        UserSingleton.shared.discoverhomeData = homeData
        UserSingleton.shared.expandLookingFor = ^homeData.constants?.expandLookingFor
        UserSingleton.shared.isGliveEnabled = ^homeData.constants?.gliveGames
        UserSingleton.shared.isWorkOutEnabled = ^homeData.constants?.showWorkouts
        UserSingleton.shared.isTryoutEnabled = true//homeData.showTryOut
        UserSingleton.shared.isPhoneRequiredPopup = ^homeData.constants?.gamePopup
        UserSingleton.shared.isConfirmDetails = ^homeData.constants?.skip
        UserSingleton.shared.isHideRating = ^homeData.constants?.hideRating
        UserSingleton.shared.isSummaryRating = ^homeData.constants?.summaryRating
        UserSingleton.shared.vatPercent = ^homeData.constants?.vatPercent
        UserSingleton.shared.isAcademiesEnabled = ^homeData.constants?.showAcademy
        UserSingleton.shared.isShowFieldsInDiscover = ^homeData.constants?.showFields
        UserSingleton.shared.isShowMarketPlaceInDiscover = ^homeData.constants?.showMarket
        UserSingleton.shared.sampleSummarCampVideo = ^homeData.constants?.sampleVideoSummerCamp
        UserSingleton.shared.isShowSurvey = homeData.survey?._id != nil
        UserSingleton.shared.isShowPromo = homeData.promo?._id != nil
    }
}

// MARK: - Api Service
extension FeedsViewController {
     func getHomeData() {

        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
      
        
                
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        APIManager.shared.request(with: DiscoverPlayerEndPoint.discoverHomeV5(offset: String(format:"%i", dateOffset), lat: lat, lng: lng, noPromo: UserSingleton.shared.isCameFromNotification, pageNo:1, page:  nil), completion: { [weak self] (response) in
            
            DispatchQueue.main.async { [weak self] in
                self?.handleDiscoverDataResponse(response: response)
            }
            
        }, loader: false)
        
    }
    
    func getHomeData1() {
       
//
//        if isContactSynced == false{
//
//            self.syncContacts()
//
//        }
       
       
//        isFetching = true
//
//        if pageNo == 1 && Utility.shared.guestLogin() == false && isFromNewUserSignUp == false {
//            _ = await apiProfileForcePopupCheck()
//        }
       
       self.view.viewWithTag(9)?.removeFromSuperview()
       
       var lat = LocationManager.shared.latitude
       var lng = LocationManager.shared.longitude
       
       if lat == 0.0 || lng == 0.0 {
           
           //default saudi arabia lat long
           lat = 23.109525
           lng = 46.448223
       }
     
      // let json = convertArrayIntoJson(array: page)
        let uniqueDeviceId = UIDevice.current.getUUID()
       let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
       APIManager.shared.request(with: DiscoverPlayerEndPoint.appDefaultData(deviceId: uniqueDeviceId), completion: { [weak self] (response) in
           
           DispatchQueue.main.async { [weak self] in
               self?.handleDiscoverDataResponse1(response: response)
               
               self?.shouldShowLoader = false
               //self?.isFetching = false
           }
           
       }, loader: false)
       
   }
    
}


/*
 
 
 <meta property="og:title" content="The Rock" />
 <meta property="og:type" content="video.movie" />
 <meta property="og:url" content="http://www.imdb.com/title/tt0117500/" />
 <meta property="og:image" content="http://ia.media-imdb.com/images/rock.jpg" />
 
 */

class NoSwipeSegmentedControl: UISegmentedControl {
    
    override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return true
    }
}


extension FeedsViewController :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == feedsNewTV{
            return homeNewfeeds.count
        }else{
            return homeNewBattle.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == feedsNewTV{
            if homeNewfeeds.count > 0 {
                let feeddData = homeNewfeeds[indexPath.row]
                //  cell.removeContentViewController()
                // cell.parentViewController = self
               willDisplayVisibleCell = tableView.dequeueReusableCell(withIdentifier: "FeedTVCell", for: indexPath) as? FeedTVCell
                if let cell = willDisplayVisibleCell{
                    cell.backgroundColor = .clear
                    cell.viewbgggg.tag = indexPath.item
                    cell.viewPlayIcon.tag = indexPath.item
                 //   cell.mediaPlayerView.tag = indexPath.item
                    cell.feed = feeddData
                    cell.initialiseFeeds()
                    cell.likeClouser = { [self] value in
                        apiLikeANDDeleteFeeds1(router: HomeEndPoint.likeFeeds(feedId: feeddData._id, isLike: value,clubNews: feeddData.feedType == "clubNews"))
                    }
                    cell.shareClouser = { [self] value,value1,value2,value3 in
                        self.CreateBranchIOLink1(type: value , id : value1, txt: value2, mediaType: value3)
                    }
                    
                    cell.deleteFeedClouser = { [self] value,value1,value2,value3 in
                        showReportOrDeleteAlert(str: value, type: value1, index: value2,idFeed: value3)
                    }
                    
                    
                    let feedFirstImage = feeddData.activityImage?.first
                    
                    
                    if let videlurl = URL.init(string:^feedFirstImage?.original),^feedFirstImage?.isVideo{
                        
                        self.getContentType(urlPath: videlurl.absoluteString) { (type) in
                            //todo feed
                            debugPrint("mime type is: \(videlurl) -", type)
                            if (type.contains("video/")){
                               // VideoPreloadManager.shared.set(waiting:[videlurl])
                            }
                        }
                        //self?.preloadVideoUrls.append(videlurl)
                    }
                    
                    
                    
                    //cell.btnVoteNow.tag = indexPath.item
                    cell.voteNowClouser = { value in
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
                        vc.feedID = value
                        //        vc.feed = feed
                        vc.selectedIndexPath = cell.selectedIndexPath
                        vc.openFromFeedBattle = false
                        vc.delegate = self
                        ez.topMostVC?.pushVC(vc)
                    }
                    cell.horizontalCallBack = { [weak self] isScrollEn,value1 in
                        if isScrollEn == false{
                            self?.viewTabFeedBt.isHidden = true
                            self?.tabBarController?.tabBar.isHidden = true
                        }else{
                            self?.tabBarController?.tabBar.isHidden = false
                            self?.viewTabFeedBt.isHidden = true//false
                         //   self?.feedsNewTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)
                         //   DispatchQueue.main.asyncAfter(deadline: .now()) {
                                self?.feedsNewTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)
                            
                            
                            let indexPath = IndexPath(row: value1, section: 0) // Adjust section if needed

                            self?.feedsNewTV.scrollToRow(at: indexPath, at: .top, animated: false)
                            
                           // }

                        }
                        self?.scrollDisableEnable(isScrollEnable: isScrollEn)
                    }
                    cell.labelAcceptChallenge?.text = ^feeddData.alreadyJoined ? "feed.joinedBattle".localized : "feed.joinBattle".localized
                    cell.viewTextView?.isHidden = true
                    cell.viewClubNewsDesc?.isHidden = true
                    cell.view1ReadMore?.isHidden = true
                    cell.viewVoteTime?.isHidden = true
                    cell.viewAcceptChallenge?.isHidden = true
                    cell.viewVoteNow?.isHidden = true
                    cell.viewClubFollow?.isHidden = true
                    cell.viewClubFollowing?.isHidden = true
                    cell.labelVotes?.isHidden = true
                    cell.viewResult?.isHidden = true
                    cell.viewClubJoin?.isHidden = true
                    cell.view5?.isHidden = true
                    cell.viewTextFeed?.isHidden = true
                    cell.viewParentClubNews?.isHidden = true
                    cell.viewSurvey?.isHidden = true
                    cell.viewQuiz?.isHidden = true
                    cell.viewStandingClub?.isHidden = true
                    cell.viewChallengeDetails?.isHidden = true
                    cell.buttonHorizontalView?.isHidden = true
                    cell.buttonPotraitView.isHidden = true
                    cell.viewMediaParent?.isHidden = true
                    cell.buttonPotraitView.tag = indexPath.item
                    cell.buttonHorizontalView.tag = indexPath.item
                    cell.selectedIndexPath =  IndexPath(row: indexPath.item, section: 0)
                    cell.btnMore.tag = indexPath.item
                    cell.btnVw1Comment.tag = indexPath.item
                    cell.viewChallengeDetails?.tag = indexPath.item
                    cell.viewStandingClub?.tag = indexPath.item
                 //   cell.vw1StackVw?.isHidden =  comeFrom == .clubChallengeDetail
                    switch (feeddData.feedType) {
                    case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                        cell.viewbgggg?.backgroundColor = .clear
                        cell.playVideo(feed: feeddData)
                        cell.viewMediaParent?.isHidden = false
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.view5?.isHidden = true
                        cell.textViewView1?.text = feeddData.textFeed
                        cell.viewTextView?.isHidden = feeddData.textFeed ?? "" == "" ? true : false
                        cell.setupTextView(textView: cell.textViewView1)
                        cell.configureMediaView()
                    case "Challenge" ,"challenge":
                        DispatchQueue.main.asyncAfter(deadline: .now()) {
                            cell.viewMediaParent?.isHidden = false
                            cell.viewSingleUser?.isHidden = true
                            cell.viewBottomClub?.isHidden = true
                          //  cell.playVideo(feed: feeddData)
                            cell.viewTOTWM.isHidden = true
                            cell.view1.isHidden = false
                            cell.viewLike?.isHidden = false
                            cell.viewComment?.isHidden = false
                            cell.viewShare.isHidden = false
                            cell.viewMore.isHidden = false
                            cell.viewChallengeUser?.isHidden = false
                            cell.viewChallengeDetails?.isHidden = true
                            cell.view5?.isHidden = true
                            cell.configureMediaView()
                            
                            var joinBattle = "feed.joinBattle".localized
                            if let alreadyJoin = feeddData.alreadyJoined, alreadyJoin {
                                joinBattle = "feed.joinedBattle".localized
                            }
                            
                            cell.labelAcceptChallenge?.text = feeddData.challengeType == "allPlayer" ? joinBattle : "challenge.acceptChallenge".localized
                        }
                        
                    case "TOTM", "TOTW":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = false
                        cell.teamWMSetup()
                        cell.viewComment?.isHidden = false
                        cell.viewLike?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.view5?.isHidden = true
                    case "ScoreCard":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.view5?.isHidden = true
                        cell.viewMediaParent?.isHidden = false
                        cell.configureScoreCardView()
                    case "Text":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewTextFeed?.isHidden = false
                        cell.view5?.isHidden = true
                        cell.configureTextFeedView()
                    case "AcceptChallenge", "acceptChallenge", "Result":
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            cell.viewMediaParent?.isHidden = false
                            cell.view1.isHidden = false
                            cell.view5?.isHidden = true
                            cell.viewTOTWM.isHidden = true
                            cell.viewLike?.isHidden = feeddData.feedType != "Result"
                            cell.viewComment?.isHidden = cell.viewLike.isHidden
                            cell.viewShare?.isHidden = cell.viewLike.isHidden
                            cell.viewLike?.isHidden = false
                            cell.viewMore.isHidden = false
                            cell.viewSingleUser?.isHidden = true
                            cell.viewChallengeUser?.isHidden = false
                            cell.viewBottomClub?.isHidden = true
                            cell.acceptChallengeViewSetup()
                        }
                    case "survey":
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewSurvey?.isHidden = false
                        cell.view5?.isHidden = true
                        cell.surveyFeedSetup()
                    case "quiz":
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewQuiz?.isHidden = false
                        cell.view5?.isHidden = true
                        cell.quizFeedSetup()
                    case "grintafy","club":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = true
                        cell.viewComment?.isHidden = true
                        cell.viewMore?.isHidden = true
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = false
                        cell.viewClubJoin?.isHidden = false
                        cell.view5?.isHidden = true
                        cell.viewMediaParent?.isHidden = false
                        cell.grintafyAndClubChallenge()
                    case "clubNews":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewParentClubNews?.isHidden = false
                        cell.viewClubNewsDesc?.isHidden = false
                        cell.view5?.isHidden = true
                        cell.handleClubNews()
                    case "clubStanding":
                        cell.view5?.isHidden = true
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewStandingClub?.isHidden = false
                        cell.handleStandingClub(feedData: feeddData)
                    default:
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.view5?.isHidden = false
                        cell.viewAcceptChallenge?.isHidden = true
                        cell.viewSurvey?.isHidden = true
                        cell.viewQuiz?.isHidden = true
                        cell.viewParentClubNews?.isHidden = true
                        cell.viewChallengeDetails?.isHidden = true
                        cell.viewStandingClub?.isHidden = true
                        cell.viewMediaParent?.isHidden = false
                        cell.configureAdsView()
                        /* cell.setContentViewController(controller: {
                         //  let controller = ContentViewController()
                         //  let controller = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "FeedSurveyVC") as? FeedSurveyVC
                         controllerFeedd = StoryboardScene.Feed2.feedViewController.instantiate()
                         controllerFeedd.view.translatesAutoresizingMaskIntoConstraints = false
                         controllerFeedd.feed = feeddData
                         controllerFeedd.index = indexPath.row
                         controllerFeedd.pageType = .foryou
                         controllerFeedd.initializeFeed()
                         controllerFeedd.stopVideo()
                         return controllerFeedd
                         }())*/
                    }
                    if UserDefaults.standard.object(forKey: "isGLiveEnabled") != nil {
                        cell.alignAccToDevice()
                    }
                    return cell
                }
                
            }
        }else{
            if homeNewBattle.count > 0 {
                let feeddData = homeNewBattle[indexPath.row]
                //  cell.removeContentViewController()
                // cell.parentViewController = self
                willDisplayVisibleBattleCell = tableView.dequeueReusableCell(withIdentifier: "FeedTVCell", for: indexPath) as? FeedTVCell
                if let cell = willDisplayVisibleBattleCell{
                    cell.backgroundColor = .clear
                    cell.viewbgggg.tag = indexPath.item
                //    cell.mediaPlayerView.tag = indexPath.item
                    cell.feed = feeddData
                    cell.initialiseFeeds()
                    cell.likeClouser = { [self] value in
                        apiLikeANDDeleteFeeds1(router: HomeEndPoint.likeFeeds(feedId: feeddData._id, isLike: value,clubNews: feeddData.feedType == "clubNews"))
                    }
                    cell.shareClouser = { [self] value,value1,value2,value3 in
                        self.CreateBranchIOLink1(type: value , id : value1, txt: value2, mediaType: value3)
                    }
                    
                    cell.deleteFeedClouser = { [self] value,value1,value2,value3 in
                        showReportOrDeleteAlert(str: value, type: value1, index: value2,idFeed: value3)
                    }
                    
                    
                    let feedFirstImage = feeddData.activityImage?.first
                    
                    
                    if let videlurl = URL.init(string:^feedFirstImage?.original),^feedFirstImage?.isVideo{
                        
                        self.getContentType(urlPath: videlurl.absoluteString) { (type) in
                            //todo feed
                            debugPrint("mime type is: \(videlurl) -", type)
                            if (type.contains("video/")){
                                VideoPreloadManager.shared.set(waiting:[videlurl])
                            }
                        }
                        //self?.preloadVideoUrls.append(videlurl)
                    }
                    
                    
                    
                    //cell.btnVoteNow.tag = indexPath.item
                    cell.voteNowClouser = { value in
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
                        vc.feedID = value
                        //        vc.feed = feed
                        vc.selectedIndexPath = cell.selectedIndexPath
                        vc.openFromFeedBattle = false
                        vc.delegate = self
                        ez.topMostVC?.pushVC(vc)
                    }
                    cell.horizontalCallBack = { [weak self] isScrollEn,value1 in
                        if isScrollEn == false{
                            self?.viewTabFeedBt.isHidden = true
                            self?.tabBarController?.tabBar.isHidden = true
                        }else{
                            self?.tabBarController?.tabBar.isHidden = false
                            self?.viewTabFeedBt.isHidden = true//false
                            self?.battleNewTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)
                            let indexPath = IndexPath(row: value1, section: 0) // Adjust section if needed

                            self?.feedsNewTV.scrollToRow(at: indexPath, at: .top, animated: false)
                        }
                        self?.scrollDisableEnable(isScrollEnable: isScrollEn)
                    }
                    cell.labelAcceptChallenge?.text = ^feeddData.alreadyJoined ? "feed.joinedBattle".localized : "feed.joinBattle".localized
                    cell.viewTextView?.isHidden = true
                    cell.viewClubNewsDesc?.isHidden = true
                    cell.view1ReadMore?.isHidden = true
                    cell.viewVoteTime?.isHidden = true
                    cell.viewAcceptChallenge?.isHidden = true
                    cell.viewVoteNow?.isHidden = true
                    cell.viewClubFollow?.isHidden = true
                    cell.viewClubFollowing?.isHidden = true
                    cell.labelVotes?.isHidden = true
                    cell.viewResult?.isHidden = true
                    cell.viewClubJoin?.isHidden = true
                    cell.view5?.isHidden = true
                    cell.viewTextFeed?.isHidden = true
                    cell.viewParentClubNews?.isHidden = true
                    cell.viewSurvey?.isHidden = true
                    cell.viewQuiz?.isHidden = true
                    cell.viewStandingClub?.isHidden = true
                    cell.buttonHorizontalView?.isHidden = true
                    cell.buttonPotraitView.isHidden = true
                    cell.buttonPotraitView.tag = indexPath.item
                    cell.buttonHorizontalView.tag = indexPath.item
                    cell.selectedIndexPath =  IndexPath(row: indexPath.item, section: 0)
                    cell.btnMore.tag = indexPath.item
                    cell.btnVw1Comment.tag = indexPath.item
                    cell.viewChallengeDetails?.isHidden = true
                    cell.viewChallengeDetails?.tag = indexPath.item
                    switch (feeddData.feedType) {
                    case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                        cell.viewbgggg?.backgroundColor = .clear
                        cell.playVideo(feed: feeddData)
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.textViewView1?.text = feeddData.textFeed
                        cell.viewTextView?.isHidden = feeddData.textFeed ?? "" == "" ? true : false
                        cell.setupTextView(textView: cell.textViewView1)
                        cell.configureMediaView()
                    case "Challenge" ,"challenge":
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            cell.viewSingleUser?.isHidden = true
                            cell.viewBottomClub?.isHidden = true
                            cell.viewTOTWM.isHidden = true
                            cell.view1.isHidden = false
                            cell.viewLike?.isHidden = false
                            cell.viewComment?.isHidden = false
                            cell.viewShare.isHidden = false
                            cell.viewMore.isHidden = false
                            cell.viewChallengeUser?.isHidden = false
                            cell.viewChallengeDetails?.isHidden = true
                            cell.configureMediaView()
                            
                            var joinBattle = "feed.joinBattle".localized
                            if let alreadyJoin = feeddData.alreadyJoined, alreadyJoin {
                                joinBattle = "feed.joinedBattle".localized
                            }
                            
                            cell.labelAcceptChallenge?.text = feeddData.challengeType == "allPlayer" ? joinBattle : "challenge.acceptChallenge".localized
                        }
                        
                    case "TOTM", "TOTW":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = false
                        cell.teamWMSetup()
                        cell.viewComment?.isHidden = false
                        cell.viewLike?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                    case "ScoreCard":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.configureScoreCardView()
                    case "Text":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewTextFeed?.isHidden = false
                        cell.configureTextFeedView()
                    case "AcceptChallenge", "acceptChallenge", "Result":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = feeddData.feedType != "Result"
                        cell.viewComment?.isHidden = cell.viewLike.isHidden
                        cell.viewShare?.isHidden = cell.viewLike.isHidden
                        cell.viewLike?.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = false
                        cell.viewBottomClub?.isHidden = true
                        //cell.handleChallengeDetails(feedData: feeddData)
                    case "survey":
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewSurvey?.isHidden = false
                        cell.surveyFeedSetup()
                    case "quiz":
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewQuiz?.isHidden = false
                        cell.quizFeedSetup()
                    case "grintafy","club":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = true
                        cell.viewComment?.isHidden = true
                        cell.viewMore?.isHidden = true
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = false
                        cell.viewClubJoin?.isHidden = false
                        cell.grintafyAndClubChallenge()
                    case "clubNews":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewParentClubNews?.isHidden = false
                        cell.viewClubNewsDesc?.isHidden = false
                        cell.handleClubNews()
                    case "clubStanding":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewStandingClub?.isHidden = false
                        cell.handleStandingClub(feedData: feeddData)
                    default:
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.view5?.isHidden = false
                        cell.configureAdsView()
                        /* cell.setContentViewController(controller: {
                         //  let controller = ContentViewController()
                         //  let controller = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "FeedSurveyVC") as? FeedSurveyVC
                         controllerFeedd = StoryboardScene.Feed2.feedViewController.instantiate()
                         controllerFeedd.view.translatesAutoresizingMaskIntoConstraints = false
                         controllerFeedd.feed = feeddData
                         controllerFeedd.index = indexPath.row
                         controllerFeedd.pageType = .foryou
                         controllerFeedd.initializeFeed()
                         controllerFeedd.stopVideo()
                         return controllerFeedd
                         }())*/
                    }
                    if UserDefaults.standard.object(forKey: "isGLiveEnabled") != nil {
                        cell.alignAccToDevice()
                    }
                    return cell
                }
                
            }
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        
      //  (cell as? FeedTVCell)?.removePlayer()
     //   (cell as? FeedTVCell)?.viewPlayIcon.isHidden = false
        
    }
    
   /* func tableView(_ tableView: UITableView,
                   willDisplay cell: UITableViewCell,
                   forRowAt indexPath: IndexPath) {

        guard tableView == feedsNewTV else { return }
        guard let feedCell = cell as? FeedTVCell else { return }

        let feed = homeNewfeeds[indexPath.row]

        switch feed.feedType {

        case "Media",
             "featuredGoals",
             "featuredSkill",
             "successStory",
             "ambassadorVideo",
             "Challenge",
             "challenge",
             "grintafy",
             "club":

            guard let media = feed.activityImage?.first,
                  media.isVideo,
                  let url = URL(string: media.original ?? "") else { return }

            FeedVideoManager.shared.attach(to: feedCell.mediaViewContainer)
            FeedVideoManager.shared.play(url: url)

            FeedVideoManager.shared.playerView.contentMode = .scaleAspectFill

            feedCell.viewPlayIcon.isHidden = true
            feedCell.isPaused = false

            preloadNextVideos(currentIndex: indexPath.row)

        case "AcceptChallenge","acceptChallenge","Result":

            if let url = URL(string: feed.challengeThumbnail ?? "") {

                FeedVideoManager.shared.attach(to: feedCell.mediaViewContainer)
                FeedVideoManager.shared.play(url: url)

                FeedVideoManager.shared.playerView.contentMode = .scaleAspectFill

                feedCell.viewPlayIcon.isHidden = true
                feedCell.isPaused = false

                preloadNextVideos(currentIndex: indexPath.row)
            }

        default:

            // ✅ ADS HANDLED HERE
            guard let media = feed.advertisementData?.media?.first,
                  media.isVideo,
                  let url = URL(string: media.original ?? "") else {

                FeedVideoManager.shared.pause()
                return
            }

            FeedVideoManager.shared.attach(to: feedCell.mediaViewContainer)
            FeedVideoManager.shared.play(url: url)

            let mode: UIView.ContentMode = media.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            FeedVideoManager.shared.playerView.contentMode = mode

            feedCell.viewPlayIcon.isHidden = true
            feedCell.isPaused = false

            preloadNextVideos(currentIndex: indexPath.row)
        }
    }*/
    
    func tableView(_ tableView: UITableView,
                   willDisplay cell: UITableViewCell,
                   forRowAt indexPath: IndexPath) {

        guard tableView == feedsNewTV else { return }
        guard let feedCell = cell as? FeedTVCell else { return }

        let feed = homeNewfeeds[indexPath.row]

        // 🔥 PREVENT MULTIPLE PLAY CALLS
        if currentPlayingIndex == indexPath.row {
            return
        }
        currentPlayingIndex = indexPath.row

        // 🔥 API CALL ONLY ONCE
        if !viewedIndexes.contains(indexPath.row) {

            viewedIndexes.insert(indexPath.row)

            feedCell.incrementViewsCount(feedData: feed)
            apiViewFeed(feed: feed)
        }

        switch feed.feedType {

        case "Media",
             "featuredGoals",
             "featuredSkill",
             "successStory",
             "ambassadorVideo",
             "Challenge",
             "challenge",
             "grintafy",
             "club":

            guard let media = feed.activityImage?.first,
                  media.isVideo,
                  let url = URL(string: media.original ?? "") else { return }

            FeedVideoManager.shared.attach(to: feedCell.mediaViewContainer)
            FeedVideoManager.shared.play(url: url)

            FeedVideoManager.shared.playerView.contentMode = .scaleAspectFill

            feedCell.viewPlayIcon.isHidden = true
            feedCell.isPaused = false

            preloadNextVideos(currentIndex: indexPath.row)

        case "AcceptChallenge","acceptChallenge","Result":

            if let url = URL(string: feed.challengeThumbnail ?? "") {

                FeedVideoManager.shared.attach(to: feedCell.mediaViewContainer)
                FeedVideoManager.shared.play(url: url)

                FeedVideoManager.shared.playerView.contentMode = .scaleAspectFill

                feedCell.viewPlayIcon.isHidden = true
                feedCell.isPaused = false

                preloadNextVideos(currentIndex: indexPath.row)
            }

        default:

            // ✅ ADS
            guard let media = feed.advertisementData?.media?.first,
                  media.isVideo,
                  let url = URL(string: media.original ?? "") else {

                FeedVideoManager.shared.pause()
                return
            }

            FeedVideoManager.shared.attach(to: feedCell.mediaViewContainer)
            FeedVideoManager.shared.play(url: url)

            let mode: UIView.ContentMode = media.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            FeedVideoManager.shared.playerView.contentMode = mode

            feedCell.viewPlayIcon.isHidden = true
            feedCell.isPaused = false

            preloadNextVideos(currentIndex: indexPath.row)
        }
    }
    
    func preloadNextVideos(currentIndex: Int) {

        guard !homeNewfeeds.isEmpty else { return }

        var urls: [URL] = []

        for offset in 1...3 {

            let index = currentIndex + offset

            // ✅ prevent crash
            guard index < homeNewfeeds.count else { break }

            let feed = homeNewfeeds[index]

            // ✅ Feed video
            if let media = feed.activityImage?.first,
               media.isVideo,
               let urlString = media.original,
               !urlString.isEmpty,
               let url = URL(string: urlString) {

                urls.append(url)
            }

            // ✅ Ads video
            else if let adMedia = feed.advertisementData?.media?.first,
                    adMedia.isVideo,
                    let urlString = adMedia.original,
                    !urlString.isEmpty,
                    let url = URL(string: urlString) {

                urls.append(url)
            }

            // ✅ Challenge video
            else if let urlString = feed.challengeThumbnail,
                    !urlString.isEmpty,
                    let url = URL(string: urlString) {

                urls.append(url)
            }
        }

        guard !urls.isEmpty else { return }

        VideoPreloadManager.shared.set(waiting: urls)
    }
    
   /* func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool

        
       // let i = IndexPath(row: indexPath.row-1, section: 0)
   //     guard let cell = tableView.cellForRow(at: i) as? FeedTVCell else { return }
        adsShow = false
        currentIndex = indexPath.row
        print(currentIndex)
        if indexPath.row == 0 {
            if visibleCell != nil {
                visibleCell?.removePlayer()
            }
            if visibleBattleCell != nil{
                visibleBattleCell?.removePlayer()
            }
            if tableView == feedsNewTV {
                
                DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
                    if homeNewfeeds.count > 0{
                        
                        willDisplayVisibleCell = cell as? FeedTVCell
                        
                        
                        if willDisplayVisibleCell?.mediaPlayerView != nil{
                            willDisplayVisibleCell?.removePlayer()
                        }
                        
                        let feeddData = homeNewfeeds[indexPath.row]
                        willDisplayVisibleCell?.viewChallengeDetails?.isHidden = true
                        switch (feeddData.feedType) {
                        case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                            
                            
                            
                            
                            if tutorialMenu != nil {
                                // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                                // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                //   }
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                                
                                
                            }else{
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                                
                                //willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                
                            }
                            willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                            
                        case "Challenge" ,"challenge":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            if tutorialMenu != nil {
                                //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                            }else{
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                              //  willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                
                            }
                            willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                            
                        case "TOTM", "TOTW":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                            
                        case "ScoreCard":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                            
                        case "Text":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "AcceptChallenge", "acceptChallenge", "Result":
                            
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            if ^feedData1.isVideo{
                                
                                //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                
                                if let url = URL(string: ^feeddData.challengeThumbnail){
                                    //                    mediaPlayerView.isAutoReplay = false
                                    
                                    // }
                                    
//                                    if  (cell as? FeedTVCell)?.mediaPlayerView != nil{
//                                        (cell as? FeedTVCell)?.mediaPlayerView = nil
//                                    }
                                    
                                    
                                    if tutorialMenu != nil {
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        
                                        //  if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                        
                                        
                                        //  }
                                        
                                    }else{
                                       // if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configure(with: url)
                                            
                                            
                                       // }
                                        //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleCell?.mediaPlayerView?.pause()
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                    }
                                    willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                    willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    
                                    apiViewFeed(feed: feeddData)
                                    
                                } else {
                                    if let url = URL(string: ^feedData1.original){
                                        
                                        
                                        
                                        
                                        if tutorialMenu != nil {
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                            //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                            
                                            //if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configure(with: url)
                                            
                                            
                                            //  }
                                            
                                        }else{
                                           // if let url = URL(string: ^feedData1.original) {
                                                
                                                willDisplayVisibleCell?.configure(with: url)
                                                
                                                
                                          //  }
                                           // willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        }
                                        
                                        willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                        
                                        
                                        willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                        apiViewFeed(feed: feeddData)
                                        
                                        //                        mediaPlayerView.play(for:  url)
                                    }
                                    
                                    
                                }
                                
                                
                                
                            }else{
                                
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            }
                            
                            
                            
                            
                            handleDelayTimerChallenge(feed: feeddData, selectedIndexPath: IndexPath(row: indexPath.item, section: 0))
                            
                            
                            
                            //  (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                            //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                            // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                            
                        case "survey":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "quiz":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "grintafy","club":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            if ^feedData1.isVideo {
                                var feedUrl = ^feedData1.original
                                //                if index <= 19 {
                                //                    feedUrl = arrayDummyVideo[index]
                                //                }
                                if let url = URL(string: feedUrl) {
                                    
                                    if tutorialMenu != nil {
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        //  if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                        
                                        
                                        //  }
                                        
                                    }else{
                                        willDisplayVisibleCell?.configure(with: url)
                                      //  willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                    }
                                    
                                    willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    apiViewFeed(feed: feeddData)
                                }
                                
                            }else{
                                
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            }
                            
                        case "clubNews":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "clubStanding":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        default:
                            
                        //    guard let feedData1 = feeddData.activityImage?.first else {return}
//                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
//                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                            
                            guard let feedData1 = feeddData.advertisementData?.media?.first else {return}
                            
                            if ^feedData1.isVideo{
                                
                                //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                
                                if let url = URL(string: ^feedData1.original){
                                    //                    mediaPlayerView.isAutoReplay = false
                                    
                                    // }
                                    
//                                    if  (cell as? FeedTVCell)?.mediaPlayerView != nil{
//                                        (cell as? FeedTVCell)?.mediaPlayerView = nil
//                                    }
                                    
                                    
                                    if tutorialMenu != nil {
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        
                                        //  if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configureAds(with: url)
                                        
                                        
                                        //  }
                                        
                                    }else{
                                       // if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configureAds(with: url)
                                            
                                            
                                       // }
                                        //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleCell?.mediaPlayerView?.pause()
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                    }
                                    willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                    willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    
                                    apiViewFeed(feed: feeddData)
                                    
                                } else {
                                    if let url = URL(string: ^feedData1.original){
                                        
                                        
                                        
                                        
                                        if tutorialMenu != nil {
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                            //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                            
                                            //if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configureAds(with: url)
                                            
                                            
                                            //  }
                                            
                                        }else{
                                           // if let url = URL(string: ^feedData1.original) {
                                                
                                                willDisplayVisibleCell?.configureAds(with: url)
                                                
                                                
                                          //  }
                                           // willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        }
                                        
                                        willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                        
                                        
                                        willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                        apiViewFeed(feed: feeddData)
                                        
                                        //                        mediaPlayerView.play(for:  url)
                                    }
                                    
                                    
                                }
                                
                           
                                
                            }else{
                                adsShow = true
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                            }
                            
                            
                            
                            
                            
                            
                            
                          /*  if ^feedData1.isVideo{
                                
                                
                                if tutorialMenu != nil {
                                    //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                    //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                    //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                    
                                    if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                        
                                        
                                    }
                                }else{
                                    if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                    }
                                   // willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                }
                                
                                
                             //   willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                               // apiViewFeed(feed: feeddData)
                                
                            }else{
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                
                            }*/
                            
                        }
                        
                        
                    }
                }
            }else{
                
                DispatchQueue.main.async { [self] in
                    
                    if homeNewBattle.count > 0{
                        
                        willDisplayVisibleBattleCell = cell as? FeedTVCell
                        
                        
                        if willDisplayVisibleBattleCell?.mediaPlayerView != nil{
                            willDisplayVisibleBattleCell?.removePlayer()
                        }

                        
                        
                        let feeddData = homeNewBattle[indexPath.row]
                        willDisplayVisibleBattleCell?.viewChallengeDetails.isHidden = true
                        switch (feeddData.feedType) {
                        case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                            
                            
                            
                            if tutorialMenu != nil {
//                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleBattleCell?.configure(with: url)
                                    
                                    
                                }
                                
                            }else{
                               // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                            }
                            
                            willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                        case "Challenge" ,"challenge":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            
                            
                            if tutorialMenu != nil {
//                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleBattleCell?.configure(with: url)
                                    
                                }
                            }else{
                                willDisplayVisibleBattleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                            }
                            
                            willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                            //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                            //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                            //                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                            
                        case "TOTM", "TOTW":
                            break
                            
                            
                        case "ScoreCard":
                            break
                            
                            
                        case "Text":
                            break
                            
                        case "AcceptChallenge", "acceptChallenge", "Result":
                            
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            //  if ^feedData1.isVideo{
                            
                            willDisplayVisibleBattleCell?.mediaPlayerView?.pause()
                            willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                            //  (cell as? FeedTVCell)?.mediaPlayerView?.isMuted = true
                            //  (cell as? FeedTVCell)?.mediaPlayerView?.isAutoReplay = false
                            
                            willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                            willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            //  }
                            willDisplayVisibleBattleCell?.viewChallengeDetails.isHidden = false
                            willDisplayVisibleBattleCell?.handleChallengeDetails(feedData: feeddData)
                            
          
                        case "survey":
                            break
                            
                        case "quiz":
                            break
                            
                        case "grintafy","club":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            if ^feedData1.isVideo {
                                var feedUrl = ^feedData1.original
                                //                if index <= 19 {
                                //                    feedUrl = arrayDummyVideo[index]
                                //                }
                                if let url = URL(string: feedUrl) {
                                    
                                    
                                    if tutorialMenu != nil {
//                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        //if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleBattleCell?.configure(with: url)
                                            
                                       // }
                                        
                                        
                                    }else{
                                        //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                        willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                                    }
                                    
                                    willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                                    apiViewFeed(feed: feeddData)
                                    
                                }
                                
                            }else{
                                
                                if willDisplayVisibleBattleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                                }
                            }
                            
                        case "clubNews":
                            break
                            
                        case "clubStanding":
                            break
                            
                        default:
//                            
//                            guard let feedData1 = feeddData.activityImage?.first else {return}
//                            
//                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                            willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                            
                          /*  if ^feedData1.isVideo{
                                
                                
                                if tutorialMenu != nil {
//                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                    
                                    if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleBattleCell?.configure(with: url)
                                        
                                    }
                                    
                                    
                                }else{
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                    willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                                }
                                
                                willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                                apiViewFeed(feed: feeddData)
                                
                            }else{
                                
                                if willDisplayVisibleBattleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                                }
                                
                            }*/
                            
                        }
                    }
                }
            }
        }else if indexPath.row > 0{
            
            if visibleCell != nil {
                visibleCell?.removePlayer()
            }
            if visibleBattleCell != nil{
                visibleBattleCell?.removePlayer()
            }
            if tableView == feedsNewTV {
                
                DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
                    if homeNewfeeds.count > 0{
                        
                        willDisplayVisibleCell = cell as? FeedTVCell
                        
                        
                        if willDisplayVisibleCell?.mediaPlayerView != nil{
                            willDisplayVisibleCell?.removePlayer()
                        }
                        
                        let feeddData = homeNewfeeds[indexPath.row]
                        willDisplayVisibleCell?.viewChallengeDetails?.isHidden = true
                        switch (feeddData.feedType) {
                        case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                            
                            
                            
                            
                            if tutorialMenu != nil {
                                // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                                // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                //   }
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                                
                                
                            }else{
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                                
                                //willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                
                            }
                            willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                            
                        case "Challenge" ,"challenge":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            if tutorialMenu != nil {
                                //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                            }else{
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleCell?.configure(with: url)
                                    
                                    
                                }
                              //  willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                
                            }
                            willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                            
                        case "TOTM", "TOTW":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                            
                        case "ScoreCard":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                            
                        case "Text":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "AcceptChallenge", "acceptChallenge", "Result":
                            
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            if ^feedData1.isVideo{
                                
                                //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                
                                if let url = URL(string: ^feeddData.challengeThumbnail){
                                    //                    mediaPlayerView.isAutoReplay = false
                                    
                                    // }
                                    
//                                    if  (cell as? FeedTVCell)?.mediaPlayerView != nil{
//                                        (cell as? FeedTVCell)?.mediaPlayerView = nil
//                                    }
                                    
                                    
                                    if tutorialMenu != nil {
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        
                                        //  if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                        
                                        
                                        //  }
                                        
                                    }else{
                                       // if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configure(with: url)
                                            
                                            
                                       // }
                                        //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleCell?.mediaPlayerView?.pause()
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                    }
                                    willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                    willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    
                                    apiViewFeed(feed: feeddData)
                                    
                                } else {
                                    if let url = URL(string: ^feedData1.original){
                                        
                                        
                                        
                                        
                                        if tutorialMenu != nil {
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                            //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                            
                                            //if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configure(with: url)
                                            
                                            
                                            //  }
                                            
                                        }else{
                                           // if let url = URL(string: ^feedData1.original) {
                                                
                                                willDisplayVisibleCell?.configure(with: url)
                                                
                                                
                                          //  }
                                           // willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        }
                                        
                                        willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                        
                                        
                                        willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                        apiViewFeed(feed: feeddData)
                                        
                                        //                        mediaPlayerView.play(for:  url)
                                    }
                                    
                                    
                                }
                                
                           
                                
                            }else{
                                
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            }
                            
                            handleDelayTimerChallenge(feed: feeddData, selectedIndexPath: IndexPath(row: indexPath.item, section: 0))
                            
                            
                            
                            
                            
                            
                            //  (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                            //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                            // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                            
                        case "survey":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "quiz":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "grintafy","club":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            if ^feedData1.isVideo {
                                var feedUrl = ^feedData1.original
                                //                if index <= 19 {
                                //                    feedUrl = arrayDummyVideo[index]
                                //                }
                                if let url = URL(string: feedUrl) {
                                    
                                    if tutorialMenu != nil {
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        //  if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                        
                                        
                                        //  }
                                        
                                    }else{
                                        willDisplayVisibleCell?.configure(with: url)
                                      //  willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                    }
                                    
                                    willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    apiViewFeed(feed: feeddData)
                                }
                                
                            }else{
                                
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            }
                            
                        case "clubNews":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        case "clubStanding":
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                            
                            
                        default:
                            
//                            guard let feedData1 = feeddData.activityImage?.first else {return}
//                            guard let feedData1 = feeddData.activityImage?.first else {return}
//                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
//                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                            
                            
                        //    guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            guard let feedData1 = feeddData.advertisementData?.media?.first else {return}
                            
                            if ^feedData1.isVideo{
                                
                                //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                
                                if let url = URL(string: ^feedData1.original){
                                    //                    mediaPlayerView.isAutoReplay = false
                                    
                                    // }
                                    
//                                    if  (cell as? FeedTVCell)?.mediaPlayerView != nil{
//                                        (cell as? FeedTVCell)?.mediaPlayerView = nil
//                                    }
                                    
                                    
                                    if tutorialMenu != nil {
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        
                                        //  if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configureAds(with: url)
                                        
                                        
                                        //  }
                                        
                                    }else{
                                       // if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configureAds(with: url)
                                            
                                            
                                       // }
                                        //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleCell?.mediaPlayerView?.pause()
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                    }
                                    willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                    willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    
                                    apiViewFeed(feed: feeddData)
                                    
                                } else {
                                    if let url = URL(string: ^feedData1.original){
                                        
                                        
                                        
                                        
                                        if tutorialMenu != nil {
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                            //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                            
                                            //if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleCell?.configureAds(with: url)
                                            
                                            
                                            //  }
                                            
                                        }else{
                                           // if let url = URL(string: ^feedData1.original) {
                                                
                                                willDisplayVisibleCell?.configureAds(with: url)
                                                
                                                
                                          //  }
                                           // willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        }
                                        
                                        willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                        
                                        
                                        willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                        apiViewFeed(feed: feeddData)
                                        
                                        //                        mediaPlayerView.play(for:  url)
                                    }
                                    
                                    
                                }
                                
                           
                                
                            }else{
                                
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                willDisplayVisibleCell?.mediaPlayerView?.isHidden = true
                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                            }
                            
                            

                         /*   if ^feedData1.isVideo{
                                
                                
                                if tutorialMenu != nil {
                                    //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                    //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                    //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                    
                                    if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                        
                                        
                                    }
                                }else{
                                    if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleCell?.configure(with: url)
                                    }
                                   // willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                }
                                
                                
                                willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                apiViewFeed(feed: feeddData)
                                
                            }else{
                                willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                
                                if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                }
                                
                            }*/
                            
                        }
                        
                        
                    }
                }
            }else{
                
                DispatchQueue.main.async { [self] in
                    
                    if homeNewBattle.count > 0{
                        
                        willDisplayVisibleBattleCell = cell as? FeedTVCell
                        
                        
                        if willDisplayVisibleBattleCell?.mediaPlayerView != nil{
                            willDisplayVisibleBattleCell?.removePlayer()
                        }

                        
                        
                        let feeddData = homeNewBattle[indexPath.row]
                        willDisplayVisibleBattleCell?.viewChallengeDetails.isHidden = true
                        switch (feeddData.feedType) {
                        case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                            
                            
                            
                            if tutorialMenu != nil {
//                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleBattleCell?.configure(with: url)
                                    
                                    
                                }
                                
                            }else{
                               // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                            }
                            
                            willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                        case "Challenge" ,"challenge":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            
                            
                            if tutorialMenu != nil {
//                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                
                                if let url = URL(string: ^feedData1.original) {
                                    
                                    willDisplayVisibleBattleCell?.configure(with: url)
                                    
                                }
                            }else{
                                willDisplayVisibleBattleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                            }
                            
                            willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            
                            //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause()
                            //                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                            //                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                            
                        case "TOTM", "TOTW":
                            break
                            
                            
                        case "ScoreCard":
                            break
                            
                            
                        case "Text":
                            break
                            
                        case "AcceptChallenge", "acceptChallenge", "Result":
                            
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            //  if ^feedData1.isVideo{
                            
                            willDisplayVisibleBattleCell?.mediaPlayerView?.pause()
                            willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                            //  (cell as? FeedTVCell)?.mediaPlayerView?.isMuted = true
                            //  (cell as? FeedTVCell)?.mediaPlayerView?.isAutoReplay = false
                            
                            willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                            willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                            apiViewFeed(feed: feeddData)
                            //  }
                            willDisplayVisibleBattleCell?.viewChallengeDetails.isHidden = false
                            willDisplayVisibleBattleCell?.handleChallengeDetails(feedData: feeddData)
                            
          
                        case "survey":
                            break
                            
                        case "quiz":
                            break
                            
                        case "grintafy","club":
                            guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            if ^feedData1.isVideo {
                                var feedUrl = ^feedData1.original
                                //                if index <= 19 {
                                //                    feedUrl = arrayDummyVideo[index]
                                //                }
                                if let url = URL(string: feedUrl) {
                                    
                                    
                                    if tutorialMenu != nil {
//                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        
                                        //if let url = URL(string: ^feedData1.original) {
                                            
                                            willDisplayVisibleBattleCell?.configure(with: url)
                                            
                                       // }
                                        
                                        
                                    }else{
                                        //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                        willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                        willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                                    }
                                    
                                    willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                                    apiViewFeed(feed: feeddData)
                                    
                                }
                                
                            }else{
                                
                                if willDisplayVisibleBattleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                                }
                            }
                            
                        case "clubNews":
                            break
                            
                        case "clubStanding":
                            break
                            
                        default:
                            
                         //   guard let feedData1 = feeddData.activityImage?.first else {return}
                            
                            willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                            willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                            
                          /*  if ^feedData1.isVideo{
                                
                                
                                if tutorialMenu != nil {
//                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
//                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
//                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                    
                                    if let url = URL(string: ^feedData1.original) {
                                        
                                        willDisplayVisibleBattleCell?.configure(with: url)
                                        
                                    }
                                    
                                    
                                }else{
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                    willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = false
                                }
                                
                                willDisplayVisibleBattleCell?.incrementViewsCount(feedData: feeddData)
                                apiViewFeed(feed: feeddData)
                                
                            }else{
                                
                                if willDisplayVisibleBattleCell?.mediaPlayerView?.state == .playing{
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause()
                                    willDisplayVisibleBattleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    willDisplayVisibleBattleCell?.viewPlayIcon.isHidden = true
                                }
                                
                            }*/
                            
                        }
                    }
                }
            }
        }
        //cell.mediaPlayerView.play(for: <#T##URL#>)

       /* DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [self] in
                if tableView.visibleCells.contains(cell) {
                    if cell is FeedTVCell{
                        if homeNewfeeds.count > 0 {
                            let feeddData = homeNewfeeds[indexPath.row]
                            if feeddData.feedType == "Media" || feeddData.feedType == "featuredGoals" || feeddData.feedType == "featuredSkill" || feeddData.feedType == "successStory" || feeddData.feedType == "ambassadorVideo"{
                               // controllerFeedd.playVideo()
                            }else{
                              //  controllerFeedd.stopVideo()
                            }
                        }
                    }
                }
            }*/
        }*/
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UIScreen.main.bounds.height
    }
    
    
    func stopVideoForNotVisible(currentVC:UIViewController) {
        
       // currentVisiblePage = currentVC as? FeedViewController
        
        
    }
    
    
//     func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 100
//    }
    
}


extension UIScrollView {
    var currentPage:Int{
        return Int((self.contentOffset.x+(0.5*self.frame.size.width))/self.frame.width)+1
    }
}

// MARK: - Custom Methods
extension FeedsViewController {
    
    func scrollDisableEnable(isScrollEnable:Bool = true) {
        // horizontalCallBack?(isScrollEnable)
        for view in self.view.subviews {
            if let scrollView = view as? UIScrollView {
                scrollView.isScrollEnabled = isScrollEnable
            }
        }
    }

}

extension FeedsViewController {
    
    
    func showReportOrDeleteAlert(str: String , type: String,index:IndexPath,idFeed:String) {
        UtilityFunctions.showWithCancelAction(alert: Alert.confirm.getLocalised(), message: str , buttonText: "Yes".localized) { [weak self] (value) in
            
            if value {
                
                let isAdminAccount = UserSingleton.shared.isAdminAccount
                
                if (type == "0" && isAdminAccount){
                    self?.deletePost12(indexPath: index, type : type,id: idFeed)
                    //self?.adminDeletePost(reasonEn: ^selectedReason?.en, reasonAr:^selectedReason?.ar)
                    /*  let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                     vc.popUpType = PopType.selectReason
                     vc.cancelReasonType = .feeds
                     vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
                     
                     //                        let reason = selectedReason?._id != nil ? ^selectedReason?._id : text
                     //
                     //                        debugPrint("selected reason ", selectedReason)
                     
                     self?.adminDeletePost(reasonEn: ^selectedReason?.en, reasonAr:^selectedReason?.ar)
                     
                     }
                     
                     self?.presentVC(vc)*/
                    
                } else {
                    
                    self?.deletePost12(indexPath: index, type : type,id: idFeed)
                    
                }
            }
        }
    }
    
    func deletePost12(indexPath : IndexPath? ,type: String,id:String) {
        
        //guard let postId = feed._id else {return}
        self.apiLikeANDDeleteFeedss(router: HomeEndPoint.deletePost(postId: id , type: type))
        
        if type == "0" {
            
            if ^(UserDefaults.standard.object(forKey: "followingOrForYou") as? String) == "following" {
                NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: ["isPostCreated" : true])
            }else{
                NotificationCenter.default.post(name: NSNotification.Name(rawValue:"refreshForYouFeed"), object: nil)
                NotificationCenter.default.post(
                    name: NSNotification.Name("refreshForYouFeed"),
                    object: nil,
                    userInfo: ["myValue": typeFilter]
                )
            }
            
            NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
            
         //   if shouldBackBtnHide {
                //                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "videoDeletedFromFeed"), object: nil, userInfo: ["feedId":feed._id])
               // delegate?.feedViewControllerDeleteFeed(feedId: ^feed._id)
                
               // self.popVC()
           // }
        }
    }
    
    func apiLikeANDDeleteFeedss (router : Router) {
        
        APIManager.shared.request(with: router , completion: {[weak self] (response) in
            guard let _ = self else{return}
            switch response {
                
            case .success(let responses):
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    if router.route == APIConstants.deletePost || router.route == APIConstants.adminDeletePost {
                        Alerts.shared.showOnTop(alert: Alert.success.getLocalised(), message: dict["data"] as? String ?? "", type: .info)
                    }
                    
                }
                break
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    
}

extension FeedsViewController{
    
    func getContentType(urlPath: String, completion:@escaping (String)->()) {
        if let url = URL(string: urlPath) {
            
            var request = URLRequest(url: url)
            request.httpMethod = "HEAD"
            
            let task = URLSession.shared.dataTask(with: request) { _, response, error in
                completion(^response?.mimeType)
            }
           
            task.resume()
        }
    }
    
}


/*class VideoTableViewCell: UITableViewCell {
    
    @IBOutlet weak var videoContainerView: UIView!
    var player: GSPlayer?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func configure(with url: String) {
        // Initialize GSPlayer
        player = GSPlayer()
        guard let playerView = player?.playerView else { return }
        
        playerView.frame = videoContainerView.bounds
        playerView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        videoContainerView.addSubview(playerView)

        if let videoURL = URL(string: url) {
            player?.play(url: videoURL)
        }
    }

    func pauseVideo() {
        player?.pause()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        pauseVideo()
        player?.view.removeFromSuperview() // Remove previous player view
        player = nil // Release player
    }
}*/



/* class VideoListViewController: UITableViewController {

    let videoURLs = [
        "https://www.example.com/video1.mp4",
        "https://www.example.com/video2.mp4",
        "https://www.example.com/video3.mp4"
    ]

    var currentIndexPath: IndexPath?

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UINib(nibName: "VideoTableViewCell", bundle: nil), forCellReuseIdentifier: "VideoTableViewCell")
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return videoURLs.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "VideoTableViewCell", for: indexPath) as? VideoTableViewCell else {
            return UITableViewCell()
        }
        
        cell.configure(with: videoURLs[indexPath.row])
        return cell
    }

    override func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard let visibleIndexPaths = tableView.indexPathsForVisibleRows else { return }

        for indexPath in visibleIndexPaths {
            if let cell = tableView.cellForRow(at: indexPath) as? VideoTableViewCell {
                // Pause any previously playing cell's video
                if let currentIndexPath = currentIndexPath, currentIndexPath != indexPath {
                    if let previousCell = tableView.cellForRow(at: currentIndexPath) as? VideoTableViewCell {
                        previousCell.pauseVideo()
                    }
                }
                // Set current index path
                currentIndexPath = indexPath
            }
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if let currentIndexPath = currentIndexPath,
           let cell = tableView.cellForRow(at: currentIndexPath) as? VideoTableViewCell {
            cell.pauseVideo() // Pause video when leaving the view
        }
    }
}*/


final class FeedVideoManager {

    static let shared = FeedVideoManager()

    // main player (visible)
    let playerView = VideoPlayerView()

    // hidden warmup player
    private let warmupPlayer = VideoPlayerView()

    private var currentURL: URL?

    private init() {

        playerView.backgroundColor = .clear
        playerView.isAutoReplay = true
        playerView.isMuted = false
        playerView.contentMode = .scaleAspectFill
        playerView.clipsToBounds = true

        // warmup player settings
        warmupPlayer.isMuted = true
        warmupPlayer.backgroundColor = .clear
        warmupPlayer.alpha = 0
        warmupPlayer.isHidden = true

        VideoPreloadManager.shared.preloadByteCount = 1 * 1024 * 1024
    }

    // attach visible player
    func attach(to container: UIView) {

        if playerView.superview === container { return }

        playerView.removeFromSuperview()

        container.layoutIfNeeded()

        playerView.frame = container.bounds
        playerView.autoresizingMask = [.flexibleWidth, .flexibleHeight]

        container.addSubview(playerView)
       // addTapGesture()
    }
    
    private func addTapGesture() {

        playerView.gestureRecognizers?.forEach {
            playerView.removeGestureRecognizer($0)
        }

//        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
//        playerView.isUserInteractionEnabled = true
//        playerView.addGestureRecognizer(tap)
    }
    
//    @objc private func handleTap() {
//
//        guard let cell = playerView.superview?.superview as? FeedTVCell else { return }
//
//        if playerView.state == .playing {
//
//            pause()
//            cell.viewPlayIcon.isHidden = false
//
//        } else {
//
//            resume()
//            cell.viewPlayIcon.isHidden = true
//        }
//    }

    // play video
    func play(url: URL) {

        if currentURL == url { return }

        currentURL = url

        playerView.play(for: url)
    }

    func pause() {
        playerView.pause(reason: .userInteraction)
    }

    // warmup next video (no UI involved)
    func warmup(url: URL) {

        warmupPlayer.play(for: url)

        // pause after decoder + buffer ready
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {

            self.warmupPlayer.pause(reason: .hidden)
        }
    }
    
    func resume() {
        playerView.resume()
    }
    
    func reset() {
        playerView.pause(reason: .hidden)
        currentURL = nil
    }
}
