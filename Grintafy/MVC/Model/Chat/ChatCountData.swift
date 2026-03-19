//
//  ChatCountData.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/31/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class ChatCountData: Mappable {
    var count: Int = 0
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        count <- map["count"]
    }
}
