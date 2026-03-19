//
//  SponserListModel.swift
//  Grintafy
//
//  Created by NAVEEN on 03/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class SponserListModel: Mappable{
    var message: String?
    var data: SponsorData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class SponsorData:Mappable{
    
    var showLiveStream:Bool?
    var showAchievement:Bool?
    var sponsorTitleEn: String?
    var sponsorTitleAr:String?
    var sponsors: [SponserListData]?
    var challenge:Bool?
    var iosSplash:String?
    var packages:[PackageDiscountedData]?
    var banners:[String]?
    var aspectRatio:Double?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        aspectRatio <- map["aspectRatio"]
        banners <- map["banners"]
        packages <- map["packages"]
        showLiveStream <- map["showLiveStream"]
        showAchievement <- map["showAchievement"]
        iosSplash <- map["iosSplash"]
        challenge <- map["challenge"]
        sponsorTitleEn <- map["sponsorTitleEn"]
        sponsorTitleAr <- map["sponsorTitleAr"]
        sponsors <- map["sponsors"]
    }
}

class PackageDiscountedData: Mappable{
    
    
    var monthlyDiscount: Double?
    var name: String?
    var yearlyPrice: Double?
    var monthlyPrice:Double?
    var yearlyDiscount:Double?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        name <- map["name"]
        yearlyPrice <- map["yearlyPrice"]
        monthlyPrice <- map["monthlyPrice"]
        monthlyDiscount <- map["monthlyDiscount"]
        yearlyDiscount <- map["yearlyDiscount"]

    }
}

class SponserListData: Mappable{
    
    
    var sponsorsImage: Sponsorsimage?
    var _id: String?
    var name: String?
    var challenge:Bool?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        challenge <- map["challenge"]
        sponsorsImage <- map["sponsorsImage"]
        _id <- map["_id"]
        name <- map["name"]
    }
}



class Sponsorsimage: Mappable{
    var thumbnail: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        thumbnail <- map["thumbnail"]
    }
}
