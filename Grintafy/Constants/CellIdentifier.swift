//
//  CellIdentifier.swift
//  Grintafy
//
//  Created by Aseem 14 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation

enum CellIdentifiers: String {
    
    //MARK: - TABLE VIEW CELL IDENTIFIERS
    case FollowNotificationTableViewCell = "FollowNotificationTableViewCell"
    case BirthdayNotificationTableViewCell   = "BirthdayNotificationTableViewCell"
    case ManOfTheMatchNewTableViewCell = "ManOfTheMatchNewTableViewCell"
    case NewGameDetailTableViewCell = "GamesTVCellIdentifier"
    case LeftMenuTableViewCell = "LeftMenuTableViewCell"
    case WhoIPlayedForCell = "WhoIPlayedForCell"
    case ClubAndBrandTableViewCell = "ClubAndBrandTableViewCell"
    case TableViewCellCollectionImages = "TableViewCellCollectionImages"
    
    case SearchTableViewCell  = "SearchTableViewCell"

    
    case FiltersTableViewCell = "FiltersTableViewCell"
    case ReviewPopUpTableCell = "ReviewPopUpTableCell"
    case ReviewPopUpTableCell1 = "ReviewPopUpTableCell1"

    case FieldListTableCell = "FieldListTableCell"
    case ProfileVideosCell = "ProfileVideosCell"
    case SortTableViewCell = "SortTableViewCell"
    case BookTableViewCell = "BookTableViewCell"
    
        // feeds  cell Identifiers
    case FeedNewTableViewCell     = "FeedNewTableViewCell"

    case FeedTableViewCell     = "FeedTableViewCell"
    case CommentsTableViewCell = "CommentsTableViewCell"
    case FeedCollectionImagesCell = "FeedCollectionImagesCell"
    case commentWithReplyCell = "commentWithReplyCell"
    case commentReplyCell = "commentReplyCell"
    case NewAdMediaCell = "NewAdMediaCell"
    case PopupAdCell = "PopupAdCell"
    case FieldsAdsCell = "FieldsAdsCell"
    
    //feeds Advertisement cell Identifiers
    case NewFeedAdvertisementCell = "NewFeedAdsCell"
    case AdvertisementMediaCell = "FeedMediaCell"
    case GameAdsCell = "GameAdsCell"
    
        // Notifcaition cell Identifiers
    case NotificationLikeCell   = "NotificationLikeTableCell"
    case NotifcationRequestCell = "NotifcationRequestTableCell"
    case stcNotificationRequestTableCell = "STCNotificationRequestTableViewCell"
    case NotificationFollowingCell = "NotificationFollowingTableCell"
    case NotiUpcomingBookingCell   = "NotiUpcomingBookingTableCell"
    
    
        // MyBooking Cell Identifier
    case MyBookingTableViewCell = "MyBookingTableViewCell"
    
    
        // Pickup Game Identifiers
    case FollowersListTableViewCell = "FollowersListTableViewCell"
    case InviteResultsTableViewCell = "InviteResultsTableViewCell"
    case BookFieldForThisGameTableViewCell = "BookFieldForThisGameTableViewCell"
    
    case SearchToFollowTableViewCell = "SearchToFollowTableViewCell"
    
    
        //MY Games Identifiers
    case MyGamesTableViewCell = "MyGamesTableViewCell"
    
    case MyGamesCreatedTableViewCell = "MyGamesCreatedTableViewCell"
    
    case TeamStatusInvitesTableViewCell = "TeamStatusInvitesTableViewCell"
    
    case TeamStatusTableViewCell = "TeamStatusTableViewCell"
    
    case GameDetailTableCell = "GameDetailTableCell"
    
    case PlayerListForRateTableViewCell = "PlayerListForRateTableViewCell"
    
    case VoterInfoCell = "voterInfoCell"
    
    case TeamAPlayerCell = "teamAPlayerCell"
    
    case TeamBPlayerCell = "teamBPlayerCell"
    
    case TeamColorCell = "teamColorCell"
    
    case noShowMarkerCell = "noShowMarkerCell"
    
    // MyBooking Identifiers
    case UpComingBookingTableCell = "UpComingBookingTableCell"
    
    // Discover Games identifier
    case GamesListTableViewCell = "GamesListTableViewCell"
    case ActiveGamesCell = "ActiveGamesCell"
    case GrintaCardsCollectionViewCell = "GrintaCardsCollectionViewCell"
    case PopularPlayerCell = "popularPlayerCell"
    case PopularFieldCell = "popularFieldCell"
    case PopularVideosCell = "popularVideosCell"
    
    // SettingCellIdentifier
    case SettingsTableViewCell = "SettingsTableViewCell"


    // Side Menu Identifiers
    case LikedFieldsTableViewCell = "LikedFieldsTableViewCell"
    
    case eliteTableViewCell  = "EliteTableViewCell"
    case topListEliteTableViewCell = "TopListEliteTableViewCell"
    case RatingByPeopleTableViewCell = "RatingByPeopleTableViewCell"
    
    // Ads Between IN feeds
    case FeedAdsTableViewCell = "FeedAdsTableViewCell"
    
    // Block User
    case BlockedUserTableViewCell = "BlockedUserTableViewCell"
    
    //ManagePaymentTableCell
    case ManagePaymentTableCell = "ManagePaymentTableCell"
    
    //ChangeLanguageTableCell
    case ChangeLanguageTableCell = "ChangeLanguageTableCell"

    //Discover PLayer Section Cells
    case PlayerListTableViewCell = "PlayerListTableViewCell"
    case TopPlayersCell = "topPlayersCell"
    case EliteTopPlayerCell   = "EliteTopPlayerCell"
    
    case AnnouncementTableViewCell = "AnnouncementTableViewCell"
    
    //Chat Identifires
    case ChatListTableViewCell = "ChatListTableViewCell"
    case VoteForGameHeaderView = "VoteForGameHeaderView"
    case UpcomingGameDetailTableCell = "UpcomingGameDetailTableCell"

    
    //MARK:- COLLECTION VIEW CELL IDENTIFIERS

    case CollectionCellImages  = "CollectionCellImages"
    
    case CollectionCellPhotos  = "CollectionCellPhotos"
    
    case MapCollectionViewCell = "MapCollectionViewCell"
    
    case CollectionViewCellTimeSlot = "CollectionViewCellTimeSlot"
    
    case FieldImgCollectionCell  = "FieldImgCollectionCell"
    
    case AmenitiesCollectionCell = "AmenitiesCollectionCell"
    
    case createdGameCell = "CreatedGameDetailsCell"
    
    case upcomingGameCell = "UpcomingGameDetailsCell"
    case myBookingCollectionViewCell = "MyBookingCollectionViewCell"
    
    case upcomingTryoutCollectionViewCell = "UpcomingTryoutCollectionViewCell"
    
    case pastGameCell = "pastGameCell"
    
    //Feeds Cell Identifier
    
    case FeedsCollectionViewCell = "FeedsCollectionViewCell"
    
    case PostFeedsImgCollectionViewCell = "PostFeedsImgCollectionViewCell"
    case PostCategoryCollectionViewCell = "PostCategoryCollectionViewCell"
    case HashTagCollectionViewCell = "HashTagCollectionViewCell"

    
    // GameDetail ProfileBubble like Cell
    case profileBubbleCollectionCell = "profileBubbleCollectionCell"
    case ManOfTheMatchCVCell = "ManOfTheMatchCVCell"
    
    case TryoutCollectionViewCell = "TryoutCollectionViewCell"
    //Discover Games
    case DiscoverGameMapCollectionViewCell = "DiscoverGameMapCollectionViewCell"
    
    //Side Menu Cell Identifier
    case PromotionsCollectionViewCell = "PromotionsCollectionViewCell"
    //Man Of Match Cell
    case ManOfMatchCollectionViewCell = "ManOfMatchCollectionViewCell"
    case ManOfMatchCollectionViewCell2 = "ManOfMatchCollectionViewCell2"
    case searchFeedCell = "searchFeedCell"
    case joinedPlayerTableViewCell = "JoinedPlayerTableViewCell"
    case teamOfTheMonthWeek = "teamOfTheMonthWeek"
    case discoverPlaceholderCell = "discoverPlaceholderCell"
    case feedLiveGameCell = "feedLiveGameCell"
    case liveCommentCell = "liveCommentCell"
    case liveRatePlayerCell = "LiveRatePlayerCell"
    case downloadedGameCell = "downloadedGameCell"
    case liveGameCell = "liveGameCell"
    case inviteToGroupCell = "inviteToGroupCell"
    case pastGamePlayerListCell = "pastGamePlayerListCell"
    case groupMemberCell = "groupMemberCell"
    case groupListHeaderCell = "groupListHeaderCell"
    case selectedGroupPlayerCell = "selectedGroupPlayerCell"
    case infoMessageCell = "infoMessageCell"
    case textSenderTableViewCell = "textSenderTableViewCell"
    case textRecieverTableViewCell = "textRecieverTableViewCell"
    case imageReceiverCell = "imageReceiverCell"
    case imageSenderCell = "imageSenderCell"
    case locationSenderCell = "locationSenderCell"
    case locationReceiverCell = "locationReceiverCell"
    case audioReceiverCell = "audioReceiverCell"
    case audioSenderCell = "audioSenderCell"
    case memberListHeaderCell = "memberListHeaderCell"
    case GameVoters = "GameVoters"
    case playerCardCell = "PlayerCardCell"
    case grintaCardHeaderView = "GrintaCardHeaderView"
    case PhotoLibraryAssetCell = "PhotoLibraryAssetCell"
    case PhotoLibraryFooter = "PhotoLibraryFooter"
    case PhotoLibraryHeader = "PhotoLibraryHeader"
    
    case collectionView1Cell = "collectionView1Cell"
    case collectionView2Cell = "collectionView2Cell"
    case collectionView3Cell = "collectionView3Cell"
    case collectionView4Cell = "collectionView4Cell"
    case collectionView5Cell = "collectionView5Cell"
    case AcademyAgeGroupCollectionViewCell = "AcademyAgeGroupCollectionViewCell"
    case AdvertisementDiscoverCollectionViewCell = "AdvertisementDiscoverCollectionViewCell"
    
    case AchiveJourneyProcessCVCell = "AchiveJourneyProcessCVCell"
    case AchivementJourneyCVCell = "AchivementJourneyCVCell"
    case AchivementSubCatCVCell = "AchivementSubCatCVCell"
    case AchievedPointsTableCell = "AchievedPointsTableCell"
    case AchievmentJourneyInfoTblCell = "AchievmentJourneyInfoTblCell"
    case AchievmentSummaryInfoTblCell = "AchievmentSummaryInfoTblCell"
    case AchievementCategoriesTableCell = "AchievementCategoriesTableCell"
    case AchievementsSubCatTableCell = "AchievementsSubCatTableCell"
    
}

