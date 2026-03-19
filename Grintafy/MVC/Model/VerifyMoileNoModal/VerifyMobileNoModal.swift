//
//  VerifyMoileNoModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class VerifyMobileNoModal: Mappable{
    var message: String?
    var data: VerifyData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class VerifyData: Mappable{
    var mobileNo: String?
    var profileSetUpStep: String?
    var accessToken: String?
    var language: String?
    var isVerified: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        mobileNo <- map["mobileNo"]
        profileSetUpStep <- map["profileSetUpStep"]
        accessToken <- map["accessToken"]
        language <- map["language"]
        isVerified <- map["isVerified"]
    }
}


class RemovePlayerModel: Mappable{
    var message: String?
    var data: String?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}


