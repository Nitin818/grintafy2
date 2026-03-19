//
//  UnReadNotificationModel.swift
//  Grintafy
//
//  Created by OSX on 06/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class UnReadNotificationModel : NSObject, Mappable {
    
    var message: String?
    var data: UnReadNotifcationData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class UnReadNotifcationData :NSObject, Mappable {
    
    var unReadCount : Int?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        unReadCount <- map["count"]
    }
}
