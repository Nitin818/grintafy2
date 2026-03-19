//
//  GetMyBookingsModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 01/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class GetMyBookingsModal: Mappable{
    var message: String?
    var data: [GetMyBookingsData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}
class GetMyBookingsData: Mappable{
    
    var fieldDescription: String?
    var fieldImage: FieldImage?
    var fieldId: String?
    var date: String?
    var fieldLocation: [Float]?
    var fieldType: LanguageHandlerString?
    var time: String?
    var fieldAddress: String?
    var fieldName: String?
    var amountPaid: Int?
    var amountLeft: Int?
    var duration : String?
    var gLiveExists:Bool?
    var enableGLive:Bool?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        enableGLive <- map["enableGLive"]
        gLiveExists <- map["gLiveExists"]
        fieldDescription <- map["fieldDescription"]
        fieldImage <- map["fieldImage"]
        fieldId <- map["fieldId"]
        date <- map["date"]
        fieldLocation <- map["fieldLocation"]
        fieldType <- map["fieldType"]
        time <- map["time"]
        fieldAddress <- map["fieldAddress"]
        fieldName <- map["fieldName"]
        amountPaid <- map["amountPaid"]
        amountLeft <- map["amountLeft"]
        duration <- map["duration"]
    }
}

class FieldImage: Mappable{
    
    var original: String?
    var thumbnail: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        original <- map["original"]
        thumbnail <- map["thumbnail"]
    }
}

