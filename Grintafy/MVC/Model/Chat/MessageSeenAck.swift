//
//  MessageSeenAck.swift
//  Grintafy
//
//  Created by sandeep on 05/04/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class MessageSeenAck: Mappable {
    var senderId : String?
    var messageId: String?
    var gameId: String?
    var groupId: String?
    var receiverId: String?
    var messageStatus: MessageStatus = .waiting
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        senderId <- map["senderId"]
        messageId <- map["messageId"]
        gameId <- map["gameId"]
        groupId <- map["groupId"]
        receiverId <- map["receiverId"]
        
        var status: Int = 0
        status <- map["msg"]
        messageStatus = MessageStatus(rawValue: status) ?? .waiting
    }
}
