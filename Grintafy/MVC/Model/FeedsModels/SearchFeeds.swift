//
//  SearchFeeds.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/16/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class SearchFeedsResponse: Mappable {
    
    var message: String?
    var list: [SearchFeed]?
    var statusCode: Int?
    var totalCount: Int = 0
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        list <- map["data.data"]
        statusCode <- map["statusCode"]
        totalCount <- map["data.count"]
    }
}

class SearchFeed: Mappable {
    
    var activityImage: [ActivityImage]?
    var _id: String?
    var feedType: String?
    var mainImage: Createdbyimage?
    var images:CampImageData?
    var coverPic: Createdbyimage?
    var name: String?
    var type: String?
    var scoreCard : ScoreCard?
    var profilePicURL: Profilepicurl?
    var fullName: String?
    var date: String?
    var time: String?
    var title: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?


    required init? (map: Map) {
    }
    
    func mapping(map: Map) {
        images <- map["images"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        activityImage <- map["activityImage"]
        _id <- map["_id"]
        feedType <- map["feedType"]
        mainImage <- map["mainImage"]
        name <- map["name"]
        type <- map["type"]
        coverPic <- map["coverPic"]
        scoreCard <- map["scoreCard"]
        profilePicURL <- map["profilePicURL"]
        fullName <- map["fullName"]
        date <- map["date"]
        time <- map["time"]
        title <- map["title"]
    }
}
