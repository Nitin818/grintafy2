//
//  CancelBookingModel.swift
//  Grintafy
//
//  Created by OSX on 04/12/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class CancelBookingModel: Mappable{
    
    var message: String?
    var data: CancelBookingData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map) {
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class CancelBookingData: Mappable{
    
    var msg: String?
    var refundAmount: Float?
    var payonsite : Bool?
    var downPayment:Bool?
    var paidAmount:Float?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        paidAmount <- map["paidAmount"]
        msg <- map["msg"]
        refundAmount <- map["refundAmount"]
        payonsite <- map["payonsite"]
        downPayment <- map["downPayment"]
    }
}
