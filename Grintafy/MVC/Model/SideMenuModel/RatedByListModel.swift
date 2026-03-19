//
//  RatedByListModel.swift
//  Grintafy
//
//  Created by OSX on 21/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class RatedByListModel: Mappable{
    
    var message: String?
    var data: [RatedByData]?
    var count:Int?
    var statusCode: Int?
    var dataRatingsStats :[RatedByData]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        data <- map["data.ratings"]
        count <- map["data.count"]
        statusCode <- map["statusCode"]
        
    }
}

class RatedByData: Mappable{
    
    var ratedOn: String?
    var ratedBy: Ratedby?
    var avgRating: String?
    var ratingId : String?
    var id :String?
    var stars :Double?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        ratedOn <- map["ratedOn"]
        ratedBy <- map["ratedBy"]
        ratingId <- map["ratingId"]
        avgRating <- map["avgRating"]
        id <- map["_id"]
        stars <- map["stars"]
        
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
    }
}

class Ratedby: Mappable{
    
    var userName: String?
    var profilePicURL: ProfilePicURL?
    var fullName: String?
    var _id: String?
    var position: Position?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        fullName <- map["fullName"]
        _id <- map["_id"]
        position <- map["position"]
    }
    
    func playerData() -> RatePlayerData? {
        let player = RatePlayerData(JSON: [:])
        player?.fullName = fullName
        player?.userName = userName
        player?._id = _id
        player?.profilePicURL = profilePicURL
        player?.position = position
        return player
    }
}
