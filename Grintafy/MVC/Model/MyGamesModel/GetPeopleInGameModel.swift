//
//  GetPeopleInGameModel.swift
//  Grintafy
//
//  Created by Sierra 4 on 08/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper
import EZSwiftExtensions

class ReviewGameModel: Mappable{
    
    var average: Int?
    var reviews: [ReviewData]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        average <- map["average"]
        reviews <- map["reviews"]
    }
}

class ReviewData: Mappable{
    
    var _id: String?
    var stars: Int?
    var review:String?
    var ratedBy:PlayerIdData?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        _id <- map["_id"]
        stars <- map["stars"]
        review <- map["review"]
        ratedBy <- map["ratedBy"]

    }
}

class GetPeopleInGameModel: Mappable{
    
    var message: String?
    var data: GetPeopleData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class GetPeopleData: Mappable{
    
    var invited: [PeopleData]?
    var joined: [PeopleData]?
    var requested : [PeopleData]?
    var captainRequests : [PeopleData]?
    var standBy : [PeopleData]?
    var paymentPending: [PeopleData]?
    var totalAmount:Double?
    var receivedAmount:Double?
    var remainingAmount:Double?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        totalAmount <- map["totalAmount"]
        receivedAmount <- map["receivedAmount"]
        remainingAmount <- map["remainingAmount"]
        paymentPending <- map["paymentPending"]
        invited <- map["invited"]
        joined <- map["joined"]
        requested <- map["requested"]
        captainRequests <- map["captainRequests"]
        standBy <- map["standBy"]
    }
}


class PeopleData: Mappable {
    
    var status:String?
    var playerId: PlayerIdData?
    var _id: String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        status <- map["status"]
        playerId <- map["playerId"]
        _id <- map["_id"]
    }
    
    func openProfile(comeFrom: String) {
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        if comeFrom == "grid"{
            vc.otherUserId = playerId?._id //_id
        }else{
            vc.otherUserId = _id
        }
        vc.modalPresentationStyle = .fullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
}

class nextPageData : Mappable{
    var paymentPending:[String]?
    var joined:[String]?
    var standBy:[String]?
    var invited:[String]?
    var captainRequests:[String]?
    var requested:[String]?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        
        paymentPending <- map["paymentPending"]
        joined <- map["joined"]
        standBy <- map["standBy"]
        invited <- map["invited"]
        captainRequests <- map["captainRequests"]
        requested <- map["requested"]
     
    }
    
    
}

class JoinedNewPlayerData: Mappable {
    
    var statusCode:Int?
    var data: [PlayerIdData]?
    var message: String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        statusCode <- map["statusCode"]
        data <- map["data"]
        message <- map["message"]
    }
}

class RatePlayerList: Mappable {
    
    var status:String?
    var data: [RateListData]?
    var message: String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        status <- map["status"]
        data <- map["data"]
        message <- map["message"]
    }
}

class PlayerListModel: Mappable {
    
    var status:String?
    var data: playerListData?
    var message: String?
   
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        status <- map["status"]
        data <- map["data"]
        message <- map["message"]
    }
}

class SuccessStoryListModel: Mappable {
    
    var statusCode:String?
    var data: successStoryListData?
    var message: String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        statusCode <- map["statusCode"]
        data <- map["data"]
        message <- map["message"]
    }
}


class successStoryListData: Mappable {
    
    var successStory: [Feeds]?
    var count:Int?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        successStory <- map["successStory"]
        count <- map["count"]
    }
}


class RankingsResponseModel: Mappable {
    var statusCode: Int?
    var message: String?
    var data: RankingsData?

    required init?(map: Map) { }

    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        message    <- map["message"]
        data       <- map["data"]
    }
}

// MARK: - Data
class RankingsData: Mappable {
    var userData: UserCoinsData?
    var myRank: RankItem?
    var rankings: [RankItem]?
    var count: Int?
    var pageSize: Int?

    required init?(map: Map) { }

    func mapping(map: Map) {
        userData <- map["userData"]
        myRank   <- map["myRank"]
        rankings <- map["rankings"]
        count    <- map["count"]
        pageSize <- map["pageSize"]
    }
}

// MARK: - User Data (coins & level info)
class UserCoinsData: Mappable {
    var coins: Int?
    var level: Int?
    var levelName: String?
    var nextLevelCoins: Int?
    var percent: Int?

    required init?(map: Map) { }

    func mapping(map: Map) {
        coins          <- map["coins"]
        level          <- map["level"]
        levelName      <- map["levelName"]
        nextLevelCoins <- map["nextLevelCoins"]
        percent        <- map["percent"]
    }
}

// MARK: - Rank Item (used for myRank and each item in rankings array)
class RankItem: Mappable {
    var id: String?
    var player: PlayerIdData?
    var type: String?
    var coins: Int?
    var team: TeamRankInfo?
    var level: Int?
    var levelName: String?
    var rank: Int?          // only present in myRank

    required init?(map: Map) { }

    func mapping(map: Map) {
        id        <- map["_id"]
        player    <- map["playerId"]
        type      <- map["type"]
        coins     <- map["coins"]
        team      <- map["teamId"]
        level     <- map["level"]
        levelName <- map["levelName"]
        rank      <- map["rank"]   // optional (exists only in myRank)
    }
}

// MARK: - Player Info
class PlayerInfo: Mappable {
    var id: String?
    var profilePicURL: ProfilePicURL?
    var fullName: String?

    required init?(map: Map) { }

    func mapping(map: Map) {
        id            <- map["_id"]
        profilePicURL <- map["profilePicURL"]
        fullName      <- map["fullName"]
    }
}

// MARK: - Team Info inside Rank
class TeamRankInfo: Mappable {
    var id: String?
    var name: String?
    var image: String?

    required init?(map: Map) { }

    func mapping(map: Map) {
        id    <- map["_id"]
        name  <- map["name"]
        image <- map["image"]
    }
}




class NotificationsResponseModel: Mappable {
    var statusCode: Int?
    var message: String?
    var data: NotificationsData?

    required init?(map: Map) { }

    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        message    <- map["message"]
        data       <- map["data"]
    }
}


// MARK: - Data
class NotificationsData: Mappable {
    var notifications: [NotificationItem]?
    var count: Int?

    required init?(map: Map) { }

    func mapping(map: Map) {
        notifications <- map["notifications"]
        count         <- map["count"]
    }
}

class NotificationItem: Mappable {
    var id: String?
    var match: MatchInfo?
    var title: String?
    var message: String?
    var leagueId:String?
    var type: String?
    var read: Bool?
    var timeStamp: String?
    var senderImage: String?

    required init?() { }
    required init?(map: Map) { }

    func mapping(map: Map) {
        id          <- map["_id"]
        match       <- map["matchId"]
        title       <- map["title"]
        message     <- map["message"]
        leagueId    <- map["leagueId"]
        type        <- map["type"]
        read        <- map["read"]
        timeStamp   <- map["timeStamp"]
        senderImage <- map["senderImage"]
    }
}

// MARK: - Match Info
class MatchInfo: Mappable {
    var id: String?
    var date: String?
    var teamOne: TeamInfo?
    var teamTwo: TeamInfo?
    var played: Bool?
    var isPaused: Bool?
    var reason:String?
    var coins: Int?
    var round:Int?

    required init?(map: Map) { }

    func mapping(map: Map) {
        id      <- map["_id"]
        date    <- map["date"]
        teamOne <- map["teamOne"]
        teamTwo <- map["teamTwo"]
        played  <- map["played"]
        isPaused <- map["isPaused"]
        reason <- map["reason"]
        coins   <- map["coins"]
        round   <- map["round"]
    }
}

// MARK: - Team Info
class TeamInfo: Mappable {
    var name: String?
    var image: String?
    var score: Int?
    var teamId: Int?
    var id: String?
    var prediction: Int?

    required init?(map: Map) { }

    func mapping(map: Map) {
        name       <- map["name"]
        image      <- map["image"]
        score      <- map["score"]
        teamId     <- map["teamId"]
        id         <- map["_id"]
        prediction <- map["prediction"]
    }
}

class MatchesPredictionModel: Mappable {
    var statusCode: Int?
    var data: MatchesPredictionData?
    var message: String?

    required init?(map: Map) { }

    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        data       <- map["data"]
        message    <- map["message"]
    }
}

class MatchesPredictionData: Mappable {
    var teams: [Team1]?
    var activeRound: Int?
    var totalRounds:Int?
    var notificationDot: Bool?
    var userData: UserData1?
    var matches: [Match]?
    var leagues:[PredictionLeagueData]?
    
    required init?(map: Map) { }
    
    required init?(){
    }

    func mapping(map: Map) {
        teams       <- map["teams"]
        activeRound <- map["activeRound"]
        totalRounds <- map["totalRounds"]
        notificationDot <- map["notificationDot"]
        userData    <- map["userData"]
        matches     <- map["matches"]
        leagues <- map["leagues"]
    }
}

class PredictionLeagueData: Mappable {
    var teams: [Team2]?
    var image: String?
    var name: String?
    var id: String?
    
    required init?(map: Map) { }
    
    required init?(){
    }

    func mapping(map: Map) {
        teams       <- map["teams"]
        image <- map["image"]
        name <- map["name"]
        id    <- map["_id"]
    }
}

class Team1: Mappable {
    var id: String?          // "_id"
    var rank: Int?
    var teamId: Int?
    var image: String?
    var name: String?
    var stats: TeamStats?
    var teamImage:String?
    
    required init?(map: Map) { }

    func mapping(map: Map) {
        id     <- map["_id"]
        rank   <- map["rank"]
        teamId <- map["teamId"]
        image  <- map["image"]
        name   <- map["name"]
        stats  <- map["stats"]
        teamImage <- map["teamImage"]
    }
}

class Team2: Mappable {
    var id: String?          // "_id"
    var rank: Int?
    var teamId: String?
    var image: String?
    var name: String?
    var stats: TeamStats?
    var teamImage:String?
    
    required init?(map: Map) { }

    func mapping(map: Map) {
        id     <- map["_id"]
        rank   <- map["rank"]
        teamId <- map["teamId"]
        image  <- map["image"]
        name   <- map["name"]
        stats  <- map["stats"]
        teamImage <- map["teamImage"]
    }
}

class TeamStats: Mappable {
    var p: Int?   // points
    var mp: Int?  // matches played
    var w: Int?
    var d: Int?
    var l: Int?

    required init?(map: Map) { }

    func mapping(map: Map) {
        p  <- map["p"]
        mp <- map["mp"]
        w  <- map["w"]
        d  <- map["d"]
        l  <- map["l"]
    }
}

class UserData1: Mappable {
    var profilePicURL: ProfilePicURL?
    var gender: String?
    var id: String?       // "_id"
    var grintafyPlus: Bool?
    var frame: String?
    var favSplTeam: FavSplTeam?
    var leagues: [Team2]?
    
    required init?(map: Map) { }

    func mapping(map: Map) {
        profilePicURL <- map["profilePicURL"]
        gender        <- map["gender"]
        id            <- map["_id"]
        grintafyPlus  <- map["grintafyPlus"]
        frame         <- map["frame"]
        favSplTeam    <- map["favSplTeam"]
        leagues       <- map["leagues"]
    }
}

class FavSplTeam: Mappable {
    var teamId: Int?
    var image: String?
    var id: String?
    
    required init?(map: Map) { }

    func mapping(map: Map) {
        teamId <- map["teamId"]
        image        <- map["image"]
        id        <- map["_id"]
    }
}

class Match: Mappable {
    var date: String?
    var id: String?      // "_id"
    var matchId: Int?
    var coins: Int?
    var round: Int?
    var played: Bool?
    var isPaused: Bool?
    var reason:String?
    var teamOne: MatchTeam?
    var teamTwo: MatchTeam?

    required init?(map: Map) { }
    
    func copy() -> Match {
        let newMatch = Match(JSON: self.toJSON())!
        return newMatch
    }

    func mapping(map: Map) {
        date    <- map["date"]
        id      <- map["_id"]
        matchId <- map["matchId"]
        coins   <- map["coins"]
        round   <- map["round"]
        played  <- map["played"]
        isPaused <- map["isPaused"]
        reason <- map["reason"]
        teamOne <- map["teamOne"]
        teamTwo <- map["teamTwo"]
    }
}

class MatchTeam: Mappable {
    var score: Int?
    var prediction: Int?   // null in sample, keep as String? or Int? depending on API
    var id: String?
    var name: String?
    var image: String?
    var teamId:Int?

    required init?(map: Map) { }

    func mapping(map: Map) {
        score      <- map["score"]
        prediction <- map["prediction"]
        id         <- map["_id"]
        name       <- map["name"]
        image      <- map["image"]
        teamId     <- map["teamId"]
    }
}



class playerListData: Mappable {
    
    var players: [PlayerIdData]?
    var topPlayers : [PlayerData]?
    var count:Int?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        players <- map["players"]
        count <- map["count"]
        topPlayers <- map["topPlayers"]
    }
}

class RateListData: Mappable {
    
    var playerId: PlayerIdData?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        playerId <- map["playerId"]
    }
}


class SearchFieldData: Mappable {
    var count:Int?
    var list: [DescriptionData]?
    var ad :Advertisement?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        count <- map["count"]
        list <- map["list"]
        ad <- map["ad"]
    }
}

class SearchPlayerData: Mappable {
    var count:Int?
    var list: [PlayerIdData]?

    required init?(map: Map) {
    }
    func mapping(map: Map) {
        count <- map["count"]
        list <- map["list"]
    }
}

class PlayerIdData: Mappable {
    
    var userName: String?
    var position: Position?
    var status : String?
    var label : String?
    var _id: String?
    var avgRating: String?
    var profilePicURL: Profilepicurl?
    var attitudePlayer : Int?
    var manOfTheMatch : Int?
    var totm : Int?
    var gamePlayed : Int?
    var mobileNo : String?
    var fullName: String?
    var paymentStatus:PaymentStatus?
    var noShow : Bool?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var ratedBy: Int?
    var journey: Journey?
    var shield:Int?
    var frame:String?
    var profilePicUrl: ProfilePicUrl?
    var isDeleted:Bool?
    var grintafyPlus:Bool?
    var isMyProfile:Bool{
        return _id == ^UserSingleton.shared.loggedInUser?.data?._id
    }
    var package:String?
    var packageEnum:ENUM_SUBSCRIPTION_TYPE{
        return ENUM_SUBSCRIPTION_TYPE(rawValue: ^package) ?? .none
    }
    var isSeeMoreDetailOn = false
    var isSelect = false
    
    var speed : Double = 0
    var shooting  : Double = 0
    var dribbling : Double = 0
    var passing   : Double = 0
    var stamina   : Double = 0
    var attitude  : Double = 0
    var defence  : Double = 0
    var goalKeeping  : Double = 0
    var quickRatingStar:Double = 0
    var dob : String?
    var city : LanguageHandlerString?
    var isFollowing : Bool?
    var nationality: CountryObj?
    
    var speed1 : String?
    var shooting1  : String?
    var dribbling1  : String?
    var passing1   : String?
    var stamina1   : String?
    var attitude1  : String?
    var defence1   : String?
    var goalKeeping1   : String?
    
    var speed2 : Double?
    var shooting2  : Double?
    var dribbling2  : Double?
    var passing2   : Double?
    var stamina2   : Double?
    var attitude2  : Double?
    var defence2   : Double?
    var goalKeeping2   : Double?
    
    var isSelected = false
    var isSelectedNoShow = false
    
    required init?(map: Map){
    }
    
    required init?(){
    }
    
    func mapping(map: Map){
        journey <- map["journey"]
        grintafyPlus <- map["grintafyPlus"]
        isDeleted <- map["isDeleted"]
        package <- map["package"]
        profilePicUrl <- map["profilePicUrl"]
        nationality <- map["nationality"]
        shield <- map["shield"]
        frame <- map["frame"]
        label <- map["label"]
        gender <- map["gender"]
        userName <- map["userName"]
        position <- map["position"]
        attitudePlayer <- map["attitude"]
        manOfTheMatch <- map["manOfTheMatch"]
        totm <- map["totm"]
        gamePlayed <- map["gamePlayed"]
        status <- map["status"]
        _id <- map["_id"]
        avgRating <- map["avgRating"]
        profilePicURL <- map["profilePicURL"]
        mobileNo <- map["mobileNo"]
        fullName <- map["fullName"]
        paymentStatus <- map["paymentStatus"]
        noShow <- map["noShow"]
        ratedBy <- map["ratedBy"]
        dob <- map["dob"]
        city <- map["city"]
        isFollowing <- map["isFollowing"]
        speed1 <- map["speed"]
        shooting1 <- map["shooting"]
        dribbling1 <- map["dribbling"]
        passing1 <- map["passing"]
        stamina1 <- map["stamina"]
        attitude1 <- map["attitude"]
        defence1 <- map["defense"]
        goalKeeping1 <- map["goalKeeping"]
        speed2 <- map["speed"]
        shooting2 <- map["shooting"]
        dribbling2 <- map["dribbling"]
        passing2 <- map["passing"]
        stamina2 <- map["stamina"]
        attitude2 <- map["attitude"]
        defence2 <- map["defense"]
        goalKeeping2 <- map["goalKeeping"]
    }
    
    func openOtherUserProfile(){
        guard let id = _id else {return}
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        let navigationController = UINavigationController(rootViewController: vc)
        navigationController.isNavigationBarHidden = true
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func openProfile() {

        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = _id
        vc.modalPresentationStyle = .fullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
    
}



extension Double{
    
    func getTwoDecimalValue() -> Double{
        
        return ^("\(String(format: "%.1f", self))".toDouble())
        
    }
    
}
