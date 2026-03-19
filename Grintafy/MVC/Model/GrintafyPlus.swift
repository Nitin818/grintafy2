//
//  GrintafyPlus.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 03/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//
import Foundation
import ObjectMapper

class ProfileViewerRoot:Mappable{
    
    var list: [ProfileViewerData]?
    var count:Int?

    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        count <- map["count"]
        list <- map["list"]
    
    }
    
}

class ProfileViewerData:Mappable,Hashable{
    
    static func == (lhs: ProfileViewerData, rhs: ProfileViewerData) -> Bool {
        lhs._id == rhs._id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(_id)
    }
    
    var _id: String?
    var title:String?
    var subTitle:String?
    var userName: String?
    var fullName:String?
    var grintafyPlus:Bool?
    var profilePicURL:ProfilePicURL?
    var shield:Int?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var frame:String?
    var createdOn:String?

    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        createdOn <- map["createdOn"]
        subTitle <- map["subTitle"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]
        title <- map["title"]
        profilePicURL <- map["profilePicURL"]
        grintafyPlus <- map["grintafyPlus"]
        userName <- map["userName"]
        fullName <- map["fullName"]
        _id <- map["_id"]
        
    }
    
}
