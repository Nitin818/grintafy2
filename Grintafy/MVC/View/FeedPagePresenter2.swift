//
//  FeedPagePresenter2.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 11/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import AVFoundation
import ProgressHUD
import EZSwiftExtensions
import GSPlayer

protocol FeedPagePresenterProtocol2: class {
    func viewDidLoad()
    func fetchNextFeed() -> IndexedFeed2?
    func fetchPreviousFeed() -> IndexedFeed2?
    func updateFeedIndex(fromIndex index: Int)
    func fetchFeeds()
    func updatefetchFeeds(pgNo: Int)
    func setFilterData(filterData:FeedFilterData?)
    
}

class FeedPagePresenter2: FeedPagePresenterProtocol2 {
    fileprivate weak var view: FeedPageView2!
    fileprivate var fetcher: FeedFetchProtocol2
    fileprivate var feeds: [Feeds] = []{
        didSet{
            preLoading()
        }
    }
    fileprivate var currentFeedIndex = 0
    var filterData:FeedFilterData?
    var preloadVideoUrls:[URL] = []
    var preloadImageUrls:[String] = []
    init(view: FeedPageView2, fetcher: FeedFetchProtocol2 = FeedFetcher2()) {
        self.view = view
        self.fetcher = fetcher
    }
    
    func setFilterData(filterData: FeedFilterData?) {
        self.filterData = filterData
        fetcher.updateFilters(filterData: filterData)
        viewDidLoad()
    }
    
    func viewDidLoad() {
        fetcher.delegate = self
        //        configureAudioSession()
        fetchFeeds()
    }
    
    func fetchNextFeed() -> IndexedFeed2? {
        return getFeed(atIndex: currentFeedIndex + 1)
    }
    
    func fetchPreviousFeed() -> IndexedFeed2? {
        return getFeed(atIndex: currentFeedIndex - 1)
    }
    
    func updateFeedIndex(fromIndex index: Int) {
        currentFeedIndex = index
    }
    
    
    fileprivate func configureAudioSession() {
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
    }
    
    func fetchFeeds() {
        currentFeedIndex = 0
        //        view.startLoading()
        fetcher.fetchFeeds()
    }
    
    func updatefetchFeeds(pgNo: Int) {
        //        view.startLoading()
        fetcher.fetchFeeds(pgNo: pgNo)
    }
    
    fileprivate func getFeed(atIndex index: Int) -> IndexedFeed2? {
        
        print("hello \(index) \(feeds.count)")
        guard index >= 0 && index < feeds.count else {
            return nil
        }
        return (feed: feeds[index], index: index)
    }
    
    func preLoading(){
        
//        var videoUrls:[URL] = []
        
        feeds.forEachEnumerated { [weak self] (index, feed) in
            
            let feedFirstImage = feed.activityImage?.first
            
            if let videlurl = URL.init(string:^feedFirstImage?.original),^feedFirstImage?.isVideo,^self?.preloadVideoUrls.contains(videlurl) == false{
                
                self?.getContentType(urlPath: videlurl.absoluteString) { [weak self] type in
                    //todo feed
                    debugPrint("mime type is: \(videlurl) -", type)
                    if (type.contains("video/")){
                        VideoPreloadManager.shared.set(waiting:[videlurl])
                    }
                }
                
                self?.preloadVideoUrls.append(videlurl)

            }

            if let _ = URL.init(string: ^feedFirstImage?.original),!(^feedFirstImage?.isVideo),self?.preloadImageUrls.contains(^feedFirstImage?.original) == false {
                
                ez.topMostVC?.downloadImage(url: ^feedFirstImage?.original, completion: { (image, data, error) in
                    
                })
                
                self?.preloadImageUrls.append(^feedFirstImage?.original)
            }
            
            if (self?.preloadImageUrls.contains(^feedFirstImage?.thumbnail) == false){
                
                ez.topMostVC?.downloadImage(url: ^feedFirstImage?.thumbnail, completion: { (image, data, error) in
                    
                })
                
                self?.preloadImageUrls.append(^feedFirstImage?.thumbnail)
            }
            
            
            
        }
        
        
//        VideoPreloadManager.shared.preloadByteCount = 1024
//        VideoPreloadManager.shared.set(waiting:videoUrls)
        
    }
    
}

//TO DO MANPREET
//    extension FeedPagePresenter2:CachingPlayerItemDelegate{
//        
//        func playerItem(_ playerItem: CachingPlayerItem, didFinishDownloadingData data: Data) {
//            
//            ez.topMostVC?.saveVideoData(data: data, playerItem: playerItem)
//            
//            //        feeds[/playerItem.tag].activityImage?.first?.videoPreloadData = data
//            debugPrint("PreDownloaded----",playerItem.tag)
//            
//        }
//        
//        func playerItem(_ playerItem: CachingPlayerItem, downloadingFailedWith error: Error) {
//            
//            debugPrint("PreDownloaded---- failed")
//            
//        }
//        
//        func playerItem(_ playerItem: CachingPlayerItem, didDownloadBytesSoFar bytesDownloaded: Int, outOf bytesExpected: Int) {
//            debugPrint("predownloading \(bytesDownloaded)/\(bytesExpected)")
//            
//        }
//        
//    }



extension FeedPagePresenter2: FeedFetchDelegate2 {
    func feedFetchService(_ service: FeedFetchProtocol2, didFetchFeeds feeds: [Feeds], withError error: Error?, updatedfeed: Bool?) {
        view.stopLoading()
        if let error = error {
            view.showMessage(error.localizedDescription)
            return
        }
        
        //        let homeTabBar = self.tabBarController as? HomeTabBarViewController
        //        homeTabBar?.redDotFeeds.isHidden = true
       
//        self.feeds = feeds
        self.feeds = feeds
        
//        let dataFeed = self.feeds.filter { $0.feedType == "AcceptChallenge" || $0.feedType == "acceptChallenge" || $0.feedType == "Result"}
//        self.feeds = dataFeed
        
        if !(updatedfeed ?? false) {
            guard let initialFeed = self.feeds.first else {
                view.emptyBattleNoData()
//                view.showMessage("No Availavle Feeds")
                return
            }
            do {
                
                try FileManager.default.removeItem(atPath: ^UIApplication.shared.fmGetDirectoryPathOf(folderName: "FeedVideos").path)
                
            }catch let error{
                
            }
            
            view.presentInitialBattleFeed(initialFeed, count: self.feeds.count)
            view.presentAllBattleFeed(self.feeds, count: self.feeds.count)
        }else{
            view.updatedBattleFeedCount(count: self.feeds.count)
            view.paginationAllBattleFeed(self.feeds, count: self.feeds.count)
        }
    }
}

extension FeedPagePresenter2{
    
    func getContentType(urlPath: String, completion:@escaping (String)->()) {
        if let url = URL(string: urlPath) {
            
            var request = URLRequest(url: url)
            request.httpMethod = "HEAD"
            
            var task = URLSession.shared.dataTask(with: request) { _, response, error in
                completion(^response?.mimeType)
            }
           
            task.resume()
        }
    }
    
}
