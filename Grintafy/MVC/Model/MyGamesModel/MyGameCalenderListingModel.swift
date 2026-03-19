//
//  MyGameCalenderListingModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class MyGameCalenderListingModel : Mappable {

    var message: String?
    var data: [GamesListData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
    
}

//class CalenderGameListing: Mappable{
//    
//    var distance: Float?
//    var description: String?
//    var title: String?
//    var price: Int?
//    var date: String?
//    var coverPic: ProfilePicURL?
//    var location: [Float]?
//    var time: String?
//    var isPrivate: Int?
//    var matchType: String?
//    var _id: String?
//    
//    required init?(map: Map){
//    }
//    func mapping(map: Map){
//        distance <- map["distance"]
//        description <- map["description"]
//        title <- map["title"]
//        price <- map["price"]
//        date <- map["date"]
//        coverPic <- map["coverPic"]
//        location <- map["location"]
//        time <- map["time"]
//        isPrivate <- map["isPrivate"]
//        matchType <- map["matchType"]
//        _id <- map["_id"]
//    }
//}
