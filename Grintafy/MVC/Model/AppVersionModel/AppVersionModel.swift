//
//  AppVersionModel.swift
//  Grintafy
//
//  Created by OSX on 05/12/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class AppVersionModel: NSObject , Mappable {
    
    var message: String?
    var data: AppVersionData?
    var statusCode: Int?
    
    override init() {
        
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }

}

class AppVersionData : Mappable{
    
    var appVersion : Int?
    var unfonic:[String]?
    var saudiCountries:[String]?
    var saudi:String?
    var outsideSaudi:String?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map){
        
        saudiCountries <- map["saudiCountries"]
        saudi <- map["saudi"]
        outsideSaudi <- map["outsideSaudi"]
        unfonic <- map["unifonic"]
        appVersion <- map["appVersion"]
    }
}
