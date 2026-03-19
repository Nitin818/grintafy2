//
//  GLiveEndPoint.swift
//  Grintafy
//
//  Created by Apple on 24/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import Foundation
import Alamofire

enum GLiveEndPoint {
    case getLiveGameDetails(gameId : String)
    case upcomingLiveGames(lat : Double , lng : Double, limit : Int , skip : Int)
    case gamePlayersList(gameId: String)
    case fetchGliveComments(gameId: String, commentId: String?)
    case currentLiveGames(lat : Double , lng : Double)
    case ratePlayer(playerId : String? , speed : String? , shooting : String? , dribbling : String? , passing : String? , stamina : String?, attitude : String? , gameId : String?, defense : String? , goalKeeping : String?,note:String?)
    case ratedByList(ratingId: String?)
    case ratingByIndividual(ratingId : String?,ratedById:String?)
    case fetchGLiveFieldPrice(fieldId: String?)
    case paymentOfGLiveGame(gameId:String, amountPaid: Double, transactionId: String?)
    case bookNextGameListing(fieldId: String?, limit : Int , skip : Int)
    
    case likeLiveBroadcastingGLiveGame(gameId: String)
}

extension GLiveEndPoint : Router {
    var route : String  {
        
        switch self {
        case .getLiveGameDetails(_): return APIConstants.getGameDetailsGLive
        case .upcomingLiveGames(_): return APIConstants.upcomingLiveGames
        case .gamePlayersList(_): return APIConstants.gamePlayersList
        case .fetchGliveComments(_): return APIConstants.fetchGliveComments
        case .currentLiveGames(_): return APIConstants.currentLiveGames
        case .ratePlayer(_): return APIConstants.gLiveRatePlayer
        case .ratedByList(_): return APIConstants.ratedByList
        case .ratingByIndividual(_): return APIConstants.ratingByIndividual
        case .fetchGLiveFieldPrice(_): return APIConstants.fetchGLiveFieldPrice
        case .paymentOfGLiveGame(_): return APIConstants.paymentOfGLiveGame
        case .likeLiveBroadcastingGLiveGame(_): return APIConstants.likeLiveBroadcastingGLiveGame
        case .bookNextGameListing: return APIConstants.bookNextGameListing
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
           
        case .getLiveGameDetails(let gameId):
            return Parameters.getGameDetailsGLive.map(values: [gameId])
            
        case .upcomingLiveGames(let lat, let lng, let limit, let skip):
            return Parameters.upcomingLiveGames.map(values: [lat, lng, limit, skip])
            
        case .gamePlayersList(let gameId):
            return Parameters.gamePlayersList.map(values: [gameId])
            
        case .fetchGliveComments(let gameId, let commentId):
            var dict: OptionalDictionary = Parameters.fetchGliveComments.map(values: [gameId])
            
            if let commentId = commentId {
                dict?[Keys.commentId.rawValue] = commentId
            }
            return dict
            
        case .currentLiveGames(let lat, let lng):
            return Parameters.currentLiveGames.map(values: [lat, lng])
            
        case .ratePlayer(let playerId, let speed, let shooting, let dribbling, let passing, let stamina, let attitude, let gameId, let defense, let goalKeeping,let note):
            var dict: OptionalDictionary = Parameters.gLiveRatePlayer.map(values: [ playerId  , speed , shooting , dribbling , passing , stamina , attitude , gameId, note])
            if let defense = defense {
                dict?[Keys.defense.rawValue] = defense
            }
            if let goalKeeping = goalKeeping {
                dict?[Keys.goalKeeping.rawValue] = goalKeeping
            }
            return dict
            
        case .ratedByList(let ratingId):
            return Parameters.ratedByList.map(values: [ratingId])
            
        case .ratingByIndividual(let ratingId,let ratedById):
            return Parameters.ratingByIndividual.map(values: [ratingId,ratedById])
            
        case .fetchGLiveFieldPrice(let fieldId):
            return Parameters.fetchGLiveFieldPrice.map(values: [fieldId])
            
        case .paymentOfGLiveGame(let gameId, let amountPaid, let transactionId):
            return Parameters.paymentOfGLiveGame.map(values: [gameId, amountPaid, transactionId])
            
        case .likeLiveBroadcastingGLiveGame(let gameId):
            return Parameters.likeLiveBroadcastingGLiveGame.map(values: [gameId])
            
        case .bookNextGameListing(let id, let limit, let skip):
            return Parameters.bookNextGameListing.map(values: [id, limit, skip])
        }
    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
            
        case .getLiveGameDetails(_), .gamePlayersList(_), .fetchGliveComments(_),
             .currentLiveGames(_), .ratedByList(_), .ratingByIndividual(_), .fetchGLiveFieldPrice(_):
            return .get
            
        default:
            return .post
        }
    }
    
    var baseURL: String{
        return APIConstants.basePath.path(isForSocket: false, endPoint: .glive)
    }
    
//    var header : [String: String] {
//        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
//        return ["Authorization" : "bearer \(accessToken)"]
//    }
    
    var header : [String: String] {
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
    }
}
