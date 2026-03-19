//
//  Voters.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/24/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import Foundation
import ObjectMapper
import EZSwiftExtensions

class VotersData : Mappable {
    var voters : [Voter]?
    var leftVotes : Int = 0
    var _id : String?
    var leftVoters : [Voter]?
    var createdBy : CreatedBy?
    var votes : Int = 0
    
    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        
        voters <- map["voters"]
        leftVotes <- map["leftVotes"]
        _id <- map["_id"]
        leftVoters <- map["leftVoters"]
        createdBy <- map["createdBy"]
        votes <- map["votes"]
    }
}


class countsData : Mappable {
    var standBy : Int?
    var joined : Int?
    var invited : Int?
    var teamB : Int?
    var captainRequests : Int?
    var requested : Int?
    var teamA : Int?
    var paymentPending : Int?
    var teamOne : Int?
    
    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        standBy <- map["standBy"]
        joined <- map["joined"]
        invited <- map["invited"]
        teamB <- map["teamB"]
        captainRequests <- map["captainRequests"]
        requested <- map["requested"]
        teamA <- map["teamA"]
        paymentPending <- map["paymentPending"]
        teamOne <- map["teamOne"]
        
    }
}

class CreatedBy : Mappable {
    var disableShieldInteraction: Bool = false   // ✅ NEW FLAG
    var _id : String?
    var avgRating : String?
    var profilePicURL : Profilepicurl?
   // var profilePicURL : ProfilePicUrl?
    var userName : String?
    var fullName : String?
    
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var countryCode:String?
    var mobileNo:String?
    var position: Position?
    var label : String?
    
    var qualityRating:Float?
    var commitmentRating:Float?
    var cooperativenessRating:Float?
    var attitudeRating:Float?
    var punctualityRating:Float?
    var isDetailRatingOpened:Bool = false
    var clubAccount:Bool?

    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        
        position <- map["position"]
        mobileNo <- map["mobileNo"]
        countryCode <- map["countryCode"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]
        clubAccount <- map["clubAccount"]
        _id <- map["_id"]
        avgRating <- map["avgRating"]
        profilePicURL <- map["profilePicURL"]
        userName <- map["userName"]
        fullName <- map["fullName"]
        label <- map["label"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
    }
}

class CreatedBy1 : Mappable {
    var disableShieldInteraction: Bool = false   // ✅ NEW FLAG
    var _id : String?
    var avgRating : String?
    var profilePicURL : Profilepicurl?
   // var profilePicURL : ProfilePicUrl?
    var userName : String?
    var fullName : String?
    
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var countryCode:String?
    var mobileNo:String?
    var position: Position?
    var label : String?
    
    var qualityRating:Float?
    var commitmentRating:Float?
    var cooperativenessRating:Float?
    var attitudeRating:Float?
    var punctualityRating:Float?
    var isDetailRatingOpened:Bool = false
    var clubAccount:Bool?

    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        
        position <- map["position"]
        mobileNo <- map["mobileNo"]
        countryCode <- map["countryCode"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]
        clubAccount <- map["clubAccount"]
        _id <- map["_id"]
        avgRating <- map["avgRating"]
        profilePicURL <- map["profilePicURL"]
        userName <- map["userName"]
        fullName <- map["fullName"]
        label <- map["label"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
    }
}

class Voter : Mappable {
    var _id : String?
    var avgRating : String?
    var profilePicURL : ProfilePicURL?
    var userName : String?
    var fullName : String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        _id <- map["_id"]
        avgRating <- map["avgRating"]
        profilePicURL <- map["profilePicURL"]
        userName <- map["userName"]
        fullName <- map["fullName"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
    }
    
    
    func openOtherUserProfile(){
        guard let id = _id else {return}
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        let navigationController = UINavigationController(rootViewController: vc)
        vc.modalPresentationStyle = .overFullScreen
        navigationController.isNavigationBarHidden = true
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)
    }
    
}
