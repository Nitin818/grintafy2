//
//  ProfileFeedsModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 08/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class ProfileFeedsModel : Mappable{
    
    var message: String?
    var data: [Feeds]?
    var feeds:[Feeds]?
    var data1: Feeds?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        feeds <- map["feeds"]
        data1 <- map["data"]
        statusCode <- map["statusCode"]
    }
}
