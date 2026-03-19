//
//  LikedFieldsModel.swift
//  Grintafy
//
//  Created by OSX on 20/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class LikedFieldsModel: Mappable{
    var message: String?
    var data: [FieldsData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

//class LikedfieldData: Mappable{
//    
//    var size: String?
//    var distance: Float?
//    var groundType: String?
//    var avgRating: String?
//    var description: String?
//    var price: Int?
//    var mainImage: MainImage?
//    var amenities: [AmenitiesData]?
//    var location: [Float]?
//    var reviewedBy: Int?
//    var intSize: Int?
//    var likedBy: [String]?
//    var fieldId: String?
//    var name: String?
//    
//    required init?(map: Map){
//    }
//    func mapping(map: Map){
//        size <- map["size"]
//        distance <- map["distance"]
//        groundType <- map["groundType"]
//        avgRating <- map["avgRating"]
//        description <- map["description"]
//        price <- map["price"]
//        mainImage <- map["mainImage"]
//        amenities <- map["amenities"]
//        location <- map["location"]
//        reviewedBy <- map["reviewedBy"]
//        intSize <- map["intSize"]
//        likedBy <- map["likedBy"]
//        fieldId <- map["fieldId"]
//        name <- map["name"]
//    }
//}
//
//class AmenitiesData: Mappable{
//    var greenImage: String?
//    var _id: String?
//    var whiteImage: String?
//    var amenitiesId: String?
//    var name: String?
//    
//    required init?(map: Map){
//    }
//    func mapping(map: Map){
//        greenImage <- map["greenImage"]
//        _id <- map["_id"]
//        whiteImage <- map["whiteImage"]
//        amenitiesId <- map["amenitiesId"]
//        name <- map["name"]
//    }
//}
