//
//  PlayerGameStatusModel.swift
//  Grintafy
//
//  Created by OSX on 20/12/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class PlayerGameStatusModel:NSObject ,  Mappable {
    
    var message: String?
    var data: PlayerGameStatusData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class PlayerGameStatusData : Mappable{
    
    var _id : String?
    var date : String?
    var keyType : Int?
    var isCreator : Bool?
    var time : String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        _id <- map["_id"]
        date <- map["date"]
        keyType <- map["keyType"]
        isCreator <- map["isCreator"]
        time <- map["time"]
    }
}

