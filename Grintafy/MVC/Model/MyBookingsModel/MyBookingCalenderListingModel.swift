//
//  MyBookingCalenderListingModel.swift
//  Grintafy
//
//  Created by OSX on 26/12/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class MyBookingCalenderListingModel : NSObject ,  Mappable {
    
    var message: String?
    var data: [MyBookingsList]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
    
}
