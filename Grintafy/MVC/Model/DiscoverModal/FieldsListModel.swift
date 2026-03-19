//
//  FieldsListModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 12/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class FieldsListModel: Mappable{
    var message: String?
    var data: FieldListData?
    var statusCode: Int?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class FieldListData: Mappable{
    var count: Int?
    var fields: [FieldsData]?
    var ads:Advertisement?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        count <- map["count"]
        fields <- map["fields"]
        ads <- map["ad"]
    }
}

class FieldsData: Mappable{
    
    var size: String?
    var distance: Float?
    var avgRating: String?
    var name: String?
    var price: Int?
    var location: [Double]?
    var reviewedBy: Int?
    var groundType: LanguageHandlerString?
    var fieldId: String?
    var mainImage: MainImage?
    var description: String?
    var ownerUserName: String?
    var ownerDescription: String?
    var ownerimage: OwnerImage?
    var slotDuration: String?
    var ownerName: String?
    var ownerMobile: String?
    var ownerId: String?
    var _id: String?
    var downpayment: Int?
    var amenities : [Amenities]?
    var isLiked : Bool?
    var cameraDetails:[CameraDetails]?
    var gLiveExists = false
    var currencyId : Currencies?
    var advertisement:Advertisement?
    var isPromoted:Bool?
    var isManual:Bool?
    
    init(){
        
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        isManual <- map["isManual"]
        isPromoted <- map["isPromoted"]
        size <- map["size"]
        distance <- map["distance"]
        avgRating <- map["avgRating"]
        name <- map["name"]
        price <- map["price"]
        location <- map["location"]
        reviewedBy <- map["reviewedBy"]
        groundType <- map["groundType"]
        fieldId <- map["fieldId"]
        mainImage <- map["mainImage"]
        
        description <- map["description"]
        ownerUserName <- map["ownerUserName"]
        ownerDescription <- map["ownerDescription"]
        
        ownerimage <- map["ownerimage"]
        slotDuration <- map["slotDuration"]
        ownerName <- map["ownerName"]
        ownerMobile <- map["ownerMobile"]
        ownerId <- map["ownerId"]
        _id <- map["_id"]
        downpayment <- map["downpayment"]
        amenities <- map["amenities"]
        isLiked <- map["isLiked"]
        gLiveExists <- map["gLiveExists"]
        cameraDetails <- map["cameraDetails"]
        currencyId <- map["currencyId"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
        

    }
}


class Amenities: Mappable{
    
    var amenitiesId: String?
    var whiteImage : String?
    var greenImage : String?
    var darkModeImage : String?

    var _id  : String?
    var nameAr : String?
    var nameEn : String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        amenitiesId <- map["amenitiesId"]
        whiteImage <- map["whiteImage"]
        greenImage <- map["greenImage"]
        darkModeImage <- map["darkModeImage"]
        _id <- map["_id"]
        nameAr <- map["ar"]
        nameEn <- map["en"]

    }
}

class AcademyListModel: Mappable{
    
    var message: String?
    var data: AcademyListData?
    var statusCode: Int?
    var detailData:Academy?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        detailData <- map["data"]
        statusCode <- map["statusCode"]
    }
}


class AcademyListData: Mappable{
    
    var count: Int?
    var academy: [Academy]?
    var editNumber:Bool?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        count <- map["count"]
        academy <- map["academy"]
        editNumber <- map["editNumber"]
    }
}


class Academy: Mappable{
    
    var pricing:[SubscriptionPricing]?
    var showAcademy:Bool?
    var logoImage: MainImage?
    var name : String?
    var location : [Double]?
    var address : String?
    var _id  : String?
    var price : String?
    var className : String?
    var city : String?
    var country : String?
    var ageGroup : [String]?
    var distance : Double?
    var mainImage : MainImage?
    var academyMedia : [FieldMedia]?
    var description:String?
    var date:Double?
    var paymentType:String?
    var enumPaymentType:ENUM_PAYMENT_TYPE{
        get{
            return ENUM_PAYMENT_TYPE(rawValue: /paymentType) ?? .cash
        }
    }
    var registration:[RegisteredForAcademy]?
    var currencyId:CurrencyId?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        registration <- map["registration"]
        pricing <- map["pricing"]
        paymentType <- map["paymentType"]
        date <- map["date"]
        price <- map["price"]
        logoImage <- map["logoImage"]
        name <- map["name"]
        location <- map["location"]
        address <- map["address"]
        _id <- map["_id"]
        className <- map["className"]
        city <- map["city"]
        country <- map["country"]
        ageGroup <- map["ageGroup"]
        distance <- map["distance"]
        mainImage <- map["mainImage"]
        academyMedia <- map["academyMedia"]
        description <- map["description"]
        showAcademy <- map["showAcademy"]
        currencyId <- map["currencyId"]
        
    }
}

class SubscriptionPricing: Mappable{
    
    var days: Int?
    var vat: Double?
    var totalPrice:Double?
    var price:Double?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        days <- map["days"]
        vat <- map["vat"]
        totalPrice <- map["totalPrice"]
        price <- map["price"]
        
    }
}

class RegisteredForAcademy: Mappable{
    
    var _id: String?
    var joinDate: String?
    var expiryDate:String?
    var timeLeft:Double?
    var renew:Bool?
    var expired:Bool?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        expired <- map["expired"]
        renew <- map["renew"]
        timeLeft <- map["timeLeft"]
        expiryDate <- map["expiryDate"]
        joinDate <- map["joinDate"]
        _id <- map["_id"]
        
    }
}

class CurrencyId: Mappable{
    
    var _id: String?
    var nameAr: String?
    var nameEn:String?

    
    required init?(map: Map){
    }
    
    func mapping(map: Map){

        nameEn <- map["nameEn"]
        nameAr <- map["nameAr"]
        _id <- map["_id"]
        
    }
}
