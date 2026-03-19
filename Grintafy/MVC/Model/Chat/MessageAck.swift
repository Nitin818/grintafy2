//
//  MessageAck.swift
//  Grintafy
//
//  Created by sandeep on 04/04/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class MessageAck: Mappable {
    var date: String?
    var msgId: String?
    var msgStatus: MessageStatus = .sent
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        date <- map["date"]
        msgId <- map["msgId"]
        msgStatus <- map["msgStatus"]
        
        var status: Int = 1
        status <- map["msgStatus"]
        msgStatus = MessageStatus(rawValue: status) ?? .sent
    }
}

