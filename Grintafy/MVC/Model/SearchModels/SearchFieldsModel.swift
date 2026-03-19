//
//  SearchFieldsModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 17/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class SearchFieldsModel: Mappable{
    var message: String?
    var data: SearchFieldsData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class SearchFieldsData: Mappable{
    var count: Int?
    var field: [Field]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        count <- map["count"]
        field <- map["field"]
    }
}

class Field: Mappable{
    
    
    var mainImage: MainImage?
    var _id: String?
    var name: String?
    var address: String?
    
    required init?(map: Map){
        if map.JSON["mainImage"] == nil {
            return nil
        }
    }
    
    
    func mapping(map: Map){
        mainImage <- map["mainImage"]
        _id <- map["_id"]
        name <- map["name"]
        address <- map["address"]
    }
}
