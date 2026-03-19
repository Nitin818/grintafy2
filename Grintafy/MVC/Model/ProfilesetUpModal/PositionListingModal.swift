//
//  PositionListingModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 21/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class PositionListingModal: Mappable{
    
    var message: String?
    var data: [LanguageHandlerString]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}
class PositionListingData: Mappable{
    
    var position: String?
    var code: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        position <- map["position"]
        code <- map["code"]
    }
}
