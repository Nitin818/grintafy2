//
//  LiveCommentsData.swift
//  Grintafy
//
//  Created by Apple on 29/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class LiveCommentsData: Mappable {
    var comments: [LiveComment]?
    var count: Int = 0
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        comments <- map["comments"]
        count <- map["count"]
    }
}
