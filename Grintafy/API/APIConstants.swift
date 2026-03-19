//
//  APIConstants.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 04/01/17.
//  Copyright © 2017 Taran. All rights reserved.
//

import Foundation


struct PayTabConstants {
    
    //    static let merchantEmail = "Majdi@grintafy.com" //live
    //    static let secretKey = "0ri23yCfrjAy0kpOzICF2tuHt1oOtM3tdmvgU7wmr7Vrskf12SH5lcNPdcDHYHab3GsYOYkf6gGyBWAEOhJauwZHICoGkzRnfkm4" //live
    
    static let merchantEmail = "ayushi@code-brew.com" //sandbox
    static let secretKey = "fEwgm2Nl6hqVxjuqF61b2Zlo8uSi0dkfSQvfTjA0A1V8lqy0wAczAxXJ1P113mgVdMa75L7FM3N8tm90XlzySwhUmjWpFdkSZvZ5" //sandbox
}

enum EndPoint: String {
    case player, admin, glive, prapp
}

enum BasePath {
    case local, dev, live, loadTest , uat , newLive
    
    func path(isForSocket: Bool, endPoint: EndPoint,isAcademy:Bool = false) ->  String {
        if isForSocket {
            var value = ""
            switch self {
            
                case .local: value = ""
                case .dev: value =  "https://dev-app.grintafy.com/"
                case .live: value =  "https://livenode.grintafy.com/"
                case .loadTest: value = "https://loadtest.grintafy.com/"
                case .uat:value = "https://uatapp.grintafy.com/"
                //case .newLive:value = "https://livenodev2.grintafy.com/"
                case .newLive:value = "https://cdn-node.grintafy.com/" //"https://livenodev3.grintafy.com/"
                    
            }
            return [value,endPoint.rawValue,"/"].joined()
        }
        else if isAcademy{
            var value = ""
            
            switch self {
            
                case .dev: value = "https://academy-api.grintafy.com/"
                case .newLive:value = "https://academy-api.grintafy.com/"
                    
            default:
                break
            }
            
            return [value,endPoint.rawValue,"/"].joined()
        }
        else {
            
            var value = ""
            
            switch self {
            
                case .local: value = "http://192.168.100.125:8003/"
                case .dev: value =  "https://dev-app.grintafy.com/" // "https://dev-app.grintafy.com/" //"https://livenodev4.grintafy.com/"
                case .live: value =  "https://livenode.grintafy.com/"
                case .uat: value = "https://uatapp.grintafy.com/"
                case .loadTest: value = "https://loadtest.grintafy.com/"
//                case .newLive:value = "https://livenodev2.grintafy.com/"
                case .newLive:value = "https://livenodev4.grintafy.com/" //"https://livenodev3.grintafy.com/"
                    
            }
            return [value,endPoint.rawValue,"/"].joined()
            
        }
    }
    
    func resalPath() ->  String {
        var value = ""
        
        switch self {
        
            case .dev: value = "https://channels-api-stage.myresal.com/"
            case .newLive:value = "https://channels-api.resal.me/"
                
        default:
            break
        }
        
        return [value].joined()
    }
    
    func resalLog() ->  String {
        var value = ""
        
        switch self {
        
            case .dev: value = "https://dev-app.grintafy.com/"
            case .newLive:value = "https://livenodev4.grintafy.com/"
                
        default:
            break
        }
        
        return [value].joined()
    }
}

internal struct APIConstants {
    
    // Set environment here
    // static let basePath = BasePath.loadTest
    // static let basePath = BasePath.uat
    // static let basePath = BasePath.dev
  //   static let basePath = BasePath.dev
       static let basePath = BasePath.newLive

    static let autoJoin = "autoJoin"
    static let academyManage = "academy/manage"
    static let academyRegister = "academy/register"
    static let academyStatus = "getbtAcadyStatus"
    static let academiesList = "getAcademies"
    static let academiesDetail = "getAcademyDetails"
    
    static let privacyTermsUrl = "http://grintafy.com/privacypolicy.html"
//    static let termsOfServices = "http://grintafy.com/terms.html"
    static let termsOfServices = "http://grintafy.com/termsofservice.html"
    static let termsCondition  = "http://grintafy.com/termsofservice.html"
    
    
    
    static let ituneLink = "https://itunes.apple.com/us/app/grintafy-%D9%82%D8%B1%D9%86%D8%AA%D8%A7%D9%81%D8%A7%D9%8A/id1278333539?ls=1&mt=8"
    static let playStoreLink = "https://play.google.com/store/apps/details?id=com.grintafyplayer"
    static let desktopLink = "http://grintafy.com/"
    static let adminPushIcon = "https://s3-us-west-2.amazonaws.com/grintafybucket/profilePic_1550154762717.png"
    
    //status
    static let statusCode = "statusCode"
    static let message = "message"
    static let success = "Success"
    
    //static let login = "login"
    static let home = "home"
    //Verify & register phone no & signIn
    static let register = "register"
    static let verifyMobileNo = "verifyMobileNo"
    static let reSendVerificationcode = "reSendVerificationcode"
    static let fillLogInDetails = "fillLogInDetails"
    static let agreeToTerms = "agreeToTerms"
    static let checkUniqueUsername = "checkUniqueUsername"
    
    static let linkMobile = "linkMobile"
    
    //Profile SetUp
    static let profilesetUp = "profilesetUp"
    
    // player guest Login
    static let guestLogin = "guestLoginV2"
    
    //login
    static let playerLogin = "playerLogin"
    
    //sponser List
    static let sponsorslist = "sponsorslistV2"
    
    //logout
    static let logout = "logout"
    
    //get Countrylist
    static let countryList = "countryList"
    //get statesLists
    static let statesLists = "statesLists"
    //get districtsLists
    static let districtsLists = "districtsLists"
    //get districtsLists
    static let citiesList = "citiesList"
    static let getVideos = "getVideos"
    
    //getTokenCalling
    static let getToken = "getToken"
    
    //Get Position Listing - Primary & Seconadry
    static let positionListing = "positionListing"
    
    // Book A Field &  Discover Fields Api's
    static let getAvialableSlot = "getavailableSlots"
    static let bookingStep1     = "bookingstep1"
    static let getFieldReviews  = "getFieldReviews"
    
    static let discoverField   = "discoverField"
    static let likeFields      = "likeFields"
    static let getFieldDetails = "getFieldDetails"
    static let unavailableDiscovery = "unavailableDiscovery"
    
    // order Summary
    static let getOrderSummary = "getOrderSummary"
    
    // Apply Promocode
    static let applyPromo  = "applyPromo"
    static let makeBooking = "makeBooking"
    
    //get Search Results
//    static let searchByKey = "searchByKey"
    
    //Create Post
    static let uploadImageOrVideo = "uploadImageOrVideo"
    static let uploadVideo = "uploadVideoNew"
    static let syncV2Contacts = "v2/syncContacts"
    static let postFeeds  = "postFeeds"
    static let postScoreCard  = "postScoreCard"
    static let acceptChallenge  = "acceptChallenge"
    
    //Home Feed
    static let homeFeeds = "homeFeedsV3"
    static let newHomeFeed = "newHomeFeed"
    static let newHomeFeedMerged = "newHomeFeedMerged"
    static let newHomeFeedBattleMerged = "newHomeFeedMerged"
    static let likeFeeds = "likeFeeds"
    static let likeClubNews = "likeClubNews"
    static let deletePost = "deletePost"
    static let likedByList = "likedByList"
    
    // homeSlideScreen
    static let homeSlideScreen  = "homeSlideScreen"
    
    // Follow/Following
    static let followPeople = "followPeople"
    
    // CommentListing && post Comment
    static let getPostComments = "getPostCommentsV2"
    static let postComments    = "postComments"
    static let viewFeed    = "viewFeed"
    static let viewClubNewsFeed    = "viewClubNews"
    
    static let deleteComment    = "deleteComment"
    static let postReplies = "postReplies"
    
    // MyProfile AND Other Profile Data
    static let userProfileData    = "userProfileDataV3"
    static let myFeeds            = "myFeedsV2"
    static let getBrands          = "getBrands"
    static let getClubs            = "getClubs"
    
    // Get Filter AmenitiesAndtypes
    static let getAmenitiesAndtypes = "getAmenitiesAndtypes"
    
    // Pickup Game
    static let getMatchType = "getMatchType"
    static let createPickupGames = "createPickupGames"
    static let getPrevoiusGame = "lastCreatedGame"
    
    static let getMyBookings = "getMyBookings"
    static let listToInviteUsers = "listToInviteUsers"
    static let searchToInvite = "searchToInviteV2"
    static let invitePlayer = "invitePlayer"
    static let inviteToAll = "inviteToAll"
    static let unInviteAll = "unInviteAll"
    
    // My Games
    static let myGames = "myGames"
    static let getPeopleInGame = "getPeopleInGame"
    static let getGameDetails  = "v3/getGameDetails"
    static let getGameJoinedDetails  = "v3/lists"
    static let myGameCalender  = "v2/fixture/calender"  //"myGameCalender"
    static let getGamesOnDate  =  "getGamesOnDate"
    static let getGamesOnDate1  = "v2/fixture/calender/list"//"getGamesOnDate"
    static let getPeopleToRate = "getPeopleToRate"
    
    static let ratePlayers = "ratePlayers"
    static let rateFields  = "rateFields"
    static let cancelEvent = "cancelEvent"
    static let ratingByIndividual  = "ratingByIndividual"
    static let blockPlayer  = "blockPlayer"
    static let getBlockedPlayers  = "getBlockedPlayers"
    
    static let requestToJoinGame = "requestToJoinGame"
    static let requestToJoinCaptainGame = "requestToJoinGame"
    static let acceptRejectInvitation = "acceptRejectInvitation"
    static let joinGameFromStandBy = "joinGameFromStandBy"
    static let standByExit = "standByExit"
    static let userInGameStatus = "userInGameStatus"
    
    static let getBroadcastList = "getBroadcastList"
    static let broadcastGame = "broadcastGame"
    static let deleteBroadcast = "deleteBroadcast"
    static let myGamesV2 = "myGamesV2"
    static let myGameListingsV2 = "myGameListingsV2"
    static let getNoShowList = "getNoShowList"
    static let noShowGame = "v2/markNoShow"
    static let markPlayers = "v2/markPlayers"
    static let selectCaptains = "v2/selectCaptains"
    static let updateProfilePic = "updateProfilePic"
    
    static let removeJoinedPlayers = "removeJoined"
    static let removeJoinedPendingPaymentPlayers = "stcPay/removePaymentPending"
    static let removeStandByPlayers = "removeStandby"
    static let rejectRequests = "rejectRequests"
    static let acceptRequests = "acceptRequests"
    
    //Man Of Match
    static let manOfTheMatchListing = "v2/getVoteList"
    static let manOfTheMatchVoting = "v2/votePlayer"
    static let gameVotes = "gameVotes"
    
    //Discover Player
    static let selectGameToInvite = "selectGameToInviteV3"
    static let getAllCites = "getAllCites"
    
    //follower Following List
    static let followerFollowingList = "followerFollowingListV2"
    static let searchForTagging = "searchForTagging"
    
    //get dicover Games
 //   static let discoverGame = "discoverGame"
    static let discoverGame = "discoverGameV2"
    static let discoverHome = "discoverHome"
    static let discoverHomeV2 = "discoverHomeV3"
    static let discoverHomeV5 = "discoverHomeV5"
    static let discoverNewTabV2 = "v3/discover"
    static let dailyStreaxV2 = "v2/dailyLogin"

    //get my Booking
    static let myBookings = "myBookings"
    static let cancelBooking = "cancelBooking"
    static let addGameToBooking = "addGameToBooking"
    static let refundAmountData = "refundAmountData"
    static let myBookingCalender = "myBookingCalender"
    static let bookingOndate = "bookingOndate"
    
    //liked fields
    static let likedFields = "likedFieldsV2"
    
    //Rating By list
    static let ratedByList = "ratedByList"
    static let ratedByListV2 = "ratedByListV2"
    
    // Get Notification Listing
   // static let getNotification = "getNotification"
    static let getNotification = "v2/notifications"//"getNotificationV2"
    static let updateBadge = "updateBadge"
    static let unreadNotificationCount = "unreadNotificationCount"
    static let getPostById = "getPostByIdV2"
    
    // Get Get PromoCode
    static let getPromoCode = "getPromoCode"
    
    // Update Password
    static let updatePassword = "updatePassword"
    
    // Update Profile
    static let updateProfile = "updateProfile"
    
    // Get DashBoard
    static let getDashboard = "getDashboard"
    
    //logout
    static let playerLogOut = "playerLogOut"
    
    //Advertisment
    static let getAds = "getAds"
    static let clicAds = "clicAds"
    
    static let newClickAds = "clickAd"
    
    //Update device Token
    static let accesstokenlogIn = "accesstokenlogIn"
    static let forgetPassword = "forgetPassword"
    
    //Help
    static let reportOrHelp = "reportOrHelp"
    
    //Join as Stand By
    static let joinAsStandBy = "joinAsStandBy"
    static let withdrawGame = "withdrawGame"
    
    //manage payment
    static let managePayment = "managePayment"
    static let updateLanguage = "updateLanguage"
    
    //Update location
    static let updateLocation = "updateLocation"
    
    //check App Version
    static let versionCheck = "versionCheck"
    
    //ChatListing with pericular User
    static let getIndividualChat = "getMessages"
    
    //ChatsListing
    static let chatSummary = "getChatSummaryV2"
    static let unreadChatCount = "unreadChatCount"
    static let gameDot = "gameDot"
    static let unDot = "unDot"
    static let chatDot = "v2/notificationDot"//"v2/dot"
    static let meDot = "v2/meDot"//"v2/dot"
    static let getWithdrawStatus = "v2/getWithdrawStatus"
    static let attendance = "v2/attendance"
    
    //Chat Mute
    static let muteChat  = "muteChat"
    
    //Delete Chat
    static let deleteAMessage  = "deleteAMessage"
    
    //Remove Player
    static let removePlayer  = "removePlayer"
    
    //Team sorting
    static let randomPlayers = "v2/getTeam"
    static let setTeam = "v2/setTeam"
    
    //Team Formation
    static let setTeamformation = "teamFormation"
    static let getTeamformation = "getTeamFormation"
    static let giveOrganiserRating = "organizerRating"
    static let getUpcomingFromStats = "upcomingCreatorGames"
    static let getmyOrganiserRating = "myOrganizerRatings"
    static let getIndividualOrgRating = "individualOrgRating"
    static let getTopRanking = "allTopRankings"
    static let sendFormationNotification = "teamFormation"
    
    //Contact us
    static let contactDetails = "contactDetails"
    static let discoverPlayerV3 = "discoverPlayerV3"
    static let followUp = "followUp"
    static let searchAll = "searchAll"
    static let searchNewPlayer = "v2/search"
    static let searchNewField = "v2/search"
    static let searchNewGame = "v2/search"
    static let searchNewTryout = "v2/search"
    static let saveScoreCard = "v2/setScore"
    static let getPlay = "v2/play"
    static let getPlayUpcoming = "v2/play"
    static let getPlayerList = "v3/playerList"
    static let getJoinList = "v2/getJoinList"
    static let getFixturePlay = "v2/fixture"
    static let searchByKeyAndroidV2 = "searchByKeyAndroidV3"
    static let searchByKeyAndroidV2Pagination = "searchByKeyAndroidV3Pagination"
    static let topRankings = "topRankings"
    static let getTOTWdates = "getTOTWdates"
    static let filterTeamData = "filterTeamData"
    static let deleteReply = "deleteReply"
    static let groupChatAddList = "groupChatAddList"
    static let createGroupChat = "createGroupChat"
    static let getGroupChat = "getGroupChatV2"
    static let getGroupMessages = "getGroupMessages"
    static let getGroupDetails = "getGroupDetails"
    static let getCodes = "codes"
    static let getGameChatHistory = "getGameHistoryV2"
    static let addGroupMember = "addGroupMember"
    static let editGroupInfo = "updateGroupImageAndName"
    static let leftGroupMember = "leftGroupMember" //also used to delete group
    static let deleteChat = "deleteChat"
    static let getGameDetailsGLive = "getGameDetails"
    static let upcomingLiveGames = "upcomingLiveGames"
    static let gamePlayersList = "gamePlayersList"
    static let fetchGliveComments = "fetchGliveComments"
    static let currentLiveGames = "currentLiveGames"
    static let gLiveRatePlayer = "ratePlayer"
    static let fetchGLiveFieldPrice = "fetchGLiveFieldPrice"
    static let paymentOfGLiveGame = "paymentOfGLiveGame"
    static let likeLiveBroadcastingGLiveGame = "likeLiveBroadcastingGLiveGame"
    static let bookNextGameListing = "bookNextGameListing"
    static let myChatGroups = "myChatGroups"
    static let nearByInviteGame = "nearByInviteGame"
    static let noNearbyPush = "noNearbyPush"
    static let sendInviteToGroups = "inviteFromGroups"
    static let pendingGameForVote = "pendingGameForVoteV2"
    static let addEditPlayedTeam = "addEditPlayedTeam"
    static let uploadMultipleImages = "uploadMultipleImages"
    static let getCurrency = "getCurrencies"
    static let askProfilePopUpUpdate = "infoSetup"
    static let getClubAccounts = "getClubAccounts"
    static let getFilterRequests = "getFilterRequests"
    static let incFeedViewCount = "incFeedViewCount"
    static let changeEmail = "changeEmail"
    static let stcPayAcceptRequest = "stcPay/acceptRequest"
    static let stcPayWithdrawGame = "stcPay/withdrawGame"
    static let getPeopleInSTCGame = "stcPay/getPeopleInGame"
    static let stcPayacceptMultipleRequest = "stcPay/acceptMultipleRequest"
    static let getNumberStatus = "stcPay/getNumberStatus"
    static let getCancelReasons = "getCancelReasons"
    static let socialSignup = "socialSignup"
    static let getSuggestions = "getSuggestion"
    static let disableChat = "disableChat"
    static let getFeedCategories = "getFeedCategories"
    static let getFeedTags = "getFeedTags"
    static let generateCheckout = "hyperpay/generateCheckout"
    static let resalApiLogs = "player/v2/apiLog"
    static let paymentSummary = "hyperpay/paymentSummary"
    static let getSuccessStories = "getSuccessStories"
    static let linkSTCMobile = "linkSTCMobile"
    static let syncContacts = "syncContacts"
    static let getChallengeDetails = "getChallengeDetails"
    static let getChallengeCategories = "getChallengeCategories"
    static let getFeedForVote = "getFeedForVote"
    static let voteForChallenge = "voteForChallenge"
    static let getChallengeStats = "getChallengeStats"
    // Get Achivements Sonu
    static let getAchievements = "getAchievements"
    
    // Get Achieved Points Sonu
    static let getAchievedPoints = "getAchievementPoints"
    
    // Get UpdateShares Sonu
    static let updateShares = "updateShares"
    static let checkGameCriteria = "checkGameCriteria"
    static let transactions = "transactions"
    static let getCards = "getCards"
    static let removeCard = "removeCard"
    static let getQualifiedPlayers = "getQualifiedPlayers"
    static let getChallengeWinners = "getChallengeWinners"
    static let gameAroundList = "gameAroundList"
    static let bdayWishList = "bdayWishList"
    static let validatePromo = "validatePromo"
    static let promoStat = "promoStat"
    static let tryoutHistory = "tryoutHistory"
    static let tryoutHistoryList = "tryoutHistoryList"
    static let getActivityStatus = "getActivityStatus"
    static let surveySubmit = "surveySubmit"
    static let dontShowSurvey = "dontShowSurvey"
    static let closeSurvey = "closeSurvey"
    static let likedVideos = "likedVideos"
    static let adminDeletePost = "adminDeletePost"
    static let feedCancelReasons = "feedCancelReasons"
    static let deleteAccount = "delete"
    static let otpForDelete = "account/otpForDelete"
    static let getFdlClubs = "getFdlClubs"
    static let getSupportAccount = "getSupportAccount"
    static let fdlStats = "fdlStats"
    static let clickBroadcast = "clickBroadcast"
    static let summerCampListing = "camp/listing"
    static let searchSummerCampClub = "camp/searchClub"
    static let summerCampSideList = "camp/sideList"
    static let campDetails = "camp/details"
    static let campGallery = "camp/gallery"
    static let campCoaches = "camp/coaches"
    static let withdrawFromCamp = "camp/withdraw"
    static let myCamps = "camp/activity"
    static let appDefaultData = "v2/appDefaultData"
    static let votingPopup = "v2/votingPopup"
    static let chatRooms = "v2/chatRooms"
    static let myCampSideList = "camp/activity/sideList"
    static let campReport = "camp/report"
    static let viewAd = "viewAd"
    static let promos = "promos"
    static let copyPromo = "copyPromo"
    static let profilePopup = "profilePopup"
    static let getGameStatus = "getGameStatus"
    static let linkPackage = "grintafyPlus/linkPackage"
    static let profileVisits = "profileVisits"
    static let changeFrame = "changeFrame"
    static let buyPackage = "grintafyPlus/apple/buy"
    static let clickBanner = "gplus/clickBanner"
    static let loginV2 = "account/sign"
    static let verifyOtp = "account/otp/verify"
    static let resendOtp = "account/otp/resend"
    static let accountDetails = "account/details"
    static let loginWithPassword = "account/password"
    static let forgotPassword = "account/forgot"
    static let SetPassword = "account/resetPass"
    static let socialLoginSignup = "account/social"
    static let addPositionAndSkills = "account/leftData"
    static let getChallengeList = "getChallengeList"
    static let accountBiometricLink = "account/biometric/link"
    static let biometricLogin = "account/biometric/login"
    static let inviteList = "game/inviteList"
    static let noShowList = "v2/getNoShowList"
    static let getReviewList = "v2/getReviewList"
    static let getRateList = "v2/getRateList"
    static let ratePlayersV2 = "v2/ratePlayers"
    static let getChallengeData = "getChallengeData"
    static let voteChallenger = "voteChallengerFeed"
    static let quizSubmit = "quizSubmit"
    static let quizData = "v2/feed/quizData"
    static let likeComments = "likeComments"
    static let clubHome = "v2/club/home"
    static let allClub = "v2/club/getClubs"
    static let allClubChallenges = "v2/club/getChallenges"
    static let getClubProfile = "v2/club/getProfile"
    static let getClubProfilePost = "v2/club/profile/videos"
    static let getDiscoverVideos = "v2/club/profile/videos"
    static let getSuccessStory = "v3/successStory"
    static let getMatchesPredictions = "spl/matches"
    static let getleagueClubTeams = "teams"

    
    static let getNotificationMatchePredict = "spl/notifications"
    static let getSplLeaderboard = "spl/leaderboard"
    static let getClubProfileTryouts = "v2/club/profile/tryouts"
    static let getClubProfileCamps = "v2/club/profile/camps"
    static let getClubProfileChallenges = "v2/club/profile/challenges"
    static let getClubChallengeDetail = "v2/club/challenge/details"
    static let getClubChallenge = "v3/club/challenges"
    static let getClubSubChallenge = "v3/club/challenge/subDetails"
    static let getWinnerChallenge = "v3/club/challenges/winners"
    static let clubChallengeVote = "v2/club/challenge/vote"
    static let clubSetTeam = "spl/setTeam"
    static let predictionLeagues = "leagues"
    static let getCoinPack = "getCoinsPack"
    static let getCoinsHistory = "getCoinsHistory"
    static let getGiftCategories = "gifts/categories"
    static let getGiftProduct = "gifts/products"
    static let giftsOrderProduct = "gifts/order"
    static let getCoinsExpiry = "getCoinsExpiry"
    static let getUserCoins = "getUserCoins"
    static let getGiftsDetails = "getGiftsDetails"
    static let sendGifts = "sendGifts"
    static let joinGameWithCoins = "joinGameWithCoins"
    static let getCoinsEarnScnerio = "getCoinsEarnScnerio"
    static let eGiftproducts = "e-gift-products"
    static let createResalOrder = "quick-orders"
    static let redeemCode = "redeemCode"
    static let getFilterData = "v2/feed/filterData"
    static let getCitiesFeedData = "v2/feed/cities"
    static let checkFilterData = "v2/feed/checkFilter"
    static let predictData = "spl/predict"
}

enum Keys : String {
    
    case biometricId = "biometricId"
    case frame = "frame"
    case reason = "reason"
    case deviceToken = "deviceToken"
    case deviceType = "deviceType"
    
    //User LoginProcess Keys signUp
    case userName = "userName"
    case password = "password"
    case lat = "lat"
    case lng = "lng"
    case long = "long"
    
    case localeAr = "ar_AE"
    case localeEN = "en_US"
    
    //Register & verify Mobile Keys
    case countryCode = "countryCode"
    case mobileNo = "mobileNo"
    case language = "language"
    case verificationCode = "verificationCode"
    case action = "action"
    
    //Profile SetUp
    case fullname = "fullname"
    case email = "email"
    case dob = "dob"
    case city = "city"
    case district = "district"
    case state = "state"
    case nationality = "nationality"
    case nationalities = "nationalities"
    case description = "description"
    case speed = "speed"
    case shooting = "shooting"
    case dribbling = "dribbling"
    case passing = "passing"
    case stamina = "stamina"
    case attitude = "attitude"
    case primary = "primary"
    case secondary = "secondary"
    case profilePic = "profilePic"
    case goalKeeping = "goalKeeping"
    case defense = "defense"
    case nationalityName = "nationalityName"
    case nationalityCode = "nationalityCode"
    case nationalityCountryCode = "nationalityCountryCode"
    case foot = "foot"
    case height = "height"
    case weight = "weight"
    case jersey = "jersey"
    case favClub = "favClub"
    case favBrand = "favBrand"
    case to = "to"
    case from = "from"
    case present = "present"
    case delete = "delete"
    case teamId = "teamId"
    case image = "image"
    
    //Get country ,state , city , district
    case countryId = "countryId"
    case cityIds = "cityIds"
    case countryIds = "countryIds"
    case stateId = "stateId"
    case districtId = "districtId"
    
    //Book A field , Home Feed 
    case pageNo = "pageNo"
    case parentId = "parentId"
    case round = "round"
    case leagueId = "leagueId"
    case productId = "productId"
    case notification = "notification"
    case match = "match"
    case feedId = "feedId"
    case postId = "postId"
    case isLike = "isLike"
    case comment = "comment"
    case createdOn = "createdOn"
    
    case upcomingReceived = "upcomingReceived"
    case upcomingWant = "upcomingWant"
    case pastReceived = "pastReceived"
    case pastWant = "pastWant"
    
    case reply = "reply"
    case standByEnabled = "standByEnabled"
    case currencyId = "currencyId"
    case currency = "currency"
    case showContact = "showContact"
    case captainVsCaptain = "captainVsCaptain"
    case captain = "captain"
    
    case date = "date"
    case time = "time"
    case frequency = "frequency"
    case bookingType = "bookingType"
    case period = "period"
    case skip = "skip"
    case limit = "limit"
    case groundId = "groundId"
    case promoCode = "promoCode"
    case duration = "duration"
    case fieldId = "fieldId"
    case paymentType = "paymentType"
    case paymentMode = "paymentMode"
    case downpaymentAmount = "downpaymentAmount"
    case amountPaid = "amountPaid"
    case originalAmount = "originalAmount"
    case month = "month"
    case year = "year"
    
    case maxPrice = "maxPrice"
    case minPrice = "minPrice"
    case maxDistance = "maxDistance"
    case minDistance = "minDistance"
    case minRating = "minRating"
    case maxSize = "maxSize"
    case minSize = "minSize"
    case size = "size"
    case groundType = "groundType"
    case amenities = "amenities"
    case fieldDate = "fieldDate"
    case transactionId = "transactionId"
    case screen = "screen"
    
    //Search By Key & Sort Type
    case type = "type"
    case ids = "ids"
    case search = "search"
    case subType = "subType"
    
    //Create Post
    case videoToUpload = "videoToUpload"
    case imageToUpload = "imageToUpload"
    case textFeed = "textFeed"
    case scoreCard = "scoreCard"
    case activityImage = "activityImage"
    case activityVideo = "activityVideo"
    case location = "location"
    case _id = "_id"
    
    case commentId = "commentId"
    case replyId = "replyId"
    
    // Follow
    case playerId = "playerId"
    case userId  = "userId"
    case best = "best"
    case success = "success"
    case flag = "flag"
    case invite = "invite"
    case distance = "distance"
    case sortOrder = "sortOrder"
    case gameLink = "gameLink"
    case noNearbyPush = "noNearbyPush"
    
    case groupIds = "groupIds"
    
    //Pickup Game
    case title = "title"
    case address = "address"
    case isPrivate = "isPrivate"
    case minAge = "minAge"
    case maxAge = "maxAge"
    case minRatedBy = "minRatedBy"
    case maxRatedBy = "maxRatedBy"
    case fieldType = "fieldType"
    case matchType = "matchType"
    case playersNeeded = "playersNeeded"
    case position = "position"
    case price = "price"
    case coverPic = "coverPic"
    case gameId   = "gameId"
    case teamAScore = "teamAScore"
    case teamBScore = "teamBScore"
    case isJoin = "isJoin"
    case gameType = "gameType"
    case isUpComing = "isUpcoming"
    case isCreator = "isCreator"
    case stars = "stars"
    case ratedTo = "ratedTo"
    case review = "review"
    
    // games
    case rating = "rating"
    case isAccepted = "isAccepted"
    case ratingId = "ratingId"
    case broadCastId = "broadCastId"
    case broadcastId = "broadcastId"
    case createdBy = "createdBy"
    case gameOwner = "gameOwner"
    case timeZone = "timeZone"
    
    // discover game
    case gameDate = "gameDate"

    //Booking
    case isRefund = "isRefund"
    case bookingId = "bookingId"
    
    //follower Following List
    case isFollowing = "isFollowing"
    
    //update password
    case oldPassword = "oldPassword"
    case newPassword = "newPassword"
    
    //update profile
    case profilePicURL = "profilePicURL"
    case fullName = "fullName"

    // other
    case dateFormat = "dd/MMMM/yyyy"
    case dateFormatWithDay = "dd/MMMM/yyyy, EEE"
    case dateFilterFormatWithDay = "dd-MMMM-yyyy, EEE"
    case datefullFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
    case offset = "offset"
    case enableGlive = "enableGLive"
    case adShowState = "adShowState"
    case adId = "adId"
    case viewId = "viewId"
    case tagedUsers = "tagedUsers"
    case feedType = "feedType"
    
    case app = "app"
    case tagList = "tagList"
    case locale = "locale"
    
    // report or help
    case attachment = "attachment"
    case isBlock = "isBlock"
    case appType = "appType"
    case version = "version"
    case maxRating = "maxRating"
    case minNoOfRating = "minNoOfRating"
    case maxNoOfRating = "maxNoOfRating"
    case minNoOfGame = "minNoOfGame"
    case maxNoOfGame = "maxNoOfGame"
    case minGoal = "minGoal"
    case maxGoal = "maxGoal"
    case minAssist = "minAssist"
    case maxAssist = "maxAssist"
    case primaryPosition = "primaryPosition"
    case secondaryPosition = "secondaryPosition"
    case isGuestLogin = "isGuestLogin"
    
    //Chat
    case messageId = "messageId"
    case chatId = "chatId"
    case isGame =  "isGame"
    case status = "status"
    
    //Team sorting
    case savedDetails = "savedDetails"
    case teamOne = "teamOne"
    case teamTwo = "teamTwo"
    case isPush = "isPush"
    case remark = "remark"
    case cityId = "cityId"
    case totmDate = "totmDate"
    case totwDate = "totwDate"
    case ageGroup = "ageGroup"
    case groupName = "groupName"
    case members = "members"
    case groupImage = "groupImage"
    case groupId = "groupId"
    case name = "name"
    case isDeleted = "isDeleted"
    case referralCode = "referralCode"
    case glive = "glive"
    case pin = "pin"
    case barcode = "barcode"
    case value = "value"
    case expire = "expire"
    case referenceId = "referenceId"
    
    // Dashboard
    case compare = "compare"
    case gameNoGraph = "gameNoGraph"
    case avgGraph = "avgGraph"
    case percentGraph = "percentGraph"
    case timeGraph = "timeGraph"
    
    // Team Formation
    case formationOne = "formationOne"
    case formationTwo = "formationTwo"
    case formationBy = "formationBy"
    case idRate = "id"
    case tryOut = "tryOut"
    case positionId = "positionId"
    case notificationId = "notificationId"
    case note = "note"
    case clubChampions
    case clubEstablishYear
    case imei = "imei"
    case totalAmountPaid = "totalAmountPaid"
    case stcPayNo = "stcPayNo"
    case academyId = "academyId"
    case joinDate = "joinDate"
    case subscriptionPeriod = "subscriptionPeriod"
    case onlineFee = "onlineFee"
    case paymentMethod = "paymentMethod"
    case facebookId = "facebookId"
    case googleId = "googleId"
    case appleId = "appleId"
    case gender = "gender"
    case ratedById = "ratedById"
    case categoryId = "categoryId"
    case nearBy = "nearBy"
    case featuredSkill = "featuredSkill"
    case featuredGoal = "featuredGoal"
    case settings = "settings"
    case disableGLive = "disableGLive"
    case stcPay = "stcPay"
    case successStory = "successStory"
    case tags = "tags"
    case removeContacts = "removeContacts"
    case contacts = "contacts"
    case chronicDisease = "chronicDisease"
    case educationLevel = "educationLevel"
    case chronicDiseaseDesc = "chronicDiseaseDesc"
    case nationalNo = "nationalNo"
    case parentCountryCode = "parentCountryCode"
    case parentMobileNo = "parentMobileNo"
    case relativeRelation = "relativeRelation"
    case schoolName = "schoolName"
    case yob = "yob"
    case registrationId = "registrationId"
    case deepLink = "deepLink"
    case onlineFeeVat = "onlineFeeVat"
    case priceVat = "priceVat"
    case downpaymentVat = "downpaymentVat"
    case challengeId = "challengeId"
    case categoryIds = "categoryIds"
    case forVote = "forVote"
    case forPost = "forPost"
    case deviceId = "deviceId"
    case madaToken = "madaToken"
    case visaToken = "visaToken"
    case age = "age"
    case unRead = "unRead"
    case videos = "videos"
    case promoId = "promoId"
    case team = "team"
    case code = "code"
    case discount = "discount"
    case noPromo = "noPromo"
    case clubId = "clubId"
    case surveyId = "surveyId"
    case submits = "submits"
    case page = "page"
    case creatorId = "creatorId"
    case creationDate = "creationDate"
    case reasonEn = "reasonEn"
    case reasonAr = "reasonAr"
    case images = "images"
    case broadcastGame = "broadcastGame"
    case reasonId = "reasonId"
    case paymentPending = "paymentPending"
    case fdl = "fdl"
    case priceLTH = "priceLTH"
    case priceHTL = "priceHTL"
    case ageGroups = "ageGroups"
    case positionIds = "positionIds"
    case sort = "sort"
    case campId = "campId"
    case reports = "reports"
    case camp = "camp"
    case forType = "for"
    case placement = "placement"
    case verifyProfilePopup = "verifyProfilePopup"
    case feedIds = "feedIds"
    case quality = "quality"
    case commitment = "commitment"
    case cooperative = "cooperative"
    case punctuality = "punctuality"
    case pinned = "pinned"
    case signedPayload = "signedPayload"
    case whatsappAgreed = "whatsappAgreed"
    case premium = "premium"
    case forChat = "forChat"
    case productIdentifier = "productIdentifier"
    case offerIdentifier = "offerIdentifier"
    case applicationUsername = "applicationUsername"
    case receiptId = "receiptId"
    case firebase = "firebase"
    case otp = "otp"
    case country = "country"
    case forgot = "forgot"
    case avgRating = "avgRating"
    case idNo = "idNo"
    case socialPic = "socialPic"
    case fieldSize = "fieldSize"
    case playerIds = "playerIds"
    case players = "players"
    case challengeType = "challengeType"
    case challengeUser = "challengeUser"
    case challengeVideo = "challengeVideo"
    case feedsId = "feedsId"
    case challengerVote = "challengerVote"
    case quizId = "quizId"
    case answerId = "answerId"
    case isComment = "isComment"
    case commentLike = "commentLike"
    case commentMedia = "commentMedia"
    case tryoutType = "tryoutType"
    case campType = "campType"
    case challengeIdV2 = "challengeIdV2"
    case giftType = "giftType"
    case coins = "coins"
    case accepted = "accepted"
    case clubNewsId = "clubNewsId"
    case feed = "feed"
}

enum Validate : String {
    
    case none
    case success = "200"
    case failure = "400"
    case standBy = "402"
    case Block   = "403"
    case adminBlock = "404"
    
    case invalidAccessToken = "401"
    case fbLogin = "3"
    
    func map(response message : String?) -> String? {
        
        switch self {
        case .success:
            return message
        case .failure :
            return message
        case .invalidAccessToken :
            return message
            
        default:
            return nil
        }
    }
}

func formatPoints(num: Int) ->String{
    let thousandNum = num/1000
    let millionNum = num/1000000
    if num >= 1000 && num < 1000000{
        if(thousandNum == thousandNum){
            return("\(thousandNum)K")
        }
        return("\(thousandNum)K")
    }
    if num > 1000000{
        if(millionNum == millionNum){
            return("\(millionNum)M")
        }
        return ("\(millionNum)M")
    }
    else{
        if(num == num){
            return ("\(num)")
        }
        return ("\(num)")
    }

}

func customFormattedNumber(_ number: Int) -> String {
    let numberString = String(number)
    
    // Step 1: Extract the first digit
    let firstGroup = numberString.prefix(1)  // First single digit
    let remaining = numberString.dropFirst()  // Remaining digits
    
    // Step 2: Create groups of two from the remaining digits
    var groupedParts: [String] = []
    var startIndex = remaining.startIndex
    
    while startIndex < remaining.endIndex {
        let endIndex = remaining.index(startIndex, offsetBy: 2, limitedBy: remaining.endIndex) ?? remaining.endIndex
        groupedParts.append(String(remaining[startIndex..<endIndex]))
        startIndex = endIndex
    }
    
    // Step 3: Combine the first digit with the rest of the groups, adding commas
    let formattedNumber = ([String(firstGroup)] + groupedParts).joined(separator: ",")
    
    return formattedNumber
}

enum Response {
    case success(AnyObject?)
    //    case failure(String?)
    case failure(String?, String?)
    
}

extension Keys {
    var locale: Locale {
        return Locale(identifier: rawValue)
    }
}

typealias OptionalDictionary = [String : Any]?
struct Parameters {
    
    static let academyRegister:[Keys] = [.academyId,.joinDate,.subscriptionPeriod,.name,.dob,.yob,.nationalNo,.address,.schoolName,.educationLevel,.countryCode,.mobileNo,.parentCountryCode,.parentMobileNo,.relativeRelation,.chronicDisease,.chronicDiseaseDesc,.transactionId,.price,.duration,.paymentType,.paymentMethod]
    // Login SignUp Flow Paramter
    static let register:[Keys] = [.countryCode , .mobileNo , .language , .deviceToken , .deviceType ]
    
    static let registerWithEmail:[Keys] = [.email, .language, .deviceToken, .deviceType]
    
    static let verifyMobileNo:[Keys] = [.verificationCode ]
    
    static let verifyMobileWithNumber:[Keys] = [.verificationCode,.countryCode,.mobileNo,.email,.stcPay]
    
    static let reSendVerificationcode:[Keys] = []
    
    static let profilesetUp:[Keys] = [ .dob , .city , .state , .nationality , .speed , .shooting , .dribbling , .passing , .stamina , .attitude , .primary , .secondary , .lat , .lng , .deviceType , .deviceToken, .nationalityName, .nationalityCode, .nationalityCountryCode,.gender,.fullName,.userName , .password,.skip,.whatsappAgreed]
    
    static let fillLogInDetails:[Keys] = [.fullName,.userName , .password , .lat , .lng, .language]
    
    static let agreeToTerms:[Keys] = [.action, .lat , .lng]
    
    static let countryList:[Keys] = []
    
    static let statesLists:[Keys] = []
    
    static let districtsLists:[Keys] = [.stateId]
    
    static let citiesList:[Keys] = [.countryId]
    
    static let positionListing:[Keys] = []
    
    static let checkUniqueUsername:[Keys] = [.userName, .language]
    
    static let playerLogin:[Keys] = [.userName , .password , .lat , .lng, .deviceToken , .deviceType , .language]
    
    static let playerLoginWithPhone:[Keys] = [.mobileNo,.countryCode,.password,.lat,.lng,.deviceToken,.deviceType,.language]
    
    // Book a Field & discover Field Flow Paramter
    static let getTimeSlot : [Keys] = [.date , .bookingType , .period ,  .frequency , .fieldId, .glive ]
    
    static let bookingStep1 : [Keys] = [.date , .time , .bookingType , .period , .frequency , .skip , .limit , .lat , .lng , .type , .maxPrice , .minPrice , .maxDistance , .minDistance , .maxSize , .minSize , .groundType , .amenities, .glive]
    
    static let getFieldDetails : [Keys] = [.groundId , .date , .bookingType , .frequency , .period]
    static let getOrderSummary : [Keys] = [.groundId , .date , .bookingType , .frequency , .period , .time , .offset]
    static let likeFields : [Keys] = [.fieldId , .isLike]
    static let getFieldReviews : [Keys] = [.groundId]
    
    static let discoverField   : [Keys] = [.skip , .limit , .lat , .lng , .type , .maxPrice , .minPrice , .maxDistance , .minDistance , .maxSize , .minSize , .groundType , .amenities , .fieldDate, .glive]
    
    static let promoCode : [Keys] = [.date , .frequency , .time , .period , .promoCode ,  .fieldId]
    
    static let makeBooking : [Keys] = [.fieldId , .date , .time , .duration , .bookingType , .frequency , .period , .paymentType , .paymentMode , .downpaymentAmount, .amountPaid , .promoCode , .originalAmount , .transactionId , .bookingId , .offset,.enableGlive,.onlineFee,.paymentMethod,.onlineFeeVat,.priceVat,.downpaymentVat]
    
    static let unavailableDiscovery : [Keys]  = [.fieldId , .month , .year , .offset]
    
    // Search Flow PAramter
    static let searchByKey : [Keys] = [.type , .search , .offset , .skip]
    
    //Create Post Flow Parameter
    static let uploadImageOrVideo : [Keys] = []
    static let uploadVideo : [Keys] = [.size]
    static let syncV2Contacts : [Keys] = []
    static let postFeeds : [Keys] = [.textFeed , .scoreCard , .activityImage  , .location , .tagList , .lat , .lng,.categoryId,.tags,.premium,.challengeIdV2]
    static let postChallengeFeeds : [Keys] = [.textFeed , .scoreCard , .activityImage  , .location , .tagList , .lat , .lng,.tags,.categoryId,.premium, .challengeType, .challengeUser]
    static let postAcceptChallenge : [Keys] = [.textFeed , .scoreCard , .activityImage  , .location , .tagList , .lat , .lng,.tags,.categoryId,.premium, .challengeType,.feedsId,.accepted,.notificationId]
    static let postCard : [Keys] = [.textFeed , .scoreCard , .activityImage , .gameId]
    
    static let homeSlideScreen : [Keys] = [.lat , .lng,.deviceId]
    
    //Home Feed
    static let homeFeeds : [Keys] = [.pageNo]
    static let newHomeFeed : [Keys] = [.type , .pageNo,.countryId,.cityId,.categoryId,.position,.nearBy,.ageGroup,.videos,.images,.feedIds]
    static let newHomeFeedMerged : [Keys] = [.type,.pageNo,.cityId,.categoryId,.position,.nearBy,.ageGroup,.videos,.feedIds,.categoryIds,.ageGroups,.positionIds,.gender,.foot,.countryId,.cityIds,.nationalities]
    static let newHomeFeedBattleMerged : [Keys] = [.pageNo,.type]
    
    static let likeFeeds : [Keys] = [.feedId , .isLike]
    static let likeClubNewsFeeds : [Keys] = [.clubNewsId , .isLike]
    static let getPostComments : [Keys] = [.feedId , .pageNo,.feed,.clubNewsId]
    static let postComments :[Keys] = [.feedId , .comment , .tagedUsers,.commentMedia,.feed,.clubNewsId]
    static let viewFeed :[Keys] = [.feedId , .createdOn , .feedType]
    static let viewClubNewsFeed :[Keys] = [.clubNewsId]
    
    static let deleteComment : [Keys] = [.feedId , .commentId]
    static let postReplies: [Keys] = [.feedId, .commentId, .reply, .tagedUsers]
    
    static let deletePost :[Keys]  = [.postId , .type]
    static let likedByList :[Keys] = [.feedId]
    
    // Follow People
    static let followPeople : [Keys] = [.action , .playerId,.notificationId]
    
    //MyProfile & Other User Profile
    static let userProfileData : [Keys] = [.playerId , .offset]
    static let myFeeds : [Keys] = [.userId , .pageNo]
    
    //Pickup Game Flow
    static let getMatchType:[Keys] = []
    
    static let createPickupGames :[Keys] = [.title , .date , .time , .lat , .lng , .address , .fieldId , .isPrivate, .description , .price , .minAge, .maxAge , .fieldType, .matchType , .playersNeeded , .position , .coverPic , .duration , ._id , .offset , .standByEnabled,.currencyId, .showContact,.paymentType, .enableGlive,.disableGLive,.settings,.pinned,.premium,.fieldSize,.gameType,.captainVsCaptain]
    
    static let getMyBookings:[Keys] = [.pageNo , .offset]
    
    static let listToInviteUsers:[Keys] = [.gameId]
    
    static let searchToInvite:[Keys] = [.search , .gameId, .pageNo]
    
    static let invitePlayer:[Keys] = [ .gameId , .playerId]
    static let inviteCaptainPlayer:[Keys] = [ .gameId , .playerId,.captain]
    
    static let unInviteAll:[Keys] = [.gameId, .playerId]
    
    static let removeJoinedPlayers:[Keys] = [.gameId, .playerId]
    static let removeStandByPlayers:[Keys] = [.gameId, .playerId]
    static let rejectPlayers:[Keys] = [.gameId, .playerId]
    static let acceptPlayers:[Keys] = [.gameId
        , .playerId]
    
    static let inviteNearBy:[Keys] = [ .gameId , .distance, .invite]
    
    static let sendInviteToGroups:[Keys] = [.gameLink, .groupIds,.gameId]
    static let noNearbyPush:[Keys] = [.noNearbyPush]
    static let setTeamFormation: [Keys] = [.gameId, .formationOne, .formationTwo, .isPush]
    static let getTeamFormation: [Keys] = [.gameId]
    
    static let giveOrganiserRating :[Keys] = [.stars, .ratedTo, .review, .gameId,.quality,.commitment,.attitude,.cooperative,.punctuality]
    static let getUpcomingFromStats :[Keys] = [.playerId]
    static let getMyOrganiserRating :[Keys] = [.playerId, .skip , .limit]
    static let getindividualOrganiserRating :[Keys] = [.idRate]
    static let getTopRankings :[Keys] = [.cityId, .year, .pageNo, .type]
    static let getTopRankingsWithoutCity :[Keys] = [.year, .pageNo, .type]
    static let getTopRankingsAllCityAllYear :[Keys] = [.pageNo, .type]
    static let getTopRankingsAllCityWithYear :[Keys] = [.year, .pageNo, .type]
    static let sendFormationPush :[Keys] = [.isPush]
    
    //My games Flow
    static let myGames:[Keys] = [.offset]
    static let myGamesV2:[Keys]  = [.offset,.tryOut]
    static let myGameListingsV2:[Keys] = [.offset, .type, .pageNo,.tryOut]
    static let getPeopleInGame :[Keys] = [ .gameId]
    static let getGameDetail   :[Keys] = [ .gameId , .timeZone]
    static let getGameJoinedDetails :[Keys] = [ .gameId , .type, .ids]
    
    static let myGameCalender  :[Keys] = [.type , .month , .year]
    
    static let getGamesOnDate  :[Keys] = [.date , .time , .type ,.offset]
    static let getGamesOnDate1  :[Keys] = [.type , .date] //[.date , .time , .type ,.offset]

    
    static let getPeopleToRate :[Keys] = [.gameId]
    
    static let ratePlayers  :[Keys] = [.playerId , .speed , .shooting , .dribbling , .passing , .stamina , .attitude , .gameId,.note]
    
    static let rateFields  :[Keys] = [.groundId ,.rating , .review , .gameId ]
    static let cancelEvent :[Keys] = [.gameId,.reason]
    static let ratingByIndividual :[Keys] = [.ratingId,.ratedById]
    
    static let requestToJoinGame :[Keys]  = [.gameId,.tryOut,.promoId]
    
    static let requestToJoinCaptainGame :[Keys]  = [.gameId,.tryOut,.promoId,.team]
    
    static let blockPlayer :[Keys] = [.playerId , .isBlock ]
    
    static let getBlockedPlayers :[Keys] = []
    
    static let joinAsStandBy : [Keys] = [.gameId , .isJoin]
    
    static let joinGameFromStandBy : [Keys] = [.gameId , .isJoin]
    
    static let withdrawGame : [Keys] = [.gameId , .playerId]
    static let standByExit  : [Keys] = [.gameId, .playerId]
    
    static let userInGameStatus : [Keys] = [.gameId , .offset]
    
    static let getBroadcastList : [Keys] = [.gameId , .pageNo]
    
    static let broadcastGame : [Keys] = [.gameId , .title , .description,.paymentPending]
    
    static let deleteBroadcast : [Keys] = [.gameId , .broadCastId]
    
    static let getNoShowList: [Keys] = [.gameId]
    
    static let getTOTWdates: [Keys] = [.month]
    
    static let noShowGame: [Keys] = [.gameId, .playerIds]
    
    static let markPlayers: [Keys] = [.gameId, .playerIds,.status]
    //Man Of Match
    static let manOfTheMatchListing : [Keys] = [.gameId , .createdBy]
    static let manOfTheMatchVoting : [Keys] = [.gameId , .playerId , .createdBy , .gameOwner]
    static let gameVotes: [Keys] = [.gameId]
    
    //follower Following List
    static let followerFollowingList:[Keys] = [.playerId , .isFollowing,.pageNo]
    static let searchForTagging:[Keys] = [.search]
    static let discoverHome: [Keys] = [.offset , .lat , .lng]
    static let discoverHomeV2: [Keys] = [.offset , .lat , .lng,.noPromo]
    static let discoverHomeV5: [Keys] = [.offset , .lat , .lng,.noPromo,.pageNo,.page]
    static let discoverNewTabV2: [Keys] = [.pageNo , .lat , .long,.deviceId]
    static let dailyStreaxV2: [Keys] = []
    //getDiscoverGame
    static let discoverGame:[Keys]  = [.minPrice , .maxPrice , .minAge , .maxAge , .minDistance , .maxDistance , .gameDate , .matchType , .type , .pageNo  , .gameType , .offset , .lat , .lng, .glive, .screen,.tryOut,.paymentType,.noPromo,.fdl,.premium]
    
    static let discoverAllGames:[Keys]  = [.minPrice , .maxPrice , .minAge , .maxAge , .minDistance , .maxDistance , .gameDate , .matchType , .type , .pageNo  , .gameType , .offset , .lat , .lng, .glive,.tryOut,.paymentType,.noPromo,.fdl,.premium]
    
    //Disocver Player
    static let discoverPlayer : [Keys] = [.pageNo , .lat , .lng , .type , .minAge  , .maxAge , .minRating , .maxRating , .minNoOfRating , .maxNoOfRating  , .minNoOfGame  , .maxNoOfGame , .minGoal , .maxGoal , .minAssist , .maxAssist , .primaryPosition , .secondaryPosition , .city]
    
    static let selectGameToInvite :[Keys] = [.offset , .playerId ]
    static let getAllCites : [Keys] = []
    
    
    // My Bookings
    static let myBookings : [Keys] = [.offset]
    
    static let cancelBooking : [Keys] = [.bookingId , .isRefund , .date , .offset]
    static let addGameToBooking : [Keys] = [.fieldId , .gameId]
    static let refundAmountData : [Keys] = [.bookingId , .date , .offset]
    static let myBookingCalender : [Keys] = [ .offset , .isUpComing , .month , .year]
    static let getBookingOndate  :[Keys] = [.offset , .isUpComing  ,.date ]
    
    
    //Accept Reject Invitation
    static let acceptRejectInvitation:[Keys] = [ .gameId , .playerId , .isAccepted,.remark,.amountPaid,.totalAmountPaid,.transactionId,.stcPayNo,.paymentMethod,.tryOut,.promoId,.discount,.team]
    
    static let acceptRejectTeamInvitation:[Keys] = [ .gameId , .playerId , .isAccepted,.remark,.amountPaid,.totalAmountPaid,.transactionId,.stcPayNo,.paymentMethod,.tryOut,.promoId,.discount,.team]
    
    //Liked Fields
    static let likedFields:[Keys] = [.pageNo,.fieldId]
    
    //Rated by List
    static let ratedByList:[Keys] = []
    static let ratedByListV2:[Keys] = [.ratingId]
    
    //Notification
    static let getNotification : [Keys] = [.pageNo,.notificationId]
    static let getPostById : [Keys] = [.postId,.feed]
    
    //Get Promo Code
    static let getPromoCode : [Keys] = []
    
    
    //update Password
    static let updatePassword : [Keys] = [.oldPassword , .newPassword]
    
    
    //update profile
    static let updateProfile : [Keys] = [.email , .fullName , .city , .state , .nationality , .profilePicURL , .coverPic , .description , .language , .primary , .secondary , .dob, .nationalityName, .nationalityCode, .nationalityCountryCode, .foot, .height,  .weight, .jersey, .favClub,.favBrand,.userName,.tryOut,.clubChampions,.clubEstablishYear,.stcPayNo,.gender,.skip,.verifyProfilePopup]
    
    //Link Mobile
    static let linkMobile:[Keys] = [.countryCode,.mobileNo]
    
    //Advertisement adShowState
    static let getAds : [Keys] = [.fieldId , .adShowState]
    static let clicAds : [Keys] = [.adId]
    static let newClickAd : [Keys] = [.adId,.viewId]
    static let sponsorslist : [Keys] = [.app,.locale]
    static let accesstokenlogIn : [Keys] = [.deviceToken]
    
    static let forgetPassword : [Keys] = [.email , .app , .countryCode , .mobileNo, .language]
    static let reportOrHelp : [Keys] = [.title , .description , .attachment]
    
    static let updateLocation : [Keys] = [.lat , .lng]
    
    //Manage Payment
    static let managePayment : [Keys] = []
    static let updateLanguage : [Keys] = [.language]
    
    // check version
    static let versionCheck : [Keys] = [.appType , .version ,.deviceType]
    
    //Chat
    static let getIndividualChat: [Keys] = [.userId , .messageId , .limit , .gameId] // chat Listings with perticular user
    
    static let chatSummary: [Keys] = [ .date , .limit , .isGame,.unRead ] // all chats Listings
    
    //Mute Chat
    static let muteChat: [Keys] = [.status] //mute game Chat
    //Delete Message
    static let deleteAMessage: [Keys] = [ .messageId ]
    //Remove Player Invite
    static let removePlayer: [Keys] = [ .gameId , .playerId ]
    //Team sorting
    static let randomPlayers: [Keys] = [.gameId, .savedDetails]
    static let setTeam: [Keys] = [.gameId, .teamOne, .teamTwo, .isPush]
    static let followUp: [Keys] = [.userId, .flag, .status]
    static let searchAll: [Keys] = [.pageNo]
    static let searchNewPlayer: [Keys] = [.pageNo,.search,.type]
    static let saveScoreCard: [Keys] = [.gameId,.teamAScore,.teamBScore]
    static let searchNewField: [Keys] = [.pageNo,.search,.type]
    static let searchNewGame: [Keys] = [.pageNo,.search,.type]
    static let searchNewTryout: [Keys] = [.pageNo,.search,.type]
    static let getPlay: [Keys] = [.pageNo,.type,.lat,.long,.tryoutType,.userId,.screen]
    static let getPlayUpcoming: [Keys] = [.pageNo,.type,.userId]
    static let getPlayerList: [Keys] = [.lat,.long,.pageNo,.city,.maxAge,.minAge,.minRatedBy,.maxRatedBy,.sortOrder]
    static let getPlayRequest: [Keys] = [.pageNo,.type,.status]
    static let getJoinList: [Keys] = [.gameId]
//    static let getFilterPlay: [Keys] = [.pageNo,.type,.lat,.long,.minPrice,.maxPrice,.minAge,.maxAge,.minDistance,.maxDistance,.paymentType,.gameType,.screen,.gender]
    static let getFilterPlay: [Keys] = [.pageNo,.type,.lat,.long,.minPrice,.maxPrice,.minDistance,.maxDistance,.paymentType,.screen,.date]
    static let getFilterPlayWithoutPaymentType: [Keys] = [.pageNo,.type,.lat,.long,.minPrice,.maxPrice,.minAge,.maxAge,.minDistance,.maxDistance,.gameType,.screen,.gender]
    static let getFilterPlayWithoutGameType: [Keys] = [.pageNo,.type,.lat,.long,.minPrice,.maxPrice,.minAge,.maxAge,.minDistance,.maxDistance,.paymentType,.screen,.gender]
    static let getFilterPlayWithoutGenderType: [Keys] = [.pageNo,.type,.lat,.long,.minPrice,.maxPrice,.minAge,.maxAge,.minDistance,.maxDistance,.gameType,.paymentType,.screen]
    static let getFilterPlayWithoutGamePaymentType: [Keys] = [.pageNo,.type,.lat,.long,.minPrice,.maxPrice,.minDistance,.maxDistance,.screen,.date]
    static let getFixturePlay: [Keys] = [.pageNo]
    static let getFixtureGameFilterPlay: [Keys] = [.pageNo,.type]
    static let getFixtureUpcomingFilterPlay: [Keys] = [.pageNo,.subType]
    static let getFixtureGameUpcomingFilterPlay: [Keys] = [.pageNo,.type,.subType]
    static let getFixturePlayNext: [Keys] = [.upcomingReceived,.upcomingWant]
    static let getFixturePlayNextGameFilterPlay: [Keys] = [.upcomingReceived,.upcomingWant,.type]
    static let getFixturePlayNextUpcomingFilterPlay: [Keys] = [.upcomingReceived,.upcomingWant,.subType]
    static let getFixturePlayNextGameUpcomingFilterPlay: [Keys] = [.upcomingReceived,.upcomingWant,.type,.subType]
    static let getFixturePlayNext1: [Keys] = [.upcomingReceived,.upcomingWant,.pastReceived,.pastWant]
    static let getFixturePlayNext1GameFilterPlay: [Keys] = [.upcomingReceived,.upcomingWant,.pastReceived,.pastWant,.type]
    static let getFixturePlayNext1UpcomingFilterPlay: [Keys] = [.upcomingReceived,.upcomingWant,.pastReceived,.pastWant,.subType]
    static let getFixturePlayNext1GameUpcomingFilterPlay: [Keys] = [.upcomingReceived,.upcomingWant,.pastReceived,.pastWant,.type,.subType]
    static let getFixturePlayNext2: [Keys] = [.pastReceived,.pastWant]
    static let getFixturePlayNext2GameFilterPlay: [Keys] = [.pastReceived,.pastWant,.type]
    static let getFixturePlayNext2UpcomingFilterPlay: [Keys] = [.pastReceived,.pastWant,.subType]
    static let getFixturePlayNext2GameUpcomingFilterPlay: [Keys] = [.pastReceived,.pastWant,.type,.subType]
    static let getFilterTryoutPlay: [Keys] = [.pageNo,.type,.lat,.long,.minAge,.maxAge,.minPrice,.maxPrice,.minDistance,.maxDistance,.paymentType]
    static let getFilterTryoutPlayWithoutPaymnetType: [Keys] = [.pageNo,.type,.lat,.long,.minAge,.maxAge,.minPrice,.maxPrice,.minDistance,.maxDistance]
    static let getFilterFieldPlay: [Keys] = [.pageNo,.type,.lat,.long,.minSize,.maxSize,.minPrice,.maxPrice,.minDistance,.maxDistance,.groundType]
    static let getFilterFieldPlayWithoutGround: [Keys] = [.pageNo,.type,.lat,.long,.minSize,.maxSize,.minPrice,.maxPrice,.minDistance,.maxDistance]
    static let getPlayField: [Keys] = [.pageNo,.type,.lat,.long]
    static let getPlayTryout: [Keys] = [.pageNo,.type,.lat,.long]
    static let searchByKeyAndroidV2 : [Keys] = [.search , .offset , .skip,.forChat]
    static let searchByKeyAndroidV2Pagination: [Keys] = [.type , .search , .offset , .skip,.forChat]
    static let topRankings:[Keys] = []
    static let filterTeamData:[Keys] = []
    static let deleteReply:[Keys] = [.feedId, .commentId, .replyId]
    static let groupChatAddList: [Keys] = [.flag, .pageNo]
    static let createGroupChat: [Keys] = [.groupName, .members]
    static let getGroupChat: [Keys] = [.date, .limit,.unRead]
    static let getGroupMessages: [Keys] = [.groupId, .messageId, .limit]
    static let getGroupDetails: [Keys] = [.groupId]
    static let getCodes: [Keys] = [.pageNo]
    static let getGameChatHistory: [Keys] = [.limit]
    static let redeemCode:[Keys] = [.name,.pin,.barcode,.type,.value,.expire,.referenceId,.coins]
    static let addGroupMember: [Keys] = [.groupId, .members,.deepLink]
    static let editGroupInfo: [Keys] = [.groupId]
    static let leftGroupMember: [Keys] = [.groupId, .name, .isDeleted]
    static let deleteChat: [Keys] = [.chatId]
    static let getGameDetailsGLive: [Keys] = [.gameId]
    static let getWithdrawStatus: [Keys] = [.gameId]
    static let attendance: [Keys] = [.gameId]
    static let upcomingLiveGames: [Keys] = [.lat, .lng, .limit, .skip]
    static let gamePlayersList: [Keys] = [.gameId]
    static let fetchGliveComments: [Keys] = [.gameId]
    static let currentLiveGames: [Keys] = [.lat , .lng]
    static let gLiveRatePlayer: [Keys] = [.playerId , .speed , .shooting , .dribbling , .passing , .stamina , .attitude , .gameId,.note]
    static let fetchGLiveFieldPrice: [Keys] = [.fieldId]
    static let paymentOfGLiveGame: [Keys] = [.gameId, .amountPaid, .transactionId]
    static let likeLiveBroadcastingGLiveGame: [Keys] = [.gameId]
    static let bookNextGameListing: [Keys] = [.fieldId, .limit, .skip]
    static let addEditPlayedTeam: [Keys] = [.teamId, .name, .to, .from, .delete, .present]
    static let getCurrency : [Keys] = []
    
    
    //getDashBoard
    static let getDashboard :[Keys] = [.playerId,.compare, .gameNoGraph, .avgGraph, .percentGraph, .timeGraph]
    
    //CitiesList
    static let getCitiesList :[Keys] = [.year, .type]
    
    static let getVideos :[Keys] = [.pageNo, .playerId,.featuredSkill,.featuredGoal,.successStory]

    static let getFilterRequests:[Keys] = [.gameId,.positionId]
    static let incFeedViewCount:[Keys] = [.feedId]
    static let guestLogin:[Keys] = [.imei,.deviceToken,.deviceType]
    static let changeEmail:[Keys] = [.email] 
    
    static let stcPayAcceptRequest:[Keys] = [.gameId,.playerId]
    static let stcPayWithdrawGame:[Keys] = [.gameId,.playerId,.remark,.status]
    
    static let academiesList: [Keys] = [.lat, .lng,.minDistance,.maxDistance,.minPrice,.maxPrice,.type,.cityId,.ageGroup,.fdl]
    
    static let academiesDetail: [Keys] = [._id,.lat, .lng]
    
  
    static let socialSignup:[Keys] = [.email,.countryCode,.mobileNo,.facebookId,.googleId,.appleId,.language,.deviceToken,.deviceType]
    
    static let getSuggestions:[Keys] = [.fullName]
    
    static let disableChat:[Keys] = [.gameId,.groupId,.status]
    static let getSuccessStories:[Keys] = [.pageNo]
    static let linkSTCMobile:[Keys] = [.countryCode,.mobileNo]
    static let syncContacts:[Keys] = [.removeContacts,.contacts]
    
    static let academyManage:[Keys] = [.registrationId,.transactionId,.price,.duration,.paymentMethod]
    static let getChallengeDetails:[Keys] = [.challengeId,.pageNo,.categoryId,.ageGroup,.categoryIds,.forPost,.cityId,.position]
    static let getChallengeCategories:[Keys] = [.challengeId,.forVote,.deviceId]
    static let getFeedForVote:[Keys] = [.challengeId,.categoryId,.pageNo,.forVote]
    static let voteForChallenge:[Keys] = [.challengeId,.categoryId,.feedId,.deviceId]
    static let getChallengeStats:[Keys] = [.challengeId]
    static let autoJoin:[Keys] = [.gameId,.amountPaid,.totalAmountPaid,.transactionId,.paymentMethod,.promoId,.discount,.receiptId]
    static let getAchievements:[Keys] = [.playerId]
    static let getAchievedPoints:[Keys] = [.pageNo,.playerId]
    static let updateShares: [Keys] = [.type]
    static let checkGameCriteria:[Keys] = [.gameId,.tryOut,.promoId]
    static let checkGameTeamCriteria:[Keys] = [.gameId,.tryOut,.promoId,.team]
    static let transactions:[Keys] = [.pageNo,.search,.type]
    
    static let getCards:[Keys] = []
    static let removeCard:[Keys] = [.madaToken,.visaToken]
    static let getQualifiedPlayers:[Keys] = [.pageNo,.position,.age,.city]
    static let getChallengeWinners:[Keys] = [.challengeId]
    static let gameAroundList:[Keys] = [._id]
    static let bdayWishList:[Keys] = [._id]
    
    static let validatePromo:[Keys] = [.code,.gameId]
    static let promoStat:[Keys] = [.promoId,.type]
    static let tryoutHistory:[Keys] = [.pageNo,.clubId,.fdl]
    static let tryoutHistoryList:[Keys] = [.pageNo,.clubId,.fdl]
    static let getActivityStatus:[Keys] = []
    static let surveySubmit:[Keys] = [.surveyId,.submits]
    static let dontShowSurvey:[Keys] = [.surveyId,.feedType]
    static let closeSurvey:[Keys] = [.surveyId]
    static let likedVideos:[Keys] = [.pageNo,.postId]
    static let adminDeletePost:[Keys] = [.postId,.creatorId,.creationDate,.reasonEn,.reasonAr]
    static let feedCancelReasons:[Keys] = []
    static let getCancelReasons:[Keys] = [.type]
    static let deleteAccount:[Keys] = [.reasonId,.reason,.otp]
    static let otpForDelete:[Keys] = []
    static let getFdlClubs:[Keys] = [.pageNo]
    static let getSupportAccount:[Keys] = [.camp]
    static let clickBroadcast:[Keys] = [.broadcastId]
    
    static let summerCampListing :[Keys] = [.pageNo,.type]
    static let searchSummerCampClub :[Keys] = [.pageNo,.search,.type]
    static let summerCampSideList :[Keys] = [.pageNo,.type,.clubId,.gender,.ageGroups,.minPrice,.maxPrice,.minDistance,.maxDistance,.sort]

    static let campDetails:[Keys] = [.campId,.lat,.long]
    static let campGallery:[Keys] = [.campId,.pageNo]
    static let campCoaches:[Keys] = [.campId,.pageNo]
    static let withdrawFromCamp:[Keys] = [.campId,.reason]
    static let myCamps:[Keys] = []
    static let appDefaultData:[Keys] = [.deviceId]
    static let votingPopup:[Keys] = []
    static let chatRooms:[Keys] = [.pageNo]
    static let chatRoomsUnRead:[Keys] = [.pageNo,.unRead]
    static let myCampSideList :[Keys] = [.pageNo,.type]
    static let campReport:[Keys] = [.reports]
    static let viewAd:[Keys] = [.adId]
    static let promos:[Keys] = []
    static let copyPromo:[Keys] = [.promoId,.forType]
    static let profilePopup:[Keys] = [.placement]
    static let getGameStatus:[Keys] = [.gameId]
    static let linkPackage:[Keys] = [.signedPayload,.name,.price,.currency,.offerIdentifier,.applicationUsername]
    static let profileVisits:[Keys] = [.pageNo,.date]
    static let changeFrame:[Keys] = [.frame]
    static let buyPackage:[Keys] = [.signedPayload]
    static let buyCoinPackage:[Keys] = [.signedPayload,.coins]
    static let clickBanner:[Keys] = []
    
    static let loginV2:[Keys] = [.countryCode , .mobileNo , .deviceToken , .deviceType,.email,.deviceId]
    static let verifyOtp:[Keys] = [.userId , .otp , .firebase,.forgot,.deviceToken,.deviceType,.language]
    static let resendOtp:[Keys] = [.userId , .countryCode , .mobileNo,.email]
    static let accountDetails:[Keys] = [.deviceType , .deviceToken , .userId,.gender,.userName,.fullName,.dob,.country,.city,.nationalityCountryCode,.password,.whatsappAgreed,.nationalityCode,.nationalityName,.socialPic,.idNo]
    static let loginWithPassword:[Keys] = [.countryCode,. mobileNo,.password,.deviceToken,.deviceType,.email]
    static let forgotPassword:[Keys] = [.countryCode,. mobileNo,.email]
    static let SetPassword:[Keys] = [.userId,. password]
    static let socialLoginSignup:[Keys] = [.googleId,. facebookId,.appleId,.mobileNo,.email,.countryCode,.deviceType,.deviceToken,.deviceId]
    static let addPositionAndSkills:[Keys] = [.speed,.shooting,.dribbling,.goalKeeping,.defense,.passing,.stamina,.attitude,.primary,.secondary,.avgRating]
    static let getChallengeList:[Keys] = [.type]
    static let blank:[Keys] = []
    static let biometricLogin:[Keys] = [.biometricId,.deviceToken,.deviceType]
    static let inviteList:[Keys] = [.gameId,.type]
    static let getReviewList:[Keys] = [.gameId]
    static let getRateList:[Keys] = [.gameId]
    static let ratePlayersV2:[Keys] = [.gameId,.players]
    static let getChallengeData : [Keys] = [.feedId,.page]
    static let voteChallenger : [Keys] = [.feedId,.challengerVote]
    static let quizSubmit : [Keys] = [.quizId,.answerId]
    static let quizData : [Keys] = [.quizId]
    static let likeComment : [Keys] = [.feedId,.commentId,.isComment,.replyId,.commentLike]
    static let clubHome : [Keys] = [.lat,.long]
    static let allClub : [Keys] = [.pageNo,.search]
    static let allClubChallenges : [Keys] = [.pageNo]
    static let getClubProfile : [Keys] = [.userId]
    static let getClubProfilePost: [Keys] = [.pageNo,.userId]
    static let getDiscoverVideos: [Keys] = [.pageNo,.best,.success]
    static let getSuccessStory: [Keys] = [.pageNo]
    static let getMatchesPredictions: [Keys] = [.round,.leagueId,.notification]
    static let getleagueClubTeams: [Keys] = [.leagueId]
    static let predictionLeagues: [Keys] = []
    static let getNotificationMatchePredict: [Keys] = [.pageNo,.leagueId]
    static let getSplLeaderboard: [Keys] = [.pageNo,.type,.subType,.round,.leagueId]
    static let getClubProfileTryouts: [Keys] = [.userId,.lat,.long]
    static let getClubProfileCamp: [Keys] = [.userId,.lat,.long,.pageNo,.campType]
    static let getClubProfileChallenge: [Keys] = [.userId,.lat,.long,.pageNo,.challengeType]
    static let getClubChallenge: [Keys] = [.userId,.lat,.long,.pageNo,.challengeType]
    static let getWinnerChallenge: [Keys] = [.pageNo]
    static let getClubChallengeDetail: [Keys] = [.pageNo,.challengeId,.screen,.deviceId]
    static let getClubSubChallenge: [Keys] = [.challengeId]
    static let clubChallengeVote: [Keys] = [.feedId,.challengeId,.deviceId]
    static let clubSetTeam: [Keys] = [._id,.leagueId]
    static let getCoinsHistory: [Keys] = [.pageNo]
    static let getGiftCategories: [Keys] = [.pageNo,.parentId]
    static let getGiftProduct: [Keys] = [.pageNo,.parentId]
    static let giftsOrderProduct: [Keys] = [.productId]
    static let getCoinsExpiry: [Keys] = [.pageNo]
    static let sendGifts: [Keys] = [.giftType,.playerId,.feedId,.challengerVote]
    static let joinGameWithCoins: [Keys] = [.gameId,.amountPaid,.totalAmountPaid,.coins,.promoId,.discount]
    static let getFilterData:[Keys] = []
    static let getCitiesFeedData:[Keys] = [.countryIds]
    static let checkFilterData:[Keys] = [.categoryIds,.ageGroups,.positionIds,.gender,.foot,.countryId,.cityIds,.nationalities]
    static let predictData:[Keys] = [.round,.match,.teamOne,.teamTwo,.leagueId]
}
 


public enum Model : String {

//Simulator
case simulator     = "simulator/sandbox",

//iPod
iPod1              = "iPod 1",
iPod2              = "iPod 2",
iPod3              = "iPod 3",
iPod4              = "iPod 4",
iPod5              = "iPod 5",
iPod6              = "iPod 6",
iPod7              = "iPod 7",

//iPad
iPad2              = "iPad 2",
iPad3              = "iPad 3",
iPad4              = "iPad 4",
iPadAir            = "iPad Air ",
iPadAir2           = "iPad Air 2",
iPadAir3           = "iPad Air 3",
iPadAir4           = "iPad Air 4",
iPadAir5           = "iPad Air 5",
iPad5              = "iPad 5", //iPad 2017
iPad6              = "iPad 6", //iPad 2018
iPad7              = "iPad 7", //iPad 2019
iPad8              = "iPad 8", //iPad 2020
iPad9              = "iPad 9", //iPad 2021
iPad10             = "iPad 10", //iPad 2022

//iPad Mini
iPadMini           = "iPad Mini",
iPadMini2          = "iPad Mini 2",
iPadMini3          = "iPad Mini 3",
iPadMini4          = "iPad Mini 4",
iPadMini5          = "iPad Mini 5",
iPadMini6          = "iPad Mini 6",

//iPad Pro
iPadPro9_7         = "iPad Pro 9.7\"",
iPadPro10_5        = "iPad Pro 10.5\"",
iPadPro11          = "iPad Pro 11\"",
iPadPro2_11        = "iPad Pro 11\" 2nd gen",
iPadPro3_11        = "iPad Pro 11\" 3rd gen",
iPadPro12_9        = "iPad Pro 12.9\"",
iPadPro2_12_9      = "iPad Pro 2 12.9\"",
iPadPro3_12_9      = "iPad Pro 3 12.9\"",
iPadPro4_12_9      = "iPad Pro 4 12.9\"",
iPadPro5_12_9      = "iPad Pro 5 12.9\"",

//iPhone
iPhone4            = "iPhone 4",
iPhone4S           = "iPhone 4S",
iPhone5            = "iPhone 5",
iPhone5S           = "iPhone 5S",
iPhone5C           = "iPhone 5C",
iPhone6            = "iPhone 6",
iPhone6Plus        = "iPhone 6 Plus",
iPhone6S           = "iPhone 6S",
iPhone6SPlus       = "iPhone 6S Plus",
iPhoneSE           = "iPhone SE",
iPhone7            = "iPhone 7",
iPhone7Plus        = "iPhone 7 Plus",
iPhone8            = "iPhone 8",
iPhone8Plus        = "iPhone 8 Plus",
iPhoneX            = "iPhone X",
iPhoneXS           = "iPhone XS",
iPhoneXSMax        = "iPhone XS Max",
iPhoneXR           = "iPhone XR",
iPhone11           = "iPhone 11",
iPhone11Pro        = "iPhone 11 Pro",
iPhone11ProMax     = "iPhone 11 Pro Max",
iPhoneSE2          = "iPhone SE 2nd gen",
iPhone12Mini       = "iPhone 12 Mini",
iPhone12           = "iPhone 12",
iPhone12Pro        = "iPhone 12 Pro",
iPhone12ProMax     = "iPhone 12 Pro Max",
iPhone13Mini       = "iPhone 13 Mini",
iPhone13           = "iPhone 13",
iPhone13Pro        = "iPhone 13 Pro",
iPhone13ProMax     = "iPhone 13 Pro Max",
iPhoneSE3          = "iPhone SE 3nd gen",
iPhone14           = "iPhone 14",
iPhone14Plus       = "iPhone 14 Plus",
iPhone14Pro        = "iPhone 14 Pro",
iPhone14ProMax     = "iPhone 14 Pro Max",
iPhone15           = "iPhone 15",
iPhone15Plus       = "iPhone 15 Plus",
iPhone15Pro        = "iPhone 15 Pro",
iPhone15ProMax     = "iPhone 15 Pro Max",
iPhone16Plus       = "iPhone 16 Plus",
iPhone16ProMax     = "iPhone 16 Pro Max",
     
// Apple Watch
AppleWatch1         = "Apple Watch 1gen",
AppleWatchS1        = "Apple Watch Series 1",
AppleWatchS2        = "Apple Watch Series 2",
AppleWatchS3        = "Apple Watch Series 3",
AppleWatchS4        = "Apple Watch Series 4",
AppleWatchS5        = "Apple Watch Series 5",
AppleWatchSE        = "Apple Watch Special Edition",
AppleWatchS6        = "Apple Watch Series 6",
AppleWatchS7        = "Apple Watch Series 7",

//Apple TV
AppleTV1           = "Apple TV 1gen",
AppleTV2           = "Apple TV 2gen",
AppleTV3           = "Apple TV 3gen",
AppleTV4           = "Apple TV 4gen",
AppleTV_4K         = "Apple TV 4K",
AppleTV2_4K        = "Apple TV 4K 2gen",
AppleTV3_4K        = "Apple TV 4K 3gen",

unrecognized       = "?unrecognized?"
}

// #-#-#-#-#-#-#-#-#-#-#-#-#
// MARK: UIDevice extensions
// #-#-#-#-#-#-#-#-#-#-#-#-#


class DeviceInfo {
    
    static func modelName() -> String {
        #if targetEnvironment(simulator)
        if let identifier = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] {
            return mapToDevice(identifier: identifier)
        }
        #else
        var systemInfo = utsname()
        uname(&systemInfo)
        let machineMirror = Mirror(reflecting: systemInfo.machine)
        let identifier = machineMirror.children.reduce("") { id, element in
            guard let value = element.value as? Int8, value != 0 else { return id }
            return id + String(UnicodeScalar(UInt8(value)))
        }
        return mapToDevice(identifier: identifier)
        #endif
        
        return "Unknown"
    }
    
    private static func mapToDevice(identifier: String) -> String {
        switch identifier {
        case "iPhone16,8", "iPhone16,2": return "iPhone 16 Pro Max"   // 👈 add all 16 Pro Max identifiers here
        case "iPhone15,4": return "iPhone 15 Pro Max"
        case "iPhone14,8": return "iPhone 14 Pro Max"
        case "iPhone13,4": return "iPhone 13 Pro Max"
        case "iPhone12,5": return "iPhone 11 Pro Max"
        case "iPhone11,6": return "iPhone XS Max"
        case "iPhone17,8": return "iPhone 17 Pro Max"
        case "iPhone17,7": return "iPhone 17 Pro"
        case "iPhone17,6": return "iPhone 17 Plus"
        case "iPhone17,5": return "iPhone 17"
        case "iPhone17,2": return "iPhone 16 Pro Max" // 👈 Your simulator’s actual ID
        default: return identifier
        }
    }
    
    /// Check if device is any “Pro Max” model
    static func isProMaxDevice() -> Bool {
        let name = modelName().lowercased()
        return name.contains("pro max")
    }
    
    /// Optional: get resolution
    static func screenResolution() -> CGSize {
        UIScreen.main.nativeBounds.size
    }
}




    public extension UIDevice {
    
    var type: Model {
        var systemInfo = utsname()
        uname(&systemInfo)
        let modelCode = withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                ptr in String.init(validatingUTF8: ptr)
            }
        }
    
        let modelMap : [String: Model] = [
    
            //Simulator
            "i386"      : .simulator,
            "x86_64"    : .simulator,
    
            //iPod
            "iPod1,1"   : .iPod1,
            "iPod2,1"   : .iPod2,
            "iPod3,1"   : .iPod3,
            "iPod4,1"   : .iPod4,
            "iPod5,1"   : .iPod5,
            "iPod7,1"   : .iPod6,
            "iPod9,1"   : .iPod7,
    
            //iPad
            "iPad2,1"   : .iPad2,
            "iPad2,2"   : .iPad2,
            "iPad2,3"   : .iPad2,
            "iPad2,4"   : .iPad2,
            "iPad3,1"   : .iPad3,
            "iPad3,2"   : .iPad3,
            "iPad3,3"   : .iPad3,
            "iPad3,4"   : .iPad4,
            "iPad3,5"   : .iPad4,
            "iPad3,6"   : .iPad4,
            "iPad6,11"  : .iPad5, //iPad 2017
            "iPad6,12"  : .iPad5,
            "iPad7,5"   : .iPad6, //iPad 2018
            "iPad7,6"   : .iPad6,
            "iPad7,11"  : .iPad7, //iPad 2019
            "iPad7,12"  : .iPad7,
            "iPad11,6"  : .iPad8, //iPad 2020
            "iPad11,7"  : .iPad8,
            "iPad12,1"  : .iPad9, //iPad 2021
            "iPad12,2"  : .iPad9,
            "iPad13,18" : .iPad10,
            "iPad13,19" : .iPad10,
    
            //iPad Mini
            "iPad2,5"   : .iPadMini,
            "iPad2,6"   : .iPadMini,
            "iPad2,7"   : .iPadMini,
            "iPad4,4"   : .iPadMini2,
            "iPad4,5"   : .iPadMini2,
            "iPad4,6"   : .iPadMini2,
            "iPad4,7"   : .iPadMini3,
            "iPad4,8"   : .iPadMini3,
            "iPad4,9"   : .iPadMini3,
            "iPad5,1"   : .iPadMini4,
            "iPad5,2"   : .iPadMini4,
            "iPad11,1"  : .iPadMini5,
            "iPad11,2"  : .iPadMini5,
            "iPad14,1"  : .iPadMini6,
            "iPad14,2"  : .iPadMini6,
    
            //iPad Pro
            "iPad6,3"   : .iPadPro9_7,
            "iPad6,4"   : .iPadPro9_7,
            "iPad7,3"   : .iPadPro10_5,
            "iPad7,4"   : .iPadPro10_5,
            "iPad6,7"   : .iPadPro12_9,
            "iPad6,8"   : .iPadPro12_9,
            "iPad7,1"   : .iPadPro2_12_9,
            "iPad7,2"   : .iPadPro2_12_9,
            "iPad8,1"   : .iPadPro11,
            "iPad8,2"   : .iPadPro11,
            "iPad8,3"   : .iPadPro11,
            "iPad8,4"   : .iPadPro11,
            "iPad8,9"   : .iPadPro2_11,
            "iPad8,10"  : .iPadPro2_11,
            "iPad13,4"  : .iPadPro3_11,
            "iPad13,5"  : .iPadPro3_11,
            "iPad13,6"  : .iPadPro3_11,
            "iPad13,7"  : .iPadPro3_11,
            "iPad8,5"   : .iPadPro3_12_9,
            "iPad8,6"   : .iPadPro3_12_9,
            "iPad8,7"   : .iPadPro3_12_9,
            "iPad8,8"   : .iPadPro3_12_9,
            "iPad8,11"  : .iPadPro4_12_9,
            "iPad8,12"  : .iPadPro4_12_9,
            "iPad13,8"  : .iPadPro5_12_9,
            "iPad13,9"  : .iPadPro5_12_9,
            "iPad13,10" : .iPadPro5_12_9,
            "iPad13,11" : .iPadPro5_12_9,
    
            //iPad Air
            "iPad4,1"   : .iPadAir,
            "iPad4,2"   : .iPadAir,
            "iPad4,3"   : .iPadAir,
            "iPad5,3"   : .iPadAir2,
            "iPad5,4"   : .iPadAir2,
            "iPad11,3"  : .iPadAir3,
            "iPad11,4"  : .iPadAir3,
            "iPad13,1"  : .iPadAir4,
            "iPad13,2"  : .iPadAir4,
            "iPad13,16" : .iPadAir5,
            "iPad13,17" : .iPadAir5,
    
            //iPhone
            "iPhone3,1" : .iPhone4,
            "iPhone3,2" : .iPhone4,
            "iPhone3,3" : .iPhone4,
            "iPhone4,1" : .iPhone4S,
            "iPhone5,1" : .iPhone5,
            "iPhone5,2" : .iPhone5,
            "iPhone5,3" : .iPhone5C,
            "iPhone5,4" : .iPhone5C,
            "iPhone6,1" : .iPhone5S,
            "iPhone6,2" : .iPhone5S,
            "iPhone7,1" : .iPhone6Plus,
            "iPhone7,2" : .iPhone6,
            "iPhone8,1" : .iPhone6S,
            "iPhone8,2" : .iPhone6SPlus,
            "iPhone8,4" : .iPhoneSE,
            "iPhone9,1" : .iPhone7,
            "iPhone9,3" : .iPhone7,
            "iPhone9,2" : .iPhone7Plus,
            "iPhone9,4" : .iPhone7Plus,
            "iPhone10,1" : .iPhone8,
            "iPhone10,4" : .iPhone8,
            "iPhone10,2" : .iPhone8Plus,
            "iPhone10,5" : .iPhone8Plus,
            "iPhone10,3" : .iPhoneX,
            "iPhone10,6" : .iPhoneX,
            "iPhone11,2" : .iPhoneXS,
            "iPhone11,4" : .iPhoneXSMax,
            "iPhone11,6" : .iPhoneXSMax,
            "iPhone11,8" : .iPhoneXR,
            "iPhone12,1" : .iPhone11,
            "iPhone12,3" : .iPhone11Pro,
            "iPhone12,5" : .iPhone11ProMax,
            "iPhone12,8" : .iPhoneSE2,
            "iPhone13,1" : .iPhone12Mini,
            "iPhone13,2" : .iPhone12,
            "iPhone13,3" : .iPhone12Pro,
            "iPhone13,4" : .iPhone12ProMax,
            "iPhone14,4" : .iPhone13Mini,
            "iPhone14,5" : .iPhone13,
            "iPhone14,2" : .iPhone13Pro,
            "iPhone14,3" : .iPhone13ProMax,
            "iPhone14,6" : .iPhoneSE3,
            "iPhone14,7" : .iPhone14,
            "iPhone14,8" : .iPhone14Plus,
            "iPhone15,2" : .iPhone14Pro,
            "iPhone15,3" : .iPhone14ProMax,
            "iPhone15,4" : .iPhone15,
            "iPhone15,5" : .iPhone15Plus,
            "iPhone16,1" : .iPhone15Pro,
            "iPhone16,2" : .iPhone15ProMax,
            "iPhone17,4" : .iPhone16Plus,
            "iPhone17,8" : .iPhone16ProMax,
            
            // Apple Watch
            "Watch1,1" : .AppleWatch1,
            "Watch1,2" : .AppleWatch1,
            "Watch2,6" : .AppleWatchS1,
            "Watch2,7" : .AppleWatchS1,
            "Watch2,3" : .AppleWatchS2,
            "Watch2,4" : .AppleWatchS2,
            "Watch3,1" : .AppleWatchS3,
            "Watch3,2" : .AppleWatchS3,
            "Watch3,3" : .AppleWatchS3,
            "Watch3,4" : .AppleWatchS3,
            "Watch4,1" : .AppleWatchS4,
            "Watch4,2" : .AppleWatchS4,
            "Watch4,3" : .AppleWatchS4,
            "Watch4,4" : .AppleWatchS4,
            "Watch5,1" : .AppleWatchS5,
            "Watch5,2" : .AppleWatchS5,
            "Watch5,3" : .AppleWatchS5,
            "Watch5,4" : .AppleWatchS5,
            "Watch5,9" : .AppleWatchSE,
            "Watch5,10" : .AppleWatchSE,
            "Watch5,11" : .AppleWatchSE,
            "Watch5,12" : .AppleWatchSE,
            "Watch6,1" : .AppleWatchS6,
            "Watch6,2" : .AppleWatchS6,
            "Watch6,3" : .AppleWatchS6,
            "Watch6,4" : .AppleWatchS6,
            "Watch6,6" : .AppleWatchS7,
            "Watch6,7" : .AppleWatchS7,
            "Watch6,8" : .AppleWatchS7,
            "Watch6,9" : .AppleWatchS7,
    
            //Apple TV
            "AppleTV1,1" : .AppleTV1,
            "AppleTV2,1" : .AppleTV2,
            "AppleTV3,1" : .AppleTV3,
            "AppleTV3,2" : .AppleTV3,
            "AppleTV5,3" : .AppleTV4,
            "AppleTV6,2" : .AppleTV_4K,
            "AppleTV11,1" : .AppleTV2_4K,
            "AppleTV14,1" : .AppleTV3_4K
        ]
    
        guard let mcode = modelCode, let map = String(validatingUTF8: mcode), let model = modelMap[map] else { return Model.unrecognized }
        if model == .simulator {
            if let simModelCode = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] {
                if let simMap = String(validatingUTF8: simModelCode), let simModel = modelMap[simMap] {
                    return simModel
                }
            }
        }
        return model
    }
}
