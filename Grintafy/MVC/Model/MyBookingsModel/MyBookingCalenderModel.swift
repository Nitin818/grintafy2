//
//  MyBookingCalenderModel.swift
//  Grintafy
//
//  Created by OSX on 23/12/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class MyBookingCalenderModel: Mappable{
    
    var message: String?
    var data: [BookingDates]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class BookingDates : Mappable {
    
    var count: Int?
    var date: String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        count <- map["count"]
        date <- map["date"]
    }
}
