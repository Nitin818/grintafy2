//
//  FeedPagePresenter3.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 19/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import AVFoundation
import ProgressHUD
import EZSwiftExtensions
import GSPlayer

protocol FeedPagePresenterProtocol3: class {
    func viewDidLoad(arrDataSource: [Feeds], selectedIndex:Int, pageNo:Int, isComingFromVC:Int,challengeId:String?,categoryId:String?,filterData:FeedFilterData?)
    func fetchNextFeed() -> IndexedFeed3?
    func fetchPreviousFeed() -> IndexedFeed3?
    func updateFeedIndex(fromIndex index: Int)
    func fetchFeeds(arrDataSource: [Feeds], selectedIndex:Int, pageNo:Int, isComingFromVC:Int,challengeId:String?,categoryId:String?,filterData:FeedFilterData?)
    func updatefetchFeeds(pgNo: Int, userId: String?,featuredGoal:Bool?,featuredSkills:Bool?,challengeId:String?,categoryId:String?)
}


class FeedPagePresenter3: FeedPagePresenterProtocol3 {
    

    fileprivate unowned var view: FeedPageView3
    fileprivate var fetcher: FeedFetchProtocol3
    fileprivate var feeds: [Feeds] = []{
        didSet{
            preLoading()
        }
    }
     
    fileprivate var currentFeedIndex = 0
    weak var delegate:FeedPageView3?
    var preloadVideoUrls:[URL] = []
    var preloadImageUrls:[String] = []

    init(view: FeedPageView3, fetcher: FeedFetchProtocol3 = FeedFetcher3()) {
        
        self.view = view
        self.fetcher = fetcher
        self.delegate = view
    }
    
    
    func viewDidLoad(arrDataSource: [Feeds], selectedIndex:Int, pageNo:Int, isComingFromVC:Int,challengeId:String?,categoryId:String?,filterData:FeedFilterData?) {
        
        fetcher.delegate = self
        fetchFeeds(arrDataSource: arrDataSource, selectedIndex:selectedIndex, pageNo:pageNo, isComingFromVC:isComingFromVC, challengeId: challengeId,categoryId:categoryId,filterData:filterData)
        
    }
    
    
    func fetchNextFeed() -> IndexedFeed3? {
        return getFeed(atIndex: currentFeedIndex + 1)
    }
    
    func fetchPreviousFeed() -> IndexedFeed3? {
        return getFeed(atIndex: currentFeedIndex - 1)
    }
    
    func updateFeedIndex(fromIndex index: Int) {
        currentFeedIndex = index
    }
    
    
    fileprivate func configureAudioSession() {
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
    }
    
    func fetchFeeds(arrDataSource: [Feeds], selectedIndex:Int, pageNo:Int, isComingFromVC:Int,challengeId:String?,categoryId:String?,filterData:FeedFilterData?) {
        currentFeedIndex = selectedIndex
        //        view.startLoading()
        fetcher.fetchFeeds(arrDataSource: arrDataSource, selectedIndex:selectedIndex, pageNo:pageNo, isComingFromVC:isComingFromVC, challengeId: challengeId, categoryId: categoryId,filterData:filterData)
    }
    
    func updatefetchFeeds(pgNo: Int, userId: String?,featuredGoal:Bool?,featuredSkills:Bool?,challengeId:String?,categoryId:String?) {
        //        view.startLoading()
        fetcher.fetchFeeds(pgNo: pgNo, userId: userId ?? "",challengeId:challengeId, categoryId: categoryId)
    }
    
    fileprivate func getFeed(atIndex index: Int) -> IndexedFeed3? {
        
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

     //   VideoPreloadManager.shared.set(waiting:preloadVideoUrls)
    }
}

extension FeedPagePresenter3: FeedFetchDelegate3 {

//    func didUpdateChallengeData(challenge: Challenge?) {
//        delegate?.didUpdateChallengeData(challenge: challenge)
//    }
    
    func didUpdateChallengeData(challenge: Challenge?) {
        delegate?.didUpdateChallengeData(challenge: challenge)
    }
    
    func feedFetchService(_ service: FeedFetchProtocol3, didFetchFeeds feeds: [Feeds], withError error: Error?, updatedfeed: Bool?, selectedIndex:Int) {
        
        view.stopLoading()
        
        if let error = error {
            view.showMessage(error.localizedDescription)
            return
        }

        self.feeds = feeds
        
        if !(updatedfeed ?? false) {
            
            if (self.feeds.count != 0) {
                view.presentInitialFeed(self.feeds[selectedIndex], count: self.feeds.count)
            }
            
        }else{
            
            view.updatedFeedCount(count: self.feeds.count)
            
        }
        
        if !(updatedfeed ?? false) {
            
            guard let initialFeed = self.feeds.first else {
                view.emptyNoData()
//                view.showMessage("No Availavle Feeds")
                return
            }
            
            
            
            do {
                
                try FileManager.default.removeItem(atPath: ^UIApplication.shared.fmGetDirectoryPathOf(folderName: "FeedVideos").path)
                
            }catch let error{
                
            }
            
            view.presentInitialFeed(self.feeds[selectedIndex], count: self.feeds.count)
            
            view.presentAllFeed(self.feeds, count: self.feeds.count)
            
        }else{
            
            view.updatedFeedCount(count: self.feeds.count)
            view.paginationAllFeed(self.feeds, count: self.feeds.count)
        }
    }
   
}

extension FeedPagePresenter3{
    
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
