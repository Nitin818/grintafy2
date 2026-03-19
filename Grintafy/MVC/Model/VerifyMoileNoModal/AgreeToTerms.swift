//
//  AgreeToTerms.swift
//  Grintafy
//
//  Created by Sierra 4 on 20/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class AgreeToTerms: Mappable{
    var message: String?
    var data: AgreeToTermsData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class AgreeToTermsData: Mappable{
    var accessToken: String?
    var language: String?
    var mobileNo: String?
    var profileSetUpStep: String?
    var isAgreeToTerms: Int?
    var isVerified: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        accessToken <- map["accessToken"]
        language <- map["language"]
        mobileNo <- map["mobileNo"]
        profileSetUpStep <- map["profileSetUpStep"]
        isAgreeToTerms <- map["isAgreeToTerms"]
        isVerified <- map["isVerified"]
    }
}
