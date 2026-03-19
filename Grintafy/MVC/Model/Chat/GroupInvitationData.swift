//
//  GroupInvitationData.swift
//  Grintafy
//
//  Created by sandeep on 16/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class GroupInvitationData: Mappable {
    
    var games: [PastGame]?
    var players: [GroupMember]?
    var count: Int = 0
    
    required init?(map: Map){
    }
    
    func mapping(map: Map) {
        games <- map["games"]
        players <- map["players"]
        count <- map["count"]
    }
}
