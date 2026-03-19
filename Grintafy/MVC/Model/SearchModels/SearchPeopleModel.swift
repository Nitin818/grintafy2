//
//  SearchPeopleModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 17/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class SearchPeopleModel: Mappable{
    var message: String?
    var data: SearchPeopleData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class SearchPeopleData: Mappable{
    var count: Int?
    var field: [UserDetails]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        count <- map["count"]
        field <- map["field"]
    }
}

class UserDetails: Mappable{
    
    var userName: String?
    var profilePicURL: ProfilePicURL?
    var fullName: String?
    var _id: String?
    var isFollowing: Int?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var grintafyPlus:Bool?

    required init?(map: Map){
        if map.JSON["profilePicURL"] == nil {
            return nil
        }
    }
    
    func mapping(map: Map){
        
        grintafyPlus <- map["grintafyPlus"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        fullName <- map["fullName"]
        _id <- map["_id"]
        isFollowing <- map["isFollowing"]
    }
}

class ProfilePicURL: Mappable{
    var thumbnail: String?
    var original: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map){
    }
    
    init?(thumbnail: String? , original: String? ){
        self.thumbnail = thumbnail
        self.original = original
        
    }
    func mapping(map: Map){
        shield <- map["shield"]
        frame <- map["frame"]

        gender <- map["gender"]
        thumbnail <- map["thumbnail"]
        original <- map["original"]
    }
}
