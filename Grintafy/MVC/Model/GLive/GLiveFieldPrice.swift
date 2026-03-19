//
//  GLiveFieldPrice.swift
//  Grintafy
//
//  Created by Paradox on 07/06/19.
//  Copyright © 2019 com.example. All rights reserved.
//


import Foundation
import ObjectMapper


class GLiveFieldPrice: NSObject, Mappable {
    
    var _id:String?
    var gLiveFieldCost:Double?
    
    required init?(map: Map) { }
    
    func mapping(map: Map) {
        _id <- map["_id"]
        gLiveFieldCost <- map["gLiveFieldCost"]
    }
}
