//
//  FeedPagePresenter.swift
//  StreamLabsAssignment
//
//  Created by on Jude on 16/02/2019.
//  Copyright © 2019 streamlabs. All rights reserved.
//

import Foundation
import AVFoundation
import ProgressHUD
import SDWebImage
import EZSwiftExtensions
import GSPlayer

protocol FeedPagePresenterProtocol: AnyObject {
    func viewDidLoad(type:String)
    func fetchNextFeed() -> IndexedFeed?
    func fetchPreviousFeed() -> IndexedFeed?
    func updateFeedIndex(fromIndex index: Int)
    func fetchFeeds(type:String)
    func updatefetchFeeds(pgNo: Int,type:String)
    func setFilterData(filterData:FeedFilterData?)
}

class FeedPagePresenter: FeedPagePresenterProtocol {
    fileprivate weak var view: FeedPageView!
    fileprivate var fetcher: FeedFetchProtocol
    fileprivate var oldFeedCount:Int = 0
    fileprivate var feeds: [Feeds] = [] {
        didSet{
            
            oldFeedCount = oldValue.count
          //  preLoading()
        }
    }
    
    
    var arrayFeedM3u8 = ["https://d15c6qpp3ad7xn.cloudfront.net/a0064310-16e8-4ccd-8dc6-41ed9046f8bc/hls/1727347428956ilSo3.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/3a6e9346-f8a6-4a2b-8821-80c39a277780/hls/1727352634525cG0jo.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/1d591cb6-e4ae-4e57-b60b-596aa1f3e005/hls/172729492436782PP2.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/ffeaa5ba-d6ed-4e23-87eb-2ee527696739/hls/17273234443358tSdL.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/11f6505a-5244-46b3-aa8e-7ded15f699e2/hls/1727348116072dRHAf.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/1e90f649-dc5e-4bae-9ca5-c0b2ef8527df/hls/1727262387597LGFmR.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/dacd8ed3-d4a8-4241-946f-e91b81006702/hls/1727290558652OAOAZ.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/d2bfe20f-98f0-4154-862b-884a18b84f4e/hls/1727272919754O31em.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/25e3e447-afd2-4bcd-88e4-eed8abbe5dbb/hls/1727347340594drqc5.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/15c4d898-95ae-4335-a77e-688235884142/hls/1727262741903XztO5.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/a850b184-c6ff-4fd0-ab50-196ae8ec8ab5/hls/1727296254209FbyXY.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/6f4454a8-ab58-4a60-9d96-c5299e909325/hls/1727299060996kzugl.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/7bb719cb-9d54-44be-8326-ab87e2e9148b/hls/1727283099819ffYOe.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/31d31d1b-ddf9-428b-a190-2cbcf074e7d5/hls/1727335683226PfPK0.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/7adcc272-5920-4248-896e-eaaa2214ad50/hls/1727288915029Mv8YA.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/ec305e9a-a9b7-46d9-ad58-1c13038c2fd7/hls/17272645291187mTuN.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/e820c4c6-7083-49b5-948d-f9a86d9069f4/hls/1727293862025JSPyJ.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/8a04daae-c492-4c57-af72-6bf9987e7566/hls/1727318475040rvbKF.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/4a592bcd-def5-42f3-bee0-c66d57009b5d/hls/1727284712091bDWmT.m3u8","https://d15c6qpp3ad7xn.cloudfront.net/b489599f-acee-4089-9851-49f035fd642d/hls/1727296201904WR5xK.m3u8"]
    
    var preloaded: Set<String> = []
    var filterData:FeedFilterData?
    fileprivate var currentFeedIndex = 0
    var preloadVideoUrls:[URL] = []
    var preloadImageUrls:[String] = []

    init(view: FeedPageView, fetcher: FeedFetchProtocol = FeedFetcher()) {
        self.view = view
        self.fetcher = fetcher
    }
    
    func viewDidLoad(type:String) {
        fetcher.delegate = self
        //        configureAudioSession()
        fetchFeeds(type: type)
    }
    
    func setFilterData(filterData: FeedFilterData?) {
        
        self.filterData = filterData
        fetcher.updateFilters(filterData: filterData)
        fetchFeeds(type: "")
    }
    
    func fetchNextFeed() -> IndexedFeed? {
        UserDefaults.standard.set(false, forKey: "ifFirstTimeFetchingFollowingFeed")
        
        return getFeed(atIndex: currentFeedIndex + 1)
        
    }
    
    func fetchPreviousFeed() -> IndexedFeed? {
        return getFeed(atIndex: currentFeedIndex - 1)
    }
    
    func updateFeedIndex(fromIndex index: Int) {
        currentFeedIndex = index
    }
    
    
    fileprivate func configureAudioSession() {
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
    }
    
    func fetchFeeds(type:String) {
        //        view.startLoading()
        currentFeedIndex = 0
        fetcher.fetchFeeds(type:type)
    }
    
    func updatefetchFeeds(pgNo: Int,type:String) {
        //        view.startLoading()
        fetcher.fetchFeeds(pgNo: pgNo,type: type)
    }
    
    fileprivate func getFeed(atIndex index: Int) -> IndexedFeed? {
        guard index >= 0 && index < feeds.count else {
            return nil
        }
        return (feed: feeds[index], index: index)
    }
    
    //TO DO MANPREET
    func preLoading(){
//        VideoPreloadManager.shared.preloadByteCount = 2024*2024
//        
//        arrayFeedM3u8.forEachEnumerated { [weak self] (index, feedUrl) in
//            if let url = URL(string: feedUrl) {
//                VideoPreloadManager.shared.set(waiting:[url])
//            }
//        }
//        
        feeds.forEachEnumerated { [weak self] (index, feed) in
            
            let feedFirstImage = feed.activityImage?.first
            
    
            if let videlurl = URL.init(string:^feedFirstImage?.original),^feedFirstImage?.isVideo,^self?.preloadVideoUrls.contains(videlurl) == false{
                
                self?.getContentType(urlPath: videlurl.absoluteString) { [weak self] (type) in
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
        print(preloadVideoUrls)
       // VideoPreloadManager.shared.set(waiting:preloadVideoUrls)
    }
    //TO DO MANPREET
    
    //   TO DO NITIN

func preloadInitialVideos() {

    VideoPreloadManager.shared.preloadByteCount = 1 * 1024 * 1024

    var urls:[URL] = []

    let preloadLimit = min(3, feeds.count)

    for i in 0..<preloadLimit {

        guard let media = feeds[i].activityImage?.first,
              media.isVideo,
              let url = URL(string: media.original ?? "") else { continue }

        if !preloaded.contains(url.absoluteString) {
            urls.append(url)
            preloaded.insert(url.absoluteString)
        }
    }

    VideoPreloadManager.shared.set(waiting: urls)
}
}

//TO DO MANPREET
//extension FeedPagePresenter:CachingPlayerItemDelegate{
//    
//    func playerItem(_ playerItem: CachingPlayerItem, didFinishDownloadingData data: Data) {
//        
//        ez.topMostVC?.saveVideoData(data: data, playerItem: playerItem)
//        
//        //        feeds[/playerItem.tag].activityImage?.first?.videoPreloadData = data
//        debugPrint("PreDownloaded----",playerItem.tag)
//        
//    }
//    
//    func playerItem(_ playerItem: CachingPlayerItem, downloadingFailedWith error: Error) {
//        
//        debugPrint("PreDownloaded---- failed")
//        
//    }
//    
//    func playerItem(_ playerItem: CachingPlayerItem, didDownloadBytesSoFar bytesDownloaded: Int, outOf bytesExpected: Int) {
//        debugPrint("predownloading \(bytesDownloaded)/\(bytesExpected)")
//        
//    }
//    
//}
//TO DO MANPREET



extension FeedPagePresenter: FeedFetchDelegate {
    
    func feedFetchService(_ service: FeedFetchProtocol, didFetchFeeds feeds: [Feeds], withError error: Error?, updatedfeed: Bool?) {
        
        view.stopLoading()
        
        if let error = error {
            
            view.showMessage(error.localizedDescription)
            return
            
        }
        
        //        let homeTabBar = self.tabBarController as? HomeTabBarViewController
        //        homeTabBar?.redDotFeeds.isHidden = true
        
        self.feeds = feeds
        
        
        
        
        if !(updatedfeed ?? false) {
            
            guard let initialFeed = self.feeds.first else {
                view.emptyNoData()
//                view.showMessage("No Availavle Feeds")
                return
            }
            do {
                
                
                try FileManager.default.removeItem(atPath: ^UIApplication.shared.fmGetDirectoryPathOf(folderName: "FeedVideos").path)
            }catch _{
                
            }
            
            preloadInitialVideos()
                       
            view.presentInitialFeed(initialFeed, count: self.feeds.count)
            view.presentAllFeed(self.feeds, count: self.feeds.count)
            
        }else{
            
//            view.updatedFeedCount(count: self.feeds.count)
//            view.paginationAllFeed(self.feeds, count: self.feeds.count)
            view.updatedFeedCount(count: self.feeds.count)

             // ✅ send ONLY new items
             let newFeeds = Array(self.feeds.suffix(from: oldFeedCount))

             view.paginationAllFeed(newFeeds, count: self.feeds.count)
        }
    }
    
}


extension FeedPagePresenter{
    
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
