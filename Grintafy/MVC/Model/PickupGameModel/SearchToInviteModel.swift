//
//  SearchToInviteModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 04/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class SearchToInviteModel: Mappable{
    var message: String?
    var data: [SearchToInviteData]?
    var statusCode: Int?
    var totalCount: Int = 0
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data.players"]
        statusCode <- map["statusCode"]
        totalCount <- map["data.count"]
    }
}

class SearchToInviteData: Mappable{
    var username: String?
    var profilePicURL: Profilepicurl?
    var _id: String?
    var fullName: String?
    var isInvited: Bool?
    var avgRating: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var grintafyPlus:Bool?

    required init?(map: Map){
    }
    func mapping(map: Map){
        grintafyPlus <- map["grintafyPlus"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        username <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        _id <- map["_id"]
        fullName <- map["fullName"]
        isInvited <- map["isInvited"]
        avgRating <- map["avgRating"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
    }
}
