//
//  RatePlayerListingModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 12/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class RatePlayerListingModel: Mappable {

    
    var message: String?
    var data: [RatePlayerData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class RatePlayerData: Mappable{
    
    var userName: String?
    var fullName: String?
    var profilePicURL: ProfilePicURL?
    var _id: String?
    var position: Position?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var grintafyPlus:Bool?

    init(data:JoinedPeople?) {
        self.userName = data?.userName
        self.fullName = data?.fullName
        self.profilePicURL = data?.profilePicURL
        self._id = data?._id
        self.position = data?.position
        self.gender = data?.gender
        self.frame = data?.frame
    }
    
    init() {}
    
    init(userName:String?, fullName:String?, profilePicURL: ProfilePicURL?, _id:String?, position: Position?) {
        self.userName = userName
        self.fullName = fullName
        self.profilePicURL = profilePicURL
        self._id = _id
        self.position = position
        
    }
    
    required init?(map: Map) { }
    
    func mapping(map: Map){
        
        grintafyPlus <- map["grintafyPlus"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        userName <- map["userName"]
        fullName <- map["fullName"]
        profilePicURL <- map["profilePicURL"]
        _id <- map["_id"]
        position <- map["position"]
    }
}
