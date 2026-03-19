//
//  MatchAndFieldTypeModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 31/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class MatchAndFieldTypeModal: Mappable{
    var message: String?
    var data: MatchAndFieldData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class MatchAndFieldData: Mappable{
    
    var matchType: [LanguageHandlerString]?
    var groundtypes: [LanguageHandlerString]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        matchType <- map["matchType"]
        groundtypes <- map["groundtypes"]
    }
}
