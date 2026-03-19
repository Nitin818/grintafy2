//
//  DiscoverPlayerEndPoint.swift
//  Grintafy
//
//  Created by OSX on 05/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import Foundation
import Alamofire


enum DiscoverPlayerEndPoint {
    case buyPackage(signedPayload:String?)
    case buyCoinPackage(signedPayload:String?,coins:Int?)
    
    case discoverPlayer (pageNo :Int? , lat : Double? , lng : Double? , type : String? , minAge : Int? , maxAge : Int?, minRating : Double?, maxRating : Double? , minRatingNumber : Int?, maxRatingNumber : Int? , minGameNumber : Int? , maxGameNumber : Int?, minGoals : Int?, maxGoals : Int? , minAssists : Int?, maxAssists : Int? , primaryPosition : String?, secondaryPosition : String? , cityId : String?)
    case discoverPlayerV3 (pageNo :Int? , lat : Double? , lng : Double? , type : String? , minAge : Int? , maxAge : Int?, minRating : Double?, maxRating : Double? , minRatingNumber : Int?, maxRatingNumber : Int? , minGameNumber : Int? , maxGameNumber : Int?, minGoals : Int?, maxGoals : Int? , minAssists : Int?, maxAssists : Int? , primaryPosition : String?, secondaryPosition : String? , cityId : String?, isMap: Bool)
    case selectGameToInvite(offset : String? , playerId :String?)
    case getAllCites
    case discoverHome(offset : String?, lat : Double?, lng : Double?)
    case discoverHomeV2(offset : String?, lat : Double?, lng : Double?,noPromo:Bool?)
    case discoverNewTabV2(pageNo:Int?, lat : Double?, long : Double?,deviceId:String?)
    case dailyStreaxV2
    case discoverHomeV5(offset : String?, lat : Double?, lng : Double?,noPromo:Bool?,pageNo:Int?,page:Any?)
    case appDefaultData(deviceId:String?)
    case votingPopup
    case chatRooms(pageNo:Int?,unRead:Bool?)
    case getChallengeDetails(challengeId:String?,pageNo:Int?,categoryId:String?,ageGroup:Any?,categoryIds:Any?,forPost:Bool?,cityId:String?,position:Any?)
    case getChallengeCategories(challengeId:String?,forVote:Bool?,deviceId:String?)
    case getFeedForVote(challengeId:String?,categoryId:String?,pageNo:Int?,forVote:Bool?)
    case voteForChallenge(challengeId:String?,categoryId:String?,feedId:String?,deviceId:String?)
    case getChallengeStats(challengeId:String?)
    case fdlStats
    case checkGameCriteria(gameId:String?,tryout:Bool?,promoId:String?,team:String?)
    
    case getQualifiedPlayers(pageNo:Int?,position:Any?,age:Any?,city:String?)
    case getChallengeWinners(challengeId:String?)
    case validatePromo(code:String?,gameId:String?)
    case promoStat(promoId:String?,type:String?)
    case getActivityStatus
    case surveySubmit(surveyId:String?,submits:String?)
    case dontShowSurvey(surveyId:String?,feedType:String?)
    case closeSurvey(surveyId:String?)
    case deleteAccount(reasonId:String?,reason:String?,otp:String?)
    case otpForDelete
    case getFdlClubs(pageNo:Int?)
    case getSupportAccount(camp:Bool?)
    
    case summerCampListing(pageNo:Int?,type:String?)
    case searchSummerCampClub(pageNo:Int?,search:String?,type:String?)
    case summerCampSideList(pageNo:Int?,type:String?,clubId:String?,gender:String?,ageGroups:Any?,minPrice:Double?,maxPrice:Double?,minDistance:Double?,maxDistance:Double?,sort:String?)
    case campDetails(campId:String?,lat : Double? , lng : Double?)
    case campGallery(campId:String?,pageNo:Int?)
    case campCoaches(campId:String?,pageNo:Int?)
    case withdrawFromCamp(campId:String?,reason:String?)
    case myCamps
    case myCampSideList(pageNo:Int?,type:String?)
    case campReport(reports:Any?)
    case viewAd(adId:String?)
    case promos
    case copyPromo(promoId:String?,forType:String?)
    case profilePopup(placement:String?)
    case changeFrame(frame:String?)
    case clickBanner
    case getChallengeList(type:String?)
    case quizSubmit(quizId:String?,answerId:String?)
    case quizData(quizId:String?)
    case likeComments(feedId:String?,commentId:String?,isComment:Bool?,replyId:String?,commenLike:String?)
}

extension DiscoverPlayerEndPoint : Router {
    
    var route : String  {
        
        switch self {
        
        case .getChallengeList: return APIConstants.getChallengeList
        case .clickBanner: return APIConstants.clickBanner
        case .changeFrame: return APIConstants.changeFrame
        case .profilePopup: return APIConstants.profilePopup
        case .copyPromo: return APIConstants.copyPromo
        case .viewAd: return APIConstants.viewAd
        case .campReport: return APIConstants.campReport
        case .myCampSideList: return APIConstants.myCampSideList
        case .myCamps: return APIConstants.myCamps
        case .withdrawFromCamp: return APIConstants.withdrawFromCamp
        case .summerCampListing: return APIConstants.summerCampListing
        case .summerCampSideList: return APIConstants.summerCampSideList
        case .searchSummerCampClub: return APIConstants.searchSummerCampClub
        case .fdlStats: return APIConstants.fdlStats
        case .getSupportAccount: return APIConstants.getSupportAccount
        case .getFdlClubs(_): return APIConstants.getFdlClubs
        case .discoverHomeV5(_): return APIConstants.discoverHomeV5
        case .appDefaultData: return APIConstants.appDefaultData
        case .votingPopup: return APIConstants.votingPopup
        case .chatRooms(_): return APIConstants.chatRooms
        case .closeSurvey(_): return APIConstants.closeSurvey
        case .dontShowSurvey(_): return APIConstants.dontShowSurvey
        case .surveySubmit(_): return APIConstants.surveySubmit
        case .promoStat(_) :return APIConstants.promoStat
        case .discoverPlayer(_) :return APIConstants.discoverPlayerV3
        case .discoverPlayerV3(_) :return APIConstants.discoverPlayerV3
        case .selectGameToInvite(_): return APIConstants.selectGameToInvite
        case .getAllCites: return APIConstants.getAllCites
        case .discoverHome: return APIConstants.discoverHome
        case .discoverHomeV2: return APIConstants.discoverHomeV2
        case .discoverNewTabV2: return APIConstants.discoverNewTabV2
        case .dailyStreaxV2: return APIConstants.dailyStreaxV2
        case .getChallengeDetails : return APIConstants.getChallengeDetails
        case .getChallengeCategories: return APIConstants.getChallengeCategories
        case .getFeedForVote: return APIConstants.getFeedForVote
        case .voteForChallenge: return APIConstants.voteForChallenge
        case .getChallengeStats: return APIConstants.getChallengeStats
        case .checkGameCriteria(gameId: _, tryout: _, _ ,_):
            return APIConstants.checkGameCriteria
            
        case .getQualifiedPlayers:
            return APIConstants.getQualifiedPlayers
            
        case .getChallengeWinners: return APIConstants.getChallengeWinners
        case .validatePromo: return APIConstants.validatePromo
        case .getActivityStatus: return APIConstants.getActivityStatus
        case .campDetails(campId: _):
            return APIConstants.campDetails
        case .campCoaches:
            return APIConstants.campCoaches
        case .campGallery:
            return APIConstants.campGallery
        case .deleteAccount:
            return APIConstants.deleteAccount
        case .otpForDelete:
            return APIConstants.otpForDelete
        case .buyPackage:
            return APIConstants.buyPackage
        case .buyCoinPackage:
            return APIConstants.buyPackage
        case .promos:
            return APIConstants.promos
        case .quizSubmit:
            return APIConstants.quizSubmit
        case .quizData:
            return APIConstants.quizData
        case .likeComments:
            return APIConstants.likeComments
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
         
        case .clickBanner:
            return Parameters.clickBanner.map(values: [])
            
        case .copyPromo(let promoId,let forType):
            return Parameters.copyPromo.map(values:[promoId,forType])

        case .promos:
            return [:]
            
        case .viewAd(let adId):
            return Parameters.viewAd.map(values:[adId])
            
        case .campReport(let reports):
            return Parameters.campReport.map(values:[reports])
            
        case .myCampSideList(let pageNo,let type):
            return Parameters.myCampSideList.map(values:[pageNo,type])
            
        case .withdrawFromCamp(let campId, let reason):
            return Parameters.withdrawFromCamp.map(values: [campId,reason])
            
        case .getSupportAccount(let camp):
            return Parameters.getSupportAccount.map(values: [camp == nil ? nil : ^camp ? "true" : "false"])
            
        case .getFdlClubs(let pageNo):
            return Parameters.getFdlClubs.map(values: [pageNo])
            
        case .discoverHomeV5(let offset,let lat,let lng,let noPromo,let pageNo,let page):
            return Parameters.discoverHomeV5.map(values: [offset,lat,lng,/noPromo ? "true" : "false",pageNo,page])
            
        case .appDefaultData(let deviceId):
            return Parameters.appDefaultData.map(values: [deviceId])
            
        case .votingPopup:
            return [:]
            
        case .chatRooms(let pageNo, let unRead):
            if unRead == false{
                return Parameters.chatRooms.map(values: [pageNo])
            }
            return Parameters.chatRoomsUnRead.map(values: [pageNo,/unRead ? "true" : "false"])
            
        case .closeSurvey(let surveyId):
            return Parameters.closeSurvey.map(values: [surveyId])
            
        case .dontShowSurvey(let surveyId,let feedType):
            return Parameters.dontShowSurvey.map(values: [surveyId,feedType])

        case .surveySubmit(let surveyId,let submits):
            return Parameters.surveySubmit.map(values: [surveyId,submits])
            
        case .getActivityStatus:
            return [:]
            
        case .discoverPlayer (let pageNo, let lat ,let lng , let type , let minAge  ,let maxAge ,let minRating ,let maxRating , let minRatingNumber ,let maxRatingNumber  ,let minGameNumber  ,let maxGameNumber ,let minGoals ,let maxGoals ,let minAssists , let maxAssists ,let primaryPosition ,let secondaryPosition ,let cityId ) :
            return Parameters.discoverPlayer.map(values: [pageNo , lat , lng , type , minAge  , maxAge , minRating , maxRating , minRatingNumber , maxRatingNumber  , minGameNumber  , maxGameNumber , minGoals , maxGoals , minAssists , maxAssists , primaryPosition , secondaryPosition , cityId])
        case .discoverPlayerV3 (let pageNo, let lat ,let lng , let type , let minAge  ,let maxAge ,let minRating ,let maxRating , let minRatingNumber ,let maxRatingNumber  ,let minGameNumber  ,let maxGameNumber ,let minGoals ,let maxGoals ,let minAssists , let maxAssists ,let primaryPosition ,let secondaryPosition ,let cityId, let isMap) :
            var dict: OptionalDictionary = Parameters.discoverPlayer.map(values: [pageNo , lat , lng , type , minAge  , maxAge , minRating , maxRating , minRatingNumber , maxRatingNumber  , minGameNumber  , maxGameNumber , minGoals , maxGoals , minAssists , maxAssists , primaryPosition , secondaryPosition , cityId])
            dict?["map"] = isMap ? "true" : "false"
            return dict
            
        case .selectGameToInvite(let offset , let playerId):
            return Parameters.selectGameToInvite.map(values: [offset , playerId ])
            
        case .getAllCites:
            return nil
            
        case .discoverHome(let offset, let lat, let lng):
            return Parameters.discoverHome.map(values: [offset, lat, lng])
        case .discoverHomeV2(let offset, let lat, let lng,let noPromo):
            return Parameters.discoverHomeV2.map(values: [offset, lat, lng,/noPromo ? "true" : "false"])
        case .discoverNewTabV2(let pageNo, let lat, let long,let deviceId):
            return Parameters.discoverNewTabV2.map(values: [pageNo, lat, long, deviceId])
        case .dailyStreaxV2:
            return [:]
        case .getChallengeDetails(let challengeId,let pageNo,let categoryId,let ageGroup,let categoryIds,let forPost,let cityId,let position):
            return Parameters.getChallengeDetails.map(values: [challengeId , pageNo,categoryId,ageGroup,categoryIds,/forPost ? "true" : "false",cityId,position])
            
        case .getChallengeCategories(let challengeId,let forVote,let deviceId):
            return Parameters.getChallengeCategories.map(values: [challengeId, /forVote ? "true" : "false",deviceId])
            
        case .getFeedForVote(let challengeId,let categoryId,let pageNo,let forVote):
            return Parameters.getFeedForVote.map(values: [challengeId, categoryId, pageNo,/forVote ? "true" : "false"])
            
        case .voteForChallenge(let challengeId,let categoryId,let feedId,let deviceId):
            return Parameters.voteForChallenge.map(values: [challengeId, categoryId, feedId,deviceId])
            
        case .getChallengeStats(challengeId: let challengeId):
            return Parameters.getChallengeStats.map(values: [challengeId])
            
        case .fdlStats:
            return [:]
            
        case .checkGameCriteria(gameId: let gameId, tryout: let tryout,let promoId,let team):
            if team == ""{
                return Parameters.checkGameCriteria.map(values: [gameId,/tryout ? "true" : "false",promoId])
            }
            
            return Parameters.checkGameTeamCriteria.map(values: [gameId,/tryout ? "true" : "false",promoId,team])
            
        case .getQualifiedPlayers(let pageNo,let position,let age,let city):
            return Parameters.getQualifiedPlayers.map(values: [pageNo,position,age,city])
            
        case .getChallengeWinners(let challengeId):
            return Parameters.getChallengeWinners.map(values: [challengeId])
            
        case .validatePromo(let code,let gameId):
            return Parameters.validatePromo.map(values: [code,gameId])
            
        case .promoStat(let promoId,let type):
            return Parameters.promoStat.map(values: [promoId,type])
            
        case .deleteAccount(let reasonId,let reason,let otp):
            return Parameters.deleteAccount.map(values: [reasonId,reason,otp])
        case .otpForDelete:
            return [:]
        case .summerCampListing(pageNo: let pageNo, type: let type):
            return Parameters.summerCampListing.map(values: [pageNo,type])
        case .campDetails(let campId, let lat, let lng):
            return Parameters.campDetails.map(values: [campId, lat, lng])
            
        case .campCoaches(let campId,let pageNo):
            return Parameters.campCoaches.map(values: [campId,pageNo])
            
        case .campGallery(let campId,let pageNo):
            return Parameters.campGallery.map(values: [campId,pageNo])

            
        case .searchSummerCampClub(let pageNo,let search,let type):
            return Parameters.searchSummerCampClub.map(values: [pageNo, search,type])

        case .summerCampSideList(pageNo: let pageNo, type: let type, clubId: let clubId, gender: let gender, ageGroups: let ageGroups, minPrice: let minPrice, maxPrice: let maxPrice, minDistance: let minDistance, maxDistance: let maxDistance,let sort):
            return Parameters.summerCampSideList.map(values: [pageNo, type,clubId,gender,ageGroups,minPrice,maxPrice,minDistance,maxDistance,sort])
            
        case .myCamps:
            return [:]
        case .profilePopup(placement: let placement):
            return Parameters.profilePopup.map(values: [placement])
        case .changeFrame(frame: let frame):
            return Parameters.changeFrame.map(values: [frame])
        case .buyPackage(signedPayload: let signedPayload):
            return Parameters.buyPackage.map(values: [signedPayload])
            
        case .buyCoinPackage(signedPayload: let signedPayload, let coins):
            return Parameters.buyCoinPackage.map(values: [signedPayload,coins])
        case .getChallengeList(let type):
            return Parameters.getChallengeList.map(values: [type])
        case .quizSubmit(let quizid, let answerId):
            return Parameters.quizSubmit.map(values: [quizid,answerId])
        case .quizData(let quizid):
            return Parameters.quizData.map(values: [quizid])
        case .likeComments(feedId: let feedId, commentId: let commentId, isComment: let isComment, replyId: let replyId, commenLike: let commentLike):
            return Parameters.likeComment.map(values: [feedId,commentId,/isComment ? "true" : "false",replyId,commentLike])
        }

    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
            
        case .discoverPlayer(_), .selectGameToInvite(_), .getAllCites, .discoverHome(_), .discoverHomeV2(_),.discoverNewTabV2(_),.dailyStreaxV2, .discoverPlayerV3(_),.getChallengeDetails(_),.getChallengeCategories(_),.getFeedForVote(_),.getChallengeStats(_),.checkGameCriteria(_),.getQualifiedPlayers(_),.getChallengeWinners(_),.validatePromo(_),.getActivityStatus,.discoverHomeV5(_),.getFdlClubs(_),.getSupportAccount,.fdlStats,.summerCampListing(_),.summerCampSideList(_),.searchSummerCampClub(_),.campGallery(_),.campCoaches(_),.campDetails(_),.myCamps,.myCampSideList(_),.promos,.profilePopup(_),.getChallengeList(_),.appDefaultData(_),.votingPopup, .chatRooms(_),.quizData(_):
            return .get
            
        case .voteForChallenge,.deleteAccount,.campReport,.copyPromo,.changeFrame:
            return .put
            
        default:
            return .post
        }
    }
    
    var baseURL: String{
        return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
    }
    

    var header : [String: String] {
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
    }
}
