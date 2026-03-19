//
//  SideMenuModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 27/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

import ObjectMapper

class SideMenuModel: Mappable{
    
    var message: String?
    var data: MenuUserData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class MenuUserData: Mappable{
    var gamePlayed:Int?
    var gameCreated:Int?
    var currencyToCoin:[String:Int]?
    var stores:[StorePremium]?
    var validTo:Double?
    var frame:String?
    var journey: Journey?
    var shield : Int?
    var userName: String?
    var city : LanguageHandlerString?
    var dob : String?
    var orgAvgRating:Double?
    var rating: String?
    var profilePicUrl: Profilepicurl?
    var vatPercent:Double?
    var ratedBy: Int?
    var followers: Int?
    var following: Int?
    var fullName: String?
    var promoCount : Int?
    var unreadChats: Int = 0
    var unreadCount: Int = 0
    var liveRating: String?
    var isGliveEnbled: Bool?
    var liveRatedBy: Int?
    var position: Position?
    var grintaVerified = false
    var gender:String?
    var achievementSeen:Bool = false
    var xp:Int?
    var streak:Int?
    var feedDot:Bool?
    var package:String?
    var grintafyPlusSince:Double?
    var grintafyPlus:Bool?
    var packageEnum:ENUM_SUBSCRIPTION_TYPE{
        return ENUM_SUBSCRIPTION_TYPE(rawValue: ^gplus?.package) ?? .none
    }
    var freePackage:Bool?
    var biometricPopup:Bool?
    var socialLink:String?
    var dataEnter:Bool?
    var gplus:MenuUserData?
    var coins:gameCoinss?
    var gPlusForCashGame:Bool?
    var showTryOut:Bool?
    var gamePopup:Bool?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        coins <- map["coins"]
        socialLink <- map["socialLink"]
        dataEnter <- map["dataEnter"]
        freePackage <- map["freePackage"]
        biometricPopup <- map["biometricPopup"]
        gameCreated <- map["gameCreated"]
        gamePlayed <- map["gamePlayed"]
        validTo <- map["validTo"]
        orgAvgRating <- map["orgAvgRating"]
        grintafyPlus <- map["grintafyPlus"]
        grintafyPlusSince <- map["grintafyPlusSince"]
        package <- map["package"]
        feedDot <- map["feedDot"]
        streak <- map["streak"]
        journey <- map["journey"]
        
        shield <- map["shield"]
        frame <- map["frame"]
        achievementSeen <- map["achievementSeen"]
        gender <- map["gender"]
        xp <- map["xp"]
        userName <- map["userName"]
        city <- map["city"]
        dob <- map["dob"]
        rating <- map["rating"]
        profilePicUrl <- map["profilePicUrl"]
        vatPercent <- map["vatPercent"]
        ratedBy <- map["ratedBy"]
        followers <- map["followers"]
        following <- map["following"]
        fullName <- map["fullName"]
        promoCount <- map ["promoCount"]
        unreadChats <- map["unreadChats"]
        unreadCount <- map ["unreadCount"]
        liveRating <- map["liveRating"]
        liveRatedBy <- map["liveRatedBy"]
        isGliveEnbled <- map["glive"]
        position <- map["position"]
        grintaVerified <- map["grintaVerified"]
        gplus <- map["gplus"]
        gPlusForCashGame <- map["gPlusForCashGame"]
        currencyToCoin <-  map["currencyToCoin"]
        stores <- map["stores"]
        showTryOut <- map["showTryOut"]
        gamePopup <- map["gamePopup"]
        if rating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["rating"]
            rating = floatValue.toString
        }
        
        if liveRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveRating"]
            liveRating = floatValue.toString
        }
    }
}
