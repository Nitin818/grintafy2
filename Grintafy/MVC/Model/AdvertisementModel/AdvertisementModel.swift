//
//  AdvertisementModel.swift
//  Grintafy
//
//  Created by OSX on 06/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class AdvertisementModel : NSObject, Mappable {
    
    var message: String?
    var data: AdvertisementData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class AdvertisementData : NSObject , Mappable {
    
    var AdsImage : CoverPic?
    var id : String?
    var adsUrl : String?
    var descr : String?
    var adsTitle : String?
    var adsType : Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        AdsImage <- map["adImageURL"]
        id <- map["_id"]
        adsUrl <- map["adWebsiteURL"]
        descr <- map["description"]
        adsTitle <- map["adTitle"]
        adsType <- map["adType"]
        

    }
}
