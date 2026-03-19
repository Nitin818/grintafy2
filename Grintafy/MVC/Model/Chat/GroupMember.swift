//
//  PlayerToBeInvited.swift
//  Grintafy
//
//  Created by sandeep on 16/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class GroupMember: Mappable {
    
    var username: String?
    var profilePicURL: ProfilePicURL?
    var _id: String?
    var isFollowing: Bool = false
    var avgRating: String?
    var fullName: String?
    var isAdded: Bool = false
    var isCurrentMember = false
    var isRated:Bool = false
    var city : LanguageHandlerString?
    var dob : String?
    var position: Position?
    
    var gamePlayed: Int?
    var totm: Int?
    var totw: Int?
    var goals: Int?
    var manOfTheMatch: Int?
    var assists: Int?
    var nutmegs: Int?
    
    var liveRating: String?
    var liveFloatRating: Double?
    var dribbling: Double?
    var attitude: Double?
    var speed: Double?
    var defense: Double?
    var stamina: Double?
    var passing: Double?
    var shooting: Double?
    var goalKeeping: Double?
    var nationalityCode: String?
    var nationalityName: String?
    var nationalityCC: String?
    var nationality: Country?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var isDeleted:Bool?
    var frame:String?
    var grintafyPlus:Bool?

    init(userName: String?, profilePicURL: ProfilePicURL?, _id: String?, isFollowing: Bool, fullName: String?) {
        self.username = userName
        self.profilePicURL = profilePicURL
        self._id = _id
        self.isFollowing = isFollowing
        self.fullName = fullName
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        grintafyPlus <- map["grintafyPlus"]
        frame <- map["frame"]
        isDeleted <- map["isDeleted"]
        shield <- map["shield"]
        
        gender <- map["gender"]
        username <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        _id <- map["_id"]
        isFollowing <- map["isFollowing"]
        avgRating <- map["avgRating"]
        fullName <- map["fullName"]
        isRated <- map["isRated"]
        dob <- map["dob"]
        position <- map["position"]
        city <- map["city"]
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
        liveRating <- map["liveRating"]
        gamePlayed <- map["gamePlayed"]
        totm <- map["totm"]
        totw <- map["totw"]
        goals <- map["goals"]
        manOfTheMatch <- map["manOfTheMatch"]
        assists <- map["assists"]
        nutmegs <- map["nutmegs"]
        dribbling <- map["dribbling"]
        attitude <- map["attitude"]
        speed <- map["speed"]
        defense <- map["defense"]
        stamina <- map["stamina"]
        passing <- map["passing"]
        shooting <- map["shooting"]
        goalKeeping <- map["goalKeeping"]
        
        nationalityCode <- map["nationalityCode"]
        nationalityName <- map["nationalityName"]
        nationalityCC <- map["nationalityCountryCode"]
//        if nationalityName == "United States" {
//            nationality = Country.countryBy(countryCode: "US")
//        }
//        else {
//            nationality = Country.countryBy(phoneExtension: ["+", /nationalityCode].joined())
//        }
        nationality = Country.countryBy(countryCode: nationalityCC ?? "SA")
    }
}
