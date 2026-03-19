//
//  HomeFeedsNwModel.swift
//  Grintafy
//
//  Created by OSX on 27/07/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class HomeFeedsNwModel: NSObject , Mappable{
    
    var data : HomeFeedsNwData?
    var message : String?
    var statusCode : Int?
    
    override init() {
        super.init()
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        data <- map["data"]
        message <- map["message"]
        statusCode <- map["statusCode"]
    }
}


class HomeFeedsNwData: NSObject , Mappable{
    
   var feeds : [FeedsModel]?
    
    override init() {
        super.init()
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        feeds <- map["feeds"]

    }
}


class FeedsModel: NSObject , Mappable{
    
    var id : String?
    var activityImage : [ActivityImage]?
    var commentList : [CommentListNw]?
    var comments : Int?
    var createdById : String?
    var createdByUserName : String?
    var createdByimage : Createdbyimage?
    var createdOn : String?
    var feedType : String?
    var isLikedPost : Bool?
    var likedBy : [String]?
    var likes : Int?
    var location : String?
    var scoreCard : ScoreCard?
    var suggestionlist : [Suggestionlist]?
    var tagList : [TagedUsers]?
    var textFeed : String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    override init() {
        super.init()
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        id <- map["_id"]
        activityImage <- map["activityImage"]
        commentList <- map["commentList"]
        comments <- map["comments"]
        createdById <- map["createdById"]
        createdByUserName <- map["createdByUserName"]
        createdByimage <- map["createdByimage"]
        createdOn <- map["createdOn"]
        feedType <- map["feedType"]
        isLikedPost <- map["isLikedPost"]
        likedBy <- map["likedBy"]
        likes <- map["likes"]
        location <- map["location"]
        scoreCard <- map["scoreCard"]
        suggestionlist <- map["suggestionlist"]
        tagList <- map["tagList"]
        textFeed <- map["textFeed"]
        }
}


class CommentListNw: NSObject,  Mappable{

    
    var id : String?
    var comment : String?
    var commentedOn : String?
    var tagedUsers : [TagedUsers]?
    var userId : SenderData?
    var userImage : String?
    var userName : String?
    
    override init() {
        super.init()
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map) {
        
        id <- map["_id"]
        comment <- map["comment"]
        commentedOn <- map["commentedOn"]
        tagedUsers <- map["tagedUsers"]
        userId <- map["userId"]
        userImage <- map["userImage"]
        userName <- map["userName"]
    }
}

