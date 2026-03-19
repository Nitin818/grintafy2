//
//  LastSeenStatus.swift
//  Grintafy
//
//  Created by sandeep on 05/04/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class LastSeenStatus: Mappable {
    var isOnline: Bool = false
    var lastSeen: String?
    var senderId: String?
    
    init(isOnline: Bool) {
        self.isOnline = isOnline
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        senderId <- map["userId"]
        lastSeen <- map["lastSeen"]
        isOnline <- map["isOnline"]
    }
}
