//
//  APIHandler.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 04/01/17.
//  Copyright © 2017 Taran. All rights reserved.
//

import Foundation
import SwiftyJSON
import ObjectMapper




enum ResponseKeys : String {
    case user = "user"
    case countries = "countries"
    case data = "data"
    case sessions = "sessions"
}

extension LoginEndpoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch(self){
           
        case .biometricLink:
            
            let object = Mapper<ResponseData<BiometricLink>>().map(JSONObject: data)?.object
            return object
            
        case .loginV2(_),.forgotPassword(_):
            
            let object = Mapper<RegistrationModal>().map(JSONObject: data)
            return object
            
        case .playerLogin(_),.playerLoginWithPhone , .register(_),.registerWithEmail , .updateProfile(_),.socialLoginSignup(_), .guestLogin,.registerDetails(_),.loginWithPassword(_),.otpVerify(_):
            
            let object = Mapper<PlayerLoginModal>().map(JSONObject: data)
            UserSingleton.shared.loggedInUser = object
            return object
            
            
        case .biometricLogin(_):
            
            let objectFollowing = Mapper<UserFollowingDataModel>().map(JSONObject: data)
            UserSingleton.shared.loggedInUserWithFollowing = objectFollowing
            
            let object = Mapper<PlayerLoginModal>().map(JSONObject: data)
            UserSingleton.shared.loggedInUser = object
            return object
            
        case .verifyMobileNo, .verifyMobileWithNumber:
            
            let object = Mapper<VerifyMobileNoModal>().map(JSONObject: data)
            return object
            
        case .getSuggestions(_):
            
            let object = Mapper<Suggestion>().map(JSONObject: data)
            return object
            
        case .socialSignup(_) :
            
            let object = Mapper<PlayerLoginModal>().map(JSONObject: data)
            UserSingleton.shared.loggedInUser = object
            
            return object
            
        case .checkUniqueUsername :
            let object = Mapper<FillLoginDetailsModal>().map(JSONObject: data)
            return object
            
        case .fillLogInDetails :
            let object = Mapper<FillLoginDetailsModal>().map(JSONObject: data)
            return object
            
        case .agreeToTerms :
            let object = Mapper<AgreeToTerms>().map(JSONObject: data)
            return object
            
        case .countryList , .statesLists , .districtsLists , .citiesList , .getCitiesList,.getClubAccounts:
            
            let object = Mapper<LocationModal>().map(JSONObject: data)
            return object
            
            
        case .positionListing :
            let object = Mapper<PositionListingModal>().map(JSONObject: data)
            return object
            
        case .sponsorslist(_) :
            let object = Mapper<SponserListModel>().map(JSONObject: data)
            return object
            
        case .getVideos(_),.getSuccessStories(_) :
            let object = Mapper<ProfileVideosModel>().map(JSONObject: data)
            return object
            
        case .getDashBoard(_) :
            
            let object = Mapper<DashBoard>().map(JSONObject: data)
            
            return object as AnyObject?
            
            
        case .getInfoBrands :
            
            let object = Mapper<InfoBrandModel>().map(JSONObject: data)
            return object as AnyObject?
            
            
        case .getInfoClubs :
            
            let object = Mapper<InfoClubModel>().map(JSONObject: data)
            return object as AnyObject?
            
        case .getAchievements(_) :
            
            let object = Mapper<AchievementsDataModel>().map(JSONObject: data)
            return object as AnyObject?
            
        case .getAchievedPoints(_) :
            
            let object = Mapper<AchievedPointsModel>().map(JSONObject: data)
            return object as AnyObject?
            
        case .getCards :
            
            let object = Mapper<ResponseData<PaymentCardRoot>>().map(JSONObject: data)?.object
            return object as AnyObject?
            
            
        case .updateShares(_) :
            
            return data as AnyObject?
            
            
        case .addPositionAndSkills(_):
            let object = Mapper<Profilemodel>().map(JSONObject: data)
            return object as AnyObject?
        default:
            print("error")
        }
        
        return data as AnyObject?
    }
}

extension BookAFieldEndPoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
        case .getTimeSlot(_)  :
            let object = Mapper<AvailableSlotModel>().map(JSONObject: data)
            return object
            
        case .bookingStep1(_) , .discoverField(_) :
            let obj = Mapper<FieldsListModel>().map(JSONObject: data)
            return obj
            
        case .getFieldDetails(_):
            let object = Mapper<FieldDescriptionModal>().map(JSONObject: data)
            return object
            
        case .applyPromoCode(_):
            let object = Mapper<PromoCodeModel>().map(JSONObject: data)
            return object
            
        case .makeBooking(_) :
            return data as AnyObject?
            
        case .unavailableDiscovery(_) , .likeFields(_) :
            return data as AnyObject?
            
        case .getAmenitiesAndtypes:
            let object = Mapper<Filtermodel>().map(JSONObject: data)
            return object
            
        case .getOrderSummary(_) :
            let object = Mapper<OrderSummaryModel>().map(JSONObject: data)
            return object
            
            
        case .getFieldReviews(_) :
            let object = Mapper<FieldReviewModal>().map(JSONObject: data)
            return object
            
            
        case .academiesList(_):
            let obj = Mapper<AcademyListModel>().map(JSONObject: data)
            return obj
            
            
        case .academiesDetail(_),.academyStatus,.getNumberStatus:
            let obj = Mapper<AcademyListModel>().map(JSONObject: data)
            return obj
            
        default:
            let obj = Mapper<AcademyListModel>().map(JSONObject: data)
            return obj
        }
    }
}

extension HomeEndPoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
            
        case .profileVisits(_):
            return Mapper<ResponseData<ProfileViewerRoot>>().map(JSONObject: data)?.object
            
            
        case .searchByKeyAndroidV2(_), .searchByKeyAndroidV2Pagination(_):
            return Mapper<ResponseData<AllSearchData>>().map(JSONObject: data)?.object
            
            ///For Chat with one person
        case .chatSummary(_) :
            let object = Mapper<GetIndividualChatModel>().map(JSONObject: data)
            return object
            
            ///For Chat List
        case .getIndividualChat, .getGroupMessages:
            let object = Mapper<ChatSummaryModel>().map(JSONObject: data)
            return object
            
        case .homeFeeds  :
            let object = Mapper<HomeFeedsModel>().map(JSONObject: data)
            return object
            
        case .newHomeFeed :
            let object = Mapper<HomeFeedsModel>().map(JSONObject: data)
            return object
            
        case .newHomeFeedMerged :
            
            let objectFollowing = Mapper<UserFollowingDataModel>().map(JSONObject: data)
            UserSingleton.shared.loggedInUserWithFollowing = objectFollowing
            
            let object = Mapper<HomeFeedsModel>().map(JSONObject: data)
            return object
            
        case .newHomeFeedBattleMerged :
            let objectFollowing = Mapper<UserFollowingDataModel>().map(JSONObject: data)
            UserSingleton.shared.loggedInUserWithFollowing = objectFollowing
            
            let object = Mapper<HomeFeedsModel>().map(JSONObject: data)
            return object
            
        case .followPeople, .postComments, .reportOrHelp:
            return data as AnyObject?
            
        case  .homeSlideScreen:
            let object = Mapper<SideMenuModel>().map(JSONObject: data)
            return object
            
        case .getPostComments:
            let object = Mapper<Commentmodel>().map(JSONObject: data)
            return object
            
        case .userProfileData:
            let object = Mapper<Profilemodel>().map(JSONObject: data)
            return object
            
        case .myFeeds:
            let object = Mapper<ProfileFeedsModel>().map(JSONObject: data)
            return object
            
        case .followerFollowingList, .likedByList,.searchForTagging:
            let object = Mapper<FollowerFollowingListModel>().map(JSONObject: data)
            return object
            
        case .likedFields:
            let object = Mapper<LikedFieldsModel>().map(JSONObject: data)
            return object
            
        case .ratedByList:
            let object = Mapper<RatedByListModel>().map(JSONObject: data)
            return object
            
        case .ratedByListV2(_):
            let object = Mapper<RatedByListModel>().map(JSONObject: data)
            return object
            
        case .getPromoCode:
            let object = Mapper<GetPromoCodeModel>().map(JSONObject: data)
            return object
            
        case .managePayment:
            let object = Mapper<ManagePaymentModel>().map(JSONObject: data)
            return object
            
        case .unreadChatCount:
            return Mapper<ResponseData<ChatCountData>>().map(JSONObject: data)?.object
            
        case .chatDot:
            return Mapper<ResponseData<DotStatus>>().map(JSONObject: data)?.object
            
        case .meDot:
            return Mapper<ResponseData<DotStatus>>().map(JSONObject: data)?.object
            
        case .gameDot:
            return Mapper<ResponseData<DotStatus>>().map(JSONObject: data)?.object
            
        case .getContactDetails:
            return Mapper<ResponseData<ContactDetails>>().map(JSONObject: data)?.object
            
        case .postCommentReply:
            return Mapper<ResponseData<CommentReply>>().map(JSONObject: data)?.object
            
        case .searchAll(_):
            return Mapper<SearchFeedsResponse>().map(JSONObject: data)
            
        case .searchNewPlayer:
            return Mapper<ResponseData<SearchPlayerData>>().map(JSONObject: data)?.object
            
        case .getPlay(_):
            return Mapper<ResponseData<SearchGameData>>().map(JSONObject: data)?.object
            
        case .getPlayUpcoming(_):
            return Mapper<ResponseData<SearchGameData>>().map(JSONObject: data)?.object
            
        case .getPlayerList(_):
         //   return Mapper<ResponseData<PlayerListModel>>().map(JSONObject: data)?.object
            return Mapper<PlayerListModel>().map(JSONObject: data)
        case .getPlayRequest(_):
            return Mapper<ResponseData<SearchGameData>>().map(JSONObject: data)?.object
            
        case .getJoinList(_):
            return Mapper<JoinedNewPlayerData>().map(JSONObject: data)
            
        case .getFilterPlay(_):
            return Mapper<ResponseData<SearchGameData>>().map(JSONObject: data)?.object
            
        case .getFixturePlay(_):
            return Mapper<ResponseData<FixturePlayData>>().map(JSONObject: data)?.object
            
        case .getFixturePlayNext(_):
            return Mapper<ResponseData<FixturePlayData>>().map(JSONObject: data)?.object
            
        case .getFixturePlayNext1(_):
            return Mapper<ResponseData<FixturePlayData>>().map(JSONObject: data)?.object
            
        case .getFixturePlayNext2(_):
            return Mapper<ResponseData<FixturePlayData>>().map(JSONObject: data)?.object
            
        case .getFilterTryoutPlay(_):
            return Mapper<ResponseData<SearchTryoutData>>().map(JSONObject: data)?.object
            
        case .getFilterFieldPlay(_):
            return Mapper<ResponseData<SearchFieldData>>().map(JSONObject: data)?.object
            
            
        case .getPlayField(_):
            return Mapper<ResponseData<SearchFieldData>>().map(JSONObject: data)?.object
            
        case .getPlayTryout(_):
            return Mapper<ResponseData<SearchTryoutData>>().map(JSONObject: data)?.object
        case .getFilterData:
            let object = Mapper<FilterDataModel>().map(JSONObject: data)
            return object
        case .getCitiesFeedData(_):
            let object = Mapper<CitiesFeedModel>().map(JSONObject: data)
            return object
        case .checkFilterData(_):
            let object = Mapper<FilterCheckDataModel>().map(JSONObject: data)
            return object
        case .predictData(_):
            let object = Mapper<FilterCheckDataModel>().map(JSONObject: data)
            return object
        case .searchNewField(_):
            return Mapper<ResponseData<SearchFieldData>>().map(JSONObject: data)?.object
            
        case .searchNewGame:
            return Mapper<ResponseData<SearchGameData>>().map(JSONObject: data)?.object
            
        case .searchNewTryout:
            return Mapper<ResponseData<SearchTryoutData>>().map(JSONObject: data)?.object
            
        case .saveScoreCard:
            let object = Mapper<ScoreCardData>().map(JSONObject: data)
            return object
            
        case .groupChatAddList:
            return Mapper<ResponseData<GroupInvitationData>>().map(JSONObject: data)?.object
            
        case .getGroupChat:
            return Mapper<ResponseData<ChatGroupList>>().map(JSONObject: data)?.object
            
        case .getGroupDetails:
            return Mapper<ResponseData<ChatGroupDetails>>().map(JSONObject: data)?.object
            
        case .getCodes:
            let object = Mapper<CodeDataModel>().map(JSONObject: data)
            return object
            
        case .getGameChatHistory:
            return Mapper<ResponseData<HistoryChatsResponse>>().map(JSONObject: data)?.object
                        
        case .redeemCode:
            let object = Mapper<FeedMainRoot>().map(JSONObject: data)
            return object as AnyObject?
            
        case .editGroupInfo, .addGroupMember:
            return Mapper<ResponseData<EditGroupResponse>>().map(JSONObject: data)?.object
            
        case .pendingGameForVote:
            let list = Mapper<ResponseData<GameForVoters>>().map(JSONObject: data)?.array
            return list as AnyObject
            
        case .getFeedTags,.getFeedCategories:
            let object = Mapper<FeedMainRoot>().map(JSONObject: data)
            return object as AnyObject?
            
            
        case .getCurrency:
            let object = Mapper<CurrencyModel>().map(JSONObject: data)
            return object as AnyObject?
            
            
        case .transactions:
            return Mapper<ResponseData<TransactionRoot>>().map(JSONObject: data)?.object
            
            //        case .addEditPlayedTeam:
            //            return Mapper<ResponseData>.map(JSONObject: data).object
        case .likedVideos:
            return Mapper<ResponseData<ProfileFeedsModel>>().map(JSONObject: data)?.object
            
        case .linkPackage:
            return Mapper<ResponseData<SubscriptionActive>>().map(JSONObject: data)?.object
            
        case .getChallengeData, .voteChallenge:
            let object = Mapper<ChallengeDetailDataModel>().map(JSONObject: data)
            return object
            
        default:
            return data as AnyObject?
        }
    }
}

extension GameEndPoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
        case .inviteList:
            let object = Mapper<ListToInviteUsersModelNew>().map(JSONObject: data)
            return object
            
        case .getTOTWdates:
            let object = Mapper<TotwDatesModel>().map(JSONObject: data)
            return object
            
        case .removePlayer:
            let object = Mapper<RemovePlayerModel>().map(JSONObject: data)
            return object
            
        case .withdrawGame:
            let object = Mapper<WithdrawModel>().map(JSONObject:data)
            return object
            
        case .getMatchType  :
            let object = Mapper<MatchAndFieldTypeModal>().map(JSONObject: data)
            return object
            
        case .getMyBookings:
            let object = Mapper<GetMyBookingsModal>().map(JSONObject: data)
            return object
            
        case .createPickupGames:
            let object = Mapper<CreatePickupGamesModal>().map(JSONObject: data)
            return object
            
        case .listToInviteUsers:
            let object = Mapper<ListToInviteUsersModel>().map(JSONObject: data)
            return object
            
        case .searchToInvite:
            let object = Mapper<SearchToInviteModel>().map(JSONObject: data)
            return object
            
        case .myGames, .getMyGamesDataV2, .getGameListingV2,.tryoutHistoryList, .getUpcomingGamesFromProfileStats:
            let object = Mapper<MyGamesModel>().map(JSONObject: data)
            return object
            
        case .getPeopleInGame,.getFilterRequests,.getPeopleInSTCGame:
            let object = Mapper<GetPeopleInGameModel>().map(JSONObject: data)
            return object
            
        case .getGameDetails:
            let object = Mapper<GameDetailModel>().map(JSONObject: data)
            return object
            
        case .getWithdrawStatus:
            let object = Mapper<GameDetailModel>().map(JSONObject: data)
            return object
            
        case .attendance:
            let object = Mapper<GameJoinedlistDetailModel>().map(JSONObject: data)
            return object
            
            
        case .getGameJoinedDetails:
            let object = Mapper<GameJoinedlistDetailModel>().map(JSONObject: data)
            return object
        case .myGameCalender:
            let object = Mapper<MyGameCalenderModel>().map(JSONObject: data)
            return object
            
            
        case .getGamesOnDate:
            let object = Mapper<MyGameCalenderListingModel>().map(JSONObject: data)
            return object
            
        case .getGamesOnDate1:
            let object = Mapper<GameCalenderData>().map(JSONObject: data)
            return object
            
        case .getPeopleToRate:
            let object = Mapper<RatePlayerListingModel>().map(JSONObject: data)
            return object
            
        case .discoverGame,.discoverAllGames,.tryoutHistory:
            let object = Mapper<DiscoverGameModel>().map(JSONObject: data)
            return object
            
        case .ratingByIndividual:
            let object = Mapper<RatingByIndividualModel>().map(JSONObject: data)
            return object
            
        case .getBlockedPlayers:
            let object = Mapper<BlockedUserListModel>().map(JSONObject: data)
            return object
            
        case .userInGameStatus:
            let object = Mapper<PlayerGameStatusModel>().map(JSONObject: data)
            return object
            
        case .getBroadcastList, .broadcastGame:
            let object = Mapper<AnouncementListModel>().map(JSONObject: data)
            return object
            
        case .manOfTheMatchListing:
            let object = Mapper<ManOfMatchListingModel>().map(JSONObject: data)
            return object
            
        case .gameVotes:
            return Mapper<ResponseData<VotersData>>().map(JSONObject: data)?.object
            
        case .randomPlayers:
            return Mapper<ResponseData<TeamSortingData>>().map(JSONObject: data)?.object
            
        case .getNoShowList:
            return Mapper<ResponseData<PlayerNoShowInfo>>().map(JSONObject: data)?.array as AnyObject?
            
        case .topRankings:
            return Mapper<ResponseData<TopRankingResponse>>().map(JSONObject: data)?.object
            
        case .filterTeamData:
            return Mapper<ResponseData<FilterTeamDataResponse>>().map(JSONObject: data)?.object
            
        case .myChatGroups:
            return Mapper<ResponseData<ChatGroupList>>().map(JSONObject: data)?.object
            
        case .listInviteNearBy:
            return Mapper<ResponseData<PlayerCount>>().map(JSONObject: data)?.object
            
        case .getNoNearbyPush:
            return Mapper<ResponseData<NoNearByPush>>().map(JSONObject: data)?.object
            
        case .getTeamFormation(_):
            
            return Mapper<TeamFormation>().map(JSONObject: data) as AnyObject?
            
            
        case .getPreviousGameData:
            
            let object = Mapper<GameDetailModel>().map(JSONObject: data)
            return object
            
            
        case .getMyOrganizerRating:
            let object = Mapper<RatedByListModel>().map(JSONObject: data)
            return object
            
        case .getIndividualOrgRating:
            let object = Mapper<ResponseData<RatingDetail>>().map(JSONObject: data)?.object as AnyObject?
            return object
            
            
        case .getTopRanking:
            
            let object = Mapper<ResponseData<TopElite>>().map(JSONObject: data)?.object as AnyObject?
            return object
            
            
        case .getCancelReasons,.feedCancelReasons:
            let object = (Mapper<ResponseData<LanguageHandlerString>>().map(JSONObject: data)?.array ?? []) as [LanguageHandlerString]
            return object as AnyObject
            
        case .getReviewList:
            
            let object = Mapper<ResponseData<ReviewGameModel>>().map(JSONObject: data)?.object as AnyObject?
            return object

        case .getRateList:
            
            let object = Mapper<RatePlayerList>().map(JSONObject: data) as AnyObject?
            return object
            
        default:
            return data as AnyObject?
        }
    }
}

extension MyBookingsEndPoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
        case .myBookings(_):
            
            let object = Mapper<MyBookingsModel>().map(JSONObject: data)
            return object
            
        case .refundAmountData(_) :
            let object = Mapper<CancelBookingModel>().map(JSONObject: data)
            return object
            
            
        case .myBookingCalender(_):
            let object = Mapper<MyGameCalenderModel>().map(JSONObject: data) // myBookingCalenderModel same as MyGameCalenderModel
            return object
            
        case .getBookingOndate(_):
            let object = Mapper<MyBookingCalenderListingModel>().map(JSONObject: data)
            return object
            
            
        default:
            return data as AnyObject?
        }
    }
}

extension NotificationEndPoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
        case .getNotification,.gameAroundList,.bdayWishList :
            let object = Mapper<NotificationModel>().map(JSONObject: data)
            return object
            
        case .getPostById(_):
            let object = Mapper<PostDetailModel>().map(JSONObject: data)
            return object
            
        case.unreadNotificationCount:
            let object = Mapper<UnReadNotificationModel>().map(JSONObject: data)
            return object
            
        case .getAds:
            let object = Mapper<AdvertisementModel>().map(JSONObject: data)
            return object
            
        case .clicAds:
            return data as AnyObject
            
            
        case .versionCheck:
            let object = Mapper<AppVersionModel>().map(JSONObject: data)
            return object
            
        default:
            return data as AnyObject?
            
        }
    }
}

extension ClubEndPoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
        case .clubHome,.allClub,.allClubChallenges,.getClubProfile,.getClubProfilePost,.getClubProfileTryouts,.getClubChallengeDetail:
            let object = Mapper<ClubHomeDataModel>().map(JSONObject: data)
            return object
        case .getDiscoverVideos:
            let object = Mapper<ClubHomeDataModel>().map(JSONObject: data)
            return object
        case .getSuccessStory:
            let object = Mapper<SuccessStoryListModel>().map(JSONObject: data)
            return object
        case .getMatchesPredictions:
            let object = Mapper<MatchesPredictionModel>().map(JSONObject: data)
            return object
        case .getleagueClubTeams:
            let object = Mapper<MatchesPredictionModel>().map(JSONObject: data)
            return object
        case .predictionLeagues:
            let object = Mapper<MatchesPredictionModel>().map(JSONObject: data)
            return object
        case .getNotificationMatchePredict:
            let object = Mapper<NotificationsResponseModel>().map(JSONObject: data)
            return object
        case .getSplLeaderboard:
            let object = Mapper<RankingsResponseModel>().map(JSONObject: data)
            return object
        case .getClubProfileCamps:
            let object = Mapper<ClubCampDataModel>().map(JSONObject: data)
            return object
        case .getClubProfileChallenge:
            let object = Mapper<ClubChallengeDataModel>().map(JSONObject: data)
            return object
        case .getClubChallenge:
            let object = Mapper<ClubHomeDataModel>().map(JSONObject: data)
            return object
        case .getClubSubChallenge:
            let object = Mapper<ClubHomeDataModel>().map(JSONObject: data)
            return object
        case .getWinnerChallenge:
            let object = Mapper<ClubHomeDataModel>().map(JSONObject: data)
            return object
        case .getCoinPack,.getGiftsDetails:
            let object = Mapper<CoinsDataModel>().map(JSONObject: data)
            return object
        case .getCoinsHistory,.getUserCoins,.sendGifts:
            let object = Mapper<CoinsHistoryDataModel>().map(JSONObject: data)
            return object
        case .getGiftCategories:
            let object = Mapper<GiftCategoryModel>().map(JSONObject: data)
            return object
        case .getGiftProduct:
            let object = Mapper<GiftCategoryModel>().map(JSONObject: data)
            return object
        case .giftsOrderProduct:
            let object = Mapper<GiftCategoryModel>().map(JSONObject: data)
            return object
        case .getCoinsExpiry:
            let object = Mapper<CoinsHistoryDataModel>().map(JSONObject: data)
            return object
        case .getCoinsEarnScnerio:
            let object = Mapper<CoinEarnDescModel>().map(JSONObject: data)
            return object
            
        default:
            return data as AnyObject?
            
        }
    }
}

extension  DiscoverPlayerEndPoint {
    
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
        case .getChallengeList(_):
            return Mapper<ResponseData<ChallengeNewPageData>>().map(JSONObject: data)?.object
            
        case .discoverPlayer, .discoverPlayerV3:
            let object = Mapper<DiscoverPlayerModel>().map(JSONObject: data)
            return object
        case .selectGameToInvite:
            let object = Mapper<GameListModel>().map(JSONObject: data)
            return object
        case .getAllCites:
            let object = Mapper<LocationModal>().map(JSONObject: data)
            return object
        case .discoverHome(_), .discoverHomeV2(_),.discoverHomeV5(_):
            return Mapper<ResponseData<DiscoverHomeData>>().map(JSONObject: data)?.object
        case .quizData(_):
            return Mapper<ProfileFeedsModel>().map(JSONObject: data)
        case .discoverNewTabV2(_):
            return Mapper<DiscoverTabModel>().map(JSONObject: data)
        case .dailyStreaxV2:
            return Mapper<HomeDailyDiscoverModel>().map(JSONObject: data)
        case .appDefaultData(_):
            return  Mapper<SideMenuModel>().map(JSONObject: data)
        case .votingPopup:
            return Mapper<ManOfMatchDetailModel>().map(JSONObject: data)
        case .chatRooms(_):
            return Mapper<ChatNewRoomModel>().map(JSONObject: data)
        case .getChallengeDetails(_),.getFeedForVote(_):
            return Mapper<ResponseData<ChallengeFeed>>().map(JSONObject: data)?.object
            
        case .getChallengeCategories(_):
            return Mapper<ResponseData<WeekChallenge>>().map(JSONObject: data)?.object
            
        case .getChallengeStats(_),.fdlStats:
            return Mapper<ResponseData<ChallengeLandingData>>().map(JSONObject: data)?.object
            
        case .getQualifiedPlayers(_):
            return Mapper<ResponseData<ChallengeQualified>>().map(JSONObject: data)?.object
            
        case .getChallengeWinners(_):
            var list = Mapper<WeekWinnerMain>().map(JSONObject: data)
            return list as AnyObject
            
        case .checkGameCriteria(_),.validatePromo(_):
            var list = Mapper<ResponseData<GameCriteriaData>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .getActivityStatus:
            var list = Mapper<ResponseData<MyActivityStatus>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .getFdlClubs(_):
            var list = Mapper<ResponseData<ChallengeFDLData>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .getSupportAccount:
            
            let list = Mapper<ResponseData<ChatLogData>>().map(JSONObject: data)?.object
            return list as AnyObject
            
            
        case .summerCampListing(_):
            
            let list = Mapper<ResponseData<MarketPlaceSummerCampRoot>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .summerCampSideList(_),.searchSummerCampClub(_),.myCampSideList(_):
            
            let list = Mapper<ResponseData<MarketPlaceSummerCampList>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .campDetails(_):
            
            let list = Mapper<ResponseData<CampDetailData>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .campCoaches(_):
            
            let list = Mapper<ResponseData<CoachesList>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .campGallery(_):
            
            let list = Mapper<ResponseData<GalleryList>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .myCamps:
            let list = Mapper<ResponseData<MarketPlaceMyCampList>>().map(JSONObject: data)?.array
            return list as AnyObject
            
        case .viewAd(_):
            
            let list = Mapper<ResponseData<Advertisement>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        case .promos:
            let list = Mapper<ResponseData<PromoCodeDataNew>>().map(JSONObject: data)?.array
            return list as AnyObject
            
        case .profilePopup(_):
            let list = Mapper<ResponseData<ProfilePopupData>>().map(JSONObject: data)?.object
            return list as AnyObject
            
        default:
            return data as AnyObject?
            
        }
    }
}

extension GLiveEndPoint {
    func handle(data : Any?) -> AnyObject? {
        
        switch self {
            
        case .getLiveGameDetails(_):
            let object = Mapper<ResponseData<LiveGameData>>().map(JSONObject: data)?.object
            return object
            
        case .currentLiveGames(_):
            let object = Mapper<GLiveGames>().map(JSONObject: data)//?.object
            return object
            
        case .upcomingLiveGames(_):
            let object = Mapper<GLiveUpcomingGames>().map(JSONObject: data)//?.object
            return object
            
        case .gamePlayersList(_):
            let list = Mapper<ResponseData<TeamMember>>().map(JSONObject: data)?.array
            return list as AnyObject
            
            
        case .fetchGliveComments(_):
            let object = Mapper<ResponseData<LiveCommentsData>>().map(JSONObject: data)?.object
            return object
            
        case .ratedByList(_):
            let object = Mapper<RatedByListModel>().map(JSONObject: data)
            return object
            
        case .ratingByIndividual(_):
            let object = Mapper<RatingByIndividualModel>().map(JSONObject: data)
            return object
            
        case .fetchGLiveFieldPrice(_):
            return Mapper<ResponseData<GLiveFieldPrice>>().map(JSONObject: data)
            
        case .bookNextGameListing:
            let obj = Mapper<FieldsListModel>().map(JSONObject: data)
            return obj
            
        default:
            return data as AnyObject?
            
        }
    }
}





