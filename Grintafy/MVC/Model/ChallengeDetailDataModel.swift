//
//  ChallengeDetailDataModel.swift
//  Grintafy
//
//  Created by CBL-MacMini on 12/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class ChallengeDetailDataModel:Mappable{
    
    var data:ChallengeDetailModel?
    var message:String?
    var statusCode:Int?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        data <- map["data"]
        message <- map["message"]
        statusCode <- map["statusCode"]
    }
    
}


class ChallengeDetailModel:Mappable{
    
    var receipientPercentage:AnyObject?
    var challengerPercentage:AnyObject?
    var voteTime:String?
    var receipientVotes: AnyObject?
    var challengerVotes: AnyObject?
    var comments: [ChallengeDetailCommentsModel]?
    var coins: AnyObject?
    var feed: Feeds?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        receipientPercentage <- map["receipientCoinsPercentage"]
        challengerPercentage <- map["challengeCoinsPercentage"]
        voteTime <- map["voteTime"]
        receipientVotes <- map["receipientCoins"]
        challengerVotes <- map["challengerCoins"]
        comments <- map["comments"]
        coins <- map["coins"]
        feed <- map["feed"]
    }
    
}

class ChallengeDetailCommentsModel:Mappable{
    
    var gender:String?
    var commentedOn:String?
    var frame:String?
    var userId: String?
    var _id: String?
    var userImage: String?
    var userName: String?
    var comment: String?
    var grintafyPlus: Bool?
    var shield: AnyObject?
    var isFemale:Bool{
        return ^gender == "female"
    }
    var tagedUsers : [TagedUsers]?
    var commentMedia:uploadImageOrVideoData?
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        gender <- map["gender"]
        commentedOn <- map["commentedOn"]
        frame <- map["frame"]
        userId <- map["userId"]
        _id <- map["_id"]
        userImage <- map["userImage"]
        userName <- map["userName"]
        comment <- map["comment"]
        grintafyPlus <- map["grintafyPlus"]
        shield <- map["shield"]
        commentMedia <- map["commentMedia"]
        tagedUsers <- map["tagedUsers"]
    }
    
}
