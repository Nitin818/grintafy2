//
//  MyBookingsModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 13/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class MyBookingsModel: Mappable{
    
    var message: String?
    var data: MyBookingsData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class MyBookingsData: Mappable{
    
    var past: [MyBookingsList]?
    var upcoming: [MyBookingsList]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        past <- map["past"]
        upcoming <- map["upcoming"]
    }
}

class MyBookingsList: Mappable{
    
    //upcoming+past
    
    var fieldImage: FieldImage?
    var duration : String?
    var joined: Int?
    var fieldId: String?
    var fieldName: String?
    var amountLeft: Float?
    var time: String?
    var date: String?
    var _id: String?
    var amountPaid : Float?
    var gameTitle: String?
    var isGame : Bool?
    var fieldAddress : String?
    var fieldLocation: [Double]?
    var fieldType : LanguageHandlerString?
    var fieldSize : LanguageHandlerString?
    var rating: Rating?
    var gameId : String?
    var isApproved : Bool?
    var originalAmount: Float?
    var isUpcoming :Bool?
    var transactionId:String?
    var gliveEnabled:Bool = false
    var paymentMethod:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        fieldSize <- map["fieldSize"]
        paymentMethod <- map["paymentMethod"]
        transactionId <- map["transactionId"]
        fieldImage <- map["fieldImage"]
        duration <- map["duration"]
        joined <- map["joined"]
        fieldId <- map["fieldId"]
        fieldName <- map["fieldName"]
        amountLeft <- map["amountLeft"]
        time <- map["time"]
        date <- map["date"]
        _id <- map["_id"]
        amountPaid <- map["amountPaid"]
        gameTitle <- map["gameTitle"]
        isGame <- map["isGame"]
        fieldAddress <- map["fieldAddress"]
        fieldLocation <- map["fieldlocation"]
        fieldType <- map["fieldType"]
        rating <- map["rating"]
        gameId <- map["gameId"]
        isApproved <- map["isApproved"]
        isUpcoming <- map["isUpcoming"]
        originalAmount <- map["originalAmount"]
        
        gliveEnabled <- map["gliveEnabled"]
    }
}


class Rating: Mappable{
    
    var rating: Float?
    var review: String?
    var _id: String?
    var ratedOn: String?
    var ratedBy: String?
    
    init(rating:Float?,review:String?,ratedBy:String?) {
        self.rating = rating
        self.review = review
        self.ratedBy = ratedBy
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        rating <- map["rating"]
        review <- map["review"]
        _id <- map["_id"]
        ratedOn <- map["ratedOn"]
        ratedBy <- map["ratedBy"]
    }
}
