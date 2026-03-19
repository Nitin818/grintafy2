//
//  ItemsPageViewController.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 19/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//
// FeedsVC -> container -> segmentVC -> pageVC -> feedVC -> uiview -> collectionview

import UIKit

typealias IndexedFeed3 = (feed: Feeds, index: Int)

protocol FeedPageView3: AnyObject, ProgressIndicatorHUDPresenter {
    
    func presentInitialFeed(_ feed: Feeds, count: Int)
    func updatedFeedCount(count: Int)
    func emptyNoData()
    func presentAllFeed(_ feed: [Feeds], count: Int)
    func paginationAllFeed(_ feed: [Feeds], count: Int)
    func didUpdateChallengeData(challenge:Challenge?)
}

class ItemsPageViewController: UIPageViewController, FeedPageView3 {
    func presentAllFeed(_ feed: [Feeds], count: Int) {
        
    }
    
    func paginationAllFeed(_ feed: [Feeds], count: Int) {
        
    }
    
    
    var controllers:[UIViewController] = []
    var currentVisiblePage:FeedViewController?
    func didUpdateChallengeData(challenge: Challenge?) {
        self.challengeData = challenge
        
        self.viewControllers?.forEachEnumerated({ [weak self] offset, element in
            (element as? FeedViewController)?.isTDCChallengePosts = ^self?.challengeData?.type == "grintafy"
        })
    }
    
    fileprivate var presenter: FeedPagePresenterProtocol3!
    var totalFeeds: Int?
    var pageNumber : Int = 1
    var arrDataSource  = [Feeds]()
    var selectedIndex:Int = 0
    var isComingFromVC:Int? = 4
    var userId : String? = ""
    var isFeaturedGoal:Bool?
    var isFeaturedSkill:Bool?
    var challengeId:String?
    var categoryId:String?
    var challengeData:Challenge?
    var comeFrom: Comefrom?
    var screen: String?
    
    deinit {
        debugPrint("Deinit ",self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    private var isFromChallenge:Bool?{
        return challengeId != nil && categoryId == nil
    }
    private var isFromChallengeCategorySubmissions:Bool?{
        return challengeId != nil && categoryId != nil
    }
    
    func updatedFeedCount(count: Int) {
        self.totalFeeds  = count
    }
    
    
    func intantiateReuseFeedControllersForPaging(){
        
        let vc = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        controllers.append(vc)
        
        let vc1 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        controllers.append(vc1)
        
        let vc2 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        controllers.append(vc2)
        
        let vc3 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        controllers.append(vc3)
        
        let vc4 = FeedViewController.instantiate(feed: Feeds(), andIndex: 0, isPlaying: false, type: .foryou) as! FeedViewController
        controllers.append(vc4)
    }
    
    func presentInitialFeed(_ feed: Feeds, count: Int) {
        
        self.totalFeeds  = count
              
        if let firstPage = controllers[2] as? FeedViewController {
            firstPage.comeFrom = comeFrom
            firstPage.screen = screen
            firstPage.feed = feed
            firstPage.index = selectedIndex
            firstPage.pageType = .foryou
            firstPage.isFromChallenge = ^self.isFromChallenge
            firstPage.isFromChallengeCategorySubmissions = ^self.isFromChallengeCategorySubmissions
            firstPage.isTDCChallengePosts = ^challengeData?.type == "grintafy"
            firstPage.initializeFeed()
            
            //this will only work if it first feed is video
            //we called this here because we want to play video for first automatically on load
            //next video play call on scrolling but for first it required manually
            setViewControllers([firstPage], direction: .forward, animated: false, completion: nil)
            stopVideoForNotVisible(currentVC: firstPage)
            
        }

    }
    
//    func presentInitialFeed(_ feed: Feeds, count: Int) {
//
//        self.totalFeeds  = count
//
//        let viewController = FeedViewController.instantiate(feed: feed, andIndex: selectedIndex, isPlaying: true, type: .items,isFromChallenge: ^isFromChallenge,isFromChallengeCategorySubmissions: ^isFromChallengeCategorySubmissions) as! FeedViewController
//        viewController.isTDCChallengePosts = ^challengeData?.type == "grintafy"
//        setViewControllers([viewController], direction: .forward, animated: false, completion: nil)
//    }
    
    func emptyNoData() {
        
        self.totalFeeds = 0
        let viewController = StoryboardScene.New.feedEmptyViewController.instantiate()
        viewController.type = ENUM_FEED_TYPES(rawValue: ^FeedFetcher3.currentSelectedChallengeData?.type) ?? .saff
        setViewControllers([viewController], direction: .forward, animated: false, completion: nil)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.dataSource = self
        self.delegate = self
        
        intantiateReuseFeedControllersForPaging()
        
        presenter = FeedPagePresenter3(view: self)
        
        presenter.viewDidLoad(arrDataSource: self.arrDataSource, selectedIndex:selectedIndex, pageNo:pageNumber, isComingFromVC: isComingFromVC ?? 4,challengeId:self.challengeId,categoryId: self.categoryId, filterData: nil)
        
        if (challengeId != nil){
            NotificationCenter.default.addObserver(self, selector: #selector(didRecieveFilters(notification:)), name: NSNotification.Name(rawValue: "SET_CHALLENGE_FILTERS"), object: nil)
        }
    }
    
    @objc func didRecieveFilters(notification:Notification){
        
        if (notification.userInfo as? [String:Any?]) != nil{
            
            pageNumber = 1
            presenter.viewDidLoad(arrDataSource: self.arrDataSource, selectedIndex:selectedIndex, pageNo:pageNumber, isComingFromVC: isComingFromVC ?? 4,challengeId:self.challengeId,categoryId: self.categoryId, filterData: notification.userInfo?["filterData"] as? FeedFilterData)
        }
        
    }
    
}


extension ItemsPageViewController: UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
  
        guard let index = controllers.firstIndex(of: viewController), index > 0
        else {return nil}

        guard let indexedFeed = presenter.fetchPreviousFeed() else {
            return nil
        }

        guard let vc = controllers[index - 1] as? FeedViewController else {return nil}
        (vc).comeFrom = comeFrom
        (vc).screen = screen
        (vc).feed = indexedFeed.feed
        (vc).index = indexedFeed.index
        (vc).pageType = .foryou
        (vc).isFromChallenge = ^self.isFromChallenge
        (vc).isFromChallengeCategorySubmissions = ^self.isFromChallengeCategorySubmissions
        (vc).isTDCChallengePosts = ^challengeData?.type == "grintafy"
        (vc).initializeFeed()
        
        if (index <= 1){
            
            let lastRemoved = controllers.removeLast()
            controllers.insert(lastRemoved, at: 0)
        }
        
        
        return vc
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {

        guard let index = controllers.firstIndex(of: viewController), index < controllers.count - 1
                
        else {return nil}
        
        if presenter.fetchNextFeed()?.index ?? 0 == (self.totalFeeds ?? 0)-3 {
            
            self.pageNumber += 1
            presenter.updatefetchFeeds(pgNo: self.pageNumber, userId: self.userId ?? "", featuredGoal: isFeaturedGoal, featuredSkills: isFeaturedSkill, challengeId: challengeId,categoryId: self.categoryId)
            
        }

        guard let indexedFeed = presenter.fetchNextFeed() else {
            return nil
        }

        guard let vc = controllers[index + 1] as? FeedViewController else { return nil}
        
        debugPrint("Initialized Feed Calling",vc)
        (vc).comeFrom = comeFrom
        (vc).screen = screen
        (vc).feed = indexedFeed.feed
        (vc).index = indexedFeed.index
        (vc).pageType = .foryou
        (vc).isFromChallenge = ^self.isFromChallenge
        (vc).isFromChallengeCategorySubmissions = ^self.isFromChallengeCategorySubmissions
        (vc).isTDCChallengePosts = ^challengeData?.type == "grintafy"
      //  (vc).isControllerInitialized = true
        (vc).initializeFeed()
            
        
        if (index >= controllers.count - 2){
            let firstRemoved = controllers.removeFirst()
            controllers.append(firstRemoved)
            
        }
        
        return vc
    }

    
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        
        guard completed else { return }
        
        if
            let currentVC = pageViewController.viewControllers?.first as? FeedViewController,
            let _ = previousViewControllers.first as? FeedViewController
        {
            stopVideoForNotVisible(currentVC: currentVC)
            
            presenter.updateFeedIndex(fromIndex: currentVC.index)
        }
    }
}

extension ItemsPageViewController{
    
    func stopVideoForNotVisible(currentVC:UIViewController) {
        
        currentVisiblePage = currentVC as? FeedViewController
        controllers.forEach { vc in
            if (vc != currentVC){
                (vc as? FeedViewController)?.stopVideo()
            }else{
                if  (vc as? FeedViewController)?.feed.feedType == "Media" {
                    (vc as? FeedViewController)?.viewSingleUser.isHidden = false
                    (vc as? FeedViewController)?.viewMediaParent.isHidden = false
                }
                (vc as? FeedViewController)?.playVideo()
                (vc as? FeedViewController)?.incrementViewsCount()
//                (vc as? FeedViewController)?.updateProfileSwipeData()
            }
        }
        
    }
    
}
