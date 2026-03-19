//
//  PostDetailModel.swift
//  Grintafy
//
//  Created by OSX on 29/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class PostDetailModel: NSObject , Mappable{

    var message: String?
    var data: Feeds?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
    
}
