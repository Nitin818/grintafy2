//
//  PastGame.swift
//  Grintafy
//
//  Created by sandeep on 16/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class PastGame: Mappable {
    
    var _id: String?
    var title: String?
    var time: String?
    var date: String?
    var coverPic: CoverPic?
    var joinedPeople : [GroupMember]?
    var totalPlayers : Int = 0
    var isOpen: Bool = false
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        title <- map["title"]
        time <- map["time"]
        date <- map["date"]
        coverPic <- map["coverPic"]
        _id <- map["_id"]
        joinedPeople <- map["joinedPeople"]
        totalPlayers <- map["totalPlayers"]
    }
}
