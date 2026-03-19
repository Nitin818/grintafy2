//
//  UserFollowingDataModel.swift
//  Grintafy
//
//  Created by CBL-MacMini on 24/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class UserFollowingDataModel: Mappable {
    
    var message: String?
    var data: UserFollowingModel?
    var statusCode: Int?
    
    required init?( map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class UserFollowingModel: Mappable {
    
    var followingList: [String]?
    
    required init?( map: Map){
    }
    func mapping(map: Map){
        followingList <- map["followingList"]

    }
}
