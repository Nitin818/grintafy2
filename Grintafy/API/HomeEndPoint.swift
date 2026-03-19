//
//  HomeEndPoint.swift
//  Grintafy
//
//  Created by Sierra 4 on 17/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//


import Foundation
import Alamofire

enum HomeEndPoint {
    
    case searchByKeyAndroidV2Pagination(type : String , search : Any? , offset : String? , skip : Int?,forChat:Bool?)
    case searchByKeyAndroidV2(search : Any? , offset : String? , skip : Double?,forChat:Bool?)
    
    case uploadImageOrVideo
    case uploadMultipleImages
    
    case homeFeeds(pageNo : Int)
    
    case newHomeFeed(type: String? , pageNo : Int,countryId:String?,cityId:String?,categoryId:Any?,position:Any?,nearBy:Bool?,ageGroup:Any?,videos:Bool?,images:Bool?,feedIds:Any?)
    
    case newHomeFeedMerged(type: String?,pageNo : Int,cityId:String?,categoryId:Any?,position:Any?,nearBy:Bool?,ageGroup:Any?,videos:Bool?,feedIds:Any?,categoryIds:Any?,ageGroups:Any?,positionIds:Any?,gender:String?,foot:String?,countryId:String?,cityIds:Any?,nationalities:Any?)
    
    case newHomeFeedBattleMerged(pageNo : Int,type:String?)
    
    case followPeople (action : String? , playerId : String?,notificationId:String?)
    
    case postFeeds (textFeed : String? , score : String? , activityImage : Any?  , location : String? , tagList : Any? , lat : Double? , lng : Double?,categoryId:String?,tags:Any?,premium:Bool?,challengeIdV2:String?)
    case postChallengeFeeds (textFeed : String? , score : String? , activityImage : Any?  , location : String? , tagList : Any? , lat : Double? , lng : Double?,tags:Any?,categoryId:String?,premium:Bool?, challengeType:String?,challengeUser:Any?)
    case postAcceptChallenge(textFeed : String? , score : String? , activityImage : Any?  , location : String? , tagList : Any? , lat : Double? , lng : Double?,tags:Any?,categoryId:String?,premium:Bool?, challengeType:String?,feedsId:String?,accepted:Bool?,notificationId:String?)
    
    case homeSlideScreen(lat : Double? , lng : Double?)
    
    case likeFeeds(feedId : String? , isLike : String?,clubNews:Bool=false)
    
    
    case deletePost(postId : String? , type : String?)
    
    case getPostComments (feedId : String? , pageNo : Int?,feed:Bool?,clubNewsId:String?)
    
    case postComments(feedId : String? , comment : String? , tagedUsers : Any?,commentMedia: String?,feed:Bool?,clubNewsId:String?)

    case viewFeed(feedId : String? , createdOn : String? , feedType : Any?)
    
    case viewClubNewsFeed(clubNewsId : String?)

    case userProfileData(playerId : String? , offset : String?)
    
    case myFeeds(userId : String? , pageNo : Int?)
    
    case followerFollowingList(playerId : String? ,isFollowing : String?,pageNo : Int?)
    
    case searchForTagging(search : String?)
    
    case postScoreCard (textFeed : String? , score : Any? , activityImage : Any? , gameId : String?)
    
    case likedFields(pageNo : Int?,fieldId:String?)
    
    case ratedByList
    case ratedByListV2(ratingId: String?)
    
    case getPromoCode
    
    case likedByList(feedId : String?)
    
    case reportOrHelp(title : String? , description : String? , attachment : Any?, email: String?)
    
    case managePayment
    case deleteComment(feedId : String? , commentId : String?)
    case deleteCommentReply(feedId : String , commentId : String, replyId: String)
    
    case getIndividualChat(userId : String? , messageId : String?  , limit : String? , gameId : String?)
    
    case chatSummary(date : String?, limit : String?, isGame : String?,unRead:Bool?)
    
    case muteChat(gameId: String?, groupId: String?, status: String?)
    
    case deleteAMessage(messageId : String? )

    case unreadChatCount
    case chatDot
    case meDot
    case gameDot
    case unDot
    case getContactDetails
    case updateProfilePic
    case postCommentReply(feedId : String, commentId : String, reply: String, tagedUsers : Any?)
    case searchAll(pageNo: Int)
    case searchNewPlayer(pageNo:Int,search:String,type:String)
    case saveScoreCard(gameId:String?,teamAScore :String,teamBScore:String)
    case searchNewField(pageNo:Int,search:String,type:String)
    case searchNewGame(pageNo:Int,search:String,type:String)
    case searchNewTryout(pageNo:Int,search:String,type:String)
    case getPlay(pageNo:Int,type:String,lat : Double , long : Double,tryoutType:String?,userId:String?,screen:String?)
    case getPlayUpcoming(pageNo:Int,type:String,userId : String)
    case getPlayerList(lat : Double , long : Double,pageNo:Int,city:String?,maxAge:Int?,minAge:Int?,minRatedBy:Int?,maxRatedBy:Int?,sortOrder:String?)
    case getPlayRequest(pageNo:Int,type:String,status : String)
    case getJoinList(gameId:String)
    case getFixturePlay(pageNo:Int,type:String,subType:String)
    case getFixturePlayNext(upcomingReceived:Int,upcomingWant:Int,type:String,subType:String)
    case getFixturePlayNext1(upcomingReceived:Int,upcomingWant:Int,pastReceived:Int,pastWant:Int,type:String,subType:String)
    case getFixturePlayNext2(pastReceived:Int,pastWant:Int,type:String,subType:String)
    case getFilterPlay(pageNo:Int,type:String,lat : Double , long : Double, minPrice : Int,maxPrice : Int,minDistance : Int,maxDistance : Int,paymentType : String,screen:String,date:String?)
    case getFilterTryoutPlay(pageNo:Int,type:String,lat : Double , long : Double, minPrice : Int,maxPrice : Int,minAge : Int,maxAge : Int,minDistance : Int,maxDistance : Int,paymentType : String)
    case getFilterFieldPlay(pageNo:Int,type:String,lat : Double , long : Double, minPrice : Int,maxPrice : Int,minSize : Int,maxSize : Int,minDistance : Int,maxDistance : Int,groundType : String)
    case getPlayField(pageNo:Int,type:String,lat : Double , long : Double)
    case getPlayTryout(pageNo:Int,type:String,lat : Double , long : Double)
    case groupChatAddList(flag:Int, pageNo: Int)
    case createGroupChat(groupName: String, members: Any)
    case getGroupChat(date: String?, limit: Int,unRead:Bool?)
    case getGroupMessages(groupId: String?, messageId: String?, limit: Int)
    case getGroupDetails(groupId: String)
    case getCodes(pageNo: Int?)
    case getGameChatHistory(date : String?, limit : Int)
    case redeemCode(name:String?,pin:String?,barcode:Bool?,type:String?,value:String?,expire:String?,referenceId:String?,coins:Int?)
    case addGroupMember(groupId: String, members: Any?,deepLink:Bool?)
    case editGroupInfo(groupId: String, groupName: String?)
    case leftGroupMember(groupId: String, members: Any?, memberName: String?, isDeleted: String)//also to delete group
    case deleteChat(chatId: String)
    case pendingGameForVote
    case addEditPlayedTeam(teamId: String?, name: String?, to: String?, from: String?, delete: String?, present: String?)
    case getCurrency
    case askProfileUpdatePopUp
    case incFeedViewCount(feedId:String?)
    case uploadVideo(size:Int64?)
    case syncV2Contacts
    case getFeedCategories
    case getFeedTags
    case transactions(pageNo:Int?,search:String?,type:String?)
    
    case likedVideos(pageNo : Int?,postId:String?)
    case adminDeletePost(postId:String?,creatorId:String?,creationDate:String?,reasonEn:String?,reasonAr:String?)
    case clickBroadcast(broadcastId:String?)
    case linkPackage(signedPayload:String?,name:String?,price:Double?,currency:String?,offerIdentifier:String?,applicationUsername:String?)
    case profileVisits(pageNo:Int?,date:String?)
    case getChallengeData(feedId:String?,page:String?)
    case voteChallenge(feedId:String?,challengerVote:Bool?)
    case getFilterData
    case getCitiesFeedData(countryIds:Any?)
    case checkFilterData(categoryIds:Any?,ageGroups:Any?,positionIds:Any?,gender:String?,foot:String?,countryId:String?,cityIds:Any?,nationalities:Any?)
    case predictData(round:Int?,match:Any?,teamOne:Any?,teamTwo:Any?,leagueId:String?)
  }

extension HomeEndPoint : Router {
    
    var route : String  {
        
        switch self {
        
        case .profileVisits(_): return APIConstants.profileVisits
        case .clickBroadcast(_): return APIConstants.clickBroadcast
        case .likedVideos(_): return APIConstants.likedVideos
        case .getFeedCategories : return APIConstants.getFeedCategories
        
        case .getFeedTags : return APIConstants.getFeedTags
        
        case .searchByKeyAndroidV2Pagination(_)  : return APIConstants.searchByKeyAndroidV2Pagination
        case .searchByKeyAndroidV2(_): return APIConstants.searchByKeyAndroidV2
        case .homeFeeds  (_)  : return APIConstants.homeFeeds
        case .newHomeFeed  (_)  : return APIConstants.newHomeFeed
        case .newHomeFeedMerged  (_)  : return APIConstants.newHomeFeedMerged
        case .newHomeFeedBattleMerged  (_)  : return APIConstants.newHomeFeedBattleMerged
            
        case .followPeople(_) : return APIConstants.followPeople
        case .postFeeds, .postChallengeFeeds    : return APIConstants.postFeeds
        case .postAcceptChallenge: return APIConstants.acceptChallenge
        case .myFeeds(_)      : return APIConstants.myFeeds
            case .getIndividualChat(_): return APIConstants.getIndividualChat
        case .chatSummary(_): return APIConstants.chatSummary

            
        case .uploadImageOrVideo : return APIConstants.uploadImageOrVideo
        case .uploadVideo : return APIConstants.uploadVideo
        case .syncV2Contacts: return APIConstants.syncV2Contacts
        case .homeSlideScreen(_)     : return APIConstants.homeSlideScreen
        case .likeFeeds( _, _,let clubnews)          :
            return clubnews ? APIConstants.likeClubNews :  APIConstants.likeFeeds
        case .getPostComments(_)    : return APIConstants.getPostComments
        case .postComments(_)       : return APIConstants.postComments
        case .viewFeed(_)       : return APIConstants.viewFeed
        case .viewClubNewsFeed       : return APIConstants.viewClubNewsFeed
            
        case .userProfileData(_)    : return APIConstants.userProfileData
            
        case .followerFollowingList(_) : return APIConstants.followerFollowingList
        case .searchForTagging(_) : return APIConstants.searchForTagging
        case .postScoreCard(_): return APIConstants.postScoreCard
            
        case .likedFields(_) : return APIConstants.likedFields
        case .ratedByList : return APIConstants.ratedByList
        case .ratedByListV2(_): return APIConstants.ratedByListV2
            
        case .deletePost(_) :return APIConstants.deletePost
        case .getPromoCode :return APIConstants.getPromoCode
            
            
        case .likedByList(_) :return APIConstants.likedByList
            
        case .reportOrHelp(_) :return APIConstants.reportOrHelp
            
        case .managePayment :return APIConstants.managePayment
            
        case .deleteComment(_): return APIConstants.deleteComment
        case .deleteCommentReply(_): return APIConstants.deleteReply
            
        case .muteChat(_): return APIConstants.muteChat
        case .deleteAMessage(_): return APIConstants.deleteAMessage
        case .unreadChatCount: return APIConstants.unreadChatCount
        case .gameDot: return APIConstants.gameDot
        case .chatDot: return APIConstants.chatDot
        case .meDot: return APIConstants.meDot
        case .unDot: return APIConstants.unDot
        case .getContactDetails: return APIConstants.contactDetails
        case .updateProfilePic: return APIConstants.updateProfilePic
        case .postCommentReply(_): return APIConstants.postReplies
        case .searchAll(_): return APIConstants.searchAll
        case .searchNewPlayer(_): return APIConstants.searchNewPlayer
        case .getPlay(_): return APIConstants.getPlay
        case .getPlayUpcoming(_): return APIConstants.getPlayUpcoming
        case .getPlayerList(_): return APIConstants.getPlayerList
        case .getPlayRequest(_): return APIConstants.getPlay
        case .getJoinList(_): return APIConstants.getJoinList
        case .getFilterPlay(_): return APIConstants.getPlay
        case .getFixturePlay(_): return APIConstants.getFixturePlay
        case .getFixturePlayNext(_): return APIConstants.getFixturePlay
        case .getFixturePlayNext1(_): return APIConstants.getFixturePlay
        case .getFixturePlayNext2(_): return APIConstants.getFixturePlay
        case .getFilterTryoutPlay(_): return APIConstants.getPlay
        case .getFilterFieldPlay(_): return APIConstants.getPlay
        case .getPlayField(_): return APIConstants.getPlay
        case .getPlayTryout(_): return APIConstants.getPlay
        case .getFilterData: return APIConstants.getFilterData
        case .getCitiesFeedData(_): return APIConstants.getCitiesFeedData
        case .checkFilterData(_): return APIConstants.checkFilterData
        case .predictData(_): return APIConstants.predictData
        case .searchNewField(_): return APIConstants.searchNewField
        case .searchNewGame(_): return APIConstants.searchNewGame
        case .searchNewTryout(_): return APIConstants.searchNewTryout
        case .saveScoreCard(_): return APIConstants.saveScoreCard
        case .groupChatAddList(_): return APIConstants.groupChatAddList
        case .createGroupChat(_): return APIConstants.createGroupChat
        case .getGroupChat(_): return APIConstants.getGroupChat
        case .getGroupMessages(_): return APIConstants.getGroupMessages
        case .getGroupDetails(_): return APIConstants.getGroupDetails
        case .getCodes(_): return APIConstants.getCodes
        case .getGameChatHistory(_): return APIConstants.getGameChatHistory
        case .redeemCode(_): return APIConstants.redeemCode
        case .addGroupMember(_): return APIConstants.addGroupMember
        case .editGroupInfo(_): return APIConstants.editGroupInfo
        case .leftGroupMember(_): return APIConstants.leftGroupMember
        case .deleteChat(_): return APIConstants.deleteChat
        case .pendingGameForVote: return APIConstants.pendingGameForVote
        case .addEditPlayedTeam: return APIConstants.addEditPlayedTeam
        case .uploadMultipleImages: return APIConstants.uploadMultipleImages
        case .getCurrency: return APIConstants.getCurrency
            
        case .askProfileUpdatePopUp: return APIConstants.askProfilePopUpUpdate
        case .incFeedViewCount: return APIConstants.incFeedViewCount
        case .transactions(pageNo: let pageNo, search: let search,let type):
            return APIConstants.transactions
        case .adminDeletePost(postId: let postId, creatorId: let creatorId, creationDate: let creationDate, reasonEn: let reasonEn, reasonAr: let reasonAr):
            return APIConstants.adminDeletePost
        case .linkPackage(_):
            return APIConstants.linkPackage
        case .getChallengeData:
            return APIConstants.getChallengeData
        case .voteChallenge:
            return APIConstants.voteChallenger
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
          
        case .profileVisits(let pageNo,let date):
            return Parameters.profileVisits.map(values: [pageNo,date])
            
        case .linkPackage(let signedPayload,let name,let price,let currency,let offerIdentifier,let applicationUsername):
            return Parameters.linkPackage.map(values: [signedPayload,name,price,currency,offerIdentifier,applicationUsername])
            
        case .clickBroadcast(let broadcastId):
            return Parameters.clickBroadcast.map(values: [broadcastId])
            
        case .adminDeletePost(let postId,let creatorId,let creationDate,let reasonEn,let reasonAr):
            return Parameters.adminDeletePost.map(values: [postId,creatorId,creationDate,reasonEn,reasonAr])
            
        case .likedVideos(let pageNo,let postId):
            return Parameters.likedVideos.map(values: [pageNo,postId])
            
        case .transactions(let pageNo, let search,let type):
            return Parameters.transactions.map(values: [pageNo , search,type])

            
        case .searchByKeyAndroidV2Pagination(let type , let search , let offset  , let skip, let forChat ) :
            return Parameters.searchByKeyAndroidV2Pagination.map(values: [type , search , offset , skip,^forChat ? "true" : "false"])
            
        case .searchByKeyAndroidV2(let search , let offset  , let skip,let forChat) :
            return Parameters.searchByKeyAndroidV2.map(values: [search , offset , skip,forChat])
            
        case .uploadImageOrVideo :
            return Parameters.uploadImageOrVideo.map(values: [])
            
        case .uploadVideo(let size) :
            return Parameters.uploadVideo.map(values: [size])
            
        case .syncV2Contacts :
            return Parameters.syncV2Contacts.map(values: [])
        case .uploadMultipleImages :
            return Parameters.uploadImageOrVideo.map(values: [])
            
        case .homeFeeds(let pageNo ) :
            return Parameters.homeFeeds.map(values: [pageNo])
            
        case .newHomeFeed(let type , let pageNo, let countryId,let cityId,let categoryId,let position,let nearBy,let ageGroup,let videos,let images,let feedIDs) :
            return Parameters.newHomeFeed.map(values: [type , pageNo,countryId,cityId,categoryId,position,nearBy != nil ? String(/nearBy) : nil,ageGroup,^videos ? "true" : "false",^images ? "true" : "false",feedIDs])
            
        case .newHomeFeedMerged(let type,let pageNo,let cityId,let categoryId,let position,let nearBy,let ageGroup,let videos,let feedIDs,let categoryIds,let ageGroups,let positionIds,let gender,let foot,let countryId,let cityIds,let nationalities) :
            return Parameters.newHomeFeedMerged.map(values: [type,pageNo,cityId,categoryId,position,nearBy != nil ? String(/nearBy) : nil,ageGroup,^videos ? "true" : "false",feedIDs,categoryIds,ageGroups,positionIds,gender,foot,countryId,cityIds,nationalities])
            
        case .newHomeFeedBattleMerged(let pageNo, let type) :
            return Parameters.newHomeFeedBattleMerged.map(values: [pageNo,type])
            
        case .followPeople(let action ,let  playerId,let notificationId) :
            return Parameters.followPeople.map(values : [action , playerId,notificationId])
            
        case .postFeeds(let textFeed, let scoreCard,let  activityImage, let location , let tagList , let lat , let lng,let categoryId,let tags,let premium, let challengeV2Id) :
            return Parameters.postFeeds.map(values: [textFeed , scoreCard , activityImage  , location , tagList , lat , lng,categoryId,tags,^premium ? "true" : "false",challengeV2Id])
            
        case .postChallengeFeeds(let textFeed, let scoreCard,let  activityImage, let location , let tagList , let lat , let lng, let tags,let categoryId,let premium, let challengeType, let challengeArray) :
            return Parameters.postChallengeFeeds.map(values: [textFeed , scoreCard , activityImage  , location , tagList , lat , lng,tags,categoryId,^premium ? "true" : "false",challengeType,challengeArray])
            
        case .postAcceptChallenge(let textFeed, let scoreCard,let  activityImage, let location , let tagList , let lat , let lng,let tags,let categoryId,let premium, let challengeType, let feedId, let accepted, let notificationId) :
            return Parameters.postAcceptChallenge.map(values: [textFeed , scoreCard , activityImage  , location , tagList , lat , lng,tags,categoryId,^premium ? "true" : "false",challengeType,feedId,^accepted ? "true" : "false",notificationId])
            
        case .homeSlideScreen(let lat , let lng):
            let uniqueDeviceId = UIDevice.current.getUUID()
            return Parameters.homeSlideScreen.map(values : [lat , lng,uniqueDeviceId])
            
        case .likeFeeds(let feedId , let isLike,  let clubNews) :
            if clubNews {
                return Parameters.likeClubNewsFeeds.map(values: [feedId , isLike])
            }
            return Parameters.likeFeeds.map(values: [feedId , isLike])
            
        case .getPostComments(let feedId, let pageNo, let feed, let clubNewsId):
            return Parameters.getPostComments.map(values: [feedId ,pageNo, ^feed ? "true" : "false",clubNewsId])
            
        case .postComments(let feedId , let comment , let tagedUsers, let commentMedia, let feed, let clubNewsId):
            return Parameters.postComments.map(values: [feedId , comment , tagedUsers,commentMedia, ^feed ? "true" : "false",clubNewsId])
            
        case .viewFeed(let feedId , let createdOn , let feedType):
            return Parameters.viewFeed.map(values: [feedId , createdOn , feedType])
            
        case .viewClubNewsFeed(let clubNewsId):
            return Parameters.viewClubNewsFeed.map(values: [clubNewsId])
            
        case .userProfileData(let playerId , let offset):
            return Parameters.userProfileData.map(values: [playerId , offset])
            
        case .myFeeds(let userId, let pageNo) :
            return Parameters.myFeeds.map(values: [userId , pageNo])
            
        case .followerFollowingList(let playerId , let isFollowing,let pageNo):
            return Parameters.followerFollowingList.map(values: [playerId , isFollowing,pageNo])
            
        case .searchForTagging(let search):
            return Parameters.searchForTagging.map(values: [search])
            
        case .postScoreCard(let textFeed, let scoreCard,let  activityImage , let gameId) :
            return Parameters.postCard.map(values: [textFeed , scoreCard , activityImage , gameId])
            
        case .likedFields(let pageNo,let fieldId):
            return Parameters.likedFields.map(values: [pageNo,fieldId])
            
        case .ratedByList:
            return Parameters.ratedByList.map(values: [])
            
        case .ratedByListV2(let ratingId):
            return Parameters.ratedByListV2.map(values: [ratingId])
            
        case .deletePost(let postId , let type) :
            return Parameters.deletePost.map(values: [postId , type])
            
        case .getPromoCode :
            return Parameters.getPromoCode.map(values: [])
            
        case .likedByList(let feedId) :
            return Parameters.likedByList.map(values: [feedId])
            
            
        case .reportOrHelp(let title , let description , let attachment, let email) :
            var dict: OptionalDictionary = Parameters.reportOrHelp.map(values: [title , description , attachment])
            if let email = email {
                dict?[Keys.email.rawValue] = email
            }
            return dict
            
        case .managePayment:
            return Parameters.managePayment.map(values: [])
            
        case .deleteComment(let feedId , let commentId):
            return Parameters.deleteComment.map(values: [feedId , commentId])
            
        case .deleteCommentReply(let feedId, let commentId, let replyId):
            return Parameters.deleteReply.map(values: [feedId , commentId, replyId])
            
        case .getIndividualChat(let userId , let messageId , let limit , let gameId ):
            return Parameters.getIndividualChat.map(values: [ userId , messageId ,limit, gameId ])
            
        case .chatSummary(let date , let limit , let isGame,let unRead):
            return Parameters.chatSummary.map(values: [ date ,limit ,isGame,/unRead ? "true" : "false"])
            
        case .muteChat(let gameId, let groupId, let status):
            var dict: OptionalDictionary = Parameters.muteChat.map(values: [status])
            if let gameId = gameId {
                dict?[Keys.gameId.rawValue] = gameId
            }
            if let groupId = groupId {
                dict?[Keys.groupId.rawValue] = groupId
            }
            return dict
            
        case .deleteAMessage(let messageId) :
            return Parameters.deleteAMessage.map(values: [messageId])
            
        case .postCommentReply(let feedId, let commentId, let reply, let tagedUsers):
            return Parameters.postReplies.map(values: [feedId, commentId, reply, tagedUsers])
            
        case .searchAll(let pageNo):
            return Parameters.searchAll.map(values: [pageNo])
            
        case .redeemCode(let name,let pin,let barcode,let type,let value,let expire,let referenceId,let coins):
            return Parameters.redeemCode.map(values: [name,pin,barcode == nil ? nil : String(^barcode),type,value,expire,referenceId,coins])
            
        case .searchNewPlayer(let pageNo, let search, let type):
            return Parameters.searchNewPlayer.map(values: [pageNo,search,type])
            
        case .getPlay(let pageNo, let type, let lat, let long, let tryoutType, let userId, let screen):
            return Parameters.getPlay.map(values: [pageNo,type,lat,long,tryoutType,userId,screen])
            
        case .getPlayUpcoming(let pageNo, let type, let userId):
            return Parameters.getPlayUpcoming.map(values: [pageNo,type,userId])
        case .getPlayerList(let lat, let long,let pageNo,let city,let maxAge,let minAge,let minRatedBy,let maxRatedBy, let sortOrder):
            return Parameters.getPlayerList.map(values: [lat,long,pageNo,city,maxAge,minAge,minRatedBy,maxRatedBy,sortOrder])
          
        case .getPlayRequest(let pageNo, let type, let status):
            return Parameters.getPlayRequest.map(values: [pageNo,type,status])
            
        case .getJoinList(let gameId):
            return Parameters.getJoinList.map(values: [gameId])
            
        case .getFilterPlay(let pageNo, let type, let lat, let long, let minPrice , let maxPrice , let minDistance, let maxDistance, let paymentType ,let screen,let date):
           if paymentType == ""{
                return Parameters.getFilterPlayWithoutGamePaymentType.map(values: [pageNo,type,lat,long,minPrice,maxPrice,minDistance,maxDistance,screen,date])
            }else{
                return Parameters.getFilterPlay.map(values: [pageNo,type,lat,long,minPrice,maxPrice,minDistance,maxDistance,paymentType,screen,date])
            }
            
        case .getFixturePlay(let pageNo,let type , let subType):
       
            if type == "" && subType == ""{
                return Parameters.getFixturePlay.map(values: [pageNo])
            }else if type != "" && subType != ""{
                return Parameters.getFixtureGameUpcomingFilterPlay.map(values: [pageNo,type,subType])
            }else if type != ""{
                return Parameters.getFixtureGameFilterPlay.map(values: [pageNo,type])
            }else if subType != ""{
                return Parameters.getFixtureUpcomingFilterPlay.map(values: [pageNo,subType])
            }
            return Parameters.getFixturePlay.map(values: [pageNo])
        case .getFixturePlayNext(let upcomingReceived, let upcomingWant,let type , let subType):
            if type == "" && subType == ""{
                return Parameters.getFixturePlayNext.map(values: [upcomingReceived,upcomingWant])
            }else if type != "" && subType != ""{
                return Parameters.getFixturePlayNextGameUpcomingFilterPlay.map(values: [upcomingReceived,upcomingWant,type,subType])
            }else if type != ""{
                return Parameters.getFixturePlayNextGameFilterPlay.map(values: [upcomingReceived,upcomingWant,type])
            }else if subType != ""{
                return Parameters.getFixturePlayNextUpcomingFilterPlay.map(values: [upcomingReceived,upcomingWant,subType])
            }
            return Parameters.getFixturePlayNext.map(values: [upcomingReceived,upcomingWant])
            
        case .getFixturePlayNext1(let upcomingReceived, let upcomingWant, let pastReceived, let pastWant,let type , let subType):
            
            if type == "" && subType == ""{
                return Parameters.getFixturePlayNext1.map(values: [upcomingReceived,upcomingWant,pastReceived,pastWant])
            }else if type != "" && subType != ""{
                return Parameters.getFixturePlayNext1GameUpcomingFilterPlay.map(values: [upcomingReceived,upcomingWant,pastReceived,pastWant,type,subType])
            }else if type != ""{
                return Parameters.getFixturePlayNext1GameFilterPlay.map(values: [upcomingReceived,upcomingWant,pastReceived,pastWant,type])
            }else if subType != ""{
                return Parameters.getFixturePlayNext1UpcomingFilterPlay.map(values: [upcomingReceived,upcomingWant,pastReceived,pastWant,subType])
            }
            return Parameters.getFixturePlayNext1.map(values: [upcomingReceived,upcomingWant,pastReceived,pastWant])
        case .getFixturePlayNext2(let pastReceived, let pastWant,let type , let subType):
            if type == "" && subType == ""{
                return Parameters.getFixturePlayNext2.map(values: [pastReceived,pastWant])
            }else if type != "" && subType != ""{
                return Parameters.getFixturePlayNext2GameUpcomingFilterPlay.map(values: [pastReceived,pastWant,type,subType])
            }else if type != ""{
                return Parameters.getFixturePlayNext2GameFilterPlay.map(values: [pastReceived,pastWant,type])
            }else if subType != ""{
                return Parameters.getFixturePlayNext2UpcomingFilterPlay.map(values: [pastReceived,pastWant,subType])
            }
            return Parameters.getFixturePlayNext2.map(values: [pastReceived,pastWant])
            
        case .getFilterTryoutPlay(let pageNo, let type, let lat, let long, let minPrice , let maxPrice , let minAge, let maxAge, let minDistance, let maxDistance, let paymentType):
            if paymentType == "" {
                return Parameters.getFilterTryoutPlayWithoutPaymnetType.map(values: [pageNo,type,lat,long,minPrice,maxPrice,minAge,maxAge,minDistance,maxDistance])
            }else{
                return Parameters.getFilterTryoutPlay.map(values: [pageNo,type,lat,long,minPrice,maxPrice,minAge,maxAge,minDistance,maxDistance,paymentType])
            }
            
        case .getFilterFieldPlay(let pageNo, let type, let lat, let long, let minPrice , let maxPrice , let minSize, let maxSize, let minDistance, let maxDistance, let groundType):
            if groundType == ""{
                return Parameters.getFilterFieldPlayWithoutGround.map(values: [pageNo,type,lat,long,minPrice,maxPrice,minSize,maxSize,minDistance,maxDistance])
            }else{
                return Parameters.getFilterFieldPlay.map(values: [pageNo,type,lat,long,minPrice,maxPrice,minSize,maxSize,minDistance,maxDistance,groundType])
            }
            
        case .getPlayField(let pageNo, let type, let lat, let long):
            return Parameters.getPlayField.map(values: [pageNo,type,lat,long])
            
        case .getPlayTryout(let pageNo, let type, let lat, let long):
            return Parameters.getPlayTryout.map(values: [pageNo,type,lat,long])
        case .getFilterData:
            return Parameters.getFilterData.map(values: [])
        case .getCitiesFeedData(let countryIds):
            return Parameters.getCitiesFeedData.map(values: [countryIds])
        case .checkFilterData(let categoryIds,let ageGroups,let positionIds,let gender,let foot,let countryId,let cityIds,let nationalities):
            return Parameters.checkFilterData.map(values: [categoryIds,ageGroups,positionIds,gender,foot,countryId,cityIds,nationalities])
        case .predictData(let round,let match,let teamOne,let teamTwo, let leagueId):
            return Parameters.predictData.map(values: [round,match,teamOne,teamTwo,leagueId])
        case .saveScoreCard(let gameId, let teamAScore, let teamBScore):
            return Parameters.saveScoreCard.map(values: [gameId,teamAScore,teamBScore])
            
        case .searchNewField(let pageNo, let search, let type):
            return Parameters.searchNewField.map(values: [pageNo,search,type])
            
        case .searchNewGame(let pageNo, let search, let type):
            return Parameters.searchNewGame.map(values: [pageNo,search,type])
            
        case .searchNewTryout(let pageNo, let search, let type):
            return Parameters.searchNewTryout.map(values: [pageNo,search,type])
            
        case .groupChatAddList(let flag, let pageNo):
            return Parameters.groupChatAddList.map(values: [flag, pageNo])
            
        case .createGroupChat(let groupName, let members):
            return Parameters.createGroupChat.map(values: [groupName, members])
            
        case .getGroupChat(let date, let limit,let unRead):
            return Parameters.getGroupChat.map(values: [date, limit,/unRead ? "true" : "false"])
            
        case .getGroupMessages(let groupId, let messageId, let limit):
            return Parameters.getGroupMessages.map(values: [groupId, messageId, limit])
            
        case .getGroupDetails(let groupId):
            return Parameters.getGroupDetails.map(values: [groupId])
            
        case .getGameChatHistory(let date, let limit):
            var dict: OptionalDictionary = Parameters.getGameChatHistory.map(values: [limit])
            if let date = date {
                dict?[Keys.date.rawValue] = date
            }
            return dict
            
        case .addGroupMember(let groupId, let members,let deepLink):
            return Parameters.addGroupMember.map(values: [groupId, members, /deepLink ? "true" : "false"])
            
        case .editGroupInfo(let groupId, let groupName):
            var dict: OptionalDictionary = Parameters.editGroupInfo.map(values: [groupId])
            if let groupName = groupName {
                dict?[Keys.groupName.rawValue] = groupName
            }
            return dict
            
        case .leftGroupMember(let groupId, let members, let memberName, let isDeleted):
            var dict: OptionalDictionary = Parameters.leftGroupMember.map(values: [groupId, memberName, isDeleted])
            if let members = members {
                dict?[Keys.members.rawValue] = members
            }
            return dict
            
        case .deleteChat(let chatId):
            return Parameters.deleteChat.map(values: [chatId])
            
        case .addEditPlayedTeam(let teamId, let name, let to, let from, let delete, let present):
            return Parameters.addEditPlayedTeam.map(values: [teamId, name, to, from, delete, present])
            
        case .getCurrency, .askProfileUpdatePopUp,.getFeedTags,.getFeedCategories :
            return Parameters.getCurrency.map(values: [])
            
        case .incFeedViewCount(let feedId):
            return Parameters.incFeedViewCount.map(values: [feedId])
            
        case .getChallengeData(let feedId, let page):
            return Parameters.getChallengeData.map(values: [feedId,page])
            
        case .voteChallenge(let feedId, let challengerVote):
            return Parameters.voteChallenger.map(values: [feedId, /challengerVote ? "true" : "false"])
            
        case .getCodes(let pageNo):
            return Parameters.getCodes.map(values: [pageNo])
            
        default:
            return nil
        }
    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
            
        case .searchByKeyAndroidV2Pagination(_) , .homeFeeds(_) , .newHomeFeed(_), .newHomeFeedMerged  , .newHomeFeedBattleMerged  , .homeSlideScreen(_) , .getPostComments(_) ,.userProfileData(_) , .myFeeds(_), .followerFollowingList(_) , .likedFields(_), .ratedByList , .getPromoCode , .likedByList(_) , .managePayment , .getIndividualChat(_) ,.chatSummary(_), .unreadChatCount, .gameDot, .getContactDetails, .searchAll(_),.searchNewPlayer(_),.searchNewField(_),.searchNewGame(_),.searchNewTryout(_), .searchByKeyAndroidV2(_), .groupChatAddList(_), .getGroupChat(_), .getGroupMessages(_), .getGroupDetails(_), .getGameChatHistory(_), .ratedByListV2(_), .pendingGameForVote, .getCurrency, .askProfileUpdatePopUp,.getFeedTags,.getFeedCategories,.transactions(_),.searchForTagging(_),.likedVideos(_),.profileVisits(_),.getChallengeData,.getPlay(_),.getPlayUpcoming(_),.getPlayerList(_),.getPlayRequest(_),.getJoinList(_),.getPlayField(_),.getPlayTryout(_),.getFilterData,.getCitiesFeedData(_),.getFilterPlay(_),.getFilterTryoutPlay(_),.getFilterFieldPlay(_),.getFixturePlay(_),.getFixturePlayNext(_),.getFixturePlayNext1(_),.getFixturePlayNext2(_),.chatDot,.meDot,.getCodes(_):
            return .get
            
        case .deletePost(_), .addGroupMember(_), .leftGroupMember(_),.adminDeletePost(_),.clickBroadcast(_):
            return .put
            
        case .deleteComment(_), .deleteAMessage(_), .deleteCommentReply(_), .deleteChat(_):
            return .delete
            
        default:
            return .post
        }
    }
    
    var baseURL: String {
        
        switch self {
            
//        case .uploadImageOrVideo, .getContactDetails,.uploadVideo:
        case  .getContactDetails:
            return APIConstants.basePath.path(isForSocket: false, endPoint: .admin)
            
        case .uploadMultipleImages,.uploadImageOrVideo,.uploadVideo:
            return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
            
        default:
            return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
        }
        
    }
    
//    var header : [String: String] {
//        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
//        return ["Authorization" : "bearer \(accessToken)"]
//    }
    var header : [String: String] {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
    }
    
}
