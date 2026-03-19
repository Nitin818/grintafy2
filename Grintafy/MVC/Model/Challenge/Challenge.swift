//
//  Challenge.swift
//  Grintafy
//
//  Created by admin on 26/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class ChallengeQualified:Mappable{

    var players:[VoteFeed]?
    var count:Int?
    var challenge:Challenge?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        players <- map["players"]
        count <- map["count"]
        challenge <- map["challenge"]
      
    }
    
}

class ChallengeFeed:Mappable{
    
    var challenge: Challenge?
    var category: [FeedCategories]?
    var categoryId:FeedCategories?
    var feed:[Feeds]?
    var challengeFeeds:[VoteFeed]?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        categoryId <- map["category"]
        challengeFeeds <- map["feed"]
        challenge <- map["challenge"]
        category <- map["category"]
        feed <- map["feed"]
     
    }
    
}


class WeekChallenge:Mappable{
    
    var challenge: Challenge?
    var weeks: [WeekChallengeData]?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        challenge <- map["challenge"]
        weeks <- map["weeks"]
  
    }
}

class WeekChallengeData:Mappable{
    
    var _id:String?
    var week: String?
    var startDate: String?
    var endDate: String?
    var categories: [FeedCategories]?
    var section:Bool?
    
    var timeLeft:Int{
        
        let endDateSeconds = ^endDate?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let startDateSeconds = Date().millisecondsSince1970 / 1000

        return Int(endDateSeconds - startDateSeconds)
        
    }
    
    init() {
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        section <- map["section"]
        _id <- map["_id"]
        categories <- map["categories"]
        startDate <- map["startDate"]
        endDate <- map["endDate"]
        week <- map["week"]
  
    }
}

class WeekWinnerMain:Mappable{
    
    var type: String?
    var message: String?
    var statusCode: Int?
    var data: [WeekWinnerRoot]?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        type <- map["type"]
        message <- map["message"]
        statusCode <- map["statusCode"]
        data <- map["data"]
  
    }
}


class WeekWinnerRoot:Mappable{
    
    var week: String?
    var categories: [WeekWinnerCategoryData]?
    var weekName:String?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        week <- map["week"]
        categories <- map["categories"]
        weekName <- map["weekName"]
  
    }
}

class WeekWinnerCategoryData:Mappable{
    
    var _id: String?
    var totalVotes: Int?
    var receivedVotes: Int?
    var createdBy: VoteFeed?
    var title: String?
    var video: String?
    var winnerTitle:String?
 
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        _id <- map["_id"]
        totalVotes <- map["totalVotes"]
        receivedVotes <- map["receivedVotes"]
        createdBy <- map["createdBy"]
        title <- map["title"]
        video <- map["video"]
        winnerTitle <- map["winnerTitle"]
  
    }
}
