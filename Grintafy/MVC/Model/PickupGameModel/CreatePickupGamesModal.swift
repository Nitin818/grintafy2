//
//  CreatePickupGamesModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 01/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class CreatePickupGamesModal: Mappable{
    
    var message: String?
    var data: CreatePickupData?
    var data2:GameDetailData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        data2 <- map["data"]
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class CreatePickupData: Mappable{
    
    var minAge: Int?
    var description: String?
    var fieldId: String?
    var createdOn: String?
    var time: String?
    var maxAge: Int?
    var coverPic: CoverPic?
    var createdBy: String?
    var fieldType: String?
    var __v: Int?
    var address: String?
    var isPrivate: Bool?
    var matchType: String?
    var _id: String? //game id
    var playersNeeded: Int?
    var location: [Float]?
    var title : String?
    var date : String?
    
    var showContact:Bool?
    var enableGLive:Bool = false
    var settings:SettingModel?
    var position: [LanguageHandlerString]?
    var standByEnabled:Bool?
    var pinned:Bool?
    var captainVsCaptain: Bool?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        pinned <- map["pinned"]
        standByEnabled <- map["standByEnabled"]
        settings <- map["settings"]
        showContact <- map["showContact"]
        minAge <- map["minAge"]
        description <- map["description"]
        fieldId <- map["fieldId"]
        createdOn <- map["createdOn"]
        time <- map["time"]
        maxAge <- map["maxAge"]
        coverPic <- map["coverPic"]
        createdBy <- map["createdBy"]
        fieldType <- map["fieldType"]
        __v <- map["__v"]
        address <- map["address"]
        isPrivate <- map["isPrivate"]
        position <- map["position"]
        matchType <- map["matchType"]
        _id <- map["_id"]
        playersNeeded <- map["playersNeeded"]
        location <- map["location"]
        title <- map["title"]
        date <- map["date"]
        
        captainVsCaptain <- map["captainVsCaptain"]
        
        enableGLive <- map["enableGLive"]
        position <- map["position"]
    }
}

class SettingModel: Mappable{
    
    var gender: String?
    var yob:[Int]?
    var chatWithSupport:Bool?
    var autoJoin:Bool?
    var joinEndDate:String?
    var showPlayers:Bool?
    var weight:Bool?
    var height:Bool?
    var nationality:String?
    var joinStartDate:String?
    var profilePic:Bool?
    var chatWithClub:Bool?
    var idCard:Bool?
    
    var ageType:String?
    var disableChat:Bool?
    var dob:String?
    var joinMessage:String?
    var playedFor:Bool?
    var minAge: Int?
    var maxAge: Int?

    required init?(map: Map){
    }
    func mapping(map: Map){
        
        minAge <- map["minAge"]
        maxAge <- map["maxAge"]
        playedFor <- map["teams"]
        disableChat <- map["disableChat"]
        dob <- map["dob"]
        joinMessage <- map["joinMessage"]
        ageType <- map["ageType"]
        yob <- map["yob"]
        gender <- map["gender"]
        chatWithSupport <- map["chatWithSupport"]
        autoJoin <- map["autoJoin"]
        joinEndDate <- map["joinEndDate"]
        showPlayers <- map["showPlayers"]
        weight <- map["weight"]
        height <- map["height"]
        nationality <- map["nationality"]
        joinStartDate <- map["joinStartDate"]
        profilePic <- map["profilePic"]
        chatWithClub <- map["chatWithClub"]
        idCard <- map["idCard"]
    }
}

class CoverPic: Mappable{
    
    var thumbnail: String?
    var original: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        thumbnail <- map["thumbnail"]
        original <- map["original"]
    }
}
