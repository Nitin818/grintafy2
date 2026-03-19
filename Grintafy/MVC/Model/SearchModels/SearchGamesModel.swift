//
//  SearchGamesModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 17/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class SearchGamesModel : Mappable {
    
    
    var message: String?
    var data: SearchGamesData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class SearchGamesData : Mappable{
    
    
    var count: Int?
    var gameList: [GamesListModel]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        count <- map["count"]
        gameList <- map["field"]
    }
}

class GamesListModel : Mappable {
    
    
    var distance: Float?
    var _id: String?
    var title: String?
    var isCreator: Int?
    var keyType: Int?
    
    required init?(map: Map){
        if map.JSON["keyType"] == nil {
            return nil
        }
    }
    
    func mapping(map: Map){
        distance <- map["distance"]
        keyType <- map["keyType"]
        _id <- map["_id"]
        title <- map["title"]
        isCreator <- map["isCreator"]
    }
}

