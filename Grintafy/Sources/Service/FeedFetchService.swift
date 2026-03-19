//
//  FeedFetcherService.swift
//  StreamLabsAssignment
//
//  Created by Jude on 16/02/2019.
//  Copyright © 2019 streamlabs. All rights reserved.
//

import Foundation
import EZSwiftExtensions

protocol FeedFetchDelegate: AnyObject {
    func feedFetchService(_ service: FeedFetchProtocol, didFetchFeeds feeds: [Feeds], withError error: Error?, updatedfeed: Bool?)
}

protocol FeedFetchProtocol: AnyObject {
    var delegate: FeedFetchDelegate? { get set }
    func fetchFeeds(type:String)
    func fetchFeeds(pgNo: Int,type:String)
    func updateFilters(filterData:FeedFilterData?)
}

class FeedFetcher: FeedFetchProtocol {
    fileprivate let networking: ConnectionProtocol.Type
    weak var delegate: FeedFetchDelegate?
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
    
    func fetchFeeds(type:String) {
        pageNumber = 1
        
        self.arrDataSource.removeAll()
        
        if UserDefaults.standard.object(forKey: "followingOrForYou") != nil {
            if UserDefaults.standard.object(forKey: "followingOrForYou") as! String == "following" {
//                hitApi(type: "following")
                hitApi(type: type)
            }else{
                hitApi(type: type)
            }
        }else{
            hitApi(type: type)
        }
        
    }
    
    func fetchFeeds(pgNo: Int,type:String) {
        
        pageNumber = pgNo
        
        if UserDefaults.standard.object(forKey: "followingOrForYou") != nil {
            
            if UserDefaults.standard.object(forKey: "followingOrForYou") as! String == "following" {
                hitApi(type: type)

            }else{
                hitApi(type: type)

            }
            
        }else{
            
            hitApi(type: type)
            
        }
        
        
    }
    
    func convertArrayIntoJson(array: [Any]?) -> Any? {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            //            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
    
    func hitApi(type:String){
        
        let array =  self.homeFeedsModal?.data?.feeds?.suffix(5)
        var feedIds:[String] = []
        array?.forEach({ feed in
            feedIds.append(^feed._id)
        })
        let jsonOfFeedIDsForRemoveDuplicacy = UtilityFunctions.convertArrayIntoJson(array: feedIds)
        
//        apiHomeFeeds(router: HomeEndPoint.newHomeFeed(type: type, pageNo: pageNumber, countryId: self.filters?.selectedCountryId, cityId: self.filters?.selectedCityId, categoryId: self.filters?.jsonSelectedCategories, position: self.filters?.jsonSelectedPositions, nearBy: self.filters?.isNearby, ageGroup: self.filters?.jsonSelectedAgeGroups,videos: self.filters?.isVideoFeeds ?? true == false ? nil : true,images: self.filters?.isImageFeeds ?? false == false ? nil : true, feedIds: jsonOfFeedIDsForRemoveDuplicacy))
        
        var categoryIdd = convertArrayIntoJson(array: selectedCategoryIds)
        if let categoryIddStr = categoryIdd as? String, categoryIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            categoryIdd = nil
        }
        
        var ageGroupSelected = convertArrayIntoJson(array: selectedAgeGroups)
        if let ageGroupIddStr = ageGroupSelected as? String, ageGroupIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            ageGroupSelected = nil
        }
        
        let selectedIds = positionsArr?
            .filter { $0.isSelected1 }
            .compactMap { $0._id }
        
        
        var positionsSelected = convertArrayIntoJson(array: selectedIds)
        if let positionIddStr = positionsSelected as? String, positionIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            positionsSelected = nil
        }
        
        let selectedCountryIds = countriesArr?
            .filter { $0.isSelected1 }
            .compactMap { $0._id }
        
        var selectedCountryid:String? = nil
        if selectedCountryIds?.count ?? 0 > 0{
            selectedCountryid = selectedCountryIds?.first
        }else{
            selectedCountryid = nil
        }
        
        
        let selectedCitiesIds = citiesArr?
            .filter { $0.isSelected1 }
            .compactMap { $0._id }
        
        
        var citiesSelected = convertArrayIntoJson(array: selectedCitiesIds)
        if let citiesIddStr = citiesSelected as? String, citiesIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            citiesSelected = nil
        }
        
        if selectedGenderTag != nil{
            if selectedGenderTag == 0{
                selectedFeedGender = "male"
            }else{
                selectedFeedGender = "female"
            }
        }
        if selectedFootTag != nil{
            if selectedFootTag == 0{
                selectedFeedFoot = "left"
            }else{
                selectedFeedFoot = "right"
            }
        }
        
        let selectedNationalityIds = nationalityList
            .filter { $0.isSelected1 }
            .compactMap { $0.iso }
        
        
        var nationalitySelected = convertArrayIntoJson(array: selectedNationalityIds)
        if let nationalityIddStr = nationalitySelected as? String, nationalityIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            nationalitySelected = nil
        }
        
        apiHomeFeeds(router: HomeEndPoint.newHomeFeedMerged(type: type,pageNo: pageNumber, cityId: self.filters?.selectedCityId, categoryId: self.filters?.jsonSelectedCategories, position: self.filters?.jsonSelectedPositions, nearBy: self.filters?.isNearby, ageGroup: self.filters?.jsonSelectedAgeGroups,videos: self.filters?.isVideoFeeds ?? true == false ? nil : true, feedIds: jsonOfFeedIDsForRemoveDuplicacy,categoryIds: categoryIdd, ageGroups: ageGroupSelected, positionIds: positionsSelected, gender:  selectedFeedGender, foot: selectedFeedFoot, countryId: selectedCountryid, cityIds: citiesSelected, nationalities: nationalitySelected))
        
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
    
    func showDailyStreakPopup(model:[DailyStreak]?){
        
        if ^ez.topMostVC?.isKind(of: DailyStreakCoinVc.self){
            return
        }
        
        let vc = StoryboardScene.Coins.DailyStreakCoinVc.instantiate()
        vc.arrayDailyStreak = model
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
    }
    
    //MARK: - HomeFeeds Api
    func apiHomeFeeds(router : Router) {
        print("router_feed===\(router)")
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
                
                //pagingƒ
                if arr.count > 0 {
                    if !(^self?.pageNumber == 1 && !(self?.arrDataSource.isEmpty ?? true)) {
                        for item in arr {
                            self?.arrDataSource.append(item)
                        }
                    }
                }
                
                
                if let featuredVideos = self?.homeFeedsModal?.data?.featuredVideos{
                    if featuredVideos.count > 0{
                        NotificationCenter.default.post(name: NSNotification.Name("featured_videos_present"), object: featuredVideos)
                    }
                }
                
                if self?.homeFeedsModal?.data?.dailyStreax?.count ?? 0 > 0 {
                    //self?.showDailyStreakPopup(model: self?.homeFeedsModal?.data?.dailyStreax)
                }
                
                guard let adsData = self?.homeFeedsModal?.data?.ad else {
                    self?.delegate?.feedFetchService(self ?? self!, didFetchFeeds: self?.arrDataSource ?? [], withError: nil, updatedfeed: self?.pageNumber ?? 1 > 1 ? true: false)
                    return
                }
                
                if adsData.adType == "popup" {
                    let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                    if tutorialMenu != nil{
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            NotificationCenter.default.post(name: .stopPlayerNotification, object: nil)
                        }
                        self?.showAdPopup(model:adsData)
                    }
                    
                } else {
                    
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
                    
                    
                    if adPlacementIndex >= 0{
                        
                        self?.arrDataSource.insert(feed, at: adPlacementIndex)
                        
                    }
                    
                    if (^self?.pageNumber == 1){
                        
                        //for update left swipe profile data
                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, userInfo: ["feed":self?.arrDataSource.first])
                        
                    }
                }
                
                self?.delegate?.feedFetchService(self ?? self!, didFetchFeeds: self?.arrDataSource ?? [], withError: nil, updatedfeed: self?.pageNumber ?? 1 > 1 ? true: false)
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
        
    }
    
    fileprivate func fetchFeedFailed(withError error: Error) { }
    
    fileprivate func fetchFeedSuccess(withData data: Data) { }
    
}

