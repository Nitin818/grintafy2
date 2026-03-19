//

//  HomeFeedsModel.swift

//  Grintafy

//

//  Created by Sierra 4 on 20/08/17.

//  Copyright © 2017 com.example. All rights reserved.

//



import Foundation

import ObjectMapper
import EZSwiftExtensions


class HomeFeedsModel: NSObject , Mappable{
    
    
    
    var message: String?
    
    var data: HomeFeedsData?
    
    var statusCode: Int?
    
    
    
    override init() {
        
        super.init()
        
    }
    
    
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        message <- map["message"]
        
        data <- map["data"]
        
        statusCode <- map["statusCode"]
        
    }
    
}

class HomeDailyDiscoverModel: NSObject , Mappable{
    var message: String?
    var data: [DailyStreak]?
    var statusCode: Int?
    
    override init() {
        super.init()
    }
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}


class HomeFeedsData: Mappable{
    
    
    
    var count: Int?
    
    var feeds: [Feeds]?
    
    var ad: Advertisement?
    
    var dailyStreax: [DailyStreak]?
    
    var featuredVideos:[FeaturedVideos]?
    
    var feedRead: Bool?

    required init?(map: Map){
        
    }
    
    
    
    func mapping(map: Map){
        
        count <- map["count"]
        
        feedRead <- map["feedRead"]
        
        feeds <- map["feeds"]
        
        ad <- map["ad"]
        
        dailyStreax <- map["dailyStreax"]
        
        featuredVideos <- map["featuredVideos"]
        
    }
    
}

class DailyStreakModel: Mappable{
    
    
    
    var _id: String?
    
    var type: String?
    
    var createOn: String?
    
    var dailyStreax: String?
    
    var playerId:String?
    

    required init?(map: Map){
        
    }
    
    
    
    func mapping(map: Map){
        
        _id <- map["_id"]
        
        type <- map["type"]
        
        createOn <- map["createOn"]
        
        dailyStreax <- map["dailyStreax"]
        
        playerId <- map["playerId"]
        
    }
    
}



class DailyStreak: Mappable{
    
    var date: String?
    var data: DailyStreakModel?

    

    required init?(map: Map){
        
    }
    
    
    
    func mapping(map: Map){
        
        date <- map["date"]
        data <- map["data"]
        
    }
    
}


class FeaturedVideos:NSObject,Mappable{
    
    var thumbnail:String?
    
    var id:String?
    
    var url:String?
    
    var embedded:String?
    
    var _id:String?
    
    var title:String?
    
    var isLive:Bool?
    
    
    
    override init() {
        
        
        
    }
    
    
    
    required init?(map: Map) {
        
        
        
    }
    
    
    
    func mapping(map: Map) {
        
        isLive <- map["isLive"]
        
        thumbnail <- map["thumbnail"]
        
        id <- map["id"]
        
        url <- map["url"]
        
        embedded <- map["embedded"]
        
        _id <- map["_id"]
        
        title <- map["title"]
    }
}

class Feeds: NSObject ,Mappable {
    
    var premium:Bool?
    var viewsNo:Int?
    var feedType: String?
    var textFeed: String?
    var createdOn: String?
    var comments: Int?
    var createdById: String?
    var likes: Int?
    var createdByimage: Createdbyimage?
    var acceptedByImage: Createdbyimage?
    var createdByUserName: String?
    var _id: String?
    var commentList: [CommentList]?
    var activityImage : [ActivityImage]?
    var acceptedVideo : [ActivityImage]?
    var isLikedPost : Bool?
    var location : String?
    var suggestionlist: [Suggestionlist]?
    var scoreCard : ScoreCard?
    var activityVideo: ActivityImage?
    var tagList : [TagedUsers]?
    var lat : Double?
    var long : Double?
    var adsDesc : String?
    var adsImage: CoverPic?
    var webUrl : String?
    var adsId : String?
    var adsTitle : String?
    var team: [JoinedPosition]?
    var textFeedAr: String?
    var orderedTeam: [JoinedPosition]?
    var advertisementData:Advertisement?
    var featuredVideos:[FeaturedVideos]?
    var selectedAgeGroup: [Int]?
    var selectedCityId: String?
    var selectedFilter: Int?
    var selectedMonthFilter: Int?
    var selectedWeekFilter: Int?
    var gender:String?
    var challengerGender:String?
    var clubChallengeSubmitVideo = 0
    var sample: String?
    var title:String?
    var adDescription: String?
    var position : Position?
    var avgRating : String?
    var backImage: String?
    var challengeThumbnail: String?
    var isFemale:Bool{
        return gender == "female"
    }
    
    var isChallengerFemale:Bool{
        return challengerGender == "female"
    }
    
    var shield:Int?
    var grintafyPlus:Bool?
    var categoryId:FeedCategories?
    var multipleCategoryId:[String]?
    var type:String?
    var camptitle:String?
    var camplocation:CampLocationData?
    var campImages:CampImageData?
    var localIsViewed = false
    var userName:String?
    var frame:String?
    var challengeUser: [String]?
    var challengeTime: String?
    var challengeType: String?
    var voteTime: String?
    var clubAccount:Bool?
    var question: SurveyQuestionModel?
    var name: SurveyNameModel?
    var answer: [SurveyQuestionModel]?
    var correctAnswer:String?
    var myAnswer:String?
    var challenge:ClubChallengeModel?
    var clubId:Clubs?
    var alreadyJoined:Bool?
    var alreadyJoinedMessage:String?
    var timer: Int?
    var teams: [StandingClubModel]?
    var league: String?
    var challengeBackground: String?
    var receipientPercentage:AnyObject?
    var challengerPercentage:AnyObject?
    var receipientVotes: AnyObject?
    var challengerVotes: AnyObject?
    
    var isAnswered: Bool = false
    var selectedAnswerId: String?
    var correctAnswerId: String?
    
    override init() {
        
        super.init()
        
    }
    
    static func == (lhs: Feeds, rhs: Feeds) -> Bool {
        lhs._id == rhs._id
    }
    

    override var hash: Int{
        var hasher = Hasher()
        hasher.combine(_id)
        return hasher.finalize()
    }
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map) {
        
        premium <- map["premium"]
        grintafyPlus <- map["grintafyPlus"]
        userName <- map["userName"]
        type <- map["type"]
        camptitle <- map["title"]
        camplocation <- map["location"]
        challengeUser <- map["challengeUser"]
        challengeType <- map["challengeType"]
        challengeTime <- map["challengeTime"]
        voteTime <- map["voteTime"]
        campImages <- map["images"]
        
        shield <- map["shield"]
        frame <- map["frame"]

        categoryId <- map["categoryId"]
        multipleCategoryId <- map["multipleCategoryId"]
        viewsNo <- map["viewsNo"]
        feedType <- map["feedType"]
        
        textFeed <- map["textFeed"]
        
        createdOn <- map["createdOn"]
        
        comments <- map["comments"]
        
        createdById <- map["createdById"]
        
        likes <- map["likes"]
        
        createdByimage <- map["createdByimage"]
        acceptedByImage <- map["acceptedByImage"]
        
        createdByUserName <- map["createdByUserName"]
        
        _id <- map["_id"]
        
        commentList <- map["commentList"]
        
        activityImage <- map["activityImage"]
        acceptedVideo <- map["acceptedVideo"]
        
        isLikedPost <- map["isLikedPost"]
        
        location <- map["location"]
        
        suggestionlist <- map["suggestionlist"]
        
        scoreCard <- map["scoreCard"]
        
        activityVideo <- map["activityVideo"]
        
        tagList <- map["tagList"]
        
        lat <- map["lat"]
        
        long <- map["lng"]
        
        team <- map["team"]
        
        textFeedAr <- map["textFeedAr"]
        
        selectedAgeGroup = []
        
        selectedCityId = ""
        
        selectedFilter = 0
        
        selectedMonthFilter = 0
        selectedWeekFilter = 0
        orderedTeam = reordered()
        gender <- map["gender"]
        challengerGender <- map["challengerGender"]
        title <- map["title"]
        clubAccount <- map["clubAccount"]
        question <- map["question"]
        name <- map["name"]
        answer <- map["answer"]
        correctAnswer <- map["correctAnswer"]
        myAnswer <- map["myAnswer"]
        challenge <- map["challenge"]
        sample <- map["sample"]
        adDescription <- map["description"]
        clubId <- map["clubId"]
        position <- map["position"]
        avgRating <- map["avgRating"]       
        alreadyJoined <- map["alreadyJoined"]
        alreadyJoinedMessage <- map["alreadyJoinedMessage"]
        backImage <- map["backImage"]
        challengeThumbnail <- map["challengeThumbnail"]
        timer <- map["timer"]
        teams <- map["teams"]
        league <- map["league"]
        challengeBackground <- map["challengeBackground"]
        receipientPercentage <- map["receipientCoinsPercentage"]
        challengerPercentage <- map["challengeCoinsPercentage"]
        receipientVotes <- map["receipientCoins"]
        challengerVotes <- map["challengerCoins"]
        
    }
    
    
    
    func reordered() -> [JoinedPosition] {
        
        let defaultOrder = ["GK", "LB" , "CB" , "CB" , "RB" , "CDM" , "LW" , "CAM" , "RW" , "ST", "ST"]
        
        var newOrder = [JoinedPosition]()
        
        var tempArray = team
        
        for key in defaultOrder {
            
            let obj = tempArray?.first(where: {$0.position?.primary?.codeEn == key})
            
            if let obj = obj, let index = tempArray?.firstIndex(where: {$0._id == obj._id}) {
                
                newOrder.append(obj)
                
                tempArray?.remove(at: index)
                
            }else{
                
                
            }
            
        }
        
        return newOrder
        
    }
    
}


struct VoteFeed: Hashable,Mappable {
    
    init?(map: Map) {
    }
    
    var createdOn: String?

    var createdById: String?

    var createdByimage: Createdbyimage?
    
    var createdByUserName: String?
    
    var _id: String?
    var activityImage : [ActivityImage]?


    var gender:String?
    
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    var isSelected:Bool = false
   
    var profilePic: ProfilePicURL?
    var avgRating : String?
    var liveRating: String?
    var liveFloatRating: Double?
//    var positions : Position?
    var position : Position?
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
    var nationalityCode: String?
    var nationalityName: String?
    var nationalityCC: String?
    var nationality: Country?
    var votes:Int?
    var isDeleted:Bool?
    var myAgeGroup:String?{
        get{
            
            let dob = dob?.stringToFullDateFormat()
            let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
            
            let ageGroup = checkAgeGroup(age:myDOB.age)
            
            return ageGroup
            
        }
    }
    
    init(id:String){
        self._id = id
    }
  
    static func == (lhs: VoteFeed, rhs: VoteFeed) -> Bool {
        lhs._id == rhs._id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(_id)
    }
    
    func checkAgeGroup(age:Int) -> String{
        if age >= 13 && age < 14{
            return "U14"
        }else if age >= 14 && age < 15{
            return "U15"
        }else if age >= 15 && age < 16{
            return "U16"
        }else if age >= 16 && age < 17{
            return "U17"
        }else if age >= 17 && age < 18{
            return "U18"
        }else if age >= 18 && age < 19{
            return "U19"
        }else if age >= 19 && age < 20{
            return "U20"
        }else if age >= 20 && age < 24{
            return "20+"
        }else if age >= 24{
            return "24+"
        }
        return "U13"
    }
    
    mutating func mapping(map: Map){
        
        isDeleted <- map["isDeleted"]
        shield <- map["shield"]
        frame <- map["frame"]

        votes <- map["votes"]
        createdOn <- map["createdOn"]
   
        createdById <- map["createdById"]

        createdByimage <- map["createdByimage"]
        
        createdByUserName <- map["createdByUserName"]
        
        _id <- map["_id"]

        activityImage <- map["activityImage"]

        gender <- map["gender"]
        

        profilePic <- map["profilePicURL"]
        
        avgRating <- map["avgRating"]
        liveRating <- map["liveAvgRating"]
        liveFloatRating <- map["liveAvgRating"]
//        positions <- map["positions"]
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
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = createdById ?? _id
        vc.modalPresentationStyle = .fullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
    
}

class SurveyQuestionModel: Mappable{
    
    var isCorrect:Bool?
    var _id: String?
    var type: String?
    var answers:[SurveyAnswerModel]?
    var name:SurveyNameModel?
    var text:SurveyNameModel?
    var endEmoji: SurveyEmojiModel?
    var startEmoji: SurveyEmojiModel?

    required init? (map: Map) {
        
    }

    func mapping(map: Map) {
        isCorrect <- map["isCorrect"]
        _id <- map["_id"]
        type <- map["type"]
        answers <- map["answers"]
        name <- map["name"]
        text <- map["text"]
        endEmoji <- map["endEmoji"]
        startEmoji <- map["startEmoji"]
    }
    
}

class StandingClubModel: Mappable{
    
    var logo: String?
    var draw: Int?
    var points:Int?
    var rank:Int?
    var teamName:String?
    var won: Int?
    var lost: Int?
    var playedGames: Int?
    
    required init? (map: Map) {
        
    }

    func mapping(map: Map) {
        logo <- map["logo"]
        draw <- map["draw"]
        points <- map["points"]
        rank <- map["rank"]
        teamName <- map["teamName"]
        won <- map["won"]
        lost <- map["lost"]
        playedGames <- map["playedGames"]
    }
    
}


class SurveyEmojiModel: Mappable{
    
    var emojiUrl: String?
    var text: String?
   

    required init? (map: Map) {
        
    }

    func mapping(map: Map) {
        emojiUrl <- map["emojiUrl"]
        text <- map["text"]
    }
    
}

class SurveyAnswerModel: Mappable{
    
    var chosen: AnyObject?
    var _id: String?
    var name:SurveyNameModel?
   

    required init? (map: Map) {
        
    }

    func mapping(map: Map) {
        chosen <- map["chosen"]
        _id <- map["_id"]
        name <- map["name"]
        
    }
    
}

class SurveyNameModel: Mappable{
    
    var ar: String?
    var en: String?
   

    required init? (map: Map) {
        
    }

    func mapping(map: Map) {
        ar <- map["ar"]
        en <- map["en"]
        
    }
    
}


class Createdbyimage: Mappable{

    var thumbnail: String?
    
    var original: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init? (map: Map) {
        
    }
    
    
    
    func mapping(map: Map) {
        shield <- map["shield"]
        frame <- map["frame"]

        gender <- map["gender"]
        thumbnail <- map["thumbnail"]
        
        original <- map["original"]
        
    }
    
}



class CommentList: NSObject,  Mappable {
    
    var comment: String?
    var userName: String?
    var userId: String?
    var userIdObject : SenderData?
    var userImage: String?
    var _id: String?
    var commentedOn: String?
    var tagedUsers : [TagedUsers]?
    var replies: [CommentReply]?
    var gender:String?
    var shield:Int?
    var frame:String?
    var commentLike: AnyObject?
    var myComment: Bool?
    var likedCommentUsers: [String]?
    var commentMedia:uploadImageOrVideoData?
    
    override init() {
        
        super.init()
        
    }
    
    
    
    required init?(map: Map){
        
    }

    
    func mapping(map: Map) {
        
        shield <- map["shield"]
        frame <- map["frame"]
        gender <- map["gender"]
        comment <- map["comment"]
        userName <- map["userName"]
        userId <- map["userId"]
        userIdObject <- map["userId"]
        userImage <- map["userImage"]
        _id <- map["_id"]
        commentedOn <- map["commentedOn"]
        tagedUsers <- map["tagedUsers"]
        replies <- map["replies"]
        commentLike <- map["commentLike"]
        myComment <- map["myComment"]
        likedCommentUsers <- map["likedCommentUsers"]
        commentMedia <- map["commentMedia"]
    }
    
}



class ActivityImage : Mappable {
    
    
    var ratio:Double?
    var original: String?
    
    var thumbnail: String?
    
    var mediaType : String?
    
    var _id : String?
    
    var type : String?

    var isVideo:Bool{ //TO DO MANPREET
        return mediaType?.lowercased() == "video"
    }
    
//    var videoPreloadCacheItem:CachingPlayerItem? //TO DO MANPREET
    
    var videoPreloadData:Data? //TO DO MANPREET
    
    var originalimagePreloaded:UIImage?
    var thumbimagePreloaded:UIImage?
    var videoCurrentTime:Float64?
    var gender:String?
    var image:String?
    var video:String?
    
    init(type:String?,image:String?) {
        self.type = type
        self.image = image
    }
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
        ratio <- map["ratio"]
        
        image <- map["image"]
        
        video <- map["video"]
        
        thumbnail <- map["thumbnail"]
        
        original <- map["original"]
        
        mediaType <- map["mediaType"]
        
        _id <- map["_id"]

        type <- map["type"]

    }
    
}





class Suggestionlist: Mappable{
    
    
    
    var userName: String?
    
    var profilePicURL: Profilepicurl?
    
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

        userName <- map["userName"]
        
        profilePicURL <- map["profilePicURL"]
        
        _id <- map["_id"]
        
    }
    
}



class ScoreCard: Mappable{
    
    
    
    var myTeam: Int?
    
    var nutmegs: Int?
    
    var assists: Int?
    
    var goals: Int?
    
    var opponent: Int?
    
    
    
    required init?(map: Map){
        
    }
    
    
    
    func mapping(map: Map){
        
        myTeam <- map["myTeam"]
        
        nutmegs <- map["nutmegs"]
        
        assists <- map["assists"]
        
        goals <- map["goals"]
        
        opponent <- map["opponent"]
        
    }
    
}



class TagedUsers : NSObject , Mappable {
    
    
    
    var tagedUserName: String?
    
    var tagedId: String?
    
    var _id: String?
    
    
    
    
    
    required init?(map: Map){
        
    }
    
    
    
    override init() {
        
        super.init()
        
    }
    
    
    
    func mapping(map: Map){
        
        
        
        tagedUserName <- map["tagedUserName"]
        
        tagedId <- map["tagedId"]
        
        _id <- map["_id"]
        
    }
    
}





class Advertisement:NSObject,Mappable{
    
    
    var url:String?
    
    var adType:String?
    
    var desc:String?
    
    var _id:String?
    
    var title:String?
    
    var viewId:String?
    
    var owner:String?
    
    var type:String?
    
    var media:[ActivityImage]?
    
    var ownerImage:OwnerImage?
    
    var descArabic:String?
    
    var titleArabic:String?
    
    var position:Int?
    var button: String?
    
    var isRequestSent:Bool = false
    
    
    override init() {
        
        super.init()
        
    }
    
    
    
    required init?(map: Map) {
        
        
        
    }
    
    
    
    
    
    func mapping(map: Map){
        
        position <- map["position"]
        
        url <- map["url"]
        
        adType <- map["adType"]
        
        desc <- map["description"]
        
        descArabic <- map["descriptionAr"]
        
        _id <- map["_id"]
        
        title <- map["title"]
        
        titleArabic <- map["titleAr"]
        
        viewId <- map["viewId"]
        
        owner <- map["owner"]
        
        type <- map["type"]
        
        media <- map["media"]
        
        ownerImage <- map["ownerImage"]
        button <- map["button"]
        
        
    }
    
    
    
}





