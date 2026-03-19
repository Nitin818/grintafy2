//
//  ChatGroupList.swift
//  Grintafy
//
//  Created by sandeep on 19/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class ChatGroupList: Mappable {
    var customGroups : [ChatGroup]?
    var gameGroups : [ChatMessages]?
    var groupsCount: Int = 0
    
    required init?( map: Map) {
    }
    
    func mapping(map: Map) {
        customGroups <- map["groups"]
        gameGroups <- map["games"]
        groupsCount <- map["groupsCount"]
    }
}
