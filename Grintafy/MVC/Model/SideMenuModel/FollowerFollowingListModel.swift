//
//  FollowerFollowingListModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 08/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class FollowerFollowingListModel : NSObject, Mappable {
    
    var message: String?
    var data: [FollowerFollowingData]?
    var statusCode: Int?
    
    required init?( map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

@objc class FollowerFollowingData: NSObject , Mappable{
    @objc var userName: String?
    @objc var profilePicURL: Profilepicurl?
    @objc var fullName: String?
    @objc var _id: String?
    var position: Position?
    var avgRating: String?
    
    var count:Int?
    var isFollowing: Bool?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var isDeleted:Bool?
    var frame:String?
    var grintafyPlus:Bool?

    @objc static func getInstance() -> FollowerFollowingData {
        return FollowerFollowingData()
    }
    
    override init() {
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        grintafyPlus <- map["grintafyPlus"]
        isDeleted <- map["isDeleted"]
        position <- map["position"]
        avgRating <- map["avgRating"]
        count <- map["count"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        fullName <- map["fullName"]
        _id <- map["_id"]
        
        isFollowing <- map["isFollowing"]
    }
}
