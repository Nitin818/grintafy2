//
//  ListToInviteUsersModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 03/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class ListToInviteUsersModelNew: Mappable{
    var message: String?
    var data: [UserList]?
    var statusCode: Int?
    var recommended: [UserList]?
    var lastGame: [UserList]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class ListToInviteUsersModel: Mappable{
    var message: String?
    var data: ListToInviteData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class ListToInviteData: Mappable{
    
    var recommended: [UserList]?
    var following: [UserList]?
    var followers: [UserList]?
    var recent:  [UserList]?
    var lastGame: [UserList]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        recommended <- map["recommended"]
        following <- map["following"]
        followers <- map["followers"]
        recent <- map["recent"]
        lastGame <- map["lastGame"]
    }
}

class UserList: Mappable{
    var username: String?
    var profilePicURL: Profilepicurl?
    var _id: String?
    var isInvited: Bool = false
    var avgRating: String?
    var isRequested: Bool = false
    var isAccepted: Bool = false
    var fullName:String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var grintafyPlus:Bool?
    var position: Position?

    required init?(map: Map){
    }
    func mapping(map: Map){
        
        position <- map["position"]
        grintafyPlus <- map["grintafyPlus"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        username <- map["username"]
        profilePicURL <- map["profilePicURL"]
        _id <- map["_id"]
        isInvited <- map["isInvited"]
        avgRating <- map["avgRating"]
        isRequested <- map["isRequested"]
        isAccepted <- map["isAccepted"]
        fullName <- map["fullName"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
    }
}


