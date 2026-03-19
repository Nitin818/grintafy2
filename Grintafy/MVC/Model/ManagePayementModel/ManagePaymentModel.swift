//
//  ManagePaymentModel.swift
//  Grintafy
//
//  Created by OSX on 09/11/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation

import UIKit
import ObjectMapper

class ManagePaymentModel: NSObject , Mappable {
    
    var message: String?
    var data: [ManagePaymentData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class ManagePaymentData: Mappable{
    
    var _id: String?
    var fieldId : FieldData?
    var paymentType: String?
    var bookingId: String?
    var isApproved: Bool?
    var amountPaid: Double?
    var bookingOn: String?
    var paymentMode: String?
    var bookingType: String?
    var duration: String?
    var time: String?
    var date: [String?]?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map){
        
        
        _id <- map["_id"]
        fieldId <- map["fieldId"]
        paymentType <- map["paymentType"]
        bookingId <- map["bookingId"]
        isApproved <- map["isApproved"]
        amountPaid <- map["amountPaid"]
        bookingOn <- map["bookingOn"]
        paymentMode <- map["paymentMode"]
        bookingType <- map["bookingType"]
        duration <- map["duration"]
        time <- map["time"]
        date <- map["date"]
    }
}

