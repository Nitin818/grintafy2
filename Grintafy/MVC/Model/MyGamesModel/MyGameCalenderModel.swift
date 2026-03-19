//
//  MyGameCalenderModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class MyGameCalenderModel: Mappable{
    
    var message: String?
    var data: [GameDates]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class GameDates : Mappable {
    
    var count: Int?
    var date: String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        count <- map["count"]
        date <- map["date"]
    }
}

