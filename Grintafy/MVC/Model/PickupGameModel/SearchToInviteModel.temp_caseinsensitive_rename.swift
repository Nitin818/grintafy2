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
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class SearchToInviteData: Mappable{
    var username: String?
    var profilePicURL: Profilepicurl?
    var _id: String?
    var isInvited: Int?
    var avgRating: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        username <- map["username"]
        profilePicURL <- map["profilePicURL"]
        _id <- map["_id"]
        isInvited <- map["isInvited"]
        avgRating <- map["avgRating"]
    }
}
