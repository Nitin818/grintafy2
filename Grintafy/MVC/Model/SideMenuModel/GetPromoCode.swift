//
//  GetPromoCode.swift
//  Grintafy
//
//  Created by OSX on 28/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class GetPromoCodeModel: Mappable {
    
    var message: String?
    var data: [PromoCodeData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class PromoCodeData: Mappable {
    
    var imageURL: ImageURL?
    var _id: String?
    var description: String?
    var promoCode: String?
    var startDate : String?
    var endDate : String?
    var discountAmount : Int?
    var fieldData  : FieldData?
    var promoType : String?

    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        imageURL <- map["imageURL"]
        _id <- map["_id"]
        description <- map["description"]
        promoCode <- map["promoCode"]
        startDate <- map["startDate"]
        endDate <- map["endDate"]
        discountAmount <- map["discountAmount"]
        fieldData  <- map["fieldId"]
        promoType <- map["promoType"]
    }
}

class ImageURL: Mappable {
    
    var thumbnail: String?
    var original: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        thumbnail <- map["thumbnail"]
        original <- map["original"]
    }
}

class FieldData: Mappable {
    
    var _id: String?
    var name: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        _id <- map["_id"]
        name <- map["name"]
    }
}


class PromoCodeDataNew: Mappable {
    
    var _id: String?
    var type: String?
    var amount: Double?
    var end : String?
    var subtitle : String?
    var forType : String?
    var code:String?
    var premium:Bool?
    var usage:PromoCodeUsage?

    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        premium <- map["premium"]
        code <- map["code"]
        _id <- map["_id"]
        type <- map["type"]
        amount <- map["amount"]
        end <- map["end"]
        subtitle <- map["subTitle"]
        forType <- map["for"]
        usage <- map["usage"]
    }
}

class PromoCodeUsage: Mappable {
    
    var limit: Int?
    var used: Int?

    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        limit <- map["limit"]
        used <- map["used"]


    }
}


class ProfilePopupData: Mappable {
    
    var popup: Bool?
    var nationalityField:Bool?
    var dobField:Bool?
    var mobileNoField:Bool?
    var cityField:Bool?
    var countryField:Bool?
    var secondaryPositionField:Bool?
    var fullNameField:Bool?
    var primaryPositionField:Bool?

    required init?(map: Map){
    }
    func mapping(map: Map){
        
        nationalityField <- map["fields.nationalityField"]
        primaryPositionField <- map["fields.primaryPositionField"]
        dobField <- map["fields.dobField"]
        mobileNoField <- map["fields.mobileNoField"]
        cityField <- map["fields.cityField"]
        countryField <- map["fields.countryField"]
        secondaryPositionField <- map["fields.secondaryPositionField"]
        fullNameField <- map["fields.fullNameField"]
        popup <- map["popup"]

    }
}

