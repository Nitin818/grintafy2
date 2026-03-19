//
//  ProfileVideosModel.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 11/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class ProfileVideosModel: Mappable{
    
//    var message: String?
//    var data: [Feeds]?
//    var statusCode: Int?
//
//    required init?(map: Map){
//    }
//    func mapping(map: Map){
//        message <- map["message"]
//        data <- map["data"]
//        statusCode <- map["statusCode"]
//    }

    
    var message: String?
    var data: DataClass?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class DataClass: Mappable {
    var feed: [Feeds]?
    var successStories: [Feeds]?
    var count: Int?

    required init?(map: Map){
    }
    func mapping(map: Map){
        successStories <- map["successStories"]
        feed <- map["feed"]
        count <- map["count"]
    }
}

class FeedClass: Mappable {
    var _id: String?
    var activityImage : ActivityImage?
    var commentsNo: Int?
    var likesNo: Int?

    required init?(map: Map){
    }
    func mapping(map: Map){
        _id <- map["_id"]
        activityImage <- map["activityImage"]
        commentsNo <- map["commentsNo"]
        likesNo <- map["likesNo"]
    }
}
