//
//  Constants.swift
//  Grintafy
//
//  Created by Sierra 4 on 20/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import UIKit
import Firebase
import FirebaseMessaging

struct GLiveConstants {
    
    static var isGliveEnabled: Bool {
        
        if (Utility.shared.guestLogin()){
            return false
        }else{
            return  UserSingleton.shared.isGliveEnabled ?? false
        }
    }
}

enum ShareType : String {
    case FeedShare = "feedShare"
    case GameShare = "gameShare"
    case AppShare = "appShare"
}

enum NotificationType : String {
    case TAGS = "TAGS"
    case FOLLOWING = "FOLLOWING"
    case REQUEST_ACTION = "REQUEST_ACTION"
    case JOIN_INVITE    = "JOIN_INVITE"
    case POST_COMMENT = "POST_COMMENT"
    case POST_LIKE = "POST_LIKE"
    case RATE_PLAYER = "RATE_PLAYER"
    case RATE_FIELD = "RATE_FIELD"
    case PROMO_ADDED = "PROMO_ADDED"
    case GROUND_ADDED = "GROUND_ADDED"
    case ADMIN_GRINTAFY = "ADMIN_GRINTAFY"
    case BOOKING_REJECTED = "BOOKING_REJECTED"
    case PLAYER_FULL = "PLAYER_FULL"
    case PEOPLE_IN_GAME = "PEOPLE_IN_GAME"
    case JOIN_REQUEST = "JOIN_REQUEST"
}


enum SortTypeField : Int {
    
    case priceLowestToHighest = 0
    
    case priceHighestToLowest
    
    case ratingHighestFirst
    
    case ratingLowestFirst
    
    case distanceNearestFirst
    
    case sizeLargestFirst
    
    case sizeSmallestFirst
}

enum AcademySortTypeField : Int {
    
    case priceLowestToHighest = 0
    
    case priceHighestToLowest
    
    case distanceNearestFirst

}


enum GameSectionType : Int {
    
    case Created = 0
    
    case Upcoming
    
    case Requested
    
    case Request
    
    case Played
    
    case SendRequest
    
    case PendingPayment
    
    case PlayedTryoutClubs
    
    
    func getString() -> String {
        
        switch self {
            
        case .Created:
            return "created"
        case .Upcoming:
            return "upcoming"
        case .Requested:
            return "requested"
        case .Request:
            return "request"
        case .Played:
            return "played"
            
        case .PendingPayment:
            return "paymentPending"
            
        case .PlayedTryoutClubs:
            return "Past"
            
        default:
            return "played"
        }
    }
}


enum DeeplinkType : String {
    
    case postShared  = "0"
    
    case fieldShared = "1"
    
    case gameShared  = "2"
    
    case userProfileShare = "3"
    
    case appShare = "4"
    
    case totm = "5"
    
    case totw = "6"
    
    case liveStream = "7"
    
    case academy = "8"
    
    case createPost = "9"
    
    case feedPage = "10"
    
    case gamePage = "11"
    
    case playerPage = "12"
    
    case academyPage = "13"
    
    case fieldPage = "14"
    
    case tryoutPage = "15"
    
    case messagePage = "16"
    
    case playerProfileInfoPage = "17"
    
    case topRankingPage = "18"
    
    case elitePage = "19"
    
    case promotionPage = "20"
    
    case chatGameGroup = "21"
    
    case chatCustomGroup = "22"
    
    case challenges = "23"
    
    case submissions = "24"
    
    case votes = "25"
    
    case votesCategory = "26"
    
    case challengeCategory = "27"
    
    case challengeWinners = "28"
    
    case challengeQualified = "29"
    
    case grintaDorLandingPage = "30"
    
    case grintaDorChallenge = "31"
    
    case grintaDorVotingChallenge = "32"
    
    case grintaDorWinners = "33"
    
    case fdlLandingPage = "34"
    
    case fdlTryoutsPage = "35"
    
    case fdlClubsPage = "36"
    
    case fdlAacademiesPage = "37"
    
    case summerCampDetail = "38"
    
    case marketPlaceLandingPage = "39"
    
    case campsListing = "40"
    
    case promotions = "41"
    
    case TDC_challenge_list = "42"
    
    case TDC_votes_list = "43"
    
    case GRINTAFY_PLUS_PACKAGES = "44"
    
    case CHANGE_CARD_POPUP = "45"
    
    case PROFILE_MISSING_INFORMATION = "46"
    
    case WHO_VIEWED_PROFILE = "47"
    
    case CLUB_CHAT = "48"
    
    case ORGANIZER_SPIDER_CHART = "49"
    
    case CHALLENGES_NEW_PAGE = "50"
    
    case BRANCH_CLUB_PROFILE = "51"
    
    case CLUB_CHALLENGE_DETAIL = "52"
    
    case SHARE_BATTLE_FEED = "53"
    case SHARE_SURVEY_FEED = "54"
    case BRANCH_BUY_COINS = "55"
    case FEED_BATTLE_PAGE = "56"
    case BRANCH_FEED_PAGE = "57"
    case BRANCH_GRINTA_RUSH = "58"
    case CLUB_CHALLENGE_DETAIL_MAIN = "59"
    case BRANCH_SPL = "60"
    case BRANCH_LEAGUES = "61"
    case Quiz_Data = "62"
}

enum MediaType  {
    
    case camera
    case photoLibrary
    case videoGallery
    case takeAPhoto
    case video
    case remove
    
    func get() -> String{
        
        switch self {
            
        case .camera:
            return "Camera"
            
        case .photoLibrary:
            return "PhotoLibrary"
            
        case .videoGallery:
            return "VideoGallery"
            
        case .takeAPhoto:
            return "TakeAPhoto"
            
        case .video:
            return "Video"
            
        case .remove:
            return "Remove picture"
        }
    }
}



enum Arrays {
    
    case sideBar
    case bookingType
    case bookingTypeArabic
    case frequencyBookingWeekly
    case frequencyBookingMonthly
    
    case repetitionPeriod
    case repetitionPeriodArabic
    case sortFields
    case month
    case monthFullText
    case monthArabic
    case sortDiscoverFields
    case paymentType
    case paymentMode
    case noOfPlayers
    case noOfCaptainPlayers
    case chooseLocationOptionsTitle
    case gameCalenderType
    case gameCalenderTypeArabic
    
    case upComingTableCellTitle
    case pastBookingTableCellTitle
    case upComingTableCellImageName
    case filterRangeDiscoverGame
    
    case filersDiscoverGame
    case sortDiscoverGames
    case gameTypes
    case gameTypesArabic
    case gameDuration
    
    case gameLevel
    case gameLevelArabic
    
    case bookingCalenderType
    case bookingCalenderTypeArabic
    
    case sortDiscoverPlayer
    case sortDiscoverPlayerArabic
    case playerGroups
    case academyFilter
    
    func get() -> [String]{
        
        switch self {
            
        case .playerGroups:
            return ["showAll".localized,"u 13","u 14","u 15","u 16","u 17","u 18","u 19","u 20","20–24","senior25".localized]
            
        case .sideBar:
            return ["Home", "Profile", "Promotions" , "Liked fields" , "Settings" , "Contact us" , "Share App" , "Help"]
            
        case .bookingType:
            return ["One time" , "Recurrent"]
            
        case .bookingTypeArabic:
            return ["مره واحده" , "متكرر"]
            
        case .frequencyBookingMonthly:
            return ["2" , "3" , "4" , "5" , "6" ]
            
        case .frequencyBookingWeekly:
            return ["2" , "3" , "4" , "5" , "6" , "7" , "8" , "9" , "10" , "11" , "12" ,"13" ,"14" ,"15" ,"16" ,"17" ,"18" ,"19" ,"20" ,"21" ,"22" ,"23" ,"24"]
            
        case .repetitionPeriod :
            return ["Weekly" , "Monthly"]
            
        case .repetitionPeriodArabic:
            return ["أسبوعي" , "شهريا"]
            
        case .sortFields:
            return ["sortFields.pricelowestToHighest" , "sortFields.priceHighestToLowest" , "sortFields.ratingHighestFirst" , "sortFields.ratingLowestFirst" ,"sortFields.distanceNearestFirst",  "sortFields.sizeLargestFirst" , "sortFields.sizeSmallestFirst" ]
            
        case .academyFilter:
            return ["sortFields.pricelowestToHighest" , "sortFields.priceHighestToLowest","sortFields.distanceNearestFirst"]
            
        case .month:
            return [ "Jan" , "Feb" , "Mar" , "Apr" , "May" , "Jun", "Jul" ,"Aug" , "Sep" , "Oct" , "Nov" , "Dec"]
            
        case .monthFullText:
            return [ "January" , "February" , "March" , "April" , "May" , "June", "July" ,"August" , "September" , "October" , "November" , "December"]

        case .monthArabic:
            return ["يناير" , "فبراير" , "مارس" , "ابريل" , "مايو" , "يونيو" , "يوليو" , "أغسطس" , "سبتمبر" , "اكتوبر" , "نوفمبر" , "ديسمبر"]
            
        case .sortDiscoverFields:
            return ["Price : lowest to highest" , "Price : Highest to lowest" , "Distance : Nearest first" ]
            
        case .paymentType :
            return ["FULL" , "DOWNPAYMENT" , "ZERO_PAYMENT"]
            
        case .paymentMode :
            return [ "ONLINE" , "CASH" ]
            
        case .noOfPlayers :
            return ["2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21",
                    "22","23","24","25","26","27","28","29","30",
                    "31","32","33"]
            

        case .noOfCaptainPlayers :
//            return ["2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21",
//                    "22","23","24","25","26","27","28","29","30",
//                    "31","32","30"]
            return ["5","6","7","8","9","10","11","12","13","14","15"]
            
        case .chooseLocationOptionsTitle :
            return ["OutsideGrintfyFields" , "MyExistingBookings" , "NewBooking"]
            
        case .gameCalenderType:
            return ["Upcoming" , "Requested" , "Invites" , "Past" , "All"]
            
        case .gameCalenderTypeArabic:
            return ["الكل" , "لُعبت" , "الدعوات" , "طلبات مٌرسله" , "تمارين قادمه"]
            
        case .upComingTableCellTitle:
            return ["field_details" , "payment_details" , "select_game" , "cancel_booking"]
            
            
        case .upComingTableCellImageName:
            return AppMode.isDarkMode ? ["ic_field_detail_light-1","ic_payment_detail_light","ic_game_detail_light","ic_cross_detail_light"] : ["ic_field_detail-1" ,"ic_payment_detail_light" , "ic_game_detail" , "ic_cross_detail"]
            
        case .pastBookingTableCellTitle:
            return ["field_details".localized , "payment_details".localized]
            
        case .filterRangeDiscoverGame:
            return ["SAR 0 - SAR 1000+" , "0 km - 100 km" , "8 - 60"]
            
        case .sortDiscoverGames:
            return ["sortFields.pricelowestToHighest" , "sortDiscoverGame.priceHighestToLow" , "sortDiscoverGame.distanceNearestFirst" , "sortDiscoverGame.dateSoonerFirst" ]
            
        case .filersDiscoverGame:
            return ["FilterTitle.price" , "FilterTitle.distance" , "FilterTitle.ageGroup"]
            
        case .gameTypes:
            return ["Both" , "Public" , "Private" ]
            
        case .gameTypesArabic:
            return ["الكل" , "عام"  , "خاص"]
            
            
        case .gameLevel:
            return ["All" , "Amateur" , "Intermediate", "Pro" ]
            
        case .gameLevelArabic:
            return ["All".localized , "Amateur".localized , "Intermediate".localized, "Pro".localized]
            
            
        case .gameDuration:
            return ["1.0" , "1.5" , "2.0" , "2.5" , "3.0" , "3.5" , "4.0"]
            
        case .bookingCalenderType:
            return ["Upcoming" , "Past"]
            
        case .bookingCalenderTypeArabic:
            return ["حجوزات قادمه" , "حجوزات سابقه"]
            
        case .sortDiscoverPlayer:
            return ["Location : Nearest first".localized , "Ratings : Higher first".localized , "Number of ratings : Highest first".localized  , "Number of goals : Highest first".localized , "Number of assists : Highest first".localized]
            
        case .sortDiscoverPlayerArabic:
            return ["المكان: الاقرب اولا" , "التقييم: الاعلى اولا", "عدد المُقيٍمين: الاكثر اولا","عدد الاهداف: الاكثر اولا","صناعه اهداف: الاكثر اولا"]
            
            
        }
    }
}

enum ArrayOfArray {
    
    case filters
    case settings
    
    func get() -> [Any]
    {
        
        switch self {
            
        case .filters:
            return [ ["Grass", "Turf"] , ["All" ,"Sauna" ,"Swimming pool"]]
            
        case .settings:
            
            
            let arrayGrintafyPlus = [["edit_profile","change_password","manage_payment","Manage Subscription", "change_language" , "blocked_Users" , "change_nearby_game_notifications","Delete Account"],["report_a_problem","privacy_policy","terms_of_service"]]
            
            let arrayNormalUser = [["edit_profile","change_password","manage_payment", "change_language" , "blocked_Users", "change_nearby_game_notifications","Delete Account"],["report_a_problem","privacy_policy","terms_of_service"]]
            
            let guestLogin = [["edit_profile","change_password","manage_payment" , "change_language" , "blocked_Users" , "change_nearby_game_notifications"]]
            
            return Utility.shared.guestLogin() ? guestLogin : UserSingleton.shared.isGrintafyPlus ? arrayGrintafyPlus : arrayNormalUser
        }
    }
}

enum DashBoardDays: Int {
    case sunday = 0
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday
    
    func getDay() -> String{
        
        switch self {
        case .sunday:
            return "Sunday".localized
        case .monday:
            return "Monday".localized
        case .tuesday:
            return "Tuesday".localized
        case .wednesday:
            return "Wednesday".localized
        case .thursday:
            return "Thursday".localized
        case .friday:
            return "Friday".localized
        case .saturday:
            return "Saturday".localized
            
        }
    }
}

enum DashBoardMonth: Int {
    
    case jan = 1
    case feb
    case mar
    case apr
    case may
    case jun
    case jul
    case aug
    case sep
    case oct
    case nov
    case dec
    
    func getMonth() -> String{
        
        switch self {
        case .jan:
            return "Jan"
        case .feb:
            return "Feb"
        case .mar:
            return "Mar"
        case .apr:
            return "Apr"
        case .may:
            return "May"
        case .jun:
            return "Jun"
        case .jul:
            return "Jul"
        case .aug:
            return "Aug"
        case .sep:
            return "Sep"
        case .oct:
            return "Oct"
        case .nov:
            return "Nov"
        case .dec:
            return "Dec"
        }
    }
}



enum FilterFields  : String {
    
    case minPrice 
    case maxPrice
    
    case maxDistance
    case minDistance
    
    case minSize
    case maxSize
    
    func get() -> String{
        
        switch self {
            
        case .minPrice:
            return "0"
            
        case .maxSize :
            return "11"
            
        case .maxDistance :
            return "200"
            
        case .minDistance:
            return  "0"
            
        case .maxPrice:
            return "1000"
            
        case .minSize:
            return "5"
            
        }
    }
}

enum FilterGames  : String {
    
    case minPrice
    case maxPrice
    
    case maxDistance
    case minDistance
    
    case minAge
    case maxAge
    
    func get() -> String{
        
        switch self {
            
        case .minPrice:
            return "0"
            
        case .maxPrice:
            return "1000"
            
        case .minDistance:
            return  "0"
            
        case .maxDistance :
            return "200"
            
        case .minAge:
            return "8"
            
        case .maxAge :
            return "60"
            
        }
    }
    
}

enum FilterCamp  : String {
    
    case minPrice
    case maxPrice
    
    case maxDistance
    case minDistance
    
    case minAge
    case maxAge
    
    func get() -> String{
        
        switch self {
            
        case .minPrice:
            return "0"
            
        case .maxPrice:
            return "1000"
            
        case .minDistance:
            return  "0"
            
        case .maxDistance :
            return "500"
            
        case .minAge:
            return "8"
            
        case .maxAge :
            return "60"
            
        }
    }
    
}


enum lineChartType{
    case numberOfGames
    case averageOfGames
    case gamesPerTime
}

enum dropDownTypeDashBoard{
    case numberOfGames
    case averageOfGames
    case gamesPerTime
    case percentageGame
    
    func getDropDownValues() ->[String]{
        
        switch self {
        case .numberOfGames:
            return  ["dash_Last_week".localized,"dash_Last_month".localized,"dash_Last_year".localized]
        case .averageOfGames, . gamesPerTime , .percentageGame:
            return ["dash_Last_10".localized,"dash_Last_20".localized,"dash_Last_all".localized]
        }
    }
}


enum FilterPlayers  : String {
    
    case minAge
    case maxAge
    
    case minRating
    case maxRating
    
    case minRatingNumber
    case maxRatingNumber
    
    case minGames
    case maxGames
    
    case minGoals
    case maxGoals
    
    case minAssists
    case maxAssists
    
    func get() -> String{
        
        switch self {
            
        case .minAge:
            return "8"
            
        case .maxAge :
            return "60"
            
        case .minRating:
            return "0"
            
        case .maxRating:
            return "5"
            
        case .minRatingNumber:
            return  "0"
            
        case .maxRatingNumber :
            return "100"
            
        case .minGames:
            return  "0"
            
        case .maxGames :
            return "100"
            
        case .minGoals:
            return  "0"
            
        case .maxGoals :
            return "100"
            
        case .minAssists:
            return  "0"
            
        case .maxAssists :
            return "100"
            
        }
        
        
    }
}


//Internal App Notification Used

enum NotificationNames  {
    
    case postFeedCreated  // just to refresh home feeds
    case fieldIsBooked
    case refreshMyBookingScreen
    case refreshSlideScreenData
    case refreshMyGameScreen
    case hanldeInActivePushNotification
    case hanldeActivePushNotification
    case checkUnreadNotificationCount
    case messageRecieved
    case msgACKRecieved
    case playerFollowUnfollow
    
    
    case updateUserImageInBaseTab
    case refreshMessages
    case updateUnreadChatCount
    case getLatestChatCount
    case internetonnected
    case internetDisconnected
    case socketDidConnect
    case groupCreated
    
    case showInfoView
    case updateCoins
    
    func get() -> String{
        
        switch self {
            
        case .postFeedCreated:
            return "PostFeedCreated"
            
        case .fieldIsBooked:
            return "FieldIsBooked"
            
        case .refreshMyBookingScreen:
            return "RefreshMyBookingScreen"
            
        case .refreshSlideScreenData:
            return "RefreshSlideScreenData"
            
        case .refreshMyGameScreen:
            return "RefreshMyGameScreen"
            
        case .hanldeInActivePushNotification:
            return "hanldeInActivePushNotification"
            
        case .hanldeActivePushNotification:
            return "hanldeActivePushNotification"
            
        case .checkUnreadNotificationCount:
            return "checkUnreadNotificationCount"
            
        case .updateUserImageInBaseTab:
            return "updateUserImageInBaseTab"
            
        case .messageRecieved:
            return "messageRecieved"
            
        case .refreshMessages:
            return "refreshMessages"
            
        case .msgACKRecieved:
            return "msgACKRecieved"
            
        case .updateUnreadChatCount:
            return "updateUnreadChatCount"
            
        case .getLatestChatCount:
            return "getLatestChatCount"
            
        case .internetonnected:
            return "internetonnected"
            
        case .internetDisconnected:
            return "internetDisconnected"
            
        case .socketDidConnect:
            return "socketDidConnect"
            
        case .groupCreated:
            return "groupCreated"
            
        case .playerFollowUnfollow:
            return "playerFollowUnfollow"
            
        case .showInfoView:
            return "showInfoView"
        case .updateCoins:
            return "updateCoins"
        }
    }
    
}

enum DateTimePickerMode  {
    
    case date
    case time
    
    func get() -> String{
        
        switch self {
            
        case .date:
            return "date"
            
        case .time:
            return "time"
        }
    }
}



enum SectionHeaderText : String {
    
    case type
    case amenities
    case matchType
    case gameType
    case account
    case other
    
    func get() -> String {
        switch self {
        case .type:
            return "string.type".localized
            
        case .amenities:
            return "string.amenities".localized
            
        case .matchType:
            return "string.matchType".localized
            
        case .gameType :
            return "filersDiscoverGame.matchType".localized
            
        case .account:
            return "string.account"
            
        case .other:
            return "string.other"
            
        }
    }
}

enum ImageType {
    
    case profilePic
    case coverPic
    
    func get() -> String{
        
        switch self {
            
        case .profilePic:
            return "ProfilePic"
            
        case .coverPic:
            return "CoverPic"
            
        }}}


//Profile Steps From API to direct User To Respective Screen
enum SignUpSteps {
    
    case verifyPhoneNo
    case createLogin
    case agreement
    case setupProfile
    case home
    
    func get() -> String{
        
        switch self {
            
        case .verifyPhoneNo:
            return "0"
            
        case .createLogin:
            return "1"
            
        case .agreement:
            return "2"
            
        case .setupProfile:
            return "3"
            
        case .home:
            return "4"
            
        }
    }
}


enum Locations : Double {
    
    case lat
    case longitutde
    
    func getLoc () -> String {
        
        switch self {
        case .lat:
            return "\(LocationManager.shared.latitude.rounded(toPlaces: 8))"
        case .longitutde :
            return "\(LocationManager.shared.longitude.rounded(toPlaces: 8))"
        }
    }
}


enum HelperNames {
    
    case deviceType
    case deviceToken
    case phoneNoPrefix
    case googleMapsApiKey
    case fontName
    case fontBoldName
    case fontMediumName
    case resalDevelopmentKey
    
    func get() -> String{
        
        switch self {
        case .deviceType:
            return "IOS"
            
        case .deviceToken:
            return /Messaging.messaging().fcmToken
            ///UserDefaults.standard.string(forKey: "deviceToken")
            
        case .phoneNoPrefix:
            return "+"
            
            
        case .googleMapsApiKey:
            return "AIzaSyAJOPZwX4i6qZLpX-Wod7xjlr0wtaIrdOI"//"AIzaSyAxUB88Usr19MSM639HyjETY3llO2Rd_SI" //"AIzaSyDy7JwO0FT4du1AISLv_NbXBr2lAUhHizw"
            
        case .fontName :
            return "CircularStd-Book"
            
        case .fontBoldName :
            return "CircularStd-Bold"
            
        case .fontMediumName :
            return "CircularStd-Medium"
            
        case .resalDevelopmentKey :
            if APIConstants.basePath == .dev{
                return "rsl_chnl_9994dea97a3a4c588a32af6c1a654f76"
            }else{
                return "rsl_chnl_bbba4dc66b9b47a7bc93cc97474721d6"
            }
             //Live key//"rsl_chnl_bbba4dc66b9b47a7bc93cc97474721d6" //Test Key "rsl_chnl_9994dea97a3a4c588a32af6c1a654f76"
        }
    }
}

enum AppFontName {
    
    
    case normal
    case meduim
    case bold
    case black
    
    func get() -> String {
        
        switch self {
        case .normal:
            return  "CircularStd-Book"
            
        case .meduim:
            return "CircularStd-Medium"
            
        case .bold:
            return "CircularStd-Bold"
            
        case .black:
            return "CircularStd-Black"
            
        }
    }
}




//Language Enums

enum LanguageCode {
    
    case English
    
    case Arebic
    
    func get() -> String{
        switch self {
        case .English:
            return "EN"
        case .Arebic:
            return "AR"
            
        }
    }
}

enum Ids{
    case countryId(String)
}



enum GetLocation {
    
    case Country
    case State
    case District(String)
    case City(String)
    
    func get() -> Any?{
        
        switch self {
            
        case .Country:
            return LoginEndpoint.countryList
            
        case .State:
            return LoginEndpoint.statesLists
            
        case .District(let str):
            return LoginEndpoint.districtsLists(stateId: str)
            
        case .City(let str):
            return LoginEndpoint.citiesList(stateId: str)
        }
    }
}

enum SearchType  {
    
    case fields
    case games
    case people
    case posts
    case all
    case camp
    
    func get() -> String{
        
        switch self {
            
        case .fields:
            return "1"
            
        case .games:
            return "2"
            
        case .people:
            return "3"
            
        case .posts:
            return "4"
            
        case .all:
            return "0"
            
        case .camp:
            return "5"
        }
    }
}

enum NewSearchType  {
    
    case games
    case fields
    case users
    case tryouts
    
    func get() -> String{
        
        switch self {
            
        case .games:
            return "1"
            
        case .fields:
            return "2"
            
        case .users:
            return "3"
            
        case .tryouts:
            return "4"

        }
    }
}

enum NewPlayType  {
    
    case fixture
    case games
    case tryouts
    case fields
    
    func get() -> String{
        
        switch self {
            
        case .fixture:
            return "1"
            
        case .games:
            return "2"
            
        case .tryouts:
            return "3"
            
        case .fields:
            return "4"

        }
    }
}

enum CaptainRequests  {
    
    case request
    case captainrequest
    
    func get() -> String{
        
        switch self {
            
        case .request:
            return "1"
            
        case .captainrequest:
            return "2"
        }
    }
}

enum CaptainTeamType  {
    
    case TeamA
    case TeamB
    
    func get() -> String{
        
        switch self {
            
        case .TeamA:
            return "1"
            
        case .TeamB:
            return "2"

        }
    }
}

struct Screen {
    
    static let HEIGHT = UIScreen.main.bounds.size.height
    static let WIDTH = UIScreen.main.bounds.size.width
    static let HEIGHTRATIO = WIDTH * 0.5625
}


enum States : String {
    
    case yes = "Yes"
    case no = "No"
}


enum AdsType : String {
    
    
    case AdsWithInFeeds = "AdsWithInFeeds"
    case AdsHome = "AdsHome"
    case AdsProfile = "AdsProfile"
    case AdsFieldDetail = "AdsFieldDetail"
}

//Device Check

extension UIDevice {
    
    public var hasNotch: Bool {
        let bottom = UIApplication.shared.keyWindow?.safeAreaInsets.bottom ?? 0
        return bottom > 0
    }

    public var iPhoneX: Bool {
        
        return UIScreen.main.nativeBounds.height == 2436
    }
    
    var iPhone: Bool {
        return UIDevice.current.userInterfaceIdiom == .phone
    }
    
    public var isiPhones_5_5s_5c_SE:Bool{
        return UIScreen.main.nativeBounds.height == 1136
    }
    
    enum ScreenType: String {
        case iPhone4_4S = "iPhone 4 or iPhone 4S"
        case iPhones_5_5s_5c_SE = "iPhone 5, iPhone 5s, iPhone 5c or iPhone SE"
        case iPhones_6_6s_7_8 = "iPhone 6, iPhone 6S, iPhone 7 or iPhone 8"
        case iPhones_6Plus_6sPlus_7Plus_8Plus = "iPhone 6 Plus, iPhone 6S Plus, iPhone 7 Plus or iPhone 8 Plus"
        case iPhoneX = "iPhone X"
        case unknown
    }
    var screenType: ScreenType {
        
        switch UIScreen.main.nativeBounds.height {
        case 960:
            return .iPhone4_4S
        case 1136:
            return .iPhones_5_5s_5c_SE
        case 1334:
            return .iPhones_6_6s_7_8
        case 1920, 2208:
            return .iPhones_6Plus_6sPlus_7Plus_8Plus
        case 2436:
            return .iPhoneX
        default:
            return .unknown
        }
    }
}
enum ChatUserType : String {
    
    case sender = "sender"
    case receiver = "receiver"
    case text = "text"
    case image = "image"
}

enum SocketKeys : String {
    
    case msgObject = "msgObject"
    case _id = "_id"
    case senderId = "senderId"
    case receiverId = "receiverId"
    case message = "text"
    case messageId  = "messageId"
    case isDeliver = "isDeliver"
    case isRead = "isRead"
    case sentAt = "sentAt"
    case deliveredAt = "deliveredAt"
    case receivedAt = "receivedAt"
    case profilePicURL = "profilePicURL"
    case thumbnail = "thumbnail"
    case original = "original"
    case chatImage = "chatImage"
    case chatType = "chatType"
    case gameId = "gameId"
    case date = "date"
    case msgId = "msgId"
    case groupId = "groupId"
    case type = "type" //"text","audio","video","image","location","info"
    case audio = "audio"
    case image = "image" //object of original and thumbnail
    case video = "video" //object of original and thumbnail
    case lat = "lat"
    case long = "long"
    case url = "url"
    case audioDuration = "audioDuration"
    case online = "online"
    case fieldId = "fieldId"
    case bdayNotificatoinId = "bdayNotificationId"
    case language = "language"
}

//KEYS
enum SideBar: String {
    
    case Home = "Home"
    case Profile = "Profile"
    case Achievements = "Achievements"
    case TheElite = "The Elite"
    case TopRanking = "Top Ranking"
    case MyBookings = "My Bookings"
    case Likedfields = "Liked fields"
    case Promotions = "Promotions"
    case Contact = "Contact us"
    case ShareApp = "Share App"
    case Settings = "Settings"
    case Logout = "Logout"
    case Wallet = "My Wallet"
    case PaymentHistory = "Payment History"
    case GrintafyPlus = "Grintafy+"
    
    
    static func all() -> [String]{
        
        var packageName = ^UserSingleton.shared.menuModal?.packageEnum.getSidemenuTitle()

        if (^UserSingleton.shared.menuModal?.gplus?.grintafyPlus == false){
         
            packageName = "Grintafy+"
            
        }
//        else{
//
//            packageName = L102Language.isRTL ? "\u{200F}" + "G+ " + "\(^packageName)".localized : "G+ " + "\(^packageName)".localized
//
//        }
        
        return UserSingleton.shared.isGrintafyPlusAvail ? [packageName,SideBar.Home.rawValue , SideBar.Profile.rawValue, SideBar.TheElite.rawValue,SideBar.TopRanking.rawValue, SideBar.Promotions.rawValue] :  [SideBar.Home.rawValue , SideBar.Profile.rawValue, SideBar.TheElite.rawValue,SideBar.TopRanking.rawValue, SideBar.Promotions.rawValue]

    }

    var index: Int {
        
        if (UserSingleton.shared.isGrintafyPlusAvail){
            
            switch self {
            case .GrintafyPlus: return 0
            case .Home: return 1
            case .Profile: return 2
            case .TheElite: return 3
            case .TopRanking: return 4
            case .Promotions: return 5
             
            default: return 13
            }
        }else{
            
            switch self {
            case .Home: return 0
            case .Profile: return 1
            case .TheElite: return 2
            case .TopRanking: return 3
            case .Promotions: return 4

            default: return 13
            }
        }
        
//        if UserSingleton.isClubAccount{
//
//            switch self {
//            case .Home: return 0
//            case .Profile: return 1
//            case .TheElite: return 2
//            case .TopRanking: return 3
//            case .Promotions: return 4
//            case .Contact: return 5
//            case .ShareApp: return 6
//            case .Settings: return 7
//            case .Logout: return 8
//            default: return 1
//            }
//
//        }else{
//
//            if (UserSingleton.shared.isGrintafyPlusAvail){
//
//                switch self {
//                case .GrintafyPlus: return 0
//                case .Home: return 1
//                case .Profile: return 2
//                case .TheElite: return 3
//                case .TopRanking: return 4
//                case .Promotions: return 5
//
//                default: return 13
//                }
//            }else{
//
//                switch self {
//                case .Home: return 0
//                case .Profile: return 1
//                case .TheElite: return 2
//                case .TopRanking: return 3
//                case .Promotions: return 4
//
//                default: return 13
//                }
//            }
//
//
//        }
        
       
    }

    static func allIcons() -> [UIImage?]{
        return UserSingleton.shared.isGrintafyPlusAvail ? [UIImage(named: "GrintafyPlus"), R.image.ic_home_menu2(),R.image.ic_profile_menu2(),  UIImage(named:"ic_elite_new"),R.image.ic_top_ranking_white(),R.image.ic_promotions_menu2()] : [R.image.ic_home_menu2(),R.image.ic_profile_menu2(),  UIImage(named:"ic_elite_new"),R.image.ic_top_ranking_white(),R.image.ic_promotions_menu2()]
    }

}

enum DateFormat  {
    
    case dd_MMMM_yyyy
    case dd_MM_yyyy
    case dd_MM_yyyy2
    case yyyy_MM_dd
    case hh_mm_a
    case yyyy_MM_dd_hh_mm_a
    case yyyy_MM_dd_hh_mm_a2
    case dateWithTimeZone
    case dd_MMM_yyyy
    case yyyy_MM_dd3
    case chatDate
    case MMM_dd_yyyy
    
    func get() -> String{
        
        switch self {
            
        case .dd_MMMM_yyyy : return "dd MMMM, yyyy"
        case .dd_MM_yyyy : return "dd-MM-yyyy"
        case .dd_MM_yyyy2 : return "dd/MM/yyyy"
        case .yyyy_MM_dd : return "yyyy-MM-dd"
        case .hh_mm_a : return "hh:mm a"
        case .yyyy_MM_dd_hh_mm_a : return  "yyyy-MM-dd hh:mm a"
        case .yyyy_MM_dd_hh_mm_a2 : return  "dd MMM yyyy, hh:mm a"
        case  .dateWithTimeZone : return "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
        case .dd_MMM_yyyy : return "dd MMM yyyy"
        case .yyyy_MM_dd3 : return "yyyy-MM-dd"
        case .chatDate : return "dd MMMM yyyy"
        case .MMM_dd_yyyy : return "MMM dd, yyyy, hh:mm a"
        }
    }
}

enum FollowFlagType : String {
    case feed = "feed"
    case game = "game"
    case creator = "creator"
    case joiner = "joiner"
    case noPush = "noPush"
}

enum FeedType : String {
    case post = "post"
    case game = "game"
    case field = "field"
    case player = "player"
    case camp = "camp"
}

enum PositionsEn: String {
    case gk = "GK"
    case cb = "CB"
    case lb = "LB"
    case rb = "RB"
    case cdm = "CDM"
    case lw = "LW"
    case cam = "CAM"
    case rw = "RW"
    case st = "ST"
}

enum InviteListType : Int {
    case players = 1
    case games = 2
}

enum ChatType : Int {
    case individual = 1
    case gameGroup = 2
    case customGroup = 3
    
    func getStr() -> String {
        switch self {
        case .individual:
            return "SINGLE"
            
        case .customGroup:
            return "GROUP"
            
        case .gameGroup:
            return "GAME"
        }
    }
}

enum MessageType: String {
    case text = "text"
    case audio = "audio"
    case video = "video"
    case image = "image"
    case location = "location"
    case info = "info"
    case links = "links"
}

enum MessageSubType: String {
    case add = "Add"
    case left = "Left"
    case groupInfoChanged = "Change Group info"
    case delete = "Delete"
}

enum MessageStatus: Int {
    case waiting = 0
    case sent = 1
    case delivered = 2
    case seen = 3
}

struct Constants {
    static let greenThemeColor = UIColor(red:95/255.0, green:121/255.0, blue:74/255.0, alpha:1)
    static let teamNameCharLimit = 25
    static let playerCellHighlightedColor = UIColor(red:0.43, green:0.56, blue:0.32, alpha:0.22)
    static let redColor = UIColor(red:0.98, green:0.24, blue:0.22, alpha:1)
    static let greenColor = UIColor(red:77/255.0, green:104/255.0, blue:54/255.0, alpha:1)
    static let blueColor = UIColor(red:0.29, green:0.56, blue:0.89, alpha:1)
    static let darkGreyColor = UIColor(red:0.23, green:0.23, blue:0.23, alpha:1)
    static let lightGreenColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    static let popupTypeWithdraw = "Withdraw"
    static let farGameDistance: Float = 150000.0
    static let farTryoutDistance:Float = 25000.0
    static let videoDurationAllowed = 120.0
    static let basicUserVideoDurationAllowed = 60.0
    static let yellowColor = UIColor(hexString: "FFCC00")
    static let colorUnderlineGray = UIColor(hexString: "48494B")
    static let colorUnderlineRed = redColor
    static let colorUnderlineGreen = greenColor
    static let undelineTag = 100
    
    static let dictPositionsId:[String:String] = ["GK":"5a0a84610830c554e2250331","CB":"5a0a84870830c554e2250332","LB":"5a0f3abbf782c113ce0cd189","RB":"5a0f3ad8f782c113ce0cd18a","CDM":"5a0f3af2f782c113ce0cd18b","CM":"5a0f3b07f782c113ce0cd18c","CAM":"5a0f3b1df782c113ce0cd18d","RM":"5a0f3b34f782c113ce0cd18e","LM":"5a0f3b48f782c113ce0cd18f","LW":"5a0f3b63f782c113ce0cd190","RW":"5a0f3b7af782c113ce0cd191","ST":"5a0f3b8bf782c113ce0cd192"]

}


enum Comefrom: String {
    case acceptChallenge = "acceptChallenge"
    case seeAllChallenge = "seeAllChallenge"
    case seeAllTryouts = "seeAllTryouts"
    case clubHome = "clubHome"
    case clubProfile = "clubProfile"
    case clubProfilePost = "clubProfilePost"
    case comeFromQuizDeepLink = "comeFromQuizDeepLink"
    case discoverPage = "discoverPage"
    case successPage = "successPage"
    case clubChallengeDetails = "clubChallengeDetails"
    case clubProfileTryout = "clubProfileTryout"
    case clubProfileChallenge = "clubProfileChallenge"
    case clubProfileCamp = "clubProfileCamp"
    case commentGallery = "commentGallery"
    case clubSearchVc = "clubSearchVc"
    case campDetailVc = "campDetailVc"
    case clubChallengeDetail = "clubChallengeDetail"
    case feedClubChallengeDetail = "feedClubChallengeDetail"
    case coinDetailVc = "CoinDetailVc"
    case campDetailGallery = "campDetailGallery"
    case profileSection = "profileSection"
    case addTryout = "addTryout"
    case tabProfile = "tabProfile"
    case createGame = "createGame"
    case liveChallenge = "liveChallenge"
    case ExpiredChallenge = "ExpiredChallenge"
    case upcomingCamp = "Upcoming Camp"
    case previousCamp = "Previous Camp"
    case upcomingTryout = "Upcoming Tryout"
    case previousTryout = "Previous Tryout"
    case liveNewChallenge = "live New Challenge"
    case pastNewChallenge = "past New Challenge"
    case submissionNewChallenge = "submissionNewChallenge"
}
