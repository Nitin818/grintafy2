//
//  DiscoverGameModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//


import Foundation
import ObjectMapper

class DiscoverGameModel: Mappable {
    
    var message: String?
    var data: DiscoverGameAllData?
    var fieldsData: GameField?
    var statusCode: Int?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        fieldsData <- map["data"]
        statusCode <- map["statusCode"]
        
    }
}

class DiscoverGameAllData:Mappable{
    var games:[DiscoverGameData]?
    var ads:Advertisement?
    var promo:PromoData2?
    var data:[TryoutClubs]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        data <- map["data"]
        promo <- map["promo"]
        games <- map["games"]
        ads <- map["ad"]
       
    }
}

class TryoutClubs:Mappable{
    
    var tryouts:[DiscoverGameData]?
    var club:Clubs?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        tryouts <- map["tryouts"]
        club <- map["club"]
    }
}


class GameField: Mappable {
    var count: Int?
    var fields: [DiscoverGameData]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        count <- map["count"]
        fields <- map["fields"]
    }
}

class DiscoverGameData: Mappable{
    
    var title : String?
    var distance: Float?
    var description: String?
    var price: Double?
    var coverPic: CoverPic?
    var time: String?
    var date: String?
    var matchType: LanguageHandlerString?
    var _id: String?
    var joined: Int?
    var requests: Int?
    var invites: Int?
    var isCreator: Bool?
    var status: String?
    var location: [Double]?
    var isPrivate : Bool?
    var keyType : Int?
    var isStandBy : Bool?
  
    var finalTime : Int?
    var completed: Bool = true
    var isRequested: Bool = false
    var isInvited: Bool = false
    var enableGLive = false
    
    var currencyId : Currencies?
    var paymentType:String?
    var tryOut:Bool?
    var showGolden:Bool?
    var playersNeeded : Int?
    
    var address: String?
    var joinedPeople : [JoinedPeopleProfilePicURL]?
    var advertisement:Advertisement?
    var isPromoted:Bool?
    var createdBy:PlayerData?
    var countryCode:String?
    var nationality: Country?
    var paymentPending:Int?
    var settings:SettingModel?
    var isOnlineGame:Bool{
        return self.paymentType == "stcPay"
    }
    var isPartOf:Bool?
    var promo:Bool?
    var premium:Bool?
    var pinned:Bool?
    
    init(){
      
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        showGolden <- map["showGolden"]
        pinned <- map["pinned"]
        premium <- map["premium"]
        isPartOf <- map["isPartOf"]
        promo <- map["promo"]
        settings <- map["settings"]
        paymentPending <- map["paymentPending"]

        playersNeeded <- map["playersNeeded"]
        tryOut <- map["tryOut"]
        finalTime <- map["finalTime"]
        paymentType <- map["paymentType"]
        title <- map["title"]
        distance <- map["distance"]
        description <- map["description"]
        price <- map["price"]
        coverPic <- map["coverPic"]
        time <- map["time"]
        date <- map["date"]
        matchType <- map["matchType"]
        _id <- map["_id"]
        joined <- map["joined"]
        requests <- map["requests"]
        invites <- map["invites"]
        isCreator <- map["isCreator"]
        status <- map["status"]
        location <- map["location"]
        isPrivate <- map["isPrivate"]
        keyType <- map["keyType"]
        isStandBy <- map["isStandBy"]
        completed <- map["completed"]
        isRequested <- map["isRequested"]
        isInvited <- map["isInvited"]
        enableGLive <- map["enableGLive"]
        currencyId <- map["currencyId"]
        address <- map["address"]
        joinedPeople <- map["joinedPeople"]
        isPromoted <- map["isPromoted"]
        createdBy <- map["createdBy"]
        countryCode <- map["countryCode"]
        nationality = Country.countryBy(countryCode: countryCode ?? "SA")

    }
}

class JoinedPeopleProfilePicURL: Mappable{
    var profilePicURL: ProfilePicURL?
    var gender:String?
    var userName:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var questionMarkShield : Bool? = false
    var id :String?
    init(){
        
    }
    
    init(profilePic: ProfilePicURL?) {
        self.profilePicURL = profilePic
    }
    
    init(profilePic: ProfilePicURL?,gender:String?,shield:Int?) {
        self.profilePicURL = profilePic
        self.gender = gender
        self.shield = shield
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        gender <- map["gender"]
        userName <- map["userName"]
        shield <- map["shield"]
        frame <- map["frame"]

        profilePicURL <- map["profilePicURL"]
        id <- map["_id"]
    }
}
