//
//  GameForVoters.swift
//  Grintafy
//
//  Created by Apple on 09/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class GameForVoters : Mappable {
    
    var timeLeft: Int?
    var totalVotes: Int?
    var distance: Double?
    var createdById: String?
    var _id: String?
    var title: String?
    var date: String?
    var time: String?
    var coverPic: ProfilePicUrl?
    var createdBy: String?
    var players: [VoteCountAndPlayer]?
    var paymentType:String?
    var tryOut:Bool?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        tryOut <- map["tryOut"]
        paymentType <- map["paymentType"]
        timeLeft <- map["timeLeft"]
        totalVotes <- map["totalVotes"]
        distance <- map["distance"]
        createdById <- map["createdById"]
        _id <- map["_id"]
        title <- map["title"]
        coverPic <- map["coverPic"]
        createdBy <- map["createdBy"]
        time <- map["time"]
        date <- map["date"]
        players <- map["players"]
    }
}


class VoteCountAndPlayer : Mappable {
    
    var playerId: ManOfMatchListingData?
    var votes: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        playerId <- map["playerId"]
        votes <- map["votes"]
    }
}


