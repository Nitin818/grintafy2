//
//  RegisterModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class RegisterModal: Mappable{
    
    var message: String?
    var data: UserData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class UserData: Mappable{
    
    var accessToken: String?
    var language: String?
    var mobileNo: String?
    var profileSetUpStep: String?
    var message: String?
    var isVerified: Bool?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        accessToken <- map["accessToken"]
        language <- map["language"]
        mobileNo <- map["mobileNo"]
        profileSetUpStep <- map["profileSetUpStep"]
        message <- map["message"]
        isVerified <- map["isVerified"]
    }
}
