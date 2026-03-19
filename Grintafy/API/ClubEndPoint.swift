//
//  ClubEndPoint.swift
//  Grintafy
//
//  Created by CBL-MacMini on 02/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation
import Alamofire

enum ClubEndPoint {
    case clubHome(lat : Double?, lng : Double?)
    case allClub(pageNo : Int?,search:String?)
    case allClubChallenges(pageNo : Int?)
    case getClubProfile(userId:String?)
    case getClubProfilePost(pageNo:Int?,userId:String?)
    case getDiscoverVideos(pageNo:Int?,best:Bool?,success:Bool?)
    case getSuccessStory(pageNo:Int?)
    case getMatchesPredictions(round:Int?,leagueId:String?,notification:Bool?)
    case getleagueClubTeams(leagueId:String?)
    case predictionLeagues
    case getNotificationMatchePredict(pageNo:Int?,leagueId:String?)
    case getSplLeaderboard(pageNo:Int?,type:String?,subType:String?,round:Int?,leagueId:String?)
    case getClubProfileTryouts(userId:String?,lat : Double?, lng : Double?)
    case getClubProfileCamps(userId:String?,lat : Double?, lng : Double?,pageNo:Int?,campType:String?)
    case getClubProfileChallenge(userId:String?,lat : Double?, lng : Double?,pageNo:Int?,challengeType:String?)
    case getClubChallenge(userId:String?,lat : Double?, lng : Double?,pageNo:Int?,challengeType:String?)
    case getWinnerChallenge(pageNo:Int?)
    case getClubChallengeDetail(pageNo : Int?,challengeId:String?,screen:String?,deviceId:String?)
    case getClubSubChallenge(challengeId:String?)
    case clubChallengeVote(feedId : String?,challengeId:String?,deviceId:String?)
    case clubSetTeam(id : String?,leagueId: String?)
    case getCoinPack
    case getCoinsHistory(pageNo : Int?)
    case getGiftCategories(pageNo : Int?, parentId: String?)
    case getGiftProduct(pageNo : Int?, parentId: String?)
    case giftsOrderProduct(productId : String?)
    
    case getCoinsExpiry(pageNo : Int?)
    case getUserCoins
    case getGiftsDetails
    case sendGifts(giftType : String?,playerId:String?,feedId:String?,challengerVote:Bool?)
    case getCoinsEarnScnerio
}

extension ClubEndPoint : Router {
    
    var route : String  {
        
        switch self {
            
        case .clubHome:
            return APIConstants.clubHome
        case .allClub:
            return APIConstants.allClub
        case .allClubChallenges:
            return APIConstants.allClubChallenges
        case .getClubProfile:
            return APIConstants.getClubProfile
        case .getClubProfilePost:
            return APIConstants.getClubProfilePost
        case .getDiscoverVideos:
            return APIConstants.getDiscoverVideos
        case .getSuccessStory:
            return APIConstants.getSuccessStory
        case .getMatchesPredictions:
            return APIConstants.getMatchesPredictions
        case .getleagueClubTeams:
            return APIConstants.getleagueClubTeams
        case .predictionLeagues:
            return APIConstants.predictionLeagues
        case .getNotificationMatchePredict:
            return APIConstants.getNotificationMatchePredict
        case .getSplLeaderboard:
            return APIConstants.getSplLeaderboard
        case .getClubProfileTryouts:
            return APIConstants.getClubProfileTryouts
        case .getClubProfileCamps:
            return APIConstants.getClubProfileCamps
        case .getClubProfileChallenge:
            return APIConstants.getClubProfileChallenges
        case .getClubChallenge:
            return APIConstants.getClubChallenge
        case .getClubSubChallenge:
            return APIConstants.getClubSubChallenge
        case .getWinnerChallenge:
            return APIConstants.getWinnerChallenge
        case .getClubChallengeDetail:
            return APIConstants.getClubChallengeDetail
        case .clubChallengeVote:
            return APIConstants.clubChallengeVote
        case .clubSetTeam:
            return APIConstants.clubSetTeam
        case .getCoinPack:
            return APIConstants.getCoinPack
        case .getCoinsHistory:
            return APIConstants.getCoinsHistory
        case .getGiftCategories:
            return APIConstants.getGiftCategories
        case .getGiftProduct:
            return APIConstants.getGiftProduct
        case .giftsOrderProduct:
            return APIConstants.giftsOrderProduct
        case .getCoinsExpiry:
            return APIConstants.getCoinsExpiry
        case .getUserCoins:
            return APIConstants.getUserCoins
        case .getGiftsDetails:
            return APIConstants.getGiftsDetails
        case .sendGifts:
            return APIConstants.sendGifts
        case .getCoinsEarnScnerio:
            return APIConstants.getCoinsEarnScnerio
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
        case .clubHome(let lat,let long):
            return Parameters.clubHome.map(values: [lat,long])
        case .allClub(let pageNo, let search):
            return Parameters.allClub.map(values: [pageNo,search])
        case .allClubChallenges(let pageNo):
            return Parameters.allClubChallenges.map(values: [pageNo])
        case .getClubProfile(let userId):
            return Parameters.getClubProfile.map(values: [userId])
        case .getClubProfilePost(let pageNo,let userId):
            return Parameters.getClubProfilePost.map(values: [pageNo,userId])
        case .getDiscoverVideos(let pageNo,let best, let success):
            return Parameters.getDiscoverVideos.map(values: [pageNo,/best ? "true" : "false", /success ? "true" : "false"])
        case .getSuccessStory(let pageNo):
            return Parameters.getSuccessStory.map(values: [pageNo])
        case .getMatchesPredictions(let round, let leagueId, let notification):
            return Parameters.getMatchesPredictions.map(values: [round,leagueId,/notification ? "true" : "false"])
        case .getleagueClubTeams(let leagueId):
            return Parameters.getleagueClubTeams.map(values: [leagueId])
        case .predictionLeagues:
            return Parameters.predictionLeagues.map(values: [])
        case .getNotificationMatchePredict(let pageNo, let leagueId):
            return Parameters.getNotificationMatchePredict.map(values: [pageNo,leagueId])
        case .getSplLeaderboard(let pageNo,let type, let subType, let round, let leagueId):
            return Parameters.getSplLeaderboard.map(values: [pageNo,type,subType,round,leagueId])
        case .getClubProfileTryouts(let userId,let lat,let long):
            return Parameters.getClubProfileTryouts.map(values: [userId,lat,long])
        case .getClubProfileCamps(let userId,let lat,let long, let pageNo, let campType):
            return Parameters.getClubProfileCamp.map(values: [userId,lat,long,pageNo,campType])
        case .getClubProfileChallenge(let userId,let lat,let long, let pageNo, let challengeType):
            return Parameters.getClubProfileChallenge.map(values: [userId,lat,long,pageNo,challengeType])
        case .getClubChallenge(let userId,let lat,let long, let pageNo, let challengeType):
            return Parameters.getClubChallenge.map(values: [userId,lat,long,pageNo,challengeType])
        case .getClubSubChallenge(let challengeId):
            return Parameters.getClubSubChallenge.map(values: [challengeId])
        case .getWinnerChallenge(let pageNo):
            return Parameters.getWinnerChallenge.map(values: [pageNo])
        case .getClubChallengeDetail(let pageNo, let challengeId, let screen,let deviceId):
            return Parameters.getClubChallengeDetail.map(values: [pageNo,challengeId,screen,deviceId])
        case .clubChallengeVote(let feedId, let challengeId,let deviceId):
            return Parameters.clubChallengeVote.map(values: [feedId,challengeId,deviceId])
        case .clubSetTeam(let id, let leagueId):
            return Parameters.clubSetTeam.map(values: [id,leagueId])
        case .getCoinPack,.getGiftsDetails,.getCoinsEarnScnerio:
            return Parameters.appDefaultData.map(values: [])
        case .getCoinsHistory(let pageNo):
            return Parameters.getCoinsHistory.map(values: [pageNo])
        case .getGiftCategories(let pageNo, let parentId):
            return Parameters.getGiftCategories.map(values: [pageNo,parentId])
        case .getGiftProduct(let pageNo, let parentId):
            return Parameters.getGiftProduct.map(values: [pageNo,parentId])
        case .giftsOrderProduct(let productId):
            return Parameters.giftsOrderProduct.map(values: [productId])
        case .getCoinsExpiry(let pageNo):
            return Parameters.getCoinsExpiry.map(values: [pageNo])
        case .getUserCoins:
            return Parameters.appDefaultData.map(values: [])
        case .sendGifts(let giftType, let playerId,let feedId, let challengerVote):
            return Parameters.sendGifts.map(values: [giftType,playerId,feedId, /challengerVote ? "true" : "false"])
        }
    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
        case .clubHome,.allClub,.allClubChallenges,.getClubProfile,.getClubProfilePost,.getDiscoverVideos,.getSuccessStory,.getMatchesPredictions,.getleagueClubTeams,.getNotificationMatchePredict,.getSplLeaderboard,.getClubProfileTryouts,.getClubProfileCamps,.getClubProfileChallenge,.getClubChallenge,.getClubSubChallenge,.getWinnerChallenge,.getClubChallengeDetail,.getCoinPack,.getCoinsHistory,.getGiftCategories,.getGiftProduct,.getCoinsExpiry,.getUserCoins,.getGiftsDetails,.getCoinsEarnScnerio,.predictionLeagues:
            return .get
            
        case .clubChallengeVote,.clubSetTeam:
            return .put

        default:
            return .post
        }
    }
    
    var baseURL: String {
        switch self {
        default:
            return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
        }
    }
    
    var header : [String: String] {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
        
    }
    
}
