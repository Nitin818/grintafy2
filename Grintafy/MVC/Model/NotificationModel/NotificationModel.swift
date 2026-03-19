//
//  NotificationModel.swift
//  Grintafy
//
//  Created by OSX on 27/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class NotificationModel : Mappable{
    
    var message: String?
    var data: [NotificationListModel]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class NotificationListModel: Mappable{
    
    var isShowFieldDetail:Bool?
    var image:String?
    var gameDetail:GameDetailData?
    var gameId: GameData?
    var timeStamp: String?
    var senderId: SenderData?
    var receiverId: [String]?
    var __v: Int?
    var requestId: String?
    var message: Message?
    var _id: String?
    var type: String?
    var PostData: PostData?
    var groundId: GroundId?
    var bookingId: Bookingid?
    var isDeclined : Bool?
    var ratingId : String?
    var title: String?
    var videoFeed:Int?
    var birthdayMessageText = ""
    var postId: Feeds?
    var localGetAdminType:String{
        return PostData?._id != nil ? "ADMIN_POST" : gameId?._id != nil ? "ADMIN_GAME" : ^image != "" ? "ADMIN_IMAGE" : "ADMIN_NORMAL_TEXT"
    }
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        
        image <- map["image"]
        gameDetail <- map["gameId"]
        videoFeed <- map["videoFeed"]
        gameId <- map["gameId"]
        timeStamp <- map["timeStamp"]
        senderId <- map["senderId"]
        receiverId <- map["receiverId"]
        __v <- map["__v"]
        requestId <- map["requestId"]
        message <- map["message"]
        _id <- map["_id"]
        type <- map["type"]
        PostData <- map["postId"]
        groundId <- map["groundId"]
        bookingId <- map["bookingId"]
        isDeclined <- map["isDeclined"]
        ratingId <- map["ratingId"]
        title <- map["title"]
        postId <- map["postId"]
    }
}


class GameData : Mappable{
    
    var standByEnable:Bool?
    var premium:Bool?
    var onlineFeePercent:Double?
    var tryOut:Bool?
    var title: String?
    var time: String?
    var coverPic: CoverPic?
    var keyType:Int?
    var address: String?
    var date: String?
    var _id: String?
    var createdBy : String?
    var location: [Double]?
    var lat: Double = 0
    var lng: Double = 0
    var paymentType:String?
    var price:Double?
    var totalPrice:Double?
    var stcFee:Double?
    var isStcPay:Bool{
        return paymentType == "stcPay"
    }
    var isFull:Bool?
    var tryOutNoRequirementsToJoin:Bool?
    var receiptId:String?
    var vat:Double?
    var settings:SettingModel?
    var minAge: Int?
    var maxAge: Int?
    var promoId:String?
    var promoData:PromoData2?
    var isDeleted:Bool?
    
    
    var countryCode:String?
    var teamB: [PeopleData]?
    var teamA: [PeopleData]?
    var teamAScore:Int?
    var teamBScore:Int?
    var captainRequests: [PeopleData]?
    var pinned:Bool?
    var isCreator:Bool?
    var discountedAmount:Double?
    var creatorMobileNo: String?
    var inviteAccepted : Int?
    var isField: Bool?
    var matchType: LanguageHandlerString?
    var playersNeeded: Int?
    var captainSet: Bool?
    var creatorCountryCode: String?
    var description: String?
    var creatorName: String?
    var creatorFullName: String?
    var createdById: String?
    var fieldType: LanguageHandlerString?
    var fieldSize:LanguageHandlerString?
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
    var duration : String?
    var fieldName : String?
    var profilePicURL: Profilepicurl?
    
    var isStandBy : Bool? // Myself is on standby for this game
    
    var captainVsCaptain: Bool?
    var teamSize:Int?
//    var joinedPosition2:[ProfileData]?
    var joinedPositionNew: [PeopleData]?
    var invited: [PeopleData]?
    var requested: [PeopleData]?
    var paymentPending: [PeopleData]?
    var standBy: [PeopleData]?
    
    var joinedPosition: [JoinedPosition]?
    var position: [LanguageHandlerString]?
    var standByPlayer : [JoinedPosition]?
    
    // created
    var joined   : Int?
    var requests : Int?
    var invites  : Int?
    var broadCasts : Int?
    var enableGLive: Bool?
    var manOfTheMatch : ManOfMatchDetail?
    var completed :  Bool = false
    
    var isPartOf : Bool?
    
    var expired : Bool = false
    var manOfMatchVotes: Int = 0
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
    var showGolden:Bool?
    
    var currencyId: Currencies?
    var supportId:SupportData?
    var askedSupport:Bool?
 
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    var pendingPaymentCount:Int?
    var femaleJoined:Int?
    var maleJoined:Int?
    var momVotesReceived:Int?
    var isMaleJoined:Bool{
        return /maleJoined > 0
    }

    var isFemaleJoined:Bool{
        return /femaleJoined > 0
    }
    var promo:Bool?
    var discount:Double?
    var creatorDeleted:Bool?
    var grintafyPlus:Bool?
    var gameType:String?
    var totalAmount:Double?
    var receivedAmount:Double?
    var remainingAmount:Double?
    var started:Bool?
    var elite:Bool?

    init(gameData:GameDetailData) {
        self.price = gameData.price
        self.totalPrice = gameData.totalPrice
        self.stcFee = gameData.stcFee
        self._id = gameData._id
        self.tryOut = gameData.tryOut
        self.tryOutNoRequirementsToJoin = gameData.tryOutNoRequirementsToJoin
        self.vat = gameData.vat
        self.receiptId = gameData.receiptId
        self.paymentType = gameData.paymentType
        self.title = gameData.title
        self.date = gameData.date
        self.time = gameData.time
        self.settings = gameData.settings
        self.minAge = gameData.minAge
        self.maxAge = gameData.maxAge
        self.createdBy = gameData.createdBy?._id
        self.keyType = gameData.keyType
        self.time = gameData.time
        self.promoData = gameData.promoData
        self.onlineFeePercent = gameData.onlineFeePercent
        
        
        self.countryCode = gameData.countryCode
        self.teamB = gameData.teamB
        self.teamA = gameData.teamA
        self.teamAScore = gameData.teamAScore
        self.teamBScore = gameData.teamBScore
        self.captainRequests = gameData.captainRequests
        self.pinned = gameData.pinned
        self.isCreator = gameData.isCreator
        self.discountedAmount = gameData.discountedAmount
        self.creatorMobileNo = gameData.creatorMobileNo
        self.inviteAccepted  = gameData.inviteAccepted
        self.isField = gameData.isField
        self.matchType = gameData.matchType
        self.playersNeeded = gameData.playersNeeded
        self.captainSet = gameData.captainSet
        self.creatorCountryCode = gameData.creatorCountryCode
        self.description = gameData.description
        self.creatorName = gameData.creatorName
        self.creatorFullName = gameData.creatorFullName
        self.createdById = gameData.createdById
        self.fieldType = gameData.fieldType
        self.fieldSize = gameData.fieldSize
        self.fieldId = gameData.countryCode
        self.distance = gameData.distance
        self.creatorImage = gameData.creatorImage
        self.dateWithTime  = gameData.countryCode
        self.expiryTime  = gameData.expiryTime
        self.joinedCount = gameData.joinedCount
        self.joinedPeople = gameData.joinedPeople
        self.friends = gameData.friends
        self.extraFriends = gameData.extraFriends
        self.isPrivate  = gameData.isPrivate
        self.duration  = gameData.duration
        self.fieldName  = gameData.fieldName
        self.profilePicURL = gameData.profilePicURL
        
        self.isStandBy  = gameData.isStandBy // Myself is on standby for this game
        
        self.captainVsCaptain = gameData.captainVsCaptain
        self.teamSize = gameData.teamSize
    //    var joinedPosition2:[ProfileData]?
        self.joinedPositionNew = gameData.joinedPositionNew
        self.invited = gameData.invited
        self.requested = gameData.requested
        self.paymentPending = gameData.paymentPending
        self.standBy = gameData.standBy
        
        self.joinedPosition = gameData.joinedPosition
        self.position = gameData.position
        self.standByPlayer  = gameData.standByPlayer
        
        // created
        self.joined    = gameData.joined
        self.requests = gameData.requests
        self.invites   = gameData.invites
        self.broadCasts  = gameData.broadCasts
        self.enableGLive  = gameData.enableGLive
        self.manOfTheMatch  = gameData.manOfTheMatch
        self.completed  = gameData.completed
        
        self.isPartOf  = gameData.isPartOf
        
        self.expired  = gameData.expired
        self.manOfMatchVotes = gameData.manOfMatchVotes
        self.teamOne  = gameData.teamOne
        self.teamTwo  = gameData.teamTwo
        self.teamSetup = gameData.teamSetup
        self.formationOne  = gameData.formationOne
        self.formationTwo  = gameData.formationTwo
        self.fieldRated = gameData.fieldRated
        self.iVoted = gameData.iVoted
        
        self.grintaVerified  = gameData.grintaVerified
        self.organizerRated = gameData.organizerRated
        self.playersRated  = gameData.playersRated
        self.formationSetup = gameData.formationSetup
        self.showContact  = gameData.showContact
        self.membersChanged  = gameData.membersChanged
        self.videoFeed = gameData.videoFeed
        self.showGolden = gameData.showGolden
        
        self.currencyId = gameData.currencyId
        self.supportId = gameData.supportId
        self.askedSupport = gameData.askedSupport
     
        self.gender = gameData.gender
      //  self.isFemale = gameData.isFemale
        self.shield = gameData.shield
        self.frame = gameData.frame

        self.pendingPaymentCount = gameData.pendingPaymentCount
        self.femaleJoined = gameData.femaleJoined
        self.maleJoined = gameData.maleJoined
        self.momVotesReceived = gameData.momVotesReceived
       // self.isMaleJoined = isMaleJoined

      //  self.isFemaleJoined = isFemaleJoined
        self.promo = gameData.promo
        self.discount = gameData.discount
        self.creatorDeleted = gameData.creatorDeleted
        self.grintafyPlus = gameData.grintafyPlus
        self.gameType = gameData.gameType
        self.totalAmount = gameData.totalAmount
        self.receivedAmount = gameData.receivedAmount
        self.remainingAmount = gameData.remainingAmount
        self.started = gameData.started
        self.elite = gameData.elite
    }
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        standByEnable <- map["standByEnabled"]
        premium <- map["premium"]
        onlineFeePercent <- map["onlineFeePercent"]
        isDeleted <- map["isDeleted"]
        promoId <- map["promoId"]
        totalPrice <- map["totalPrice"]
        minAge <- map["minAge"]
        maxAge <- map["maxAge"]
        settings <- map["settings"]
        vat <- map["vat"]
        receiptId <- map["receiptId"]
        tryOutNoRequirementsToJoin <- map["tryOutNoRequirementsToJoin"]
        isFull <- map["isFull"]
        stcFee <- map["stcFee"]
        price <- map["price"]
        tryOut <- map["tryOut"]
        title <- map["title"]
        time <- map["time"]
        coverPic <- map["coverPic"]
        address <- map["address"]
        date <- map["date"]
        _id <- map["_id"]
        createdBy <- map["createdBy"]
        location <- map["location"]
        keyType <- map["keyType"]
        paymentType <- map["paymentType"]
        lat = location?.last ?? 0
        lng = location?.first ?? 0
        
        
        
        playersRated <- map["playersRated"]
        started <- map["started"]
        elite <- map["elite"]
        standBy <- map["standBy"]
        paymentPending <- map["paymentPending"]
        requested <- map["requested"]
        invited <- map["invited"]
        totalAmount <- map["totalAmount"]
        receivedAmount <- map["receivedAmount"]
        remainingAmount <- map["remainingAmount"]
        joinedPositionNew <- map["joined"]
        gameType <- map["gameType"]
        fieldSize <- map["fieldSize"]
        countryCode <- map["countryCode"]
        showGolden <- map["showGolden"]
        pinned <- map["pinned"]
        teamAScore <- map["teamAScore"]
        teamBScore <- map["teamBScore"]
        grintafyPlus <- map["grintafyPlus"]
        isCreator <- map["isCreator"]
        discountedAmount <- map["discountedAmount"]
        creatorDeleted <- map["creatorDeleted"]
        discount <- map["discount"]
        promoId <- map["promoId"]
        promo <- map["promo"]
        keyType <- map["keyType"]
        shield <- map["shield"]
        frame <- map["frame"]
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
        
        captainVsCaptain <- map["captainVsCaptain"]
        teamSize <- map["teamSize"]
        
        isPartOf <- map["isPartOf"]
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
        
        
//        if createdById?.isEmpty ?? true {
//            createdById = createdBy?._id
//        }
        
        
        
        
        
    }
}

class PostData: Mappable{
    
    var likedBy: [String]?
    var feedType: String?
    var textFeed: String?
    var createdOn: String?
    var comments: [CommentList]?
    var __v: Int?
    var location: String?
    var createdBy: String?
    var _id: String?
    var isDeleted: Int?
    var activityImage : [ProfilePicURL]?
    var activityVideo : ProfilePicURL?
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

        likedBy <- map["likedBy"]
        feedType <- map["feedType"]
        textFeed <- map["textFeed"]
        createdOn <- map["createdOn"]
        comments <- map["comments"]
        __v <- map["__v"]
        location <- map["location"]
        createdBy <- map["createdBy"]
        _id <- map["_id"]
        isDeleted <- map["isDeleted"]
        activityImage <- map["activityImage"]
        activityVideo <- map["activityVideo"]

    }
}


class SenderData: Mappable{
    
    var userName: String?
    var profilePicURL: Profilepicurl?
    var fullName: String?
    var _id: String?
    var noShowCount: Int = 0
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    init(){
        
    }
    
    required init?(map: Map){
    }
    
    init(userName: String? , profilePicURL: Profilepicurl? ,fullName: String? ,_id: String?) {
        self.userName = userName
        self.profilePicURL = profilePicURL
        self.fullName = fullName
        self._id = _id
    }
    
    func mapping(map: Map){
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        fullName <- map["fullName"]
        _id <- map["_id"]
        noShowCount <- map["noShow"]
    }
}

class Message: Mappable{
    
    var en: String?
    var ar: String?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        en <- map["en"]
        ar <- map["ar"]
    }
}

class GroundId: Mappable{
    var mainImage: ProfilePicURL?
    var _id: String?
    var name: String?
    var address: String?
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

        mainImage <- map["mainImage"]
        _id <- map["_id"]
        name <- map["name"]
        address <- map["address"]
    }
}

class Bookingid: Mappable{
    
    var duration: String?
    var downpaymentamount: Int?
    var paymentMode: String?
    var paymentType: String?
    var time: String?
    var originalAmount: Int?
    var date: [String]?
    var bookingType: String?
    var _id: String?
    var amountPaid: Int?
    
    required init?(map: Map){
    }
    
    
    func mapping(map: Map){
        duration <- map["duration"]
        downpaymentamount <- map["downpaymentamount"]
        paymentMode <- map["paymentMode"]
        paymentType <- map["paymentType"]
        time <- map["time"]
        originalAmount <- map["originalAmount"]
        date <- map["date"]
        bookingType <- map["bookingType"]
        _id <- map["_id"]
        amountPaid <- map["amountPaid"]
    }
}




