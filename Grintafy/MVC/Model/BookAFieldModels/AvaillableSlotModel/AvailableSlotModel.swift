//
//  AvailableSlotModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 10/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper
import Foundation

class AvailableSlotModel: Mappable {
    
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
