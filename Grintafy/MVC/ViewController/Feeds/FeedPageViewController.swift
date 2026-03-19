//
//  FeedPageViewController.swift
//  StreamLabsAssignment
//
//  Created by Jude on 16/02/2019.
//  Copyright © 2019 streamlabs. All rights reserved.
//

import Foundation
import UIKit


typealias IndexedFeed = (feed: Feeds, index: Int)

protocol FeedPageView: AnyObject, ProgressIndicatorHUDPresenter {
    func presentInitialFeed(_ feed: Feeds, count: Int)
    func presentAllFeed(_ feed: [Feeds], count: Int)
    func paginationAllFeed(_ feed: [Feeds], count: Int)
    func updatedFeedCount(count: Int)
    func emptyNoData()
}

class FeedPageViewController: UIPageViewController, FeedPageView, UIGestureRecognizerDelegate, UIScrollViewDelegate {
    
    var currentVisiblePage:FeedViewController?
    fileprivate var presenter: FeedPagePresenterProtocol!
    var totalFeeds: Int?
    var pageNumber : Int = 1
    var atFirst: Bool = false
    var filterData:FeedFilterData?
    var controllers:[UIViewController] = []
    var horizontalCallBack: ((Bool)->Void)?
    var delegateFeed: FeedPageVcDelegate?
    var contollerCountt : Bool = false
    
    deinit {
        debugPrint("Deinit ",self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    func updatedFeedCount(count: Int) {
                
        self.totalFeeds  = count
    }
    
    func updateFilters(filterData:FeedFilterData?){
        
        currentVisiblePage?.stopVideo()
        self.filterData = filterData
        pageNumber = 1
        presenter?.setFilterData(filterData: filterData)
    }
    
    func presentAllFeed(_ feed: [Feeds], count: Int) {
        self.totalFeeds  = count

    }
    
    func paginationAllFeed(_ feed: [Feeds], count: Int) {
        self.totalFeeds  = count

    }
    
    func presentInitialFeed(_ feed: Feeds, count: Int) {


//        redDotFeeds?.isHidden = true

        //for first present page
        if feed.feedType != "survey" &&  feed.feedType != "quiz"  && feed.feedType != "clubNews" &&  feed.feedType != "clubStanding" {
            //apiViewFeed(feed: feed)
        }
        controllers.forEach({ vc in
            (vc as? FeedViewController)?.handleDelayTimerInvalidate()
        })
        
        
        if let firstPage = controllers.first as? FeedViewController {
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
            NotificationCenter.default.post(name: Notification.Name("NotificationAutoTutorialIdentifier"), object: nil)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        //todo feed for testing preload
//        if enableDummyUrls{
//            VideoPreloadManager.shared.preloadByteCount = 1024
//            var urls:[URL] = []
//            arrayOfDummyUrls.forEach { url in
//                urls.append(URL(string: url)!)
//            }
//            VideoPreloadManager.shared.set(waiting: urls)
//        }
        //***********************************

        self.dataSource = self
        self.delegate = self
        
        let scrollView = view.subviews.filter { $0 is UIScrollView }.first as! UIScrollView
        scrollView.delegate = self
        
        //        UserDefaults.standard.set("following", forKey: "followingOrForYou")
        UserDefaults.standard.set("foryou", forKey: "followingOrForYou")
        
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived2), name: NSNotification.Name(rawValue: "refreshForYouFeed"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: NSNotification.Name(rawValue: "feedForYouSelected"), object: nil)
        
    }

    
    //MARK: - Function Notification Recieved
    @objc func notificationReceived(_ notification: Notification) {
        print("bk-")
        
        self.pageNumber = 1
        UserDefaults.standard.set("foryou", forKey: "followingOrForYou")
        presenter = FeedPagePresenter(view: self)
        presenter.setFilterData(filterData: self.filterData)

    }
    
//    @objc func notificationReceived2(_ notification: Notification) {
//        print("bk-")
    @objc func notificationReceived2(_ notification: Notification) {
        print("bk- notification received")

        if let userInfo = notification.userInfo,
           let value = userInfo["myValue"] as? String {
            print("Received value:", value)
            self.pageNumber = 1
            UserDefaults.standard.set("foryou", forKey: "followingOrForYou")
            presenter.fetchFeeds(type: value)
        }
    }
    
    func emptyNoData() {
        
        self.totalFeeds = 0
        let viewController = StoryboardScene.New.feedEmptyViewController.instantiate()
        viewController.type = .feedTab
        setViewControllers([viewController], direction: .forward, animated: false, completion: nil)
    }
    
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
      // print("nitin")
//        let contollerCountt1 = UserDefaults.standard.value(forKey: "contollerCountt1") as? Bool
//          if contollerCountt1 == true{
//              if let indexedFeed = presenter.fetchNextFeed() {
//                 // contollerCountt = false
////                    UserDefaults.standard.removeObject(forKey: "contollerCountt1")
////                    UserDefaults.standard.synchronize()
//                  let vc = controllers[9]
//                  (vc as? FeedViewController)?.feed = indexedFeed.feed
//                  (vc as? FeedViewController)?.index = indexedFeed.index
//                  (vc as? FeedViewController)?.pageType = .foryou
//                  (vc as? FeedViewController)?.initializeFeed()
//                  if let nextPage = dataSource?.pageViewController(self, viewControllerAfter: vc) {
//                      setViewControllers([nextPage], direction: .forward, animated: true)
//                  }
//              }
//          }
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
      //  print("nitin")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
            let contollerCountt1 = UserDefaults.standard.value(forKey: "contollerCountt1") as? Bool
              /*if contollerCountt1 == true{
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
        }
        
        
        
    }
    
}

// MARK: - Custom Methods
extension FeedPageViewController:FeedViewControllerDelegate {
    func feedViewControllerDeleteFeed(feedId: String) {
        
    }
    
    func feedViewControllerLikeFeed(feedId: String, liked: Bool) {
        
    }
    
    
    func voteCoinUpdate() {
        delegateFeed?.voteCoinUpdate()
    }
    
}

// MARK: - Custom Methods
extension FeedPageViewController {
    
    func scrollDisableEnable(isScrollEnable:Bool = true) {
        horizontalCallBack?(isScrollEnable)
        for view in self.view.subviews {
            if let scrollView = view as? UIScrollView {
                scrollView.isScrollEnabled = isScrollEnable
            }
        }
    }

}


extension FeedPageViewController: UIPageViewControllerDataSource, UIPageViewControllerDelegate {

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
        
        
        return vc
//        return FeedViewController.instantiate(feed: indexedFeed.feed, andIndex: indexedFeed.index, type: .foryou)
    }

    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {

        guard let index = controllers.firstIndex(of: viewController), index < controllers.count - 1
                
        else {return nil}
        
        if presenter.fetchNextFeed()?.index ?? 0 == (self.totalFeeds ?? 0)-1 {
            self.pageNumber += 1
            presenter.updatefetchFeeds(pgNo: self.pageNumber, type: "videos")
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
                UserDefaults.standard.set("foryou", forKey: "followingOrForYou")
                presenter.fetchFeeds(type: "videos")
            }else {
                self.atFirst = false
            }
            self.atFirst = currentVC.index == 0 ? true : false
            presenter.updateFeedIndex(fromIndex: currentVC.index)
        }
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, willTransitionTo pendingViewControllers: [UIViewController]){
        
//        NotificationCenter.default.post(name: NSNotification.Name("page_changed"), object: nil)
    }
    
}

extension FeedPageViewController{
    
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

extension FeedPageViewController {
    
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

extension UIPageViewController {
    func goToNextPage(animated: Bool = true, completion: ((Bool) -> Void)? = nil) {
        if let currentViewController = viewControllers?[0] {
            if let nextPage = dataSource?.pageViewController(self, viewControllerAfter: currentViewController) {
                setViewControllers([nextPage], direction: .forward, animated: animated, completion: completion)
            }
        }
    }
}
