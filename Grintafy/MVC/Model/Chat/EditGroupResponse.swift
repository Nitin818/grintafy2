//
//  EditGroupResponse.swift
//  Grintafy
//
//  Created by sandeep on 02/04/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class EditGroupResponse: Mappable {
    var groupImage: ProfilePicURL? //used for edit group
    var groupName: String? //used for edit group
    var memberCount: Int = 0 //used for add players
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

        groupImage <- map["data.groupImage"]
        groupName <- map["data.groupName"]
        memberCount <- map["groupId"]
        
    }
}

class GameForVote: Mappable {
    var id: String?
    var title: String?
    var createdBy: String?
    var message: String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        id <- map["_id"]
        title <- map["title"]
        createdBy <- map["createdBy"]
        message <- map["message"]
    }
}

