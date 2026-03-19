//
//  FieldDescriptionModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 10/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class FieldDescriptionModal: Mappable{
    
    var message: String?
    var data: DescriptionData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class DescriptionData: Mappable {
    
    var size: String?
    var groundType: LanguageHandlerString?
    var avgRating: String?
    var description: String?
    var ownerUserName: String?
    var ownerDescription: String?
    var price: Int?
    var location: [Double]?
    var ownerimage: OwnerImage?
    var name: String?
    var address : String?
    var slotDuration: String?
    var amenities: [Amenities]?
    var ownerName: String?
    var reviewedBy: Int?
    var ownerMobile: String?
    var ownerId: String?
    var _id: String?
    var downpayment: Float?
    var mainImage: FieldMedia?
    var isLiked : Bool?
    var guardName : String?
    var guardImage: String?
    var guardContactNo : String?
    var isManual : Bool?
    var webUrl : String?
    var cameraDetails:[CameraDetails]?
    var gLiveExists = false
    var onlineFee:Float?
    var vat:Double?
    var distance:Double?
    var fieldMediaList : [FieldMedia]?
    var advertisement:Advertisement?
    
    init(){
        
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        vat <- map["vat"]
        distance <- map["distance"]
        onlineFee <- map["onlineFee"]
        size <- map["size"]
        groundType <- map["groundType"]
        avgRating <- map["avgRating"]
        description <- map["description"]
        ownerUserName <- map["ownerUserName"]
        ownerDescription <- map["ownerDescription"]
        price <- map["price"]
        location <- map["location"]
        ownerimage <- map["ownerimage"]
        name <- map["name"]
        address <- map["address"]
        slotDuration <- map["slotDuration"]
        amenities <- map["amenities"]
        ownerName <- map["ownerName"]
        reviewedBy <- map["reviewedBy"]
        ownerMobile <- map["ownerMobile"]
        ownerId <- map["ownerId"]
        _id <- map["_id"]
        downpayment <- map["downpayment"]
        mainImage <- map["mainImage"]
        isLiked <- map["isLiked"]
        fieldMediaList <- map["fieldMedia"]
        guardName <- map["guardName"]
        guardImage <- map["guardImage"]
        guardContactNo <- map["guardContactNo"]
        isManual <- map["isManual"]
        webUrl <- map["webUrl"]
        gLiveExists <- map["gLiveExists"]
        cameraDetails <- map["cameraDetails"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
    }
}


class FieldMedia: Mappable{
    
    var original: String?
    var thumbnail: String?
    var _id : String?
    var type : String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        original <- map["original"]
        thumbnail <- map["thumbnail"]
        _id <- map["_id"]
        type <- map["type"]
    }
}





class MainImage: Mappable{
    
    var original: String?
    var thumbnail: String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        original <- map["original"]
        thumbnail <- map["thumbnail"]
    }
}

class OwnerImage: Mappable{
    
    var thumbnail: String?
    var original: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        thumbnail <- map["thumbnail"]
        original <- map["original"]
    }
}
