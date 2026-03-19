//
//  ChatGroupDetails.swift
//  Grintafy
//
//  Created by sandeep on 26/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class ChatGroupDetails: ChatGroup {
    var createdOn: String?
    var members: [GroupMember]?
    
    required init?( map: Map) {
        super.init(map: map)
    }
    
    override func mapping(map: Map) {
        super.mapping(map: map)
        
        createdOn <- map["createdOn"]
        members <- map["members"]
    }
}
