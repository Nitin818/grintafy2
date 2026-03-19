//
//  GroupInfo.swift
//  Grintafy
//
//  Created by sandeep on 24/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class GroupInfo: Mappable {
    var _id : String?
    var groupImage: ProfilePicURL?
    var groupName: String?
    var members: Int = 0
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

        _id <- map["_id"]
        groupImage <- map["groupImage"]
        groupName <- map["groupName"]
        members <- map["members"]
    }
}
