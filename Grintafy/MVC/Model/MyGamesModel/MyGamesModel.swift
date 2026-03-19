//
//  MyGamesModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 06/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class MyGamesModel: Mappable{
    var message: String?
    var data: MyGamesData?
    var dataStats : [GamesListData]?
    var dataStatsNew : [DiscoverGameData]?
    var statusCode: Int?
    
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        dataStats <- map["data"]
        dataStatsNew <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class MyGamesData: Mappable {
    
    var played      : [DiscoverGameData]?
    var created     : [DiscoverGameData]?
    var upcoming    : [DiscoverGameData]?
    var request     : [DiscoverGameData]?
    var requested   : [DiscoverGameData]?
    
    var requestedCount: Int = 0
    var requestCount: Int = 0
    var createdCount: Int = 0
    var upcomingCount: Int = 0
    var playedCount: Int = 0
    var paymentPendingCount:Int = 0
    var count: Int = 0
    
    var gameData : [GamesListData]?
    var gameDataNew : [DiscoverGameData]?
    var tryoutHistoryList:[DiscoverGameData]?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map){
        paymentPendingCount <- map["paymentPendingCount"]
        played <- map["played"]
        created <- map["created"]
        request <- map["request"]
        requested <- map["requested"]
        upcoming <- map["upcoming"]
        requestedCount <- map["requestedCount"]
        requestCount <- map["requestCount"]
        gameData <- map["gameData"]
        gameDataNew <- map["gameData"]
        createdCount <- map["createdCount"]
        upcomingCount <- map["upcomingCount"]
        playedCount <- map["playedCount"]
        count <- map["count"]
        tryoutHistoryList <- map["gameData"]
    }
}
class GamesListData: Mappable{
    
    var showGolden:Bool?
    var title : String?
    var distance: Float?
    var description: String?
    var price: Int?
    var coverPic: CoverPic?
    var time: String?
    var date: String?
    var matchType: LanguageHandlerString?
    var _id: String?
    var joined: Int?
    var requests: Int?
    var invites: Int?
    var isCreator: Int?
    var status: String?
    var location: [Float]?
    var isPrivate : Bool?
    var keyType : Int?
    var isStandBy : Bool?
  
    var finalTime : Int?
    var completed: Bool = true
    var isRequested: Bool = false
    var isInvited: Bool = false
    var enableGLive = false
    
    var currencyId : Currencies?
    var paymentType:String?
    var tryOut:Bool?
    var playersNeeded : Int?
    var countryCode:String?
    var nationality: Country?
    var premium:Bool?
    var pinned:Bool?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        showGolden <- map["showGolden"]
        premium <- map["premium"]
        pinned <- map["pinned"]
        
        playersNeeded <- map["playersNeeded"]
        tryOut <- map["tryOut"]
        finalTime <- map["finalTime"]
        paymentType <- map["paymentType"]
        title <- map["title"]
        distance <- map["distance"]
        description <- map["description"]
        price <- map["price"]
        coverPic <- map["coverPic"]
        time <- map["time"]
        date <- map["date"]
        matchType <- map["matchType"]
        _id <- map["_id"]
        joined <- map["joined"]
        requests <- map["requests"]
        invites <- map["invites"]
        isCreator <- map["isCreator"]
        status <- map["status"]
        location <- map["location"]
        isPrivate <- map["isPrivate"]
        keyType <- map["keyType"]
        isStandBy <- map["isStandBy"]
        completed <- map["completed"]
        isRequested <- map["isRequested"]
        isInvited <- map["isInvited"]
        enableGLive <- map["enableGLive"]
        currencyId <- map["currencyId"]
        countryCode <- map["countryCode"]
        nationality = Country.countryBy(countryCode: countryCode ?? "SA")
    }
}


class ReasonModel: Mappable{
    var data: [LanguageHandlerString]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}



