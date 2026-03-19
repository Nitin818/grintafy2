//
//  FeedFollowingPageViewController.swift
//  Grintafy
//
//  Created by Gagandeep Singh on0 09/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//


import Foundation
import UIKit

typealias IndexedFeed2 = (feed: Feeds, index: Int)

protocol FeedPageView2: AnyObject, ProgressIndicatorHUDPresenter {
    func presentInitialBattleFeed(_ feed: Feeds, count: Int)
    func presentAllBattleFeed(_ feed: [Feeds], count: Int)
    func paginationAllBattleFeed(_ feed: [Feeds], count: Int)
    func updatedBattleFeedCount(count: Int)
    func emptyBattleNoData()

}

class FeedFollowingPageViewController: UIPageViewController, FeedPageView2 {
 
    
    
    var currentVisiblePage:FeedViewController?
    fileprivate var presenter: FeedPagePresenterProtocol2!
    var totalFeeds: Int?
    var pageNumber : Int = 1
    var atFirst: Bool = false
    var filterData:FeedFilterData?
    var controllers:[UIViewController] = []
    var delegateFeed: FeedPageVcDelegate?
 
    deinit {
        debugPrint("Deinit ",self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    func updatedBattleFeedCount(count: Int) {
        self.totalFeeds  = count
    }
    
    func updateFilters(filterData:FeedFilterData?){
        
      //  currentVisiblePage?.stopVideo()
        self.filterData = filterData
        pageNumber = 1
        presenter?.setFilterData(filterData: filterData)
        
    }
    
    func presentAllBattleFeed(_ feed: [Feeds], count: Int) {
        self.totalFeeds  = count
    }
    
    func paginationAllBattleFeed(_ feed: [Feeds], count: Int) {
        self.totalFeeds  = count
    }
 
    func presentInitialBattleFeed(_ feed: Feeds, count: Int) {

        self.totalFeeds  = count
        
        redDotFeeds?.isHidden = true
        
        if let firstPage = controllers.first as? FeedViewController{
            
            firstPage.feed = feed
            firstPage.index = 0
            firstPage.pageType = .foryou
            firstPage.initializeFeed()
            
            //this will only work if it first feed is video
            //we called this here because we want to play video for first automatically on load
            //next video play call on scrolling but for first it required manually
            setViewControllers([firstPage], direction: .forward, animated: false, completion: nil)
            stopVideoForNotVisible(currentVC: controllers.first!)
            
          /*  firstPage.feed = feed
            //firstPage.challengeModel?.feed = feed
            firstPage.index = 0
            //firstPage.selectedIndexPath = 0
//            firstPage.pageType = .following
           // firstPage.initialiseDataa()
            
            //this will only work if it first feed is video
            //we called this here because we want to play video for first automatically on load
            //next video play call on scrolling but for first it required manually
            setViewControllers([firstPage], direction: .forward, animated: false, completion: nil)
            stopVideoForNotVisible(currentVC: controllers.first!)*/
        }

    }
    
//    func presentInitialFeed(_ feed: Feeds, count: Int) {
//
//        self.totalFeeds  = count
//
//        redDotFeeds.isHidden = true
//
//        let viewController = FeedViewController.instantiate(feed: feed, andIndex: 0, isPlaying: false, type: .following) as! FeedViewController
//        setViewControllers([viewController], direction: .forward, animated: false, completion: nil)
//    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.dataSource = self
        self.delegate = self
        
        UserDefaults.standard.set("following", forKey: "followingOrForYou")
//        NotificationCenter.default.addObserver(self, selector: #selector(feedCreatedNotification), name: .feedCreatedNotificationKey, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(feedFollowingSelected), name: NSNotification.Name(rawValue: "feedFollowingSelected"), object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        debugPrint("following tab")
    }
    
    
    //MARK: - Function Notification Recieved
    @objc func feedCreatedNotification(_ notification: Notification) {
        
        self.pageNumber = 1
        UserDefaults.standard.set("following", forKey: "followingOrForYou")
        presenter?.fetchFeeds()
    }
    
    @objc func feedFollowingSelected(_ notification: Notification) {
        
        self.pageNumber = 1
        UserDefaults.standard.set("following", forKey: "followingOrForYou")
        presenter = FeedPagePresenter2(view: self)
        presenter?.setFilterData(filterData: self.filterData)
    }
    
    func emptyBattleNoData() {
        
        self.totalFeeds = 0
        let viewController = StoryboardScene.New.feedEmptyViewController.instantiate()
        viewController.type = .feedTab
        setViewControllers([viewController], direction: .forward, animated: false, completion: nil)
    }
}


extension FeedFollowingPageViewController: UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        
        guard let index = controllers.firstIndex(of: viewController), index > 0
        else {return nil}
        print("agfbfgbdf previous")

        if presenter.fetchPreviousFeed()?.index ?? 0 == 0 {
            print("previous")
        }
        guard let indexedFeed = presenter.fetchPreviousFeed() else {
            return nil
        }
        let vc = controllers[index - 1]
        (vc as? FeedViewController)?.feed = indexedFeed.feed
        (vc as? FeedViewController)?.index = indexedFeed.index
        (vc as? FeedViewController)?.pageType = .foryou
        (vc as? FeedViewController)?.initializeFeed()
        
        if (index <= 1) {
            let lastRemoved = controllers.removeLast()
            controllers.insert(lastRemoved, at: 0)
        }
        
        
        
        
        
  
       /* guard let index = controllers.firstIndex(of: viewController), index > 0
        else {return nil}

        guard let indexedFeed = presenter.fetchPreviousFeed() else {
            return nil
        }

        guard let vc = controllers[index - 1] as? FeedViewController else {return nil}
        vc.feed = indexedFeed.feed
        
      //  firstPage.feed = feed
        vc.challengeModel?.feed = indexedFeed.feed
        vc.index = indexedFeed.index
        //firstPage.selectedIndexPath = 0
//            firstPage.pageType = .following
        vc.initialiseDataa()
        
        
//        vc.index = indexedFeed.index
//        vc.pageType = .following
//        vc.initializeFeed()
        
        if (index <= 1){
            
            let lastRemoved = controllers.removeLast()
            controllers.insert(lastRemoved, at: 0)
        }*/
        
        
        return vc
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        guard let index = controllers.firstIndex(of: viewController), index < controllers.count - 1
                
        else {return nil}
        
        if presenter.fetchNextFeed()?.index ?? 0 == (self.totalFeeds ?? 0)-1 {
            self.pageNumber += 1
            presenter.updatefetchFeeds(pgNo: self.pageNumber)
            UserDefaults.standard.setValue(true, forKey: "contollerCountt1")
            UserDefaults.standard.synchronize()
            //contollerCountt = true
        }
        
        guard let indexedFeed = presenter.fetchNextFeed() else {
            return nil
        }
        
//        UserDefaults.standard.removeObject(forKey: "contollerCountt1")
//        UserDefaults.standard.synchronize()
        
        let vc = controllers[index + 1]
       // self.goToNextPage()
        debugPrint("Initialized Feed Calling",vc)
        (vc as? FeedViewController)?.feed = indexedFeed.feed
        (vc as? FeedViewController)?.index = indexedFeed.index
        (vc as? FeedViewController)?.pageType = .foryou
        (vc as? FeedViewController)?.initializeFeed()
        
//       if contollerCountt == false{
//            if (index >= controllers.count - 3){
//                contollerCountt = true
//                let firstRemoved = controllers.removeFirst()
//                controllers.append(firstRemoved)
//            }
//        }
//        else{
        
//            if (index >= controllers.count - 2){
//                contollerCountt = true
//                let firstRemoved = controllers.removeFirst()
//                controllers.append(firstRemoved)
          //  }
            
       // }
        
        if index == 8 {
            let firstRemoved = controllers.removeFirst()
            controllers.append(firstRemoved)
        }
        
//        if (index != 0){
//            let firstRemoved = controllers.removeFirst()
//            controllers.append(firstRemoved)
//        }
        
        return vc

       /* guard let index = controllers.firstIndex(of: viewController), index < controllers.count - 1
                
        else {return nil}
        
        if presenter.fetchNextFeed()?.index ?? 0 == (self.totalFeeds ?? 0)-3 {
            self.pageNumber += 1
            presenter.updatefetchFeeds(pgNo: self.pageNumber)
        }

        guard let indexedFeed = presenter.fetchNextFeed() else {
            return nil
        }

        guard let vc = controllers[index + 1] as? FeedViewController else {return nil}
        
        vc.feed = indexedFeed.feed
        vc.challengeModel?.feed = indexedFeed.feed
        vc.index = indexedFeed.index
        vc.initialiseDataa()
      //  vc.selectedIndexPath = Int(indexedFeed.index)
       // vc.index = indexedFeed.index
      //  vc.pageType = .following
    //    vc.initializeFeed()
        
        if (index >= controllers.count - 2){
            
            let firstRemoved = controllers.removeFirst()
            
            controllers.append(firstRemoved)
            
        }
        
        return vc*/
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        
        
        
        guard completed else { return }
        
//        NotificationCenter.default.post(name: NSNotification.Name("page_changed"), object: nil)

        if
            let currentVC = pageViewController.viewControllers?.first as? FeedViewController,
            let previous = previousViewControllers.first as? FeedViewController
        {
            
           // self.goToNextPage()
            
          /*  let contollerCountt1 = UserDefaults.standard.value(forKey: "contollerCountt1") as? Bool
            
            if contollerCountt1 == true{
                if let indexedFeed = presenter.fetchNextFeed() {
                   // contollerCountt = false
//                    UserDefaults.standard.removeObject(forKey: "contollerCountt1")
//                    UserDefaults.standard.synchronize()
                    let vc = controllers[9]
                    (vc as? FeedViewController)?.feed = indexedFeed.feed
                    (vc as? FeedViewController)?.index = indexedFeed.index
                    (vc as? FeedViewController)?.pageType = .foryou
                    (vc as? FeedViewController)?.initializeFeed()
                    if let nextPage = dataSource?.pageViewController(self, viewControllerAfter: vc) {
                        setViewControllers([nextPage], direction: .forward, animated: true)
                    }
                }
            }*/
            
            handleThumbnail(feed: currentVC.feed, vc: currentVC)
            stopVideoForNotVisible(currentVC: currentVC)
            if currentVC.feed.feedType != "survey" &&  currentVC.feed.feedType != "quiz" && currentVC.feed.feedType != "clubNews" &&  currentVC.feed.feedType != "clubStanding" {
                apiViewFeed(feed: currentVC.feed)
            }
            
            if currentVC.feed.feedType == "survey" {
                apiDontShowSurvey(feed: currentVC.feed, feedType: "Survey")
            }
            
            if currentVC.feed.feedType == "quiz" {
                apiDontShowSurvey(feed: currentVC.feed, feedType: "Quiz")
            }
            
            if currentVC.feed.feedType == "clubNews" {
                apiViewClubNewsFeed(feed: currentVC.feed)
            }
            
            
            previousViewControllers.forEach({ vc in
                (vc as? FeedViewController)?.handleDelayTimerInvalidate()
            })
            
            pageViewController.viewControllers?.forEach({ vc in
                (vc as? FeedViewController)?.handleDelayTimerInvalidate()
            })
            
            if currentVC.feed.feedType == "acceptChallenge" ||  currentVC.feed.feedType == "Result" {
                currentVC.handleDelayTimerChallenge()
            }
         
            
            currentVC.delegate = self
            currentVC.horizontalCallBack = { [weak self] isScrollEn in
                self?.scrollDisableEnable(isScrollEnable: isScrollEn)
            }
            
            if self.atFirst && currentVC.index == 0 {
                self.pageNumber = 1
                UserDefaults.standard.set("following", forKey: "followingOrForYou")
                presenter?.fetchFeeds()
            }else {
                self.atFirst = false
            }
            self.atFirst = currentVC.index == 0 ? true : false
            presenter.updateFeedIndex(fromIndex: currentVC.index)
        }
        
      /*  if
            let currentVC = pageViewController.viewControllers?.first as? FeedViewController,
            let previousViewController = previousViewControllers.first as? FeedViewController
        {
            
            stopVideoForNotVisible(currentVC: currentVC)
            
            if self.atFirst && currentVC.index == 0 {
                self.pageNumber = 1

                UserDefaults.standard.set("following", forKey: "followingOrForYou")
                presenter?.fetchFeeds()
            }else {
                self.atFirst = false
            }
            self.atFirst = currentVC.index == 0 ? true : false
            presenter?.updateFeedIndex(fromIndex: currentVC.index)
        }*/
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, willTransitionTo pendingViewControllers: [UIViewController]){
        print("akqqq \(pageViewController.index)")
//        NotificationCenter.default.post(name: NSNotification.Name("page_changed"), object: nil)
    }
    
}


extension FeedFollowingPageViewController{
    
    
    func handleThumbnail(feed:Feeds?,vc:FeedViewController?) {
       switch (^feed?.feedType) {
            
        case "Challenge" ,"challenge","featuredGoals","featuredSkill","successStory","ambassadorVideo":
            vc?.handleThumbnailBeforeVideo()
       
        default:
            break
        }
    }
    
    func stopVideoForNotVisible(currentVC:UIViewController) {
        
        currentVisiblePage = currentVC as? FeedViewController
        
        controllers.forEach { vc in
            if (vc != currentVC){
                (vc as? FeedViewController)?.stopVideo()
            }else {
                (vc as? FeedViewController)?.playVideo()
                (vc as? FeedViewController)?.incrementViewsCount()
                (vc as? FeedViewController)?.updateProfileSwipeData()
            }
        }
        
    }
    
}

extension FeedFollowingPageViewController {
    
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
    
    func apiViewClubNewsFeed (feed: Feeds) {
       
        
        APIManager.shared.request(with: HomeEndPoint.viewClubNewsFeed(clubNewsId: feed._id) , completion: {  (response) in
            
            switch response {
                
            case .success(_):
                print("success")
                
            case.failure(let str, _):
                print(^str)
            }
            }, loader: false)
        
    }
    
    func apiDontShowSurvey(feed: Feeds,feedType:String) {
        
        let router = DiscoverPlayerEndPoint.dontShowSurvey(surveyId: feed._id,feedType: feedType)
        
        APIManager.shared.request(with: router , completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
              break
                
            case.failure(let str, let msg): break
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
    }
}

// MARK: - Custom Methods
extension FeedFollowingPageViewController {
    
    func scrollDisableEnable(isScrollEnable:Bool = true) {
      //  horizontalCallBack?(isScrollEnable)
        for view in self.view.subviews {
            if let scrollView = view as? UIScrollView {
                scrollView.isScrollEnabled = isScrollEnable
            }
        }
    }

}

// MARK: - Custom Methods
extension FeedFollowingPageViewController:FeedViewControllerDelegate {
    func feedViewControllerDeleteFeed(feedId: String) {
        
    }
    
    func feedViewControllerLikeFeed(feedId: String, liked: Bool) {
        
    }
    
    
    func voteCoinUpdate() {
        delegateFeed?.voteCoinUpdate()
    }
    
}
