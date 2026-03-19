//
//  FeedFetchService2.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 11/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import EZSwiftExtensions

protocol FeedFetchDelegate2: class {
    func feedFetchService(_ service: FeedFetchProtocol2, didFetchFeeds feeds: [Feeds], withError error: Error?, updatedfeed: Bool?)
}

protocol FeedFetchProtocol2: class {
    var delegate: FeedFetchDelegate2? { get set }
    func fetchFeeds()
    func fetchFeeds(pgNo: Int)
    func updateFilters(filterData:FeedFilterData?)

}

class FeedFetcher2: FeedFetchProtocol2 {
    fileprivate let networking: ConnectionProtocol.Type
    weak var delegate: FeedFetchDelegate2?
    var pageNumber : Int = 1
    var homeFeedsModal : HomeFeedsModel?
    var arrDataSource  = [Feeds]()
    var filters:FeedFilterData?

    init(networking: ConnectionProtocol.Type = Connection.self) {
        self.networking = networking
    }
    
    func updateFilters(filterData: FeedFilterData?) {
        self.filters = filterData
    }
    
    func fetchFeeds() {
        pageNumber = 1
        self.arrDataSource.removeAll()

        if UserDefaults.standard.object(forKey: "followingOrForYou") != nil {
            if UserDefaults.standard.object(forKey: "followingOrForYou") as! String == "following" {
//                hitApi(type: "following")
                hitApi(type: "foryou")

            }else{
                hitApi(type: "foryou")

            }
        }else{
            hitApi(type: "foryou")

        }

    }
    
    func fetchFeeds(pgNo: Int) {
        
            pageNumber = pgNo
        
            if UserDefaults.standard.object(forKey: "followingOrForYou") != nil {
                if UserDefaults.standard.object(forKey: "followingOrForYou") as! String == "following" {
                    hitApi(type: "foryou")
                }else{

                    hitApi(type: "foryou")

                }
            }else{
                hitApi(type: "foryou")

            }


        }
    
    func hitApi(type:String){
        
        var array =  self.homeFeedsModal?.data?.feeds?.suffix(5)
        var feedIds:[String] = []
        array?.forEach({ feed in
            feedIds.append(^feed._id)
        })
        let jsonOfFeedIDsForRemoveDuplicacy = UtilityFunctions.convertArrayIntoJson(array: feedIds)
        
//        apiHomeFeeds(router: HomeEndPoint.newHomeFeed(type: type, pageNo: pageNumber, countryId: self.filters?.selectedCountryId, cityId: self.filters?.selectedCityId, categoryId: self.filters?.jsonSelectedCategories, position: self.filters?.jsonSelectedPositions, nearBy: self.filters?.isNearby, ageGroup: self.filters?.jsonSelectedAgeGroups,videos: self.filters?.isVideoFeeds ?? true == false ? nil : true,images: self.filters?.isImageFeeds ?? false == false ? nil : true, feedIds: jsonOfFeedIDsForRemoveDuplicacy))
        
        apiHomeFeeds(router: HomeEndPoint.newHomeFeedBattleMerged(pageNo: pageNumber, type: "battles"))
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

    //MARK: - HomeFeeds Api
    func apiHomeFeeds(router : Router) {
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? HomeFeedsModel else {return}
                
                if (^self?.pageNumber == 1){
                    
                    //for update left swipe profile data
                    NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":responses.data?.feeds?.first])
                    
                }
                
                self?.homeFeedsModal = responses
                
                if responses.data?.feedRead ?? true == false{
                    NotificationCenter.default.post(name: NSNotification.Name("feedReadExists"), object: nil)
                }
                
                guard let arr = responses.data?.feeds else { return }
                
                if arr.count > 0 {
                    if !(^self?.pageNumber == 1 && !(self?.arrDataSource.isEmpty ?? true)) {
                        for item in arr {
                            self?.arrDataSource.append(item)
                        }
                    }
                }


                if self?.pageNumber ?? 1 > 1 {
                    UserDefaults.standard.set(false, forKey: "ifFirstTimeFetchingFollowingFeed")
                } else {
                    UserDefaults.standard.set(true, forKey: "ifFirstTimeFetchingFollowingFeed")
                }
                
//                if UserDefaults.standard.object(forKey: "workoutEnable") != nil{
//                    let workoutEnable = UserDefaults.standard.value(forKey: "workoutEnable") as! Bool
//                    if workoutEnable{
                        if let featuredVideos = self?.homeFeedsModal?.data?.featuredVideos{
                            if featuredVideos.count > 0{
                                NotificationCenter.default.post(name: NSNotification.Name("featured_videos_present"), object: featuredVideos)
//                                let feed = Feeds()
//                                if self?.arrDataSource.count ?? 0 > 0{
//                                    let mFeed = self?.arrDataSource.first
//                                    if mFeed?.featuredVideos != nil{
//                                        self?.arrDataSource.remove.
                                    }
                                }
//                                feed.featuredVideos = featuredVideos
//                                self?.arrDataSource.insert(feed, at: 0)
//                            }
//                        }
//                    }
//                }
                
                guard let adsData = self?.homeFeedsModal?.data?.ad else {
                    self?.delegate?.feedFetchService(self ?? self!, didFetchFeeds: self?.arrDataSource ?? [], withError: nil, updatedfeed: self?.pageNumber ?? 1 > 1 ? true: false)
                    return }

                if adsData.adType == "popup"{
                    self?.showAdPopup(model:adsData)
                }else{
                    var startRange = 0
                    let feed = Feeds()
                    feed.advertisementData = adsData
                    let presntArr = self?.arrDataSource.filter({$0.advertisementData != nil})
                    if presntArr?.count ?? 0 > 0 {
                        if (^self?.pageNumber == 1){

                            //for update left swipe profile data
                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":self?.arrDataSource.first])
                        }
                        self?.delegate?.feedFetchService(self ?? self!, didFetchFeeds: self?.arrDataSource ?? [], withError: nil, updatedfeed: self?.pageNumber ?? 1 > 1 ? true: false)
                        return
                    }

                    let position = ^adsData.position
                    var adPlacementIndex = Int(^self?.pageNumber * 10) - (10 - position) - 1
                    if adPlacementIndex >= ^self?.arrDataSource.count{
                        adPlacementIndex = ^self?.arrDataSource.count
                    }
                    
                    self?.arrDataSource.insert(feed, at: adPlacementIndex)
                    
                    if (^self?.pageNumber == 1){
                        
                        //for update left swipe profile data
                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":self?.arrDataSource.first])
                        
                    }
                }
                
                self?.delegate?.feedFetchService(self ?? self!, didFetchFeeds: self?.arrDataSource ?? [], withError: nil, updatedfeed: self?.pageNumber ?? 1 > 1 ? true: false)
                
                
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                self?.delegate?.feedFetchService(self ?? self!, didFetchFeeds: [], withError: nil, updatedfeed: false)

            }
            }, loader: false)
        
    }
    
    fileprivate func fetchFeedFailed(withError error: Error) { }
    
    fileprivate func fetchFeedSuccess(withData data: Data) { }
}

