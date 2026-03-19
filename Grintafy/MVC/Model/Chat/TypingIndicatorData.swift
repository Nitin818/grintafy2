//
//  TypingIndicatorData.swift
//  Grintafy
//
//  Created by sandeep on 30/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class TypingIndicatorData: Mappable {
    var senderId : String?
    var senderName: String?
    var type: String?
    var gameId: String?
    var groupId: String?
    var receiverId: String?
    
    init(senderId: String?, senderName: String?, type: String?, gameId: String?) {
        self.senderId = senderId
        self.senderName = senderName
        self.type = type
        self.gameId = gameId
    }
    
    init(senderId: String?, senderName: String?, type: String?, groupId: String?) {
        self.senderId = senderId
        self.senderName = senderName
        self.type = type
        self.groupId = groupId
    }
    
    init(senderId: String?, senderName: String?, type: String?, receiverId: String?) {
        self.senderId = senderId
        self.senderName = senderName
        self.type = type
        self.receiverId = receiverId
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        senderId <- map["senderId"]
        senderName <- map["senderName"]
        type <- map["type"]
        gameId <- map["gameId"]
        groupId <- map["groupId"]
        receiverId <- map["receiverId"]
    }
}
