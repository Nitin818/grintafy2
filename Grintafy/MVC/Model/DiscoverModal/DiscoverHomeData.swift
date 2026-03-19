//
//  DiscoverHomeData.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/23/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class DiscoverHomeData: Mappable {
    var ads: [Advertisement]?
    var games: [DiscoverGameData]?
    var tryoutData: [DiscoverGameData]?
    var players: [PlayerData]?
    var topPlayers:[PlayerData]?
    var clubData:[PlayerData]?
    var videos: [Feeds]?
    var featuredGoals: [Feeds]?
    var featuredSkills: [Feeds]?
    var successStories: [Feeds]?
    var fields: [FieldsData]?
    
    var gameCount: Int = 0
    var gliveGames:Bool?
    var gameAway: Bool = false
    var fieldAway: Bool = false
    var playerAway: Bool = false
    var showWorkouts:Bool = false
    var showTryOut:Bool = false
    var gamePopup:Bool = false
    var hideRating:Bool = false
    var summaryRating:Bool = false
    var skip:Bool = false
    var vatPercent:Double?
    var showAcademy:Bool?
    
    var challenge:Challenge?
    var promo:PromoData2?
    var survey:Survey?
    var sections:[DiscoverSectionData]?
    var constants:DiscoverConstants?
    var page:[String]?
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        page <- map["page"]
        sections <- map["sections"]
        constants <- map["constants"]
        survey <- map["survey"]
        promo <- map["promo"]
        challenge <- map["challenge"]
        showAcademy <- map["showAcademy"]
        vatPercent <- map["vatPercent"]
        skip <- map["skip"]
        ads <- map["ads"]
        hideRating <- map["hideRating"]
        summaryRating <- map["summaryRating"]

        topPlayers <- map["topPlayers"]
        clubData <- map["clubData"]
        
        featuredGoals <- map["featuredGoals"]
        featuredSkills <- map["featuredSkills"]
        successStories <- map["successStoriesV2"]
        
        tryoutData <- map["tryoutData"]
        gliveGames <- map["gliveGames"]
        games <- map["gameData"]
        players <- map["playerData"]
        fields <- map["fieldData"]
        gameCount <- map["gameCount"]
        gameAway <- map["gameAway"]
        fieldAway <- map["fieldAway"]
        playerAway <- map["playerAway"]
        showWorkouts <- map["showWorkouts"]
        videos <- map["videos"]
        showTryOut <- map["showTryOut"]
        gamePopup <- map["gamePopup"]
    }
}

class DiscoverSectionData: Mappable {

    var image:String?
    var urls:[String]?
    var type:String?
    var aspectRatio:Double?
    var url:String?
    var challenge:Challenge?
    var activeChallenges:[Challenge]?
    var challenges:[Challenge]?
    var games:[DiscoverGameData]?
    var tryouts:[DiscoverGameData]?
    var ads: [Advertisement]?
    var topPlayers:[PlayerData]?
    var clubs:[PlayerData]?
    var featuredGoal: [Feeds]?
    var featuredSkill: [Feeds]?
    var successStory: [Feeds]?
    var players: [PlayerData]?
    var isFirstTime:Bool = true
    var data:Feeds?
    var isToggleOn = false
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        activeChallenges <- map["active"]
        image <- map["image"]
        urls <- map["urls"]
        url <- map["url"]
        aspectRatio <- map["aspectRatio"]
        challenges <- map["challenges"]
        ads <- map["ads"]
        type <- map["type"]
        challenge <- map["challenge"]
        games <- map["games"]
        tryouts <- map["tryouts"]
        topPlayers <- map["topPlayers"]
        clubs <- map["clubs"]
        featuredGoal <- map["featuredGoal"]
        featuredSkill <- map["featuredSkill"]
        successStory <- map["successStory"]
        players <- map["players"]
        data <- map["data"]

    }
}

class DiscoverConstants: Mappable {

    var expandLookingFor:Bool?
    var validTo:Double?
    var grintafyPlusSince:Double?
    var package:String?
    var grintafyPlus:Bool = false
    var gameCount: Int = 0
    var gliveGames:Bool?
    var gameAway: Bool = false
    var fieldAway: Bool = false
    var playerAway: Bool = false
    var showWorkouts:Bool = false
    var showTryOut:Bool = false
    var gamePopup:Bool = false
    var hideRating:Bool = false
    var summaryRating:Bool = false
    var showMarket:Bool = true
    var sampleCamp:String?
    var skip:Bool = false
    var vatPercent:Double?
    var showAcademy:Bool?
    var firstSupport:Bool?
    var showFields:Bool?
    var sampleVideoSummerCamp:String?
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
         expandLookingFor <- map["expandLookingFor"]
         validTo <- map["validTo"]
         grintafyPlusSince <- map["grintafyPlusSince"]
         package <- map["package"]
         grintafyPlus <- map["grintafyPlus"]
         sampleCamp <- map["sampleCamp"]
         sampleVideoSummerCamp <- map["sampleCamp"]
         showMarket <- map["showMarket"]
         showFields <- map["showFields"]
         firstSupport <- map["firstSupport"]
         gameCount <- map["gameCount"]
         gliveGames <- map["gliveGames"]
         gameAway <- map["gameAway"]
         fieldAway <- map["fieldAway"]
         playerAway <- map["playerAway"]
         showWorkouts <- map["showWorkouts"]
         showTryOut <- map["showTryOut"]
         gamePopup <- map["gamePopup"]
         hideRating <- map["hideRating"]
         summaryRating <- map["summaryRating"]
         skip <- map["skip"]
         vatPercent <- map["vatPercent"]
         showAcademy <- map["showAcademy"]

    }
}

class Survey: Mappable {

    var _id:String?
    var name:String?
    var questions:[SurveyQuestion]?
    
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        questions <- map["questions"]
        name <- map["name"]
        _id <- map["_id"]

    }
}

class SurveyQuestion: Mappable {

    var name:String?
    var answers:[SurveyAnswers]?
    var type:String?
    var _id:String?
    var userAnswer:String?
    var isSkip:Bool?
    var isLastQuestion:Bool?
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        name <- map["name"]
        answers <- map["answers"]
        type <- map["type"]
        _id <- map["_id"]

    }
}

class SurveyAnswers: Mappable {

    var name:String?
    var _id:String?
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        name <- map["name"]
        _id <- map["_id"]

    }
}

class ChallengeLandingData: Mappable {

    var challenge:Challenge?
    var qualified:ChallengeLandingTitles?
    var winners:ChallengeLandingTitles?
    var votes:ChallengeLandingTitles?
    var stats:ChallengeStats?
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        winners <- map["winners"]
        votes <- map["votes"]
        challenge <- map["challenge"]
        qualified <- map["qualified"]
        stats <- map["stats"]

    }
}

class ChallengeLandingTitles: Mappable {

    var title:String?
    var subTitle:String?
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        title <- map["title"]
        subTitle <- map["subTitle"]

    }
}

class ChallengeNewPageData: Mappable {
    
    var width:Double?
    var height:Double?
    var inactive:[Challenge]?
    var active:[Challenge]?
    
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        height <- map["height"]
        width <- map["width"]
        inactive <- map["inactive"]
        active <- map["active"]

    }
}

class Challenge: Mappable,Hashable {

    static func == (lhs: Challenge, rhs: Challenge) -> Bool {
        lhs._id == rhs._id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(_id)
    }
    
    var name:String?
    var backgroundImage:String?
    var backgroundHeight:CGFloat?
    var backgroundWidth:CGFloat?
    var logo:ImageModeOf?
    var _id:String?
    var description:String?
    var title:String?
    var categories:[FeedCategories]?
    var category:FeedCategories?
    var ages:[Int]?
    var sponsors:[ImageModeOf]?
    var startDate: String?
    var endDate: String?
    var submissions:Bool?
    var type:String?
    var nationality:String?
    var timeLeft:Int{
        
        let endDateSeconds = /endDate?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let startDateSeconds = Date().millisecondsSince1970 / 1000

        return Int(endDateSeconds - startDateSeconds)
        
    }
    var votes:Int?
    
    init(_id:String){
        self._id = _id
    }
    
    init() {
    
    }
    
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        name <- map["name"]
        backgroundImage <- map["image"]
        backgroundHeight <- map["height"]
        backgroundWidth <- map["width"]
        votes <- map["votes"]
        nationality <- map["nationality"]
        type <- map["type"]
        submissions <- map["submissions"]
        startDate <- map["startDate"]
        endDate <- map["endDate"]
        sponsors <- map["sponsors"]
        category <- map["category"]
        logo <- map["logo"]
        _id <- map["_id"]
        description <- map["description"]
        title <- map["title"]
        
        categories <- map["categories"]
        ages <- map["ages"]
    }
}


class ImageModeOf: Mappable {

    var darkMode:String?
    var lightMode:String?
    var darkModeTwo:String?
    var lightModeTwo:String?
    
    init() {
        
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        lightModeTwo <- map["lightModeTwo"]
        darkModeTwo <- map["darkModeTwo"]
        lightMode <- map["lightMode"]
        darkMode <- map["darkMode"]
    }
}

class ChallengeStats: Mappable {

    var submissions:Int?
    var successStories:Int?
    var qualified:Int?
    var challenges:Int?
    var winners:Int?
    var votes:Int?

    
    init() {
        
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        submissions <- map["submissions"]
        successStories <- map["successStories"]
        qualified <- map["qualified"]
        challenges <- map["challenges"]
        winners <- map["winners"]
        votes <- map["votes"]
    }
}

class DiscoverPlaceholderItem {
    
}


class GameCriteriaData: Mappable {

    var promoData:PromoData2?
    var error:String?

    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        promoData <- map["promoData"]
        error <- map["error"]

    }
    
}

class ChallengeFDLData: Mappable {

    var count:Int?
    var clubs:[PlayerData]?
    
    init() {
    
    }
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        count <- map["count"]
        clubs <- map["clubs"]

    }
}

class DiscoverTabModel: Mappable {
    var message: String?
    var data: [DiscoverTabData]?
    var statusCode: Int?
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
    
}
    

class DiscoverTabData: Mappable {
    var notificationDot: Bool?
    var type: String?
    var title : String?
    var url:String?
    var leagueId:String?
    var leagues:[String]?
    var gplus: Bool?
    var coins:Int?
    var chatDot:Bool?
    var fullName: String?
    var players:[PlayerIdData]?
    var ad:[Advertisement]?
    var games :[GameDetailData]?
    var tryouts :[GameDetailData]?
    var challengesV2:[ChallengeModel]?
    var battles :[Feeds]?
    var videos : [Feeds]?
    var successStory : [Feeds]?
    var totm  : Feeds?
    var totw  : Feeds?
    var rightTop : DiscoverTryoutBattle?
    var rightBottom : DiscoverTryoutBattle?
    var left : DiscoverTryoutBattle?
    var defaultData : MenuUserData?
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        
        notificationDot <- map["notificationDot"]
        type <- map["type"]
        title <- map["title"]
        gplus <- map["gplus"]
        url <- map["url"]
        leagueId <- map["leagueId"]
        leagues <- map["leagues"]
        coins <- map["coins"]
        chatDot <- map["chatDot"]
        fullName <- map["fullName"]
        players <- map["players"]
        ad <- map["ad"]
        games <- map["games"]
        tryouts <- map["tryouts"]
        challengesV2 <- map["challengesV2"]
        battles <- map["battles"]
        videos <- map["videos"]
        successStory <- map["successStory"]
        totm <- map["totm"]
        totw <- map["totw"]
        rightTop <- map["right-top"]
        rightBottom <- map["right-bottom"]
        left <- map["left"]
        defaultData <- map["defaultData"]
    }
}

class DiscoverVideo: Mappable {
    var _id: String?
    var activityImage : [ActivityImage]?
    var createdBy : CreatedBy?
    //var challengeUser : challenge
    var feedType :String?
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        _id <- map["_id"]
        activityImage <- map["activityImage"]
        createdBy <- map["createdBy"]
       // challengeUser <- map["challengeUser"]
        feedType <- map["feedType"]
    }
    
}

class DiscoverTryoutBattle: Mappable {
    var subtype: String?
    var tryout :GameDetailData?
    var battle :Feeds?
    var challenge:ChallengeModel?
    var ad :Advertisement?
    
    required init?(map: Map) {
        mapping(map: map)
    }
    
    func mapping(map: Map){
        subtype <- map["sub-type"]
        tryout <- map["tryout"]
        battle <- map["battle"]
        challenge <- map["challenge"]
        ad <- map["ad"]
    }
}
