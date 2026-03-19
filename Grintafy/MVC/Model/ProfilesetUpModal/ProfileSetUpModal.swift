//
//  ProfilesetUpModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class ProfileSetUpModal: Mappable{
    var message: String?
    var data: ProfileSetUpData?
    
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}
class ProfileSetUpData: Mappable{
    
    var countryCode: String?
    var isDeleted: Int?
    var city: String?
    var district: String?
    var profileSetUpStep: String?
    var isLogin: Int?
    var state: String?
    var isAgreeToTerms: Int?
    var email: String?
    var isVerified: Int?
    var description: String?
    var nationality: String?
    var fullName: String?
    var currentLocation: [Float]?
    var userName: String?
    var profilePicURL: Profilepicurl?
    var language: String?
    var accessToken: String?
    var dob: String?
    var mobileNo: String?
    var skills: Skills?
    var position: Position?
    var _id: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map){
    }
    func mapping(map: Map){
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        countryCode <- map["countryCode"]
        isDeleted <- map["isDeleted"]
        city <- map["city"]
        district <- map["district"]
        profileSetUpStep <- map["profileSetUpStep"]
        isLogin <- map["isLogin"]
        state <- map["state"]
        isAgreeToTerms <- map["isAgreeToTerms"]
        email <- map["email"]
        isVerified <- map["isVerified"]
        description <- map["description"]
        nationality <- map["nationality"]
        fullName <- map["fullName"]
        currentLocation <- map["currentLocation"]
        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        language <- map["language"]
        accessToken <- map["accessToken"]
        dob <- map["dob"]
        mobileNo <- map["mobileNo"]
        skills <- map["skills"]
        position <- map["position"]
        _id <- map["_id"]
    }
}

class Profilepicurl: NSObject , Mappable{
    
    var thumbnail: String?
    var original: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map){
    }
    
    init?(thumbnail: String? , original: String? ){
        self.thumbnail = thumbnail
        self.original = original
        
    }
    func mapping(map: Map){
        
        shield <- map["shield"]
        frame <- map["frame"]

        gender <- map["gender"]
        thumbnail <- map["thumbnail"]
        original <- map["original"]
    }
}

class Skills: Mappable{
    var dribbling: String?
    var stamina: String?
    var attitude: String?
    var passing: String?
    var shooting: String?
    var speed: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        dribbling <- map["dribbling"]
        stamina <- map["stamina"]
        attitude <- map["attitude"]
        passing <- map["passing"]
        shooting <- map["shooting"]
        speed <- map["speed"]
        
        if dribbling?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["dribbling"]
            dribbling = floatValue.toString
        }
        if stamina?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["stamina"]
            stamina = floatValue.toString
        }
        if passing?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["passing"]
            passing = floatValue.toString
        }
        if shooting?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["shooting"]
            shooting = floatValue.toString
        }
        if speed?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["speed"]
            speed = floatValue.toString
        }
        if attitude?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["attitude"]
            attitude = floatValue.toString
        }
    }
}

class Position: Mappable {
    
    var primary  : LanguageHandlerString?
    var secondary: LanguageHandlerString?
    
    init() {}
    
    init(primary: LanguageHandlerString?, secondary: LanguageHandlerString?) {
        self.primary = primary
        self.secondary = secondary
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        primary <- map["primary"]
        secondary <- map["secondary"]
    }
}
