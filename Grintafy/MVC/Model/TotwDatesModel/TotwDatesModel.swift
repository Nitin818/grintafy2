//
//  TotwDatesModel.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 26/05/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class TotwDatesModel: Mappable{
    
    var message: String?
    var data: [String]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
    
}

