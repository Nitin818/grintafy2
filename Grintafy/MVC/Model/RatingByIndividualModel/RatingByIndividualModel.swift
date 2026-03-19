//
//  RatingByIndividualModel.swift
//  Grintafy
//
//  Created by OSX on 02/11/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class RatingByIndividualModel: NSObject , Mappable {
    
    var message: String?
    var data: RatingByIndividualData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class RatingByIndividualData : NSObject , Mappable {
    
    var _id : String?
    var dribbling: String?
    var stamina: String?
    var attitude: String?
    var passing: String?
    var shooting: String?
    var defense: String?
    var goalKeeping: String?
    var speed: String?
    var gameId: String?
    var ratedBy: Ratedby?
    var ratedOn: String?
    var address : String?
    var date : String?
    var time : String?
    var gameTitle : String?
    var position: Position?
    var isRated: Int?
    var avgRating:String?
    var note:String?
    var message: String?

    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        message <- map["message"]
        _id <- map["_id"]
        note <- map["note"]
        avgRating <- map["avgRating"]
        dribbling <- map["dribbling"]
        stamina <- map["stamina"]
        attitude <- map["attitude"]
        passing <- map["passing"]
        shooting <- map["shooting"]
        defense <- map["defense"]
        goalKeeping <- map["goalKeeping"]
        speed <- map["speed"]
        gameId <- map["gameId"]
        ratedOn <- map["ratedOn"]
        ratedBy <- map["ratedBy"]
        address <- map["address"]
        date <- map["date"]
        time <- map["time"]
        gameTitle <- map["title"]
        position <- map["position"]
        isRated <- map["iRated"]
        
        if dribbling?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["dribbling"]
            dribbling = floatValue.toString
        }
        if stamina?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["stamina"]
            stamina = floatValue.toString
        }
        if passing?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["passing"]
            passing = floatValue.toString
        }
        if shooting?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["shooting"]
            shooting = floatValue.toString
        }
        if defense?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["defense"]
            defense = floatValue.toString
        }
        if goalKeeping?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["goalKeeping"]
            goalKeeping = floatValue.toString
        }
        if speed?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["speed"]
            speed = floatValue.toString
        }
        if attitude?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["attitude"]
            attitude = floatValue.toString
        }
    }
}
