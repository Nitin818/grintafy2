//
//  ProfileModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 24/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

import ObjectMapper

class Profilemodel: Mappable{
    
    var message: String?
    var data: ProfileData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class MemberAge: Mappable{
    
    var u18: Int?
    var u13: Int?
    var u14: Int?
    var u15: Int?
    var u16: Int?
    var u20: Int?
    var u17: Int?
    var u19: Int?
    var group20to24: Int?
    var plus24: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        u18 <- map["u18"]
        u13 <- map["u13"]
        u14 <- map["u14"]
        u16 <- map["u16"]
        u19 <- map["u19"]
        u15 <- map["u15"]
        u20 <- map["u20"]
        u17 <- map["u17"]
        plus24 <- map["plus24"]
        group20to24 <- map["group20to24"]
    }
}

class ProfileData: Mappable{
    
    var views:Int?
    var accessToken:String?
    var grintafyPlus:Bool?
    var clubChampions:Int?
    var clubEstablishYear:Int?
    var clubMembers:Int?
    var membersAge:MemberAge?
    var clubAccount:Bool?
    var clubLinked:ProfileData?
    var _id: String?
    var userName: String?
    var rating: String?
    var coverPic : CoverPic?
    var stats: Stats?
    var profilePicUrl: ProfilePicUrl?
    var clubProfilePicUrl: ProfilePicUrl?
    var postCount: Int?
    var followers: Int?
    var bio: String?
    var following: Int?
    var position: Position?
    var fullName: String?
    var feeds : [Feeds]?
    var isfollowing : Bool?
    var noPushGame : Bool?
    var ratedBy :Int?
    var city : LanguageHandlerString?
    var dob : String?
    var totalManOfTheMatch : Int?
    var totalTeamOfTheMonths : Int?
    var totalTeamOfTheWeeks : Int?
    var totalBestLists : Int?
    var noShowCount : Int?
    var liveRating: String?
    var liveRatedBy :Int?
    var followFeedOf : Bool = false
    var followJoiningOf : Bool = false
    var followCreator: Bool = false
    var followJoiner: Bool = false
    var nationalityCode: String?
    var nationalityName: String?
    var nationalityCC: String?
    var nationality: CountryObj?
    var info: Info?
    var clubColor:String?
    var tryOutPlayed:Int?
    var gender:String?
    var nationalityRank:Int?
    var positionRank:Int?
    var worldRank:Int?
    var birthRank:Int?
    var birthYear:Int?
    var countryRank:Int?
    var ratingRank:Int?
    
    var nationalityLabel:String?
    var positionLabel:String?
    var worldLabel:String?
    var birthLabel:String?
    var countryLabel:String?
    var ratingLabel:String?
    var countryCode:National?
    var country:Country?
    var nationality2: Country?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    //----------------
    var profilePic: ProfilePicURL?
    var avgRating : String?
    var liveFloatRating: Double?
    var positions : Position?
    var dribbling: Double?
    var attitude: Double?
    var speed: Double?
    var defense: Double?
    var stamina: Double?
    var passing: Double?
    var shooting: Double?
    var goalKeeping: Double?

    //------
    var mainImage: ProfilePicURL?
    var userId : String?
    var mobileNo : String?
    var outsideGames: Int?
    var gamePlayed: Int?
    var totm: Int?
    var totw: Int?
    var goals: Int?
    var manOfTheMatch: Int?
    var assists: Int?
    var nutmegs: Int?
    var isDeleted:Bool?
    var tvAccount:Bool?
    var package:String?
    var packageEnum:ENUM_SUBSCRIPTION_TYPE{
        return ENUM_SUBSCRIPTION_TYPE(rawValue: ^package) ?? .none
    }
    var orgAvgRating:Double?
    var frames:[String]?
    var dataEnter:Bool?
    var questionShield :Bool? = false
    
    required init?(map: Map) {
    }
    func mapping(map: Map){
        
        dataEnter <- map["dataEnter"]
        frames <- map["frames"]
        orgAvgRating <- map["orgAvgRating"]
        package <- map["package"]
        views <- map["views"]
        accessToken <- map["accessToken"]
        grintafyPlus <- map["grintafyPlus"]
        tvAccount <- map["tvAccount"]
        isDeleted <- map["isDeleted"]
        shield <- map["shield"]
        frame <- map["frame"]

        nationalityLabel <- map["nationalityLabel"]
        positionLabel <- map["positionLabel"]
        worldLabel <- map["worldLabel"]
        birthLabel <- map["birthLabel"]
        countryLabel <- map["countryLabel"]
        ratingLabel <- map["ratingLabel"]
        
        nationalityRank <- map["nationalityRank"]
        positionRank <- map["positionRank"]
        worldRank <- map["worldRank"]
        birthRank <- map["birthRank"]
        birthYear <- map["birthYear"]
        countryRank <- map["countryRank"]
        ratingRank <- map["ratingRank"]
        
        clubChampions <- map["clubChampions"]
        clubEstablishYear <- map["clubEstablishYear"]
        clubMembers <- map["clubMembers"]
        membersAge <- map["membersAge"]
        clubAccount <- map["clubAccount"]
        clubLinked <- map["clubLinked"]
        tryOutPlayed <- map["tryOutPlayed"]
        _id <- map["_id"]
        userName <- map["userName"]
        rating <- map["rating"]
        stats <- map["stats"]
        clubProfilePicUrl <- map["profilePicURL"]
        profilePicUrl <- map["profilePicUrl"]
        postCount <- map["postCount"]
        followers <- map["followers"]
        bio <- map["bio"]
        following <- map["following"]
        position <- map["position"]
        fullName <- map["fullName"]
        feeds <- map["post"]
        coverPic <- map["coverPic"]
        isfollowing <- map["isfollowing"]
        noPushGame <- map["noPushGame"]
        dob <- map["dob"]
        ratedBy <- map["ratedBy"]
        city <- map["city"]
        totalManOfTheMatch <- map["totalManOfTheMatch"]
        totalTeamOfTheMonths <- map["monthTeams"]
        totalTeamOfTheWeeks <- map["weekTeams"]
        totalBestLists <- map["bestList"]
        noShowCount <- map["noShow"]
        liveRating <- map["liveRating"]
        liveRatedBy <- map["liveRatedBy"]
        followFeedOf <- map["followFeedOf"]
        followJoiningOf <- map["followJoiningOf"]
        followCreator <- map["followCreator"]
        followJoiner <- map["followJoiner"]
        nationalityCode <- map["nationalityCode"]
        nationalityName <- map["nationalityName"]
        info <- map["info"]
        clubColor <- map["clubColor"]
        gender <- map["gender"]

        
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
        countryCode <- map["nationality"]
        nationalityCC <- map["nationalityCountryCode"]
        let c = Country.countryBy(countryCode: nationalityCC ?? "SA")
        nationality = CountryPicker.shared.getCountryObj(c)
        
        let c1 = Country.countryBy(countryCode: /countryCode?.code ?? "SA")
        country = c1
        
        nationality2 = c
        
        //---------------
        profilePic <- map["profilePicURL"]
        avgRating <- map["avgRating"]
        liveFloatRating <- map["liveAvgRating"]
        positions <- map["position"]
        dribbling <- map["dribbling"]
        attitude <- map["attitude"]
        speed <- map["speed"]
        defense <- map["defense"]
        stamina <- map["stamina"]
        passing <- map["passing"]
        shooting <- map["shooting"]
        goalKeeping <- map["goalKeeping"]

        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue <- map["avgRating"]
            avgRating = floatValue.toString
        }
        if liveRating == nil {
            liveRating = "\(/liveFloatRating)"
        }
        
        mainImage <- map["profilePicURL"]
        userId <- map["userId"]
        mobileNo <- map["mobileNo"]
        outsideGames <- map["outsideGames"]
        gamePlayed <- map["gamePlayed"]
        totm <- map["totm"]
        totw <- map["totw"]
        goals <- map["goals"]
        manOfTheMatch <- map["manOfTheMatch"]
        assists <- map["assists"]
        nutmegs <- map["nutmegs"]
        
        if userId?.isBlank ?? true {
            userId = _id
        }
        else if let uId = userId {
            _id = uId
        }
       
    }
}

class National: Mappable {
    
    var code: String?

    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        code <- map["code"]

    }
}

class Info: Mappable {
    var journey: Journey?
    var shield: Int?  // Sonu added shield
    var latestShield: LatestShield?
    var latestAchievement: LatestAchievement?
    
    
    var jersey: Int?
    var weight: Int?
    var teams: [Team]?
    var foot: String?
    var height: Int?
    var footUsed: FootUsed = .other
    var favBrand:Brands?
    var favClub:Clubs?
    var profilePercent:Int?
    var leftPercent:[LeftPercent]?
    var camps:[CampData]?
    var frame:String?

    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        journey <- map["journey"]
        camps <- map["camps"]
        latestAchievement <- map["latestAchievement"]
        latestShield <- map["latestShield"]
        shield <- map["shield"]
        frame <- map["frame"]

        leftPercent <- map["leftPercent"]
        profilePercent <- map["profilePercent"]
        jersey <- map["jersey"]
        weight <- map["weight"]
        teams <- map["teams"]
        foot <- map["foot"]
        height <- map["height"]
        favBrand <- map["favBrand"]
        favClub <- map["favClub"]
        
        footUsed = FootUsed(rawValue: /foot?.lowercased()) ?? .other
    }
}

class Journey: Mappable {
    var title: String?
    var logo: String?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        title <- map["title"]
        logo <- map["logo"]
    }
}

class StorePremium: Mappable {
    var premium: Bool?
    var id: Int?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        premium <- map["premium"]
        id <- map["id"]
    }
}


class gameCoinss: Mappable {
    var game: gameCoinssValuee?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        game <- map["game"]
    }
}

class gameCoinssValuee: Mappable {
    var cash: Int?
    var online: Int?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        cash <- map["cash"]
        online <- map["online"]
    }
}


class LatestShield: Mappable { // Sonu added shield
    var _id: String?
    var title: String?
        
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        _id <- map["_id"]
        title <- map["title"]
    }
}

class LatestAchievement: Mappable { // Sonu added shield
    var description: String?
    var title: String?
    var points: Int?
    var logo: String?
        
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        description <- map["description"]
        title <- map["title"]
        points <- map["points"]
        logo <- map["logo"]
    }
}

class LeftPercent: Mappable {
    
    var type: Int?
    var label: String?

    init(label:String?) {
        self.label = label
    }
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        type <- map["type"]
        label <- map["label"]
      
    }
}

class Team: Mappable {
    var id: String?
    var name: String?
    var from: String?
    var to: String?
    var image: String?
    var isPresent: Bool?
    var toDate: Date?
    var fromDate: Date?
    var gender:String?
    var clubName:String?
    var shield:Int?
    var frame:String?
    var isFemale:Bool{
        return gender == "female"
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        id <- map["_id"]
        name <- map["name"]
        to <- map["to"]
        from <- map["from"]
        image <- map["image"]
        isPresent <- map["present"]
        toDate = to?.stringToFullDateFormat()
        fromDate = from?.stringToFullDateFormat()
    }
}

class Stats: Mappable {
    
    var dribbling: String?
    var stamina: String?
    var attitude: String?
    var passing: String?
    var shooting: String?
    var speed: String?
    var defence: String?
    var goalKeeping : String?
    
    var liveDribbling: String?
    var liveStamina: String?
    var liveAttitude: String?
    var livePassing: String?
    var liveShooting: String?
    var liveSpeed: String?
    var liveDefense: String?
    var liveGoalKeeping : String?
    
    var upcoming : Int?
    var grintaVerified = false
    var orgAvgRating : Double?
    var orgRatedBy : Int?
    
    var gameStats : GameStats?
    var orgCooperative:Double?
    var orgPunctuality:Double?
    var orgAttitude:Double?
    var orgQuality:Double?
    var orgCommitment:Double?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        orgCommitment <- map["orgCommitment"]
        orgQuality <- map["orgQuality"]
        orgAttitude <- map["orgAttitude"]
        orgPunctuality <- map["orgPunctuality"]
        orgCooperative <- map["orgCooperative"]
        
        dribbling <- map["dribbling"]
        stamina <- map["stamina"]
        attitude <- map["attitude"]
        passing <- map["passing"]
        shooting <- map["shooting"]
        speed <- map["speed"]
        goalKeeping <- map["goalKeeping"]
        defence <- map["defense"]
        
        liveDribbling <- map["liveDribbling"]
        liveStamina <- map["liveStamina"]
        liveAttitude <- map["liveAttitude"]
        livePassing <- map["livePassing"]
        liveShooting <- map["liveShooting"]
        liveSpeed <- map["liveSpeed"]
        liveGoalKeeping <- map["liveGoalKeeping"]
        liveDefense <- map["liveDefense"]
        
        upcoming <- map["upcoming"]
        grintaVerified <- map["grintaVerified"]
        orgAvgRating <- map["orgAvgRating"]
        orgRatedBy <- map["orgRatedBy"]
        
        gameStats <- map["gameStat"]
        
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
        if defence?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["defense"]
            defence = floatValue.toString
        }
        if goalKeeping?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["goalKeeping"]
            goalKeeping = floatValue.toString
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
        
        
        if liveDribbling?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveDribbling"]
            liveDribbling = floatValue.toString
        }
        if liveStamina?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveStamina"]
            liveStamina = floatValue.toString
        }
        if liveAttitude?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveAttitude"]
            liveAttitude = floatValue.toString
        }
        if livePassing?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["livePassing"]
            livePassing = floatValue.toString
        }
        if liveShooting?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveShooting"]
            liveShooting = floatValue.toString
        }
        if liveSpeed?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveSpeed"]
            liveSpeed = floatValue.toString
        }
        if liveGoalKeeping?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveGoalKeeping"]
            liveGoalKeeping = floatValue.toString
        }
        if liveDefense?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveDefense"]
            liveDefense = floatValue.toString
        }
    }
}

class GameStats: Mappable {
    
    var assists: Int?
    var goals: Int?
    var nutmegs: Int?
    var totalgame: Int?
    var createdgame: Int?
    var gamePlayed:Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        gamePlayed <- map["gamePlayed"]
        assists <- map["assists"]
        goals <- map["goals"]
        nutmegs <- map["nutmegs"]
        totalgame <- map["totalgame"]
        createdgame <- map["createdgame"]
    }
}

enum FootUsed: String {
    case left, right, other
//    var value: String {
//        switch self {
//        case .left: return "Left".localized
//        case .right: return "Right".localized
//        case .other: return ""
//        }
//    }
}

class Tryout: Mappable {
    
    var clubId: String?
    var idNo: String?
    var idCard: String?
    var parentCountryCode: String?
    var parentMobileNo: String?
    var address: String?
    var clubData:LanguageHandlerString?
    var iqamaCard:String?
    var birthCard:String?
    var passportCard:String?
    var iqamaNumber:String?
    var schoolName:String?
    
    init(clubId:String?,idNo:String?,idCard:String?,parentCountryCode:String?,parentMobileNo:String?,address:String?) {
        
        self.clubId = clubId
        self.idNo = idNo
        self.idCard = idCard
        self.parentCountryCode = parentCountryCode
        self.parentMobileNo = parentMobileNo
        self.address = address
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        iqamaCard <- map["iqamaCard"]
        birthCard <- map["birthCard"]
        passportCard <- map["passportCard"]
        iqamaNumber <- map["iqamaNumber"]
        schoolName <- map["schoolName"]
        clubData <- map["club"]
        clubId <- map["club"]
        idNo <- map["idNo"]
        idCard <- map["idCard"]
        parentCountryCode <- map["parentCountryCode"]
        parentMobileNo <- map["parentMobileNo"]
        address <- map["address"]
    }
}
