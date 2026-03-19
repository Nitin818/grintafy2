//
//  BlockedUserListModel.swift
//  Grintafy
//
//  Created by OSX on 02/11/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class BlockedUserListModel: NSObject , Mappable {

    var message: String?
    var data: [BlockedUserListData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }    
}

class BlockedUserListData: Mappable{
    
    var userName: String?
    var profilePicURL: Profilepicurl?
    var fullName: String?
    var _id: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map) {
    }
    
    func mapping(map: Map){
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        fullName <- map["fullName"]
        _id <- map["_id"]
    }
}

