//
//  DiscoverPlayerModel.swift
//  Grintafy
//
//  Created by OSX on 05/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class DiscoverPlayerModel: NSObject , Mappable {
    
    var message: String?
    var data: DiscoverPlayeData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class DiscoverPlayeData: NSObject , Mappable {
    
    var arrPlayerData: [PlayerData]?
    var arrTopPlayers: [PlayerData]?
    var arrPopularVideos: [DiscoverPopularVideos]?
    var mapData: [MapLocation]?
    var gameCount: Int?
    var ads:Advertisement?
    var heatMap:[String] = []
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        heatMap <- map["heatMap"]
        arrPlayerData <- map["playerData"]
        gameCount <- map["gameCount"]
        arrTopPlayers <- map["topPlayers"]
        arrPopularVideos <- map["videos"]
        mapData <- map["mapData"]
        ads <- map["ad"]
    }
}

class DiscoverPopularVideos: NSObject , Mappable {
    
    var _id: String?
    var createdBy: String?
    var activityImage: String?
    var createdById: String?

    required init?(map: Map){
    }
    func mapping(map: Map){
        
        _id <- map["_id"]
        createdBy <- map["createdBy"]
        activityImage <- map["activityImage"]
        createdById <- map["createdById"]
    }
}

class PlayerData : NSObject , Mappable {
    
    var _id: String?
    var rating: Int?
    var userName: String?
    var city: LanguageHandlerString?
    var dob: String?
    var position: Position?
    var fullName: String?
    var stats: GameStats?
    var profilePicURL: ProfilePicURL?
    var avgRating: String?
    var isFollowing : Bool?
    var distance: Float?
    var nationalityCode: String?
    var liveAvgRating: String?
    var defense: Double?
    var speed: Double?
    var dribbling: Double?
    var goalKeeping: Double?
    var stamina: Double?
    var passing: Double?
    var attitude: Double?
    var shooting: Double?
    var defense1: String?
    var speed1: String?
    var dribbling1: String?
    var goalKeeping1: String?
    var stamina1: String?
    var passing1: String?
    var attitude1: String?
    var shooting1: String?
    var nationalityName: String?
    var nationalityCC: String?
    var nationality: Country?
    var value :Int?
    var advertisement:Advertisement?
    var isPromoted:Bool?
    var gender:String?
    var clubColor:String?
    var clubLinked:ProfileData?
    var grintaVerified:Bool?
    var isDeleted:Bool?
    var isFemale:Bool{
        return gender == "female"
    }
    var grintafyPlus:Bool = true
    var shield:Int?
    var frame:String?
    var orgAvgRating:Double?
    var nationalityObj: CountryObj?
    var package:String?
    var packageEnum:ENUM_SUBSCRIPTION_TYPE{
        return ENUM_SUBSCRIPTION_TYPE(rawValue: ^package) ?? .none
    }
    var dataEnter:Bool?
    
    override init(){
        
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        dataEnter <- map["dataEnter"]
        package <- map["package"]
        orgAvgRating <- map["orgAvgRating"]
        grintafyPlus <- map["grintafyPlus"]
        isDeleted <- map["isDeleted"]
        shield <- map["shield"]
        frame <- map["frame"]

        clubColor <- map["clubColor"]
        gender <- map["gender"]

        isPromoted <- map["isPromoted"]
        _id <- map["_id"]
        rating <- map["rating"]
        userName <- map["userName"]
        city <- map["city"]
        dob <- map["dob"]
        position <- map["position"]
        fullName <- map["fullName"]
        stats <- map["stats"]
        profilePicURL <- map["profilePicURL"]
        avgRating <- map["avgRating"]
        isFollowing <- map["isFollowing"]
        distance <- map["dist.calculated"]
        
        nationalityCode <- map["nationalityCode"]
        liveAvgRating <- map["liveAvgRating"]
        defense <- map["defense"]
        speed <- map["speed"]
        dribbling <- map["dribbling"]
        goalKeeping <- map["goalKeeping"]
        stamina <- map["stamina"]
        passing <- map["passing"]
        attitude <- map["attitude"]
        shooting <- map["shooting"]
        nationalityName <- map["nationalityName"]
        nationalityCC <- map["nationalityCountryCode"]
        value <- map["value"]
        clubLinked <- map["clubLinked"]
        grintaVerified <- map["grintaVerified"]
        
        defense1 <- map["defense"]
        speed1 <- map["speed"]
        dribbling1 <- map["dribbling"]
        goalKeeping1 <- map["goalKeeping"]
        stamina1 <- map["stamina"]
        passing1 <- map["passing"]
        attitude1 <- map["attitude"]
        shooting1 <- map["shooting"]

//        if nationalityName == "United States" {
//            nationality = Country.countryBy(countryCode: "US")
//        }
//        else {
//            nationality = Country.countryBy(phoneExtension: ["+", /nationalityCode].joined())
//        }
        nationality = Country.countryBy(countryCode: nationalityCC ?? "SA")
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
        let c = Country.countryBy(countryCode: nationalityCC ?? "SA")
        nationalityObj = CountryPicker.shared.getCountryObj(c)

    }
    
}
