//
//  NotificationEndPoint.swift
//  Grintafy
//
//  Created by OSX on 27/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import Alamofire

enum NotificationEndPoint {
    
    case getNotification (pageNo : Int?,notificationId:String?)
    case gameAroundList(_id:String?)
    case bdayWishList(_id:String?)
    
    
    case getPostById(postId : String?,feed:Bool=true)
    
    case unreadNotificationCount
    
    case updateBadge
    
    case getAds(fieldId: String? ,  adShowState : Double)
    
    case clicAds(adId : String?)
    
    case clickNewAd(adId:String, viewId:String?)
    
    case versionCheck( appType : String? ,  version : Double? ,  deviceType : String?)
    
    case followUp(userId: String, flag: String, status: String)
}


extension NotificationEndPoint : Router {
    
    var route : String  {
        
        switch self {
            
        case .getNotification(_) :return APIConstants.getNotification
            
        case .getPostById(_): return APIConstants.getPostById
            
        case .unreadNotificationCount: return APIConstants.unreadNotificationCount
            
        case .getAds(_): return APIConstants.getAds
            
        case .clicAds(_): return APIConstants.clicAds
            
        case .clickNewAd: return APIConstants.newClickAds
            
        case .versionCheck(_): return APIConstants.versionCheck
            
        case .followUp(_): return APIConstants.followUp
            
        case .updateBadge: return APIConstants.updateBadge
            
        case .gameAroundList(_id: let _id):
            return APIConstants.gameAroundList
            
        case .bdayWishList(_id: let _id):
            return APIConstants.bdayWishList
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
        case .updateBadge: return [:]
            
        case .getNotification (let pageNo,let notificationId) :
            return Parameters.getNotification.map(values: [pageNo,notificationId])
            
        case .getPostById(let postId, let feed) :
            return Parameters.getPostById.map(values: [postId,^feed ? "true" : "false"])
            
        case .unreadNotificationCount:
            return nil
            
        case .getAds(let fiedId , let adShowState) :
            return Parameters.getAds.map(values: [fiedId , adShowState])
            
        case .clicAds(let adId):
            return Parameters.clicAds.map(values: [adId])
            
        case .clickNewAd(let adId,let viewId):
            return Parameters.newClickAd.map(values: [adId,viewId])
            
        case .versionCheck(let appType,let  version,let  deviceType):
            return Parameters.versionCheck.map(values : [appType , version , deviceType])
            
        case .followUp(let userId, let flag, let status):
            return Parameters.followUp.map(values: [userId, flag, status])
            
        case .gameAroundList(_id: let _id):
            return Parameters.gameAroundList.map(values: [_id])
        case .bdayWishList(_id: let _id):
            return Parameters.bdayWishList.map(values: [_id])
        }
    }
    
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
            
        case .getNotification(_) , .getPostById(_) , .unreadNotificationCount , .getAds(_) , .versionCheck(_),.gameAroundList(_),.bdayWishList(_) :
            return .get
            
        default:
            return .post
            
        }
    }
    
    var baseURL: String {
        return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
        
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
