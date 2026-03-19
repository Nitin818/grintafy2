//
//  GameEndPoint.swift
//  Grintafy
//
//  Created by Sierra 4 on 31/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import Alamofire

enum GameEndPoint {
    
    case getRateList(gameId:String?)
    
    case getReviewList(gameId:String?)
    
    case getGameStatus(gameId:String?)
    
    case disableChat(gameId:String?,groupId:String?,status:String?)
    
    case getMatchType
    
    case createPickupGames(title : String? , date : String? , time : String? , lat : Double? , lng : Double? , address : String? , fieldId : String? , isPrivate : String? , description : String? , price : String? , minAge : Double? , maxAge : Double? , fieldType : String? , matchType : String? , playersNeeded : String? , position : String? ,coverPic : String? , duration : String? , _id : String? , offset : String?, standByEnabled: Bool?, currencyId: String?, showContact:String?,paymentType:String?,enableGLive:String?,disableGLive:Bool?,settings:String?,pinned:Bool?,premium:Bool?,fieldSize:String?,gameType:String?,captainVsCaptain:String?)
    
    case getPreviousGameData
    
    case getNoNearbyPush
    
    case postNoNearbyPush(noNearbyPush: Bool)
    
    case getMyBookings(pageNo : Double? ,offset : String?)
    
    case listToInviteUsers(gameId : String?)
    case inviteList(gameId : String?,type:String?)

    
    case searchToInvite(search : String? , gameId : String?, pageNo: Int?)
    
    case invitePlayer( gameId : String? , playerId : Any?, isForAll: Bool, captain:Bool)
    
    case unInviteAll( gameId:String? , playerId:Any?)
    
    case myGames(offset : String?)
    
    case getPeopleInGame(gameId : String?)
    case getPeopleInSTCGame(gameId : String?)
    
//    case getGameDetails (gameId : String? , gameType : String? , isCreator : String? , timeZone : String? )
    case getGameDetails (gameId : String? , timeZone : String? )
    
    case getWithdrawStatus (gameId : String?)
    
    case attendance (gameId : String?)
    
    case getGameJoinedDetails (gameId : String? , type : String? , ids : Any? )
    
    case myGameCalender (type : String? , month : String? , year: Double?)
    
    case getGamesOnDate (date : String? , time : String? , type: String? ,offset : String?)
    
    case getGamesOnDate1 (type : String? , date : String?)
    
    case requestToJoinGame (gameId : String?,tryout:Bool?,promoId:String?)
    
    case requestToJoinCaptainGame (gameId : String?,tryout:Bool?,promoId:String?,team:String?)
    
    case getPeopleToRate (gameId : String?)
    
    case ratePlayersV2 (players:Any?, gameId:String?)
    
    case ratePlayers (playerId : String? , speed : String? , shooting : String? , dribbling : String? , passing : String? , stamina : String?, attitude : String? , gameId : String?, defense : String? , goalKeeping : String?,note:String?)
    
    case rateFields (groundId : String? , rating : String? , review : String? , gameId : String?)
    
    case cancelEvent (gameId : String?,reason:String?)
    
    case acceptRejectInvitation (gameId : String? , playerId: String? , isAccepted : String?, remark: String?,amountPaid:Double?,totalAmountPaid:Double?,transactionId:String?,stcPayNo:String?,paymentMethod:String?,tryOut:Bool?,promoId:String?,discount:Double?,team:String?)
    
    case discoverGame(minPrice: Double?,
        maxPrice: Double?,
        minAge: Double? , maxAge : Double?,
        minDistance: Double?,
        maxDistance: Double?,
        gameDate: String?,
        matchType: Any?,
        type: String?,
        pageNo: Double?,
        gameType: String?,
        offset: String?,
        lat: Double?,
        lng: Double?,
                      glive: Bool, screen: String?,tryOut:Bool,paymentType:String?,noPromo:Bool?,fdl:Bool?,pinned:Bool?)
    
    case discoverAllGames(minPrice: Double?,
        maxPrice: Double?,
        minAge: Double? , maxAge : Double?,
        minDistance: Double?,
        maxDistance: Double?,
        gameDate: String?,
        matchType: Any?,
        type: String?,
        pageNo: Double?,
        gameType: String?,
        offset: String?,
        lat: Double?,
        lng: Double?,
                          glive: Bool,tryOut:Bool,paymentType:String?,noPromo:Bool?,fdl:Bool?,pinned:Bool?)
    
    
    case ratingByIndividual(ratingId : String?)
    
    case blockPlayer(playerId : String? , isBlock : String?)
    
    case getBlockedPlayers
    
    case joinAsStandBy(gameId : String? , isJoin : String?, remark: String?)
    
    case withdrawGame(gameId : String? , playerId: String?, remark: String?)
    
    case joinGameFromStandBy(gameId : String? , isJoin : String?, remark: String?)
    
    case standByExit (gameId : String?, playerId: String?, remark: String?)
    
    case userInGameStatus(gameId : String? , offset : String?)
    
    case getBroadcastList(gameId : String? , pageNo : Double?)
    
    case broadcastGame(gameId : String? , title : String? , desc : String?,paymentPending:Bool?)
    
    case deleteBroadcast(gameId : String? , broadCastId : String?)
    
    case manOfTheMatchListing (gameId : String? , createdBy : String?)
    
    case manOfTheMatchVoting (gameId : String? , playerId : String? , createdBy : String? , gameOwner : String?)
    
    case getMyGamesDataV2(offset : String?,tryOut:Bool?)
    
    case getGameListingV2(offset : String, type: String, pageNo: Double,tryOut:Bool?)
    
    case gameVotes(gameId : String?)
    
    case removePlayer(gameId : String, playerId: String)
    
    case randomPlayers(gameId : String, savedDetails: String)
    
    case saveSortedTeam(gameId : String, teamOne: Any, teamTwo: Any, isPush: String)
    
    case getNoShowList(gameId : String)
    
    case markAsNoShow(gameId: String, playerIds: String)
    
    case markPlayers(gameId: String, playerIds: String,status: String)

    case selectCaptains(gameId: String, playerIds: String)
    
    case topRankings(cityId: String?, ageGroup: String?, totmDate: String?, totwDate: String?)
    
    case getTOTWdates(month: Int)
    
    case filterTeamData(cityId: String?, ageGroup: String?, totmDate: String?, totwDate: String?, _id: String?)
    
    case myChatGroups(pageNo: Int)
    
    case listInviteNearBy(gameId: String?, distance: CGFloat, sendInviteToo: Bool)
    
    case sendInviteToGroups(gameLink: String?, groupIds: Any?,gameId:String?)
    
    case sendTeamFormation(gameId: String?, formationOne:AnyObject?, formationTwo:AnyObject?, isPush: String, centerX:Int, centerY:Int)
    
    case getTeamFormation(gameId: String?)
    
    case giveOrganiserRating(stars : Double?, ratedTo:String?, review:String?, gameId:String?,quality:String?,commitment:String?,attitude:String?,cooperative:String?,punctuality:String?)
    
    case getUpcomingGamesFromProfileStats(playerId : String?)
    
    case getMyOrganizerRating(playerId: String?, skip:Int?, limit:Int? )
    
    case getIndividualOrgRating(id:String?)
    
    case getTopRanking(cityId:String?, year:Double?, pageNo:Double?, type:String?)
    
    case removeJoinedPlayers(gameId:String?, playerId:Any?)
    
    case removeJoinedPendingPaymentPlayers(gameId:String?, playerId:Any?)
    
    case removeStandByPlayers(gameId:String?,playerId:Any?)
    
    case rejectRequests(gameId:String?,playerId:Any?)
    
    case acceptRequests(gameId:String?, playerId:Any?)
    
    case getFilterRequests(gameId:String?,positionId:String?)
    
    case stcPayAcceptRequest(gameId:String?,playerId:String?)
    case stcPayWithdrawGame(gameId:String?,playerId:String?,remark:String?,status:String?)
    case stcPayacceptMultipleRequest(gameId:String?, playerId:Any?)
    case getCancelReasons(type:String?)
    case autoJoin(gameId:String?,amountPaid:Double?,totalAmountPaid:Double?,transactionId:String?,paymentMethod:String?,promoId:String?,discount:Double?,receiptId:String?)
    case tryoutHistory(pageNo:Int?,clubId:String?,fdl:Bool?)
    case tryoutHistoryList(pageNo:Int?,clubId:String?,fdl:Bool?)
    case feedCancelReasons
    case joinGameWithCoins(gameId:String?,amountPaid:Double?,totalAmountPaid:Double?,coins:Double?,promoId:String?,discount:Double?)
    
}

extension GameEndPoint : Router {
    
    var route : String  {
        
        switch self {
           
        case .getReviewList(_):
            return APIConstants.getReviewList
            
        case .getGameStatus(_):
            return APIConstants.getGameStatus
            
        case .feedCancelReasons:
            return APIConstants.feedCancelReasons
            
        case .tryoutHistoryList(_):
            return APIConstants.tryoutHistoryList
            
        case .tryoutHistory(_):
            return APIConstants.tryoutHistory
            
        case .disableChat(_):
            return APIConstants.disableChat
        
        case .stcPayacceptMultipleRequest(_):
            return APIConstants.stcPayacceptMultipleRequest
        case .getFilterRequests(_):
            return APIConstants.getFilterRequests
            
        case .getMatchType  : return APIConstants.getMatchType
        case .getMyBookings(_) : return APIConstants.getMyBookings
            
        case .createPickupGames(_) : return APIConstants.createPickupGames
        case .getPreviousGameData : return APIConstants.getPrevoiusGame
        case .getNoNearbyPush : return APIConstants.noNearbyPush

        case .listToInviteUsers(_) : return APIConstants.listToInviteUsers
            
        case .searchToInvite(_) : return APIConstants.searchToInvite
        case .invitePlayer(_,_, let isForAll,_)   : return isForAll ? APIConstants.inviteToAll : APIConstants.invitePlayer
        case .unInviteAll(_,_):
            return APIConstants.unInviteAll
            
        case .removeJoinedPlayers:
            return APIConstants.removeJoinedPlayers
            
        case .removeJoinedPendingPaymentPlayers:
            return APIConstants.removeJoinedPendingPaymentPlayers
        
        case .removeStandByPlayers: return APIConstants.removeStandByPlayers
            
        case .rejectRequests: return APIConstants.rejectRequests
            
        case .getPeopleInGame(_): return APIConstants.getPeopleInGame
        case .getGameDetails (_): return APIConstants.getGameDetails
        case .getWithdrawStatus (_): return APIConstants.getWithdrawStatus
        case .attendance (_): return APIConstants.attendance
        case .getGameJoinedDetails (_): return APIConstants.getGameJoinedDetails
        case .myGameCalender (_): return APIConstants.myGameCalender
        case .getGamesOnDate (_): return APIConstants.getGamesOnDate
        case .getGamesOnDate1 (_): return APIConstants.getGamesOnDate1
        case .removePlayer (_): return APIConstants.removePlayer
        case .acceptRequests: return APIConstants.acceptRequests
            
        case .myGames(_) : return APIConstants.myGames
            
            
        case .getPeopleToRate (_) : return APIConstants.getPeopleToRate
        case .requestToJoinGame(_): return APIConstants.requestToJoinGame
        case .requestToJoinCaptainGame(_): return APIConstants.requestToJoinCaptainGame

            
        case .ratePlayers (_): return APIConstants.ratePlayers
        case .rateFields  (_): return APIConstants.rateFields
        case .cancelEvent (_): return APIConstants.cancelEvent
            
        case .acceptRejectInvitation (_): return APIConstants.acceptRejectInvitation
            
        case .discoverGame (_),.discoverAllGames: return APIConstants.discoverGame
        case .ratingByIndividual(_): return APIConstants.ratingByIndividual
            
        case .blockPlayer(_): return APIConstants.blockPlayer
        case .getBlockedPlayers: return APIConstants.getBlockedPlayers
            
        case .joinAsStandBy(_) : return APIConstants.joinAsStandBy
        case .withdrawGame(_): return APIConstants.withdrawGame
        case .joinGameFromStandBy(_): return APIConstants.joinGameFromStandBy
            
        case .standByExit(_): return APIConstants.standByExit
        case .userInGameStatus(_) : return APIConstants.userInGameStatus
            
            
        case .getBroadcastList(_): return APIConstants.getBroadcastList
            
        case .broadcastGame(_): return APIConstants.broadcastGame
        case .deleteBroadcast(_): return APIConstants.deleteBroadcast
            
        case .manOfTheMatchListing(_): return APIConstants.manOfTheMatchListing
        case .manOfTheMatchVoting(_): return APIConstants.manOfTheMatchVoting
        case .getMyGamesDataV2(_): return APIConstants.myGamesV2
        case .gameVotes(_): return APIConstants.gameVotes
        case .getGameListingV2(_): return APIConstants.myGameListingsV2
        case .randomPlayers(_): return APIConstants.randomPlayers
        case .saveSortedTeam(_): return APIConstants.setTeam
        case .getNoShowList(_): return APIConstants.noShowList
        case .markAsNoShow(_): return APIConstants.noShowGame
        case .markPlayers(_): return APIConstants.markPlayers
        case .selectCaptains(_): return APIConstants.selectCaptains
        case .topRankings(_): return APIConstants.topRankings
        case .getTOTWdates(_): return APIConstants.getTOTWdates
        case .filterTeamData(_): return APIConstants.filterTeamData
        case .myChatGroups(_): return APIConstants.myChatGroups
        case .listInviteNearBy(_): return APIConstants.nearByInviteGame
        case .postNoNearbyPush(_): return APIConstants.noNearbyPush
        case .sendInviteToGroups: return APIConstants.sendInviteToGroups
        case .sendTeamFormation(_): return APIConstants.setTeamformation
        case .getTeamFormation(_): return APIConstants.getTeamformation
        case .giveOrganiserRating(_) : return APIConstants.giveOrganiserRating
        case .getUpcomingGamesFromProfileStats(_): return APIConstants.getUpcomingFromStats
        case .getMyOrganizerRating(_) : return APIConstants.getmyOrganiserRating
        case .getIndividualOrgRating: return APIConstants.getIndividualOrgRating
        case .getTopRanking(_): return APIConstants.getTopRanking
            
        case .stcPayAcceptRequest(let gameId, let playerId):
            return APIConstants.stcPayAcceptRequest
        case .stcPayWithdrawGame(let gameId, let playerId, let remark, let status):
            return APIConstants.stcPayWithdrawGame
        case .getPeopleInSTCGame(let gameId):
            return APIConstants.getPeopleInSTCGame
            
        case .getCancelReasons:
            return APIConstants.getCancelReasons
        case .autoJoin(gameId: let gameId, amountPaid: let amountPaid, totalAmountPaid: let totalAmountPaid, transactionId: let transactionId, paymentMethod: let paymentMethod,let promoId,let discount,let recieptId):
            return APIConstants.autoJoin
        case .inviteList(gameId: let gameId, type: let type):
            return APIConstants.inviteList
        case .getRateList(_):
            return APIConstants.getRateList
        case .ratePlayersV2(_):
            return APIConstants.ratePlayersV2
        case .joinGameWithCoins:
            return APIConstants.joinGameWithCoins
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
            
        case .feedCancelReasons:
            return [:]
            
        case .disableChat(let gameId,let groupId,let status):
            return Parameters.disableChat.map(values: [gameId,groupId,status])
        
        case .getFilterRequests(let gameId,let positionId):
            return Parameters.getFilterRequests.map(values: [gameId,positionId])
            
        case .getMatchType :
            return Parameters.getMatchType.map(values: [])
            
        case .createPickupGames(let title ,  let date , let time , let lat , let lng , let address , let fieldId , let isPrivate, let description , let price , let minAge, let maxAge , let fieldType, let matchType , let playersNeeded , let position , let coverPic , let  duration ,let _id , let offset, let standByEnabled, let currencyId, let showContact,let paymentType,let enableGLive,let disableGLive,let settings,let pinned,let premium,let fieldSize,let gameType,let captainVsCaptain) :
            
            return Parameters.createPickupGames.map(values: [ title ,date , time , lat , lng , address , fieldId ,isPrivate, description , price , minAge, maxAge , fieldType, matchType , playersNeeded , position , coverPic ,  duration , _id , offset, ^standByEnabled ? "true" : "false", currencyId, showContact,paymentType, enableGLive,nil,settings,pinned == nil ? nil : ^pinned ? "true" : "false",premium == nil ? nil : String(^premium),fieldSize,gameType,captainVsCaptain])
            
        case .getPreviousGameData, .getNoNearbyPush:
            return nil
            
        case .getMyBookings(let pageNo , let offset) :
            return Parameters.getMyBookings.map(values: [pageNo , offset])
            
        case .listToInviteUsers(let gameId) :
            return Parameters.listToInviteUsers.map(values: [gameId])
            
        case .searchToInvite(let search , let gameId, let pageNo) :
            return Parameters.searchToInvite.map(values: [search , gameId, pageNo])
            
        case .invitePlayer(let gameId , let playerId, _, let captain) :
            if captain == false{
                return Parameters.invitePlayer.map(values: [gameId , playerId])
            }
            return Parameters.inviteCaptainPlayer.map(values: [gameId , playerId, /captain ? "true" : "false"])
            
       
        case .unInviteAll(let gameId,let playerId):
            return Parameters.unInviteAll.map(values: [gameId,playerId])
            
        case .removeJoinedPlayers(let gameId,let  playerId),.removeJoinedPendingPaymentPlayers( let gameId, let playerId):
            return Parameters.removeJoinedPlayers.map(values: [gameId,playerId])
            
        case .removeStandByPlayers(let gameId,let  playerId):
            return Parameters.removeStandByPlayers.map(values: [gameId,playerId])
            
        case .rejectRequests(let gameId,let playerId):
            return Parameters.rejectPlayers.map(values: [gameId,playerId])
            
        case .acceptRequests(let gameId,let playerId),.stcPayacceptMultipleRequest(let gameId,let playerId):
            return Parameters.acceptPlayers.map(values: [gameId,playerId])
            
        case .myGames(let offset) :
            return Parameters.myGames.map(values: [offset])
            
        case .getPeopleInGame(let gameId),.getPeopleInSTCGame(let gameId) :
            return Parameters.getPeopleInGame.map(values: [gameId])
            
        case .getGameDetails(let gameId, let timeZone):
            return Parameters.getGameDetail.map(values: [gameId , timeZone])
            
        case .getWithdrawStatus(let gameId):
            return Parameters.getGameDetail.map(values: [gameId])
            
        case .attendance(let gameId):
            return Parameters.attendance.map(values: [gameId])
            
        case .getGameJoinedDetails(let gameId, let type , let ids):
            return Parameters.getGameJoinedDetails.map(values: [gameId , type , ids])
            
        case .myGameCalender(let type ,let  month ,let year):
            return Parameters.myGameCalender.map(values: [type , month , year])
            
        case .getGamesOnDate(let date , let time ,let type , let offset):
            return Parameters.getGamesOnDate.map(values: [date , time, type , offset])
            
        case .getGamesOnDate1(let type ,let date):
            return Parameters.getGamesOnDate1.map(values: [type , date])
            
        case .getPeopleToRate (let gameId) :
            return Parameters.getPeopleToRate.map(values: [gameId])
            
        case .ratePlayers (let playerId  ,let speed ,let shooting  ,let dribbling ,let passing ,let stamina , let attitude , let gameId , let defense , let goalKeeping,let note):
            var dict: OptionalDictionary = Parameters.ratePlayers.map(values: [ playerId  , speed , shooting , dribbling , passing , stamina , attitude , gameId, note])
            if let defense = defense {
                dict?[Keys.defense.rawValue] = defense
            }
            if let goalKeeping = goalKeeping {
                dict?[Keys.goalKeeping.rawValue] = goalKeeping
            }
            return dict
            
            
        case .rateFields (let groundId ,let rating ,let review ,let gameId) :
            return Parameters.rateFields.map(values: [ groundId  , rating , review , gameId])
            
        case .cancelEvent (let gameId,let reason) :
            return Parameters.cancelEvent.map(values: [gameId,reason])
            
        case .requestToJoinGame(let gameId,let tryout,let promoId):
            return Parameters.requestToJoinGame.map(values: [gameId,tryout?.description ?? false.description,promoId])
            
        case .requestToJoinCaptainGame(let gameId,let tryout,let promoId, let team):
            return Parameters.requestToJoinCaptainGame.map(values: [gameId,tryout?.description ?? false.description,promoId,team])
            
            
        case .acceptRejectInvitation (let gameId, let  playerId ,let isAccepted, let remark,let amountPaid,let totalAmountPaid,let transactionId,let stcPayNo,let paymentMethod,let tryOut,let promoId,let discount,let team):
            if team == ""{
                var dict: OptionalDictionary = Parameters.acceptRejectInvitation.map(values: [gameId , playerId , isAccepted,nil,amountPaid,totalAmountPaid,transactionId,stcPayNo,paymentMethod,tryOut?.description ?? false.description,promoId,discount])
                if let remark = remark {
                    dict?[Keys.remark.rawValue] = remark
                }
                return dict
            }
            
            var dict: OptionalDictionary = Parameters.acceptRejectInvitation.map(values: [gameId , playerId , isAccepted,nil,amountPaid,totalAmountPaid,transactionId,stcPayNo,paymentMethod,tryOut?.description ?? false.description,promoId,discount,team])
            if let remark = remark {
                dict?[Keys.remark.rawValue] = remark
            }
            return dict
            
        case .discoverGame(let minPrice,  let maxPrice, let minAge, let maxAge, let minDistance, let maxDistance, let gameDate, let matchType, let type, let pageNo, let gameType, let offset, let lat, let  lng, let glive, let screen,let tryOut,let paymentType,let noPromo,let fdl,let pinned) :
            
            return Parameters.discoverGame.map(values: [minPrice , maxPrice , minAge , maxAge , minDistance , maxDistance , gameDate , matchType , type , pageNo , gameType , offset , lat  , lng, glive ? "true" : "false", screen,tryOut ? "true" : "false",paymentType,^noPromo ? "true" : "false",^fdl ? "true" : "false",pinned == nil ? nil : ^pinned ? "true" : "false"])
            
        case .discoverAllGames(let minPrice,  let maxPrice, let minAge, let maxAge, let minDistance, let maxDistance, let gameDate, let matchType, let type, let pageNo, let gameType, let offset, let lat, let  lng, let glive,let tryOut,let paymentType,let noPromo,let fdl,let pinned) :
            
            return Parameters.discoverAllGames.map(values: [minPrice , maxPrice , minAge , maxAge , minDistance , maxDistance , gameDate , matchType , type , pageNo , gameType , offset , lat  , lng, glive ? "true" : "false", tryOut ? "true" : "false",paymentType,^noPromo ? "true" : "false",^fdl ? "true" : "false",pinned == nil ? nil : ^pinned ? "true" : "false"])
            
            
        case .ratingByIndividual(let ratingId) :
            return Parameters.ratingByIndividual.map(values: [ratingId])
            
        case .blockPlayer(let playerId , let isBlock):
            return Parameters.blockPlayer.map(values: [playerId , isBlock])
            
        case .getBlockedPlayers:
            return nil
            
        case .joinAsStandBy(let gameId , let isJoin, let remark) :
            var dict: OptionalDictionary = Parameters.joinAsStandBy.map(values: [gameId , isJoin])
            if let remark = remark {
                dict?[Keys.remark.rawValue] = remark
            }
            return dict
            
        case .joinGameFromStandBy(let gameId , let isJoin, let remark) :
            var dict: OptionalDictionary = Parameters.joinGameFromStandBy.map(values: [gameId , isJoin])
            if let remark = remark {
                dict?[Keys.remark.rawValue] = remark
            }
            return dict
            
        case .withdrawGame(let gameId , let playerId, let remark) :
            var dict: OptionalDictionary = Parameters.withdrawGame.map(values: [gameId , playerId])
            if let remark = remark {
                dict?[Keys.remark.rawValue] = remark
            }
            return dict
            
        case .standByExit(let gameId, let playerId, let remark):
            var dict: OptionalDictionary = Parameters.standByExit.map(values: [gameId, playerId, remark])
            if let remark = remark {
                dict?[Keys.remark.rawValue] = remark
            }
            return dict
            
        case .userInGameStatus(let gameId , let offset) :
            return Parameters.userInGameStatus.map(values: [gameId , offset])
            
            
        case .getBroadcastList(let gameId , let pageNo) :
            return Parameters.getBroadcastList.map(values: [gameId ,pageNo])
            
        case .broadcastGame(let gameId  ,let  title  ,let  desc,let broadcastGame) :
            return Parameters.broadcastGame.map(values: [gameId  , title  , desc,/broadcastGame ? "true" : "false"])
            
        case .deleteBroadcast(let gameId , let broadCastId) :
            return Parameters.deleteBroadcast.map(values: [gameId , broadCastId])
            
        case .manOfTheMatchListing(let gameId , let createdBy):
            return Parameters.manOfTheMatchListing.map(values:[gameId  , createdBy])
            
        case .manOfTheMatchVoting(let gameId , let playerId , let createdBy , let gameOwner) :
            return Parameters.manOfTheMatchVoting.map(values: [gameId ,  playerId ,  nil ,  nil])
            
        case .getMyGamesDataV2(let offset,let tryOut):
            return Parameters.myGamesV2.map(values: [offset,/tryOut ? "true" : "false"])
            
        case .gameVotes(let gameId):
            return Parameters.gameVotes.map(values: [gameId])
            
        case .getGameListingV2(let offset, let type,let pageNo,let tryOut):
            return Parameters.myGameListingsV2.map(values: [offset, type, pageNo,/tryOut ? "true" : "false"])
            
        case .removePlayer(let gameId, let playerId):
            return Parameters.removePlayer.map(values: [gameId, playerId])
        case .randomPlayers(let gameId, let savedDetails):
            return Parameters.randomPlayers.map(values: [gameId, savedDetails])
            
        case .saveSortedTeam(let gameId, let teamOne, let teamTwo, let isPush):
            return Parameters.setTeam.map(values: [gameId, teamOne, teamTwo, isPush])
            
        case .getNoShowList(let gameId):
            return Parameters.getNoShowList.map(values: [gameId])
            
        case .markAsNoShow(let gameId, let playerIds):
            return Parameters.noShowGame.map(values: [gameId, playerIds])
            
        case .markPlayers(let gameId, let playerIds, let status):
            return Parameters.markPlayers.map(values: [gameId, playerIds,status])
            
        case .selectCaptains(let gameId, let playerIds):
            return Parameters.noShowGame.map(values: [gameId, playerIds])
            
        case .topRankings(let cityId, let ageGroup, let totmDate, let totwDate):
            var dict: OptionalDictionary = Parameters.topRankings.map(values: [])
            if let cityId = cityId {
                dict?[Keys.cityId.rawValue] = cityId
            }
            if let ageGroup = ageGroup {
                dict?[Keys.ageGroup.rawValue] = ageGroup
            }
            if let totmDate = totmDate {
                dict?[Keys.totmDate.rawValue] = totmDate
            }
            if let totwDate = totwDate {
                dict?[Keys.totwDate.rawValue] = totwDate
            }
            return dict
            
        case .getTOTWdates(let month):
            return Parameters.getTOTWdates.map(values: [month])
        
        case .filterTeamData(let cityId, let ageGroup, let totmDate, let totwDate, let _id):
            var dict: OptionalDictionary = Parameters.filterTeamData.map(values: [])
            if let _id = _id {
                dict?[Keys._id.rawValue] = _id
            }
            if let cityId = cityId{
                dict?[Keys.cityId.rawValue] = cityId
            }
            if let ageGroup = ageGroup {
                dict?[Keys.ageGroup.rawValue] = ageGroup
            }
            if let totmDate = totmDate {
                dict?[Keys.totmDate.rawValue] = totmDate
            }
            if let totwDate = totwDate {
                dict?[Keys.totwDate.rawValue] = totwDate
            }
            return dict

        case .myChatGroups(let page):
            return Parameters.homeFeeds.map(values: [page])
            
        case .listInviteNearBy(let gameId, let distance, let sendInvite):
            return Parameters.inviteNearBy.map(values: [gameId, distance, sendInvite == true ? "true" : "false"])
            
        case .postNoNearbyPush(let noNearbyPush):
            return Parameters.noNearbyPush.map(values: [noNearbyPush == true ? "true" : "false"])
        case .sendInviteToGroups(let link, let groupIds,let gameId):
            return Parameters.sendInviteToGroups.map(values: [link, groupIds,gameId])
            
        case .sendTeamFormation(let gameId, let formationOne, let formationTwo, let isPush, let centerX, let centerY):
            return Parameters.setTeamFormation.map(values: [gameId, formationOne, formationTwo, isPush, centerX, centerY])
            
        case .getTeamFormation(let gameId):
            return Parameters.getTeamFormation.map(values: [gameId])
            
//        case .giveOrganiserRating(let stars, let ratedTo, let review, let gameId):
//            return Parameters.giveOrganiserRating.map(values: [stars, ratedTo, review, gameId])
            
        case .getUpcomingGamesFromProfileStats(let playerId):
            return Parameters.getUpcomingFromStats.map(values: [/playerId])
            
        case .getMyOrganizerRating(let playerId, let skip, let limit):
            return Parameters.getMyOrganiserRating.map(values: [/playerId, skip, limit])
            
        case .getIndividualOrgRating(let id):
            return Parameters.getindividualOrganiserRating.map(values: [/id])
            
        case .getTopRanking(let cityId, let year, let pageNo, let type):
            if cityId == nil {
                return Parameters.getTopRankingsWithoutCity.map(values: [year, pageNo, type])
            } else {
                return Parameters.getTopRankings.map(values: [cityId, year, pageNo, type])
            }
            
        case .stcPayAcceptRequest(let gameId, let playerId):
            return Parameters.stcPayAcceptRequest.map(values: [gameId, playerId])
            
        case .stcPayWithdrawGame(let gameId, let playerId, let remark, let status):
            return Parameters.stcPayWithdrawGame.map(values: [gameId, playerId,remark,nil])

        case .getCancelReasons(let type):
            return Parameters.getCancelReasons.map(values: [type])
        case .autoJoin(gameId: let gameId, amountPaid: let amountPaid, totalAmountPaid: let totalAmountPaid, transactionId: let transactionId, paymentMethod: let paymentMethod,let promoId,let discount,let receiptId):
            return Parameters.autoJoin.map(values: [gameId, amountPaid,totalAmountPaid,transactionId,paymentMethod,promoId,discount,receiptId])
            
        case .tryoutHistory(let pageNo,let clubId,let fdl):
            return Parameters.tryoutHistory.map(values: [pageNo, clubId,/fdl ? "true" : "false"])
            
        case .tryoutHistoryList(let pageNo,let clubId,let fdl):
            return Parameters.tryoutHistoryList.map(values: [pageNo, clubId,/fdl ? "true" : "false"])
        case .getGameStatus(gameId: let gameId):
            return Parameters.getGameStatus.map(values: [gameId])
            
        case .giveOrganiserRating(stars: let stars, ratedTo: let ratedTo, review: let review, gameId: let gameId, quality: let quality, commitment: let commitment, attitude: let attitude, cooperative: let cooperative, punctuality: let punctuality):
            return Parameters.giveOrganiserRating.map(values: [stars, ratedTo, review, gameId,quality,commitment,attitude,cooperative,punctuality])

        case .inviteList(gameId: let gameId, type: let type):
            return Parameters.inviteList.map(values: [gameId,type])
        case .getReviewList(gameId: let gameId):
            return Parameters.getReviewList.map(values: [gameId])
        case .getRateList(gameId: let gameId):
            return Parameters.getRateList.map(values: [gameId])

        case .ratePlayersV2(players: let players, gameId: let gameId):
            return Parameters.ratePlayersV2.map(values: [gameId,players])
        case .joinGameWithCoins(let gameId, let amountPaid,  let totalAmountPaid, let coins, let promoId, let discount):
            return Parameters.joinGameWithCoins.map(values: [gameId,amountPaid,totalAmountPaid,coins,promoId,discount])

        }
    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
        case .getMatchType, .getMyBookings(_) , .listToInviteUsers(_) , .searchToInvite(_), .myGames(_) , .getPeopleInGame(_),.getPeopleInSTCGame(_),.getGameDetails(_),.getWithdrawStatus(_),.attendance(_),.getGameJoinedDetails(_), .myGameCalender(_) , .getGamesOnDate,.getGamesOnDate1, .getPeopleToRate , .discoverGame(_),.discoverAllGames , .ratingByIndividual(_) , .getBlockedPlayers , .userInGameStatus(_) , .getBroadcastList(_) , .manOfTheMatchListing(_), .getMyGamesDataV2(_), .gameVotes(_), .getGameListingV2(_), .randomPlayers(_), .getNoShowList(_), .topRankings(_), .filterTeamData(_), .myChatGroups, .getTeamFormation(_), .getPreviousGameData, .getNoNearbyPush, .getUpcomingGamesFromProfileStats(_), .getMyOrganizerRating(_), .getIndividualOrgRating(_), .getTopRanking(_), .getTOTWdates(_),.getFilterRequests(_),.getCancelReasons,.tryoutHistory(_),.tryoutHistoryList(_),.feedCancelReasons,.getGameStatus(_),.inviteList(_),.getReviewList(_),.getRateList(_):
            
            return .get
            
        case .cancelEvent :
            return .put
            
        case .deleteBroadcast:
            return .delete
            
        default:
            return .post
        }
    }
    
    var baseURL: String {
        switch self {
        default:
            return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
        }
    }
    
    
//    var header : [String: String] {
//        
//        //        switch self {
//        //        case .getGameListingV2:
//        //            let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
//        //            return ["Authorization" : "bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjVhMjFiOThlZGI3MjM3NjEwYWU3YTIxMCIsInR5cGUiOiJQTEFZRVIiLCJpYXQiOjE1NzI1MTk0OTJ9.-a6H5BcXB8hWZKMJr0bKwzhHFG3teCLAOtfZN1OFBv0"]
//        //        default:
//        //            let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
//        //            return ["Authorization" : "bearer \(accessToken)"]
//        //        }
//        
//       
//            let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
//            return ["Authorization" : "bearer \(accessToken)"]
//        
//        
//    }

    var header : [String: String] {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
        
    }
}

