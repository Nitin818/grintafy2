//
//  FeedFetchService3.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 19/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import EZSwiftExtensions

protocol FeedFetchDelegate3: class {
    func feedFetchService(_ service: FeedFetchProtocol3, didFetchFeeds feeds: [Feeds], withError error: Error?, updatedfeed: Bool?, selectedIndex: Int)
    func didUpdateChallengeData(challenge:Challenge?)

}

protocol FeedFetchProtocol3: class {
    var delegate: FeedFetchDelegate3? { get set }
    func fetchFeeds(arrDataSource: [Feeds], selectedIndex:Int, pageNo:Int, isComingFromVC:Int,challengeId:String?,categoryId:String?,filterData:FeedFilterData?)
    func fetchFeeds(pgNo: Int, userId: String,challengeId:String?,categoryId:String?)
}

class FeedFetcher3: FeedFetchProtocol3 {

    
    fileprivate let networking: ConnectionProtocol.Type
    weak var delegate: FeedFetchDelegate3?
    var pageNumber : Int = 1
    var homeFeedsModal : HomeFeedsModel?
    var arrDataSource  = [Feeds]()
    var isComingFromVC:Int? = 4
    var userId : String?
    var challengeId:String?
    var categoryId:String?
    var filters:FeedFilterData?
    static var currentSelectedChallengeData:Challenge?
    
    init(networking: ConnectionProtocol.Type = Connection.self) {
        self.networking = networking
    }
    
    func fetchFeeds(arrDataSource: [Feeds], selectedIndex:Int, pageNo:Int, isComingFromVC:Int,challengeId:String?,categoryId:String?,filterData:FeedFilterData?) {
        
        self.challengeId = challengeId
        self.pageNumber = pageNo
        self.arrDataSource.removeAll()
        self.arrDataSource = arrDataSource
        self.isComingFromVC = isComingFromVC
        self.filters = filterData
        
        if (self.arrDataSource.isEmpty) {
            
            fetchFeeds(pgNo: self.pageNumber, userId: userId ?? "", challengeId: challengeId, categoryId: categoryId)
            
        }else{
            
            self.delegate?.feedFetchService(self, didFetchFeeds: self.arrDataSource, withError: nil, updatedfeed: false, selectedIndex:selectedIndex)
        }
        
    }
    
    func fetchFeeds(pgNo: Int, userId: String,challengeId:String?,categoryId:String?) {
        pageNumber = pgNo
        
        switch isComingFromVC {
        
        case IsComingFrom.profileVideosVC:
            break
            
        case IsComingFrom.profilePostVC:
            self.apiMyFeeds(router: HomeEndPoint.myFeeds(userId: userId , pageNo: pageNumber))
            
        case IsComingFrom.discoverPopularVideos:
            apiGetVideos(pageNo: Double(pageNumber), featuredSkill: nil, featuredGoal: nil)
            
        case IsComingFrom.newDiscoverVideos:
            break
            
        case IsComingFrom.featuredGoal:
            apiGetVideos(pageNo: Double(pageNumber), featuredSkill: nil, featuredGoal: true)
            
        case IsComingFrom.featuredSkill:
            apiGetVideos(pageNo: Double(pageNumber), featuredSkill: true, featuredGoal: nil)
            
        case IsComingFrom.successStories:
            
            apiGetVideos(pageNo: Double(pageNumber), featuredSkill: nil, featuredGoal: nil,successStory: true)
            
        case IsComingFrom.challengeMainFeed:
           
            apiGetChallengeVideos(pageNo: Double(pageNumber),challengeId:challengeId, categoryId: categoryId)
        case IsComingFrom.clubVideoFeed:
           
            getPosts(userId:userId, pageNo:pageNumber)
            
        default:
            break
        }
    }
    
    // MARK: - ClubPost Feeds
    func getPosts(isLoader:Bool=true,userId:String,pageNo:Int) {
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfilePost(pageNo: pageNo, userId: userId), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ClubHomeDataModel, let list = responses.data?.videos, !list.isEmpty else {
                    return
                }
                
                list.forEach({ (element) in
                    
                    weakSelf.arrDataSource.append(element)
                    
                })
                
                weakSelf.delegate?.feedFetchService(weakSelf, didFetchFeeds: weakSelf.arrDataSource , withError: nil, updatedfeed: weakSelf.pageNumber > 1 ? true: false, selectedIndex:0)
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            
        }, loader: isLoader)
        
    }
    
    //MARK: - MyFeeds
    func apiMyFeeds (router : Router) {
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ProfileFeedsModel else {return}
                guard let arr = responses.data else { return }
                
                if arr.count > 0 {
                    for item in arr {
                        self?.arrDataSource.append(item)
                    }
                }
                
                self?.delegate?.feedFetchService(self ?? self!, didFetchFeeds: self?.arrDataSource ?? [], withError: nil, updatedfeed: self?.pageNumber ?? 1 > 1 ? true: false, selectedIndex:0)
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
                
            }
            }, loader: false)
    }
    
    func apiGetVideos(pageNo: Double,featuredSkill:Bool?,featuredGoal:Bool?,successStory:Bool? = nil) {
        
        APIManager.shared.request(with: LoginEndpoint.getVideos(pageNo: pageNo, playerId: nil, featuredSkill: featuredSkill, featuredGoal: featuredGoal, successStory: successStory), completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                
                guard let self = self else { return }
                
                guard let responses = responseValue  as? ProfileVideosModel, let list = responses.data?.feed, !list.isEmpty else {
                    return
                }

                list.forEach({ (element) in
                    
                    self.arrDataSource.append(element)
                    
                })

                self.delegate?.feedFetchService(self, didFetchFeeds: self.arrDataSource , withError: nil, updatedfeed: self.pageNumber > 1 ? true: false, selectedIndex:0)

            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    func apiGetChallengeVideos(pageNo: Double,challengeId:String?,categoryId:String?) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getChallengeDetails(challengeId: challengeId, pageNo: pageNo.toInt,categoryId: categoryId,ageGroup: filters?.jsonSelectedAgeGroups,categoryIds: filters?.jsonSelectedCategories, forPost: false,cityId: filters?.selectedCityId,position: filters?.jsonSelectedPositions), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let self = self else { return }

                
                guard let responses = responseValue  as? ChallengeFeed, let list = responses.feed else {
                    return
                }

                
                list.forEach({ (element) in
                    
                    self.arrDataSource.append(element)
                    
                })

            
                
                if (pageNo == 1){
                    
                    self.delegate?.didUpdateChallengeData(challenge: responses.challenge)
                    FeedFetcher3.currentSelectedChallengeData = responses.challenge
                    
                    NotificationCenter.default.post(name: NSNotification.Name(rawValue: "CHALLENGE_FILTERS"), object: nil, userInfo: ["ages":responses.challenge?.ages ?? [],"categories":responses.challenge?.categories ?? [],"category":responses.categoryId,"challenge":responses.challenge])
                }
                
                self.delegate?.feedFetchService(self, didFetchFeeds: self.arrDataSource , withError: nil, updatedfeed: self.pageNumber > 1 ? true: false, selectedIndex:0)

            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    fileprivate func fetchFeedFailed(withError error: Error) { }
    
    fileprivate func fetchFeedSuccess(withData data: Data) { }
}

