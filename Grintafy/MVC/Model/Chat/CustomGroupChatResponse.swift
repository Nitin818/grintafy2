//
//  Message.swift
//  Grintafy
//
//  Created by sandeep on 20/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class CustomGroupChatResponse: Mappable {
    
    var group : GroupInfo?
    var messages : [ChatMessage]?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map){
        group <- map["group"]
        messages <- map["messages"]
    }
}
