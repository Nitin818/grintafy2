//
//  WithdrawModel.swift
//  Grintafy
//
//  Created by Apple on 18/02/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class WithdrawModel:Mappable{
    var statusCode:Int?
    var data:WithdrawData?
    var message:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class WithdrawData:Mappable{
    
    var statusCode:Int?
    var customMessage:WithdrawData?
    var type:String?
    var popupMsg:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        customMessage <- map["customMessage"]
        type <- map["type"]
        popupMsg <- map["popupMsg"]
        statusCode <- map["statusCode"]
    }
}
