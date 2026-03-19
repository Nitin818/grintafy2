//
//  GameDetailModel.swift
//  Grintafy
//
//  Created by NAVEEN on 09/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class GameDetailModel: Mappable{
    
    var message: String?
    var data: GameDetailData?
    var statusCode: Int?
    
    init() {}
    
    init(data: GameDetailData?) {
        self.data = data
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}


class GameJoinedlistDetailModel: Mappable{
    
    var message: String?
    var data: GamePlayerDetailData?
    var statusCode: Int?
    
    init() {}

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class ManOfMatchDetailModel: Mappable{
    
    var message: String?
    var data: [GameDetailData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}



class SupportData: Mappable {
    
    var _id : String?
    var isOnline: Bool = false
    var lastSeen: Double?
    var fullName:String?
    var profilePicURL:ProfilePicURL?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map) {
    }
    
    func mapping (map: Map) {
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        _id <- map["_id"]
        isOnline <- map["isOnline"]
        lastSeen <- map["lastSeen"]
        fullName <- map["fullName"]
        profilePicURL <- map["profilePicURL"]
    }
}

class SearchGameData: Mappable {
    var count:Int?
    var list: [GameDetailData]?
    var ad :Advertisement?
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        count <- map["count"]
        list <- map["list"]
        ad <- map["ad"]
    }
}

class GameCalenderData: Mappable {
    var count:Int?
    var data: [GameDetailData]?
    var ad :Advertisement?
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        count <- map["count"]
        data <- map["data"]
        ad <- map["ad"]
    }
}

class FixturePlayData: Mappable {
    var statusCode:Int?
    var message:String?
    var list: [fixtureListData]?
    var given: GivenData?
    var count: CountData?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        message <- map["message"]
        list <- map["list"]
        given <- map["given"]
        count <- map["count"]
    }
}

class fixtureListData: Mappable {
    var eventTime:String?
    var _id:String?
    var type:String?
    var __v : Int?
    var gameId :GameDetailData?
    var tryOutId :GameDetailData?
    var bookingId : MyBookingsList?
    var campId : CampData?
    
    required init?(map: Map) {
    }
    required init?(){
    }
    
    func mapping(map: Map) {
        eventTime <- map["eventTime"]
        _id <- map["_id"]
        type <- map["type"]
        __v <- map["__v"]
        gameId <- map["gameId"]
        tryOutId <- map["tryOutId"]
        bookingId <- map["bookingId"]
        campId <- map["campId"]
    }
    
}

class GivenData:Mappable{
    var upcoming : Int?
    var past : Int?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        upcoming <- map["upcoming"]
        past <- map["past"]
    }
}

class CountData:Mappable{
    var total : Int?
    var upcoming : Int?
    var past : Int?
    var requested : Int?
    var paymentPending : Int?
    var invited : Int?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        total <- map["total"]
        upcoming <- map["upcoming"]
        past <- map["past"]
        requested <- map["requested"]
        paymentPending <- map["paymentPending"]
        invited <- map["invited"]
    }
}

class FilterDataModel:Mappable{
    var statusCode:Int?
    var data: FilterDataCategoryModel?
    var message :String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        data <- map["data"]
        message <- map["message"]
    }
}

class FilterCheckDataModel:Mappable{
    var statusCode:Int?
    var data: Bool?
    var message :String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        data <- map["data"]
        message <- map["message"]
    }
}


class FilterDataCategoryModel:Mappable{
    var categories:[CategoryAndCountries]?
    var positions: [LanguageHandlerString]?
    var countries :[CategoryAndCountries]?
    var ageGroups:[String]?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        categories <- map["categories"]
        positions <- map["positions"]
        countries <- map["countries"]
        ageGroups <- map["ageGroups"]
    }
}

class CitiesFeedModel:Mappable{
    var statusCode:Int?
    var message: String?
    var data :[CategoryAndCountries]?
    var isSelected1: Bool = false
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        message <- map["message"]
        data <- map["data"]
    }
}


class CategoryAndCountries:Mappable{
    var en:String?
    var ar: String?
    var _id :String?
    var icons:IconsModel?
    var isSelected1: Bool = false
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        en <- map["en"]
        ar <- map["ar"]
        _id <- map["_id"]
        icons <- map["icons"]
    }
}

class IconsModel:Mappable{
    var unSelected:String?
    var selected :String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        unSelected <- map["unSelected"]
        selected <- map["selected"]
    }
}


class SearchTryoutData: Mappable {
    var count:Int?
    var list: [GameDetailData]?
    var ad :Advertisement?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        count <- map["count"]
        list <- map["list"]
        ad <- map["ad"]
    }
}

class ScoreCardData: Mappable {
    var message:String?
    var statusCode:Int?
    var data:String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        message <- map["message"]
        statusCode <- map["statusCode"]
        data <- map["data"]
    }
}

//class ScoreCardData : Codable {
//    let data : String?
//    let message : String?
//    let statusCode : Int?
//
//    enum CodingKeys: String, CodingKey {
//
//        case data = "data"
//        case message = "message"
//        case statusCode = "statusCode"
//    }
//
//    required init(from decoder: Decoder) throws {
//        let values = try decoder.container(keyedBy: CodingKeys.self)
//        data = try values.decodeIfPresent(String.self, forKey: .data)
//        message = try values.decodeIfPresent(String.self, forKey: .message)
//        statusCode = try values.decodeIfPresent(Int.self, forKey: .statusCode)
//    }
//
//}

enum PaymentStatus: String {
    case notPaid = "notPaid"
    case paid = "paid"
    case cashPaid = "cashPaid"
}

class GameDetailData: Mappable {
    
    var countryCode:String?
    var status:String?
    var teamB: [PeopleData]?
    var teamA: [PeopleData]?
    var noShowPopup : Bool?
    var subType:String?
    var teamAScore:Int?
    var teamBScore:Int?
    var captainRequests: [PeopleData]?
    var nextPage: nextPageData?
    var counts:countsData?
    var pinned:Bool?
    var isCreator:Bool?
    var discountedAmount:Double?
    var minAge: Int?
    var creatorMobileNo: String?
    var maxAge: Int?
    var cityName:String?
    var city:String?
    var inviteAccepted : Int?
    var title: String?
    var isField: Bool?
    var location: [Double]?
    var matchType: LanguageHandlerString?
    var playersNeeded: Int?
    var captainSet: Bool?
    var price: Double?
    var totalPrice: Double?
    var creatorCountryCode: String?
    var description: String?
    var creatorName: String?
    var creatorFullName: String?
    var createdById: String?
    var createdBy: CreatedBy?
    var createdBy1:CreatedBy1?
    var fieldType: LanguageHandlerString?
    var fieldSize:LanguageHandlerString?
    var address: String?
    var date: String?
    var fieldId: String?
    var distance: Double?
    var creatorImage: ProfilePicURL?
    var dateWithTime : String?
    var expiryTime : Int?
    var joinedCount: Int?
    var joinedPeople: [JoinedPeople]?
    var friends: [JoinedPeopleProfilePicURL]?
    var extraFriends : Int?
    var isPrivate : Bool?
    var coverPic : CoverPic?
    var duration : String?
    var fieldName : String?
    var profilePicURL: Profilepicurl?
    var advertisement:Advertisement?
    
    var isStandBy : Bool? // Myself is on standby for this game
    var standByEnable: Bool? // Is game enabled for stand by
    
    var captainVsCaptain: Bool?
    var teamSize:Int?
    var time: String?
//    var joinedPosition2:[ProfileData]?
    var joinedPositionNew: [PeopleData]?
    var invited: [PeopleData]?
    var requested: [PeopleData]?
    var paymentPending: [PeopleData]?
    var standBy: [PeopleData]?
    
    var joinedPosition: [JoinedPosition]?
    var position: [LanguageHandlerString]?
    var standByPlayer : [JoinedPosition]?
    
    var _id: String?
    // created
    var joined   : Int?
    var requests : Int?
    var invites  : Int?
    var broadCasts : Int?
    var enableGLive: Bool?
    var manOfTheMatch : ManOfMatchDetail?
    var completed :  Bool = false
    
    var isPartOf : Bool?
    var paymentStatus :PaymentStatus?
    var timer: Int?
    var seconds: Int?
    var expired : Bool = false
    var manOfMatchVotes: Int = 0
    var timeLeft : Double?
    var teamOne : TeamData?
    var teamTwo : TeamData?
    var teamSetup: Bool = false
    var formationOne : Bool = false
    var formationTwo : Bool = false
    var fieldRated: Bool = false
    var iVoted: Bool = false
    
    var grintaVerified = false
    var organizerRated = false
    var playersRated = false
    var formationSetup = false
    var showContact = false
    var membersChanged = false
    var videoFeed:Int?
    var tryOut:Bool?
    var showGolden:Bool?
    var tryOutNoRequirementsToJoin:Bool?
    
    var currencyId: Currencies?
    var paymentType:String?
    var stcFee:Double?
    var supportId:SupportData?
    var askedSupport:Bool?
    var isStcPay:Bool{
        return paymentType == "stcPay"
    }
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    var receiptId:String?
    var receiptUrl:String?
    var settings:SettingModel?
    var pendingPaymentCount:Int?
    var femaleJoined:Int?
    var maleJoined:Int?
    var momVotesReceived:Int?
    var isMaleJoined:Bool{
        return /maleJoined > 0
    }
    var vat:Double?
    var keyType:Int?
    var nearByInvite:Bool?
    var isFemaleJoined:Bool{
        return /femaleJoined > 0
    }
    var promo:Bool?
    var promoId:String?
    var promoData:PromoData2?
    var discount:Double?
    var creatorDeleted:Bool?
    var onlineFeePercent:Double?
    var grintafyPlus:Bool?
    var premium:Bool?
    var elite:Bool?
    var gameType:String?
    var totalAmount:Double?
    var receivedAmount:Double?
    var remainingAmount:Double?
    var started:Bool?
    
    init(){
        
    }
    
    required init?(map: Map){
    }
    
    
    
    func mapping(map: Map){
        
        playersRated <- map["playersRated"]
        status <- map["status"]
        subType <- map["subType"]
        started <- map["started"]
        standBy <- map["standBy"]
        paymentPending <- map["paymentPending"]
        requested <- map["requested"]
        invited <- map["invited"]
        totalAmount <- map["totalAmount"]
        totalPrice <- map["totalPrice"]
        promoData <- map["promoData"]
        timeLeft <- map["timeLeft"]
        receivedAmount <- map["receivedAmount"]
        remainingAmount <- map["remainingAmount"]
        joinedPositionNew <- map["joined"]
        gameType <- map["gameType"]
        fieldSize <- map["fieldSize"]
        countryCode <- map["countryCode"]
        showGolden <- map["showGolden"]
        counts <- map["counts"]
        nextPage <- map["nextPage"]
        cityName <- map["cityName"]
        city <- map["city"]
        pinned <- map["pinned"]
        teamAScore <- map["teamAScore"]
        teamBScore <- map["teamBScore"]
        premium <- map["premium"]
        elite <- map["elite"]
        receiptUrl <- map["receiptUrl"]
        grintafyPlus <- map["grintafyPlus"]
        isCreator <- map["isCreator"]
        discountedAmount <- map["discountedAmount"]
        onlineFeePercent <- map["onlineFeePercent"]
        creatorDeleted <- map["creatorDeleted"]
        discount <- map["discount"]
        promoId <- map["promoId"]
        promo <- map["promo"]
        keyType <- map["keyType"]
        shield <- map["shield"]
        frame <- map["frame"]
        nearByInvite <- map["nearByInvite"]
        inviteAccepted <- map["inviteAccepted"]
        vat <- map["vat"]
        momVotesReceived <- map["momVotesReceived"]
        pendingPaymentCount <- map["pendingPaymentCount"]

        femaleJoined <- map["femaleJoined"]
        maleJoined <- map["maleJoined"]
        settings <- map["settings"]
        receiptId <- map["receiptId"]
        pendingPaymentCount <- map["pendingPaymentCount"]
        gender <- map["gender"]

        enableGLive <- map["enableGLive"]
        supportId <- map["supportId"]
        askedSupport <- map["askedSupport"]
        stcFee <- map["stcFee"]
        paymentType <- map["paymentType"]
        tryOutNoRequirementsToJoin <- map["tryOutNoRequirementsToJoin"]
        tryOut <- map["tryOut"]
        videoFeed <- map["videoFeed"]
        minAge <- map["minAge"]
        creatorMobileNo <- map["creatorMobileNo"]
        maxAge <- map["maxAge"]
        title <- map["title"]
        isField <- map["isField"]
        location <- map["location"]
        matchType <- map["matchType"]
        playersNeeded <- map["playersNeeded"]
        captainSet <- map["captainSet"]
        price <- map["price"]
        creatorCountryCode <- map["creatorCountryCode"]
        description <- map["description"]
        creatorName <- map["creatorName"]
        dateWithTime <- map["dateWithTime"]
        expiryTime <- map["expiryTime"]
        creatorFullName <- map["creatorFName"]
        createdById <- map["createdById"]
        createdBy <- map["createdBy"]
        createdBy1 <- map["createdBy"]
        fieldType <- map["fieldType"]
        address <- map["address"]
        date <- map["date"]
        fieldId <- map["fieldId"]
        distance <- map["distance"]
        creatorImage <- map["creatorImage"]
        joinedCount <- map["joinedCount"]
        time <- map["time"]
        position <- map["position"]
        _id <- map["_id"]
        duration <- map["duration"]
        
        joined <- map["joined"]
        requests <- map["requests"]
        invites <- map["invites"]
        joinedPosition <- map["joinedPeople"] // reuse for joined People
        joinedPeople <- map["joinedPeople"]
        teamB <- map["teamB"]
        teamA <- map["teamA"]
        captainRequests <- map["captainRequests"]
        friends <- map["friends"]
        extraFriends <- map["extraFriends"]
        isPrivate <- map["isPrivate"]
        coverPic <- map["coverPic"]
        joinedPosition <- map["joinedPosition"]
        standByPlayer <- map["standByPosition"]
        isStandBy <- map["isStandBy"]
        fieldName <- map["fieldName"]
        profilePicURL <- map["profilePicURL"]
        iVoted <- map["iVoted"]
        
        broadCasts <- map["broadCasts"]
        manOfTheMatch <- map["manOfTheMatch"]
        completed <- map["completed"]
        standByEnable <- map["standByEnabled"]
        
        captainVsCaptain <- map["captainVsCaptain"]
        teamSize <- map["teamSize"]
        
        isPartOf <- map["isPartOf"]
        paymentStatus <- map["paymentStatus"]
        timer <- map["timer"]
        expired <- map["expired"]
        manOfMatchVotes <- map["manOfMatchVotes"]
        teamOne <- map["teamOne"]
        teamTwo <- map["teamTwo"]
        teamSetup <- map["teamSetup"]
        fieldRated <- map["fieldRated"]
        currencyId <- map["currencyId"]
        formationOne <- map["formationOne"]
        formationTwo <- map["formationTwo"]
        grintaVerified <- map["grintaVerified"]
        organizerRated <- map["organizerRated"]
        formationSetup <- map["formationSetup"]
        showContact    <- map["showContact"]
        membersChanged <- map["membersChanged"]
        noShowPopup <- map["noShowPopup"]
        
        if createdById?.isEmpty ?? true {
            createdById = createdBy?._id
        }
        
    }
}


class GamePlayerDetailData: Mappable {
    
    var list : [PeopleData]?
    var joinees : [PlayerIdData]?
    var timer :Int?
    var values: GameAttendencePriceData?
    var nextPage: [String]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        list  <- map["list"]
        joinees  <- map["joinees"]
        timer <- map["timer"]
        values  <- map["values"]
        nextPage <- map["nextPage"]
    }
    
}

class GameAttendencePriceData: Mappable {
    
    var totalAmount : Double?
    var cashAmount : Double?
    var onlineAmount : Double?
    var remainingAmount : Double?
    var playerJoined : Int?
    var playersNeeded : Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        totalAmount  <- map["totalAmount"]
        cashAmount  <- map["cashAmount"]
        onlineAmount  <- map["onlineAmount"]
        remainingAmount <- map["remainingAmount"]
        playerJoined <- map["playerJoined"]
        playersNeeded <- map["playersNeeded"]
    }
    
}

import EZSwiftExtensions
class ManOfMatchDetail : Mappable {
    
    
    var profilePicURL:ProfilePicURL?
    var profilePic: ProfilePicURL?
    var _id: String?
    var avgRating : String?
    var liveRating: String?
    var liveFloatRating: Double?
    var positions : Position?
    var position : LanguageHandlerString?
    var fullName : String?
    var userName : String?
    var city : LanguageHandlerString?
    var dob : String?
    
    var dribbling: Double?
    var attitude: Double?
    var speed: Double?
    var defense: Double?
    var stamina: Double?
    var passing: Double?
    var shooting: Double?
    var goalKeeping: Double?
    var dribbling1: String?
    var attitude1: String?
    var speed1: String?
    var defense1: String?
    var stamina1: String?
    var passing1: String?
    var shooting1: String?
    var goalKeeping1: String?
    var nationalityCode: String?
    var nationalityName: String?
    var nationalityCC: String?
    var nationality: Country?
    var gender:String?
    var isDeleted:Bool?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        isDeleted <- map["isDeleted"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]
        profilePicURL <- map["profilePicURL"]
        profilePic <- map["profilePicURL"]
        _id <- map["_id"]
        
        avgRating <- map["avgRating"]
        liveRating <- map["liveAvgRating"]
        liveFloatRating <- map["liveAvgRating"]
        positions <- map["positions"]
        position <- map["position"]
        fullName <- map["fullName"]
        userName <- map["userName"]
        city <- map["city"]
        dob <- map["dob"]
        
        dribbling <- map["dribbling"]
        attitude <- map["attitude"]
        speed <- map["speed"]
        defense <- map["defense"]
        stamina <- map["stamina"]
        passing <- map["passing"]
        shooting <- map["shooting"]
        goalKeeping <- map["goalKeeping"]
        
        dribbling1 <- map["dribbling"]
        attitude1 <- map["attitude"]
        speed1 <- map["speed"]
        defense1 <- map["defense"]
        stamina1 <- map["stamina"]
        passing1 <- map["passing"]
        shooting1 <- map["shooting"]
        goalKeeping1 <- map["goalKeeping"]
        
        nationalityCode <- map["nationalityCode"]
        nationalityName <- map["nationalityName"]
        nationalityCC <- map["nationalityCountryCode"]
        nationality = Country.countryBy(countryCode: nationalityCC ?? "SA") // Show default SA for nil users.
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue <- map["avgRating"]
            avgRating = floatValue.toString
        }
        if liveRating == nil {
            liveRating = "\(/liveFloatRating)"
        }
    }
    
    func openProfile() {
        
        /*
         let navigationController = UINavigationController.init()
         navigationController.isNavigationBarHidden = true
         
         let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
         vc.otherUserId = id
         vc.modalPresentationStyle = .fullScreen
         navigationController.viewControllers = [vc]
         navigationController.modalPresentationStyle = .fullScreen
         ez.topMostVC?.presentVC(navigationController)

         */
//        let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
//        vc.otherUserId = _id
//        let navigationController = UINavigationController(rootViewController: vc)
//        navigationController.isNavigationBarHidden = true
//        vc.modalPresentationStyle = .overFullScreen
//        ez.topMostVC?.presentVC(navigationController)
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = _id
        vc.modalPresentationStyle = .fullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
    
    convenience init?(_ obj: JoinedPosition) {
        self.init(JSON: [:])
        profilePic = obj.mainImage
        _id = obj.userId
        avgRating = obj.avgRating
        liveRating = obj.liveRating
        positions = obj.position
        fullName = obj.fullName
        userName = obj.userName
        dob = obj.dob
        city = obj.city
        
        dribbling = obj.dribbling
        attitude = obj.attitude
        speed = obj.speed
        defense = obj.defense
        stamina = obj.stamina
        passing = obj.passing
        shooting = obj.shooting
        goalKeeping = obj.goalKeeping
        nationalityCode = obj.nationalityCode
        nationalityName = obj.nationalityName
        nationality = obj.nationality2
    }
    
    convenience init?(_ obj: TeamMember) {
        self.init(JSON: [:])
        profilePic = obj.profilePicURL
        _id = obj._id
        avgRating = obj.avgRating
        liveRating = obj.liveRating
        positions = Position(primary: obj.primaryPosition, secondary: obj.secondaryPosition)
        fullName = obj.fullName
        userName = obj.username
        dob = obj.dob
        city = obj.city
        
        dribbling = obj.dribbling
        attitude = obj.attitude
        speed = obj.speed
        defense = obj.defense
        stamina = obj.stamina
        passing = obj.passing
        shooting = obj.shooting
        goalKeeping = obj.goalKeeping
        nationalityCode = obj.nationalityCode
        nationalityName = obj.nationalityName
        nationality = obj.nationality
    }
    
    convenience init?(_ obj: PlayerData) {
        self.init(JSON: [:])
        profilePic = obj.profilePicURL
        _id = obj._id
        avgRating = obj.avgRating
        liveRating = obj.liveAvgRating
        positions = obj.position
        fullName = obj.fullName
        userName = obj.userName
        dob = obj.dob
        city = obj.city
        
        dribbling = obj.dribbling
        attitude = obj.attitude
        speed = obj.speed
        defense = obj.defense
        stamina = obj.stamina
        passing = obj.passing
        shooting = obj.shooting
        goalKeeping = obj.goalKeeping
        
        dribbling1 = obj.dribbling1
        attitude1 = obj.attitude1
        speed1 = obj.speed1
        defense1 = obj.defense1
        stamina1 = obj.stamina1
        passing1 = obj.passing1
        shooting1 = obj.shooting1
        goalKeeping1 = obj.goalKeeping1
        
        nationalityCode = obj.nationalityCode
        nationalityName = obj.nationalityName
        nationality = obj.nationality
    }
}

class JoinedPositionMain: Mappable {
    
    var _id : String?
    var playerId: JoinedPosition?

    required init?(map: Map){
        
    }
    
    func mapping (map: Map) {
        
        _id <- map["_id"]
        playerId <- map["playerId"]
        
    }
}

class JoinedPosition: ProfileData {
    
    
//    var _id: String? //used in top ranking
//    var mainImage: ProfilePicURL?
//    var position: Position?
//    var userName: String?
//    var city : LanguageHandlerString?
//    var dob : String?
//    var userId : String?
//    var avgRating : String?
//    var mobileNo : String?
//    var shield:Int?
    var countryCode2 : String?
    var journey: Journey?

//    var fullName : String?
//    var outsideGames: Int?
//    var gamePlayed: Int?
//    var totm: Int?
//    var totw: Int?
//    var goals: Int?
//    var manOfTheMatch: Int?
//    var assists: Int?
//    var nutmegs: Int?
//
//    var liveRating: String?
//    var liveFloatRating: Double?
//    var dribbling: Double?
//    var attitude: Double?
//    var speed: Double?
//    var defense: Double?
//    var stamina: Double?
//    var passing: Double?
//    var shooting: Double?
//    var goalKeeping: Double?
//    var nationalityCode: String?
//    var nationalityName: String?
//    var nationalityCC: String?
//    var nationality: Country?
//    var gender:String?
//    var isFemale:Bool{
//        return gender == "female"
//    }
//
//    required init?(map: Map){
//    }
//
    override func mapping(map: Map){
        super.mapping(map: map)
//        gender <- map["gender"]
//
//        _id <- map["_id"]
//        mainImage <- map["profilePicURL"]
//        position <- map["position"]
//        userName <- map["userName"]
//        city <- map["city"]
//        dob <- map["dob"]
//        userId <- map["userId"]
//        mobileNo <- map["mobileNo"]
        journey <- map["journey"]
//        shield <- map["shield"]
        countryCode <- map["countryCode"]
//        fullName <- map["fullName"]
        avgRating <- map["avgRating"]
        liveRating <- map["liveAvgRating"]
//
//        outsideGames <- map["outsideGames"]
//        gamePlayed <- map["gamePlayed"]
//        totm <- map["totm"]
//        totw <- map["totw"]
//        goals <- map["goals"]
//        manOfTheMatch <- map["manOfTheMatch"]
//        assists <- map["assists"]
//        nutmegs <- map["nutmegs"]
//
//        if userId?.isBlank ?? true {
//            userId = _id
//        }
//        else if let uId = userId {
//            _id = uId
//        }
//        if avgRating?.isEmpty ?? true {
//            var floatValue: Double = 0.0
//            floatValue  <- map["avgRating"]
//            avgRating = floatValue.toString
//        }
//        dribbling <- map["dribbling"]
//        attitude <- map["attitude"]
//        speed <- map["speed"]
//        defense <- map["defense"]
//        stamina <- map["stamina"]
//        passing <- map["passing"]
//        shooting <- map["shooting"]
//        goalKeeping <- map["goalKeeping"]
//
//        nationalityCode <- map["nationalityCode"]
//        nationalityName <- map["nationalityName"]
//        nationalityCC <- map["nationalityCountryCode"]
//
//
//        nationality = Country.countryBy(countryCode: nationalityCC ?? "SA")
//
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue <- map["avgRating"]
            avgRating = floatValue.toString
        }
        if liveRating == nil {
            liveRating = "\(/liveFloatRating)"
        }
    }
    
    func openOtherUserProfile(){
        guard let id = userId else {return}
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        let navigationController = UINavigationController(rootViewController: vc)
        navigationController.isNavigationBarHidden = true
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func openProfile() {
        
        /*
         let navigationController = UINavigationController.init()
         navigationController.isNavigationBarHidden = true
         
         let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
         vc.otherUserId = id
         vc.modalPresentationStyle = .fullScreen
         navigationController.viewControllers = [vc]
         navigationController.modalPresentationStyle = .fullScreen
         ez.topMostVC?.presentVC(navigationController)

         */
//        let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
//        vc.otherUserId = _id
//        let navigationController = UINavigationController(rootViewController: vc)
//        navigationController.isNavigationBarHidden = true
//        vc.modalPresentationStyle = .overFullScreen
//        ez.topMostVC?.presentVC(navigationController)
        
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

class JoinedPeople : Mappable{
    
    var isFollowing: Int?
    var verificationCode: String?
    var countryCode: String?
    var attitude: Int?
    var coverPic: CoverPic?
    var shooting: Int?
    var speed: Int?
    var isDeleted: Int?
    var city: String?
    var district: String?
    var dribbling: Int?
    var profileSetUpStep: String?
    var appVersion: String?
    var stamina: Int?
    var state: String?
    var deviceType: String?
    var isAgreeToTerms: Int?
    var email: String?
    var isVerified: Int?
    var isLogin: Int?
    var description: String?
    var avgRating: String?
    var nationality: String?
    var fullName: String?
    var password: String?
    var currentLocation: [Float]?
    var userName: String?
    var profilePicURL: ProfilePicURL?
    var _id: String?
    var accessToken: String?
    var language: String?
    var dob: String?
    var isBlocked: Int?
    var mobileNo: String?
    var __v: Int?
    var deviceToken: String?
    var following: [String]?
    var position: Position?
    var passing: Int?
    var registrationDate: String?
    var liveRating: String?
    var liveFloatRating: Double?
    
    var x : Int?
    var y : Int?
    var centerX : Int?
    var centerY : Int?
    
    var isHidden = false {
        didSet {
            if position?.primary?.codeEn == "RM" && isHidden == false {
                print("Error")
            }
        }
    }
    var isPlayerInSubtitue = true {
        didSet {
            if !isPlayerInSubtitue {
                print("false player \(self._id) \(self.position?.primary?.codeEn)")
            }
        }
    }
    var isPlayerShown = false
    var tag = 0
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
        isFollowing <- map["isFollowing"]
        frame <- map["frame"]

        verificationCode <- map["verificationCode"]
        countryCode <- map["countryCode"]
        attitude <- map["attitude"]
        coverPic <- map["coverPic"]
        shooting <- map["shooting"]
        speed <- map["speed"]
        isDeleted <- map["isDeleted"]
        city <- map["city"]
        district <- map["district"]
        dribbling <- map["dribbling"]
        profileSetUpStep <- map["profileSetUpStep"]
        appVersion <- map["appVersion"]
        stamina <- map["stamina"]
        state <- map["state"]
        deviceType <- map["deviceType"]
        isAgreeToTerms <- map["isAgreeToTerms"]
        email <- map["email"]
        isVerified <- map["isVerified"]
        isLogin <- map["isLogin"]
        description <- map["description"]
        avgRating <- map["avgRating"]
        nationality <- map["nationality"]
        fullName <- map["fullName"]
        password <- map["password"]
        currentLocation <- map["currentLocation"]
        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        _id <- map["_id"]
        accessToken <- map["accessToken"]
        language <- map["language"]
        dob <- map["dob"]
        isBlocked <- map["isBlocked"]
        mobileNo <- map["mobileNo"]
        __v <- map["__v"]
        deviceToken <- map["deviceToken"]
        following <- map["following"]
        position <- map["position"]
        passing <- map["passing"]
        registrationDate <- map["registrationDate"]
        liveRating <- map["liveAvgRating"]
        liveFloatRating <- map["liveAvgRating"]
        
        x <- map["x"]
        y <- map["y"]
        centerX <- map["centerX"]
        centerY <- map["centerY"]
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
        
        if liveRating == nil {
            liveRating = "\(/liveFloatRating)"
        }
    }
}
