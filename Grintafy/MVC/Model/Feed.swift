//
//  Feed.swift
//  StreamLabsAssignment
//
//  Created by Jude on 16/02/2019.
//  Copyright © 2019 streamlabs. All rights reserved.
//

import Foundation
import ObjectMapper

struct Feed: Decodable {
    
    let id: Int
    let url: URL
   
}

class FeedMainRoot:Mappable{
    
    var dataTags: [FeedTags]?
    var dataCategories: [FeedCategories]?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        dataTags <- map["data"]
        dataCategories <- map["data"]
  
    }
    
}

class FeedTags: Mappable{
    
    var _id: String?
    var tag: String?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        _id <- map["_id"]
        tag <- map["tag"]
  
    }
    
}

class FeedCategories: Mappable{
    
    var _id: String?
    var en: String?
    var ar: String?
    var darkMode:ModeOf?
    var lightMode:ModeOf?
    var isSelected:Bool = false
    var label:Int?
    var title:String?{
        return L102Language.isRTL ? ar : en
    }
    var image:String?
    var video:String?
    var week:String?
    var startDate:String?
    var endDate:String?
    var votes:Int?
    var categoryId:FeedCategories?
    var feedForVote:Int?
    var isVoted:Bool?
//    var votingFeed:Int?
    var timeLeft:Int{
        
        let endDateSeconds = ^endDate?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let startDateSeconds = Date().millisecondsSince1970 / 1000

        return Int(endDateSeconds - startDateSeconds)
        
    }
    
    required init?(map: Map){
    }
    
    init(_id:String?,en:String?,ar:String?,darkMode:ModeOf?,lightMode:ModeOf?){
        
        self._id = _id
        self.en = en
        self.ar = ar
        self.darkMode = darkMode
        self.lightMode = lightMode
        
    }
    
    init(_id:String?){
        self._id = _id

    }
    
    func mapping(map: Map){
        
//        votingFeed <- map["votingFeed"]
        isVoted <- map["isVoted"]
        feedForVote <- map["feedForVote"]
        categoryId <- map["categoryId"]
        votes <- map["votes"]
        startDate <- map["startDate"]
        endDate <- map["endDate"]
        week <- map["week"]
        label <- map["label"]
        video <- map["video"]
        image <- map["image"]
        _id <- map["_id"]
        en <- map["en"]
        ar <- map["ar"]
        lightMode <- map["lightMode"]
        darkMode <- map["darkMode"]
         
    }
    
}

class ModeOf: Mappable{
    
    var active: String?
    var inactive: String?
    var activeImage:UIImage?
    var inActiveImage:UIImage?
    
    init(activeImage:UIImage?,inActiveImage:UIImage?) {
        
        self.activeImage = activeImage
        self.inActiveImage = inActiveImage
        
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        active <- map["active"]
        inactive <- map["inactive"]
    }
    
}
