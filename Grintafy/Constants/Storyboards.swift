// Generated using SwiftGen, by O.Halligon — https://github.com/SwiftGen/SwiftGen

// swiftlint:disable sorted_imports
import Foundation
import UIKit

// swiftlint:disable file_length

protocol StoryboardType {
  static var storyboardName: String { get }
}

extension StoryboardType {
  static var storyboard: UIStoryboard {
    return UIStoryboard(name: self.storyboardName, bundle: Bundle(for: BundleToken.self))
  }
}

struct SceneType<T: Any> {
  let storyboard: StoryboardType.Type
  let identifier: String

  func instantiate() -> T {
    guard let controller = storyboard.storyboard.instantiateViewController(withIdentifier: identifier) as? T else {
      fatalError("ViewController '\(identifier)' is not of the expected class \(T.self).")
    }
    return controller
  }
}

struct InitialSceneType<T: Any> {
  let storyboard: StoryboardType.Type

  func instantiate() -> T {
    guard let controller = storyboard.storyboard.instantiateInitialViewController() as? T else {
      fatalError("ViewController is not of the expected class \(T.self).")
    }
    return controller
  }
}

protocol SegueType: RawRepresentable { }

extension UIViewController {
  func perform<S: SegueType>(segue: S, sender: Any? = nil) where S.RawValue == String {
    performSegue(withIdentifier: segue.rawValue, sender: sender)
  }
}

// swiftlint:disable explicit_type_interface identifier_name line_length type_body_length type_name
enum StoryboardScene {
    
    enum Play: StoryboardType {
        static let storyboardName = "Play"
        
        static let initialScene = InitialSceneType<UINavigationController>(storyboard: Play.self)
        
        static let gameDetailPlayerViewController = SceneType<Grintafy.GameDetailPlayerViewController>(storyboard: Play.self, identifier: "GameDetailPlayerViewController")
        
        static let gameDetailPlayerNewVC = SceneType<Grintafy.GameDetailPlayerNewVC>(storyboard: Play.self, identifier: "GameDetailPlayerNewVC")
        
        static let gameDetailPlayerInnerNewVC = SceneType<Grintafy.GameDetailPlayerInnerNewVC>(storyboard: Play.self, identifier: "GameDetailPlayerInnerNewVC")
        
        static let newGamePlayTabViewController = SceneType<Grintafy.NewGamesPlayTabVC>(storyboard: Play.self, identifier: "NewGamesPlayTabVC")
        static let newGamePlaydetailViewController = SceneType<Grintafy.NewGameDetailPlayTabVC>(storyboard: Play.self, identifier: "NewGameDetailPlayTabVC")
        static let newTryoutPlayDetailViewController = SceneType<Grintafy.NewTryoutDetailPlayTabVC>(storyboard: Play.self, identifier: "NewTryoutDetailPlayTabVC")
        static let newGameFixturePlaydetailViewController = SceneType<Grintafy.NewGameFixtureDetailPlayTabVC>(storyboard: Play.self, identifier: "NewGameFixtureDetailPlayTabVC")
        static let newPlayViewController = SceneType<Grintafy.PlayViewController>(storyboard: Play.self, identifier: "PlayViewController")
        static let newtabMiddleViewController = SceneType<Grintafy.BottomMiddleTabVC>(storyboard: Play.self, identifier: "BottomMiddleTabVC")
        static let newGameFixtureFilterViewController = SceneType<Grintafy.GameFixtureFilterVC>(storyboard: Play.self, identifier: "GameFixtureFilterVC")
        
        static let fixtureInviteRequestViewController = SceneType<Grintafy.FixtureInviteRequestVC>(storyboard: Play.self, identifier: "FixtureInviteRequestVC")
        
        static let joinedPlayerPlayedNewViewController = SceneType<Grintafy.JoinedPlayerPlayedNewVC>(storyboard: Play.self, identifier: "JoinedPlayerPlayedNewVC")
        
        static let captainVSCaptainTeamViewController = SceneType<Grintafy.CaptainVSCaptainTeamVC>(storyboard: Play.self, identifier: "CaptainVSCaptainTeamVC")

        static let captainVSCaptainScrorecardViewController = SceneType<Grintafy.CaptainVSCaptainScroreVardVC>(storyboard: Play.self, identifier: "CaptainVSCaptainScroreVardVC")
        static let attendenceNoShowVC = SceneType<Grintafy.AttendenceNoShowVC>(storyboard: Play.self, identifier: "AttendenceNoShowVC")
        static let manOfTheMatchNewViewController = SceneType<Grintafy.ManOfTheMatchNewVC>(storyboard: Play.self, identifier: "ManOfTheMatchNewVC")
        static let gamePlayerFilterVc = SceneType<Grintafy.GamePlayerFilterVc>(storyboard: Play.self, identifier: "GamePlayerFilterVc")
        static let fieldPlayFilterVC = SceneType<Grintafy.FieldPlayFilterVC>(storyboard: Play.self, identifier: "FieldPlayFilterVC")
        
    }
    
    enum CreateGame: StoryboardType {
        
        static let storyboardName = "CreateGame"
        
        static let initialScene = InitialSceneType<UINavigationController>(storyboard: CreateGame.self)
        
        static let createGameDetailsAndSettingsViewController = SceneType<Grintafy.CreateGameDetailsAndSettingsViewController>(storyboard: CreateGame.self, identifier: "CreateGameDetailsAndSettingsViewController")

        static let invitePlayersTOViewController = SceneType<Grintafy.InvitePlayersTOViewController>(storyboard: CreateGame.self, identifier: "InvitePlayersTOViewController")
        
        static let invitePlayersResultsViewController = SceneType<Grintafy.InvitePlayersResultsViewController>(storyboard: CreateGame.self, identifier: "InvitePlayersResultsViewController")
        
        static let gameCreationSuccessViewController = SceneType<Grintafy.GameCreationSuccessViewController>(storyboard: CreateGame.self, identifier: "GameCreationSuccessViewController")

    }
    
    enum New: StoryboardType {
        static let storyboardName = "New"
        
        static let feedFilterViewController = SceneType<Grintafy.FeedFilterViewController>(storyboard: New.self, identifier: "FeedFilterViewController")
        static let youtubePlayerViewController = SceneType<Grintafy.YoutubePlayerViewController>(storyboard: New.self, identifier: "YoutubePlayerViewController")
        static let challengeFeedFilterViewController = SceneType<Grintafy.ChallengeFeedFilterViewController>(storyboard: New.self, identifier: "ChallengeFeedFilterViewController")
        static let challengeFilterViewController = SceneType<Grintafy.ChallengeFilterViewController>(storyboard: New.self, identifier: "ChallengeFilterViewController")
        static let feedEmptyViewController = SceneType<Grintafy.FeedEmptyViewController>(storyboard: New.self, identifier: "FeedEmptyViewController")
        
        static let paymentHistoryViewController = SceneType<Grintafy.PaymentHistoryViewController>(storyboard: New.self, identifier: "PaymentHistoryViewController")
        
        static let challengeQualifiedFilterViewController = SceneType<Grintafy.ChallengeQualifiedFilterViewController>(storyboard: New.self, identifier: "ChallengeQualifiedFilterViewController")
        
        static let searchCountryViewController = SceneType<Grintafy.SearchCountryViewController>(storyboard: New.self, identifier: "SearchCountryViewController")
        
        static let deactivateAccountViewController = SceneType<Grintafy.DeactivateAccountViewController>(storyboard: New.self, identifier: "DeactivateAccountViewController")
        
        static let promotionsNewViewController = SceneType<Grintafy.PromotionsNewViewController>(storyboard: New.self, identifier: "PromotionsNewViewController")

        
    }
    
    enum Feed2: StoryboardType {
        
        static let storyboardName = "Feed2"
        
        static let feedsViewController = SceneType<Grintafy.FeedsViewController>(storyboard: Feed2.self, identifier: "FeedsViewController")
        
        static let feedsFilterNewVC = SceneType<Grintafy.FeedsFilterNewVC>(storyboard: Feed2.self, identifier: "FeedsFilterNewVC")
        
        static let feedViewController = SceneType<Grintafy.FeedViewController>(storyboard: Feed2.self, identifier: "FeedViewController")
        
        static let itemsViewController = SceneType<Grintafy.ItemsViewController>(storyboard: Feed2.self, identifier: "ItemsViewController")
        
        static let itemsPageViewController = SceneType<Grintafy.ItemsPageViewController>(storyboard: Feed2.self, identifier: "ItemsPageViewController")
        
        static let bookingViewController = SceneType<Grintafy.BookingViewController>(storyboard: Feed2.self, identifier: "BookingViewController")
        
        static let feedPageViewController = SceneType<Grintafy.FeedPageViewController>(storyboard: Feed2.self, identifier: "FeedPageViewController")
        
        static let feedFollowingPageViewController = SceneType<Grintafy.FeedFollowingPageViewController>(storyboard: Feed2.self, identifier: "FeedFollowingPageViewController")
        
        static let dummyFeedViewController = SceneType<Grintafy.DummyFeedViewController>(storyboard: Feed2.self, identifier: "DummyFeedViewController")
        
        static let VideoTrimVc = SceneType<Grintafy.VideoTrimVc>(storyboard: Feed2.self, identifier: "VideoTrimVc")
    }
    
    enum Challenge: StoryboardType {
        
        static let storyboardName = "Challenge"
        static let challengesMainFeedViewController = SceneType<Grintafy.ChallengesMainFeedViewController>(storyboard: Challenge.self, identifier: "ChallengesMainFeedViewController")
        static let challengeListViewController = SceneType<Grintafy.ChallengeListViewController>(storyboard: Challenge.self, identifier: "ChallengeListViewController")
        static let votesChallengeListViewController = SceneType<Grintafy.VotesChallengeListViewController>(storyboard: Challenge.self, identifier: "VotesChallengeListViewController")
        static let selectedChallengeFeedViewController = SceneType<Grintafy.SelectedChallengeFeedViewController>(storyboard: Challenge.self, identifier: "SelectedChallengeFeedViewController")
        static let challengeVotingViewController = SceneType<Grintafy.ChallengeVotingViewController>(storyboard: Challenge.self, identifier: "ChallengeVotingViewController")
        static let challengeResultViewController = SceneType<Grintafy.ChallengeResultViewController>(storyboard: Challenge.self, identifier: "ChallengeResultViewController")
        static let challengeLandingViewController = SceneType<Grintafy.ChallengeLandingViewController>(storyboard: Challenge.self, identifier: "ChallengeLandingViewController")
        static let challengeQualifiedViewController = SceneType<Grintafy.ChallengeQualifiedViewController>(storyboard: Challenge.self, identifier: "ChallengeQualifiedViewController")
        static let challengeWinnersViewController = SceneType<Grintafy.ChallengeWinnersViewController>(storyboard: Challenge.self, identifier: "ChallengeWinnersViewController")
        static let grintafyChallengeLandingViewController = SceneType<Grintafy.GrintafyChallengeLandingViewController>(storyboard: Challenge.self, identifier: "GrintafyChallengeLandingViewController")
        
        static let fdlLandingViewController = SceneType<Grintafy.FDLLandingViewController>(storyboard: Challenge.self, identifier: "FDLLandingViewController")

        
        static let fdlClubsViewController = SceneType<Grintafy.FDLClubsViewController>(storyboard: Challenge.self, identifier: "FDLClubsViewController")

        static let challengesV2ViewController = SceneType<Grintafy.ChallengesV2ViewController>(storyboard: Challenge.self, identifier: "ChallengesV2ViewController")

        
    }
    
    enum Notifications: StoryboardType {
        
        static let storyboardName = "Notifications"
        
        static let notificationsViewController = SceneType<Grintafy.NotificationsViewController>(storyboard: Notifications.self, identifier: "NotificationsViewController")
       
    }
    
    enum MarketPlace: StoryboardType {
        
        static let storyboardName = "MarketPlace"
        
        static let marketPlaceLandingViewController = SceneType<Grintafy.MarketPlaceLandingViewController>(storyboard: MarketPlace.self, identifier: "MarketPlaceLandingViewController")
        
        static let marketPlaceSummerCampViewController = SceneType<Grintafy.MarketPlaceSummerCampViewController>(storyboard: MarketPlace.self, identifier: "MarketPlaceSummerCampViewController")
        
        static let summerCampVerticalListViewController = SceneType<Grintafy.SummerCampVerticalListViewController>(storyboard: MarketPlace.self, identifier: "SummerCampVerticalListViewController")

        static let summerCampSearchViewController = SceneType<Grintafy.SummerCampSearchViewController>(storyboard: MarketPlace.self, identifier: "SummerCampSearchViewController")
        
        static let summerCampFilterViewController = SceneType<Grintafy.SummerCampFilterViewController>(storyboard: MarketPlace.self, identifier: "SummerCampFilterViewController")
        
        static let summerCampMapViewController = SceneType<Grintafy.SummerCampMapViewController>(storyboard: MarketPlace.self, identifier: "SummerCampMapViewController")
        
        static let summerCampParentDetailViewController = SceneType<Grintafy.SummerCampParentDetailViewController>(storyboard: MarketPlace.self, identifier: "SummerCampParentDetailViewController")
        
        
        static let summerCampHeaderViewController = SceneType<Grintafy.SummerCampHeaderViewController>(storyboard: MarketPlace.self, identifier: "SummerCampHeaderViewController")
        
        
        static let summerCampAboutViewController = SceneType<Grintafy.SummerCampAboutViewController>(storyboard: MarketPlace.self, identifier: "SummerCampAboutViewController")
        
        
        static let summerCampCoachesViewController = SceneType<Grintafy.SummerCampCoachesViewController>(storyboard: MarketPlace.self, identifier: "SummerCampCoachesViewController")
        
        
        static let summerCampGalleryViewController = SceneType<Grintafy.SummerCampGalleryViewController>(storyboard: MarketPlace.self, identifier: "SummerCampGalleryViewController")
        
        
        static let summerCampDescriptionViewController = SceneType<Grintafy.SummerCampDescriptionViewController>(storyboard: MarketPlace.self, identifier: "SummerCampDescriptionViewController")
        
        static let coachesPopupViewController = SceneType<Grintafy.CoachesPopupViewController>(storyboard: MarketPlace.self, identifier: "CoachesPopupViewController")
        
        static let campTermsAndPolicyViewController = SceneType<Grintafy.CampTermsAndPolicyViewController>(storyboard: MarketPlace.self, identifier: "CampTermsAndPolicyViewController")
       
        
        static let campRegisterConfirmDetailViewController = SceneType<Grintafy.CampRegisterConfirmDetailViewController>(storyboard: MarketPlace.self, identifier: "CampRegisterConfirmDetailViewController")
        
        static let myCampsViewController = SceneType<Grintafy.MyCampsViewController>(storyboard: MarketPlace.self, identifier: "MyCampsViewController")
        
        static let marketPlaceTutorialVideoViewController = SceneType<Grintafy.MarketPlaceTutorialVideoViewController>(storyboard: MarketPlace.self, identifier: "MarketPlaceTutorialVideoViewController")
        
        static let profileForcePopupViewController = SceneType<Grintafy.ProfileForcePopupViewController>(storyboard: MarketPlace.self, identifier: "ProfileForcePopupViewController")
        
        
        
    }
    
    enum Games: StoryboardType {
        
        static let storyboardName = "Games"
        
        
        static let recieptViewController = SceneType<Grintafy.RecieptViewController>(storyboard: Games.self, identifier: "RecieptViewController")
        
        static let summaryRatingViewController = SceneType<Grintafy.SummaryRatingViewController>(storyboard: Games.self, identifier: "SummaryRatingViewController")
        
        static let ratingSelectionViewController = SceneType<Grintafy.RatingSelectionViewController>(storyboard: Games.self, identifier: "RatingSelectionViewController")
        
        static let manOfTheMatchViewController = SceneType<Grintafy.ManOfTheMatchViewController>(storyboard: Games.self, identifier: "ManOfTheMatchViewController")
        
        static let manOfTheMatchOrganizerViewController = SceneType<Grintafy.ManOfTheMatchOrganizerViewController>(storyboard: Games.self, identifier: "ManOfTheMatchOrganizerViewController")
        
        static let myGamesNewViewController = SceneType<Grintafy.MyGamesNewViewController>(storyboard: Games.self, identifier: "MyGamesNewViewController")
        
        static let myTryoutsViewController = SceneType<Grintafy.MyTryoutsViewController>(storyboard: Games.self, identifier: "MyTryoutsViewController")
        
        static let myBookingsV2ViewController = SceneType<Grintafy.MyBookingsV2ViewController>(storyboard: Games.self, identifier: "MyBookingsV2ViewController")
        
        static let myLikedGamesViewController = SceneType<Grintafy.MyLikedGamesViewController>(storyboard: Games.self, identifier: "MyLikedGamesViewController")
        
    
    }
    
    enum Discover: StoryboardType {
        
        static let storyboardName = "Discover"
        
        
    }
    
    enum Miscelleneous: StoryboardType {
        
        static let storyboardName = "Miscelleneous"
        
        static let discoverViewController = SceneType<Grintafy.DiscoverViewController>(storyboard: Miscelleneous.self, identifier: "DiscoverViewController")
        static let academyOnlineRegistrationViewController = SceneType<Grintafy.AcademyOnlineRegistrationViewController>(storyboard: Miscelleneous.self, identifier: "AcademyOnlineRegistrationViewController")
        
    }
    
    enum Feed: StoryboardType {
        
        static let storyboardName = "Feed"
        
        static let createScoreCardViewController = SceneType<Grintafy.CreateScoreCardViewController>(storyboard: Feed.self, identifier: "CreateScoreCardViewController")
        
        static let uploadScoreCardViewController = SceneType<Grintafy.UploadScoreCardViewController>(storyboard: Feed.self, identifier: "UploadScoreCardViewController")
        
        static let photosVC = SceneType<Grintafy.PhotosVC>(storyboard: Feed.self, identifier: "PhotosVC")
        
        static let galleryHeaderViewController = SceneType<Grintafy.GalleryHeaderViewController>(storyboard: Feed.self, identifier: "GalleryHeaderViewController")
        
        static let galleryMainViewController = SceneType<Grintafy.GalleryMainViewController>(storyboard: Feed.self, identifier: "GalleryMainViewController")
        
        static let createPostViewController = SceneType<Grintafy.CreatePostViewController>(storyboard: Feed.self, identifier: "CreatePostViewController")
        
        static let postDetailViewController = SceneType<Grintafy.PostDetailViewController>(storyboard: Feed.self, identifier: "PostDetailViewController")

        static let createPostV2ViewController = SceneType<Grintafy.CreatePostV2ViewController>(storyboard: Feed.self, identifier: "CreatePostV2ViewController")
        
        static let inviteRejectPopupViewController = SceneType<Grintafy.InviteRejectPopupViewController>(storyboard: Feed.self, identifier: "InviteRejectPopupViewController")
        
        
    }
    
    enum Home2: StoryboardType {
        
        static let storyboardName = "Home2"
        
        static let leftMenuViewController = SceneType<Grintafy.LeftMenuViewController>(storyboard: Home2.self, identifier: "LeftMenuViewController")
        
        static let searchHeaderViewController = SceneType<Grintafy.SearchHeaderViewController>(storyboard: Home2.self, identifier: "SearchHeaderViewController")
        static let newSearchHeaderViewController = SceneType<Grintafy.NewSearchHeaderVC>(storyboard: Home2.self, identifier: "NewSearchHeaderVC")
        
        static let searchResultsViewController = SceneType<Grintafy.SearchResultsViewController>(storyboard: Home2.self, identifier: "SearchResultsViewController")
        
        static let newSearchViewController = SceneType<Grintafy.NewSearchVC>(storyboard: Home2.self, identifier: "NewSearchVC")
        
        static let newSearchResultsViewController = SceneType<Grintafy.NewSearchResultsVC>(storyboard: Home2.self, identifier: "NewSearchResultsVC")
        
        static let searchViewController = SceneType<Grintafy.SearchViewController>(storyboard: Home2.self, identifier: "SearchViewController")
        
        static let commentsViewController = SceneType<Grintafy.CommentsViewController>(storyboard: Home2.self, identifier: "CommentsViewController")
        
        static let commentDetailViewController = SceneType<Grintafy.CommentDetailViewController>(storyboard: Home2.self, identifier: "CommentDetailViewController")
        
        
    }
    
    

    enum Chat: StoryboardType {
        static let storyboardName = "Chat"
        
        static let chatListViewController = SceneType<Grintafy.ChatListViewController>(storyboard: Chat.self, identifier: "ChatListViewController")
        
        static let chatLogsNewViewController = SceneType<Grintafy.ChatLogsNewVC>(storyboard: Chat.self, identifier: "ChatLogsNewVC")
        
        static let ChatMoreNewViewController = SceneType<Grintafy.ChatMoreNewVC>(storyboard: Chat.self, identifier: "ChatMoreNewVC")
        
        static let chatLogsPlusViewController = SceneType<Grintafy.ChatLogsPlusVC>(storyboard: Chat.self, identifier: "ChatLogsPlusVC")

    }
    
    enum BookAField: StoryboardType {
        static let storyboardName = "BookAField"
        
        static let initialScene = InitialSceneType<Grintafy.BookAFieldViewController>(storyboard: BookAField.self)
        
        
        
        static let addCardViewController = SceneType<Grintafy.AddCardViewController>(storyboard: BookAField.self, identifier: "AddCardViewController")
        
        static let bookAFieldViewController = SceneType<Grintafy.BookAFieldViewController>(storyboard: BookAField.self, identifier: "BookAFieldViewController")
        
        static let fieldDetailViewController = SceneType<Grintafy.FieldDetailViewController>(storyboard: BookAField.self, identifier: "FieldDetailViewController")
        
        static let fieldNewDetailViewController = SceneType<Grintafy.FieldDetailsNewVC>(storyboard: BookAField.self, identifier: "FieldDetailsNewVC")
                
        static let academyDetailViewController = SceneType<Grintafy.AcademyDetailVC>(storyboard: BookAField.self, identifier: "AcademyDetailVC")
        
        static let fieldsListViewController = SceneType<Grintafy.FieldsListViewController>(storyboard: BookAField.self, identifier: "FieldsListViewController")
        
        static let fieldNewListDetailsViewController = SceneType<Grintafy.FieldNewListDetailsVC>(storyboard: BookAField.self, identifier: "FieldNewListDetailsVC")
        

        static let onlinePaymentViewController = SceneType<Grintafy.OnlinePaymentViewController>(storyboard: BookAField.self, identifier: "OnlinePaymentViewController")

        
        static let AcademyListVC = SceneType<Grintafy.AcademyListVC>(storyboard: BookAField.self, identifier: "AcademyListVC")
        
        static let filtersViewController = SceneType<Grintafy.FiltersViewController>(storyboard: BookAField.self, identifier: "FiltersViewController")
        
        static let AcademyFilterVC = SceneType<Grintafy.AcademyFilterVC>(storyboard: BookAField.self, identifier: "AcademyFilterVC")

        
        static let mapViewController = SceneType<Grintafy.MapViewController>(storyboard: BookAField.self, identifier: "MapViewController")
        
        static let AcademyMapVC = SceneType<Grintafy.AcademyMapVC>(storyboard: BookAField.self, identifier: "AcademyMapVC")
        
        static let orderSummaryViewController = SceneType<Grintafy.OrderSummaryViewController>(storyboard: BookAField.self, identifier: "OrderSummaryViewController")
        
        static let academyPaymentViewController = SceneType<Grintafy.AcademyPaymentViewController>(storyboard: BookAField.self, identifier: "AcademyPaymentViewController")
        
        
        
        static let sortViewController = SceneType<Grintafy.SortViewController>(storyboard: BookAField.self, identifier: "SortViewController")
    }
    enum DiscoverGamesFields: StoryboardType {
        static let storyboardName = "DiscoverGamesFields"
        
        static let discoverGamesFiltersViewController = SceneType<Grintafy.DiscoverGamesFiltersViewController>(storyboard: DiscoverGamesFields.self, identifier: "Discover Games Filters ViewController")
        
        static let discoverFieldsGamesViewController = SceneType<Grintafy.DiscoverFieldsGamesViewController>(storyboard: DiscoverGamesFields.self, identifier: "DiscoverFieldsGamesViewController")
        
        static let discoverGamesMapViewController = SceneType<Grintafy.DiscoverGamesMapViewController>(storyboard: DiscoverGamesFields.self, identifier: "DiscoverGamesMapViewController")
        
        static let discoverGamesSortViewController = SceneType<Grintafy.DiscoverGamesSortViewController>(storyboard: DiscoverGamesFields.self, identifier: "DiscoverGamesSortViewController")
        
        static let discoverGamesViewController = SceneType<Grintafy.DiscoverGamesViewController>(storyboard: DiscoverGamesFields.self, identifier: "DiscoverGamesViewController")
        
        static let discoverTryoutsViewController = SceneType<Grintafy.DiscoverTryoutsViewController>(storyboard: DiscoverGamesFields.self, identifier: "DiscoverTryoutsViewController")
        
        static let fdlListMainViewController = SceneType<Grintafy.FDLListMainViewController>(storyboard: DiscoverGamesFields.self, identifier: "FDLListMainViewController")
        
        
        
    }
    enum DiscoverWorkouts:StoryboardType{
        static let storyboardName = "Workouts"
        
        static let discoverWorkouts = SceneType<Grintafy.WorkoutVC>(storyboard: DiscoverWorkouts.self, identifier: "WorkoutVC")
        
        static let workoutDetails = SceneType<Grintafy.WorkoutDetailVC>(storyboard: DiscoverWorkouts.self,identifier: "WorkoutDetailVC")
    }
    
    enum Popups:StoryboardType{
        static let storyboardName = "Popups"
        
        
        static let survayViewController = SceneType<Grintafy.SurvayViewController>(storyboard: Popups.self,identifier: "SurvayViewController")
        
        static let newPopupsViewController = SceneType<Grintafy.NewPopupsViewController>(storyboard: Popups.self,identifier: "NewPopupsViewController")

    }
    
    
    
    enum DiscoverPlayer: StoryboardType {
        static let storyboardName = "DiscoverPlayer"
        
        static let discoverPlayerFilterViewController = SceneType<Grintafy.DiscoverPlayerFilterViewController>(storyboard: DiscoverPlayer.self, identifier: "DiscoverPlayerFilterViewController")
        
        static let discoverPlayerSortViewController = SceneType<Grintafy.DiscoverPlayerSortViewController>(storyboard: DiscoverPlayer.self, identifier: "DiscoverPlayerSortViewController")
        
        static let discoverPlayerViewController = SceneType<Grintafy.DiscoverPlayerViewController>(storyboard: DiscoverPlayer.self, identifier: "DiscoverPlayerViewController")
        
        static let gameListViewController = SceneType<Grintafy.GameListViewController>(storyboard: DiscoverPlayer.self, identifier: "GameListViewController")
    }
    
    enum Home: StoryboardType {
        static let storyboardName = "Home"
        static let initialScene = InitialSceneType<Grintafy.CustomNavigationController>(storyboard: Home.self)
        static let customNavigationController = SceneType<Grintafy.CustomNavigationController>(storyboard: Home.self, identifier: "CustomNavigationController")
        static let mainPageViewController = SceneType<Grintafy.MainPageViewController>(storyboard: Home.self, identifier: "MainPageViewController")
        static let homeTabBarViewController = SceneType<Grintafy.HomeTabBarViewController>(storyboard: Home.self, identifier: "HomeTabBarViewController")
        static let lmRootViewController = SceneType<Grintafy.LMRootViewController>(storyboard: Home.self, identifier: "LMRootViewController")
        static let myGamesViewController = SceneType<Grintafy.MyGamesViewController>(storyboard: Home.self, identifier: "MyGamesViewController")
        static let notificationsViewController = SceneType<Grintafy.NotificationsViewController>(storyboard: Home.self, identifier: "NotificationsViewController")

    }
    
    enum LaunchScreen: StoryboardType {
        static let storyboardName = "LaunchScreen"
        
        static let initialScene = InitialSceneType<UIViewController>(storyboard: LaunchScreen.self)
    }
    
    
    enum Coins: StoryboardType {
        static var storyboardName =  "Coins"
        
        static let initialScene = InitialSceneType<UINavigationController>(storyboard: Coins.self)
        static let objCoinWalletVC = SceneType<Grintafy.CoinWalletVC>(storyboard: Coins.self, identifier: "CoinWalletVC")
        static let CoinDetailVc = SceneType<Grintafy.CoinDetailVc>(storyboard: Coins.self, identifier: "CoinDetailVc")
        static let coinsExpiryDetailVC = SceneType<Grintafy.CoinsExpiryDetailVC>(storyboard: Coins.self, identifier: "CoinsExpiryDetailVC")
        static let CoinPayVC = SceneType<Grintafy.CoinPayVC>(storyboard: Coins.self, identifier: "CoinPayVC")
        static let ChallangeGiftVC = SceneType<Grintafy.ChallangeGiftVC>(storyboard: Coins.self, identifier: "ChallangeGiftVC")
        static let CoinPayDetailsVC = SceneType<Grintafy.CoinPayDetailsVC>(storyboard: Coins.self, identifier: "CoinPayDetailsVC")
        static let CoinsProfileDetails = SceneType<Grintafy.CoinsProfileDetails>(storyboard: Coins.self, identifier: "CoinsProfileDetails")
        static let ProfilePlayerVC = SceneType<Grintafy.ProfilePlayerVC>(storyboard: Coins.self, identifier: "ProfilePlayerVC")
        
        static let DailyStreakCoinVc = SceneType<Grintafy.DailyStreakCoinVc>(storyboard: Coins.self, identifier: "DailyStreakCoinVc")
        static let EarnCoinInfoVc = SceneType<Grintafy.EarnCoinInfoVc>(storyboard: Coins.self, identifier: "EarnCoinInfoVc")
        static let redeemInfoVC = SceneType<Grintafy.RedeemInfoVC>(storyboard: Coins.self, identifier: "RedeemInfoVC")
        static let redeemCodeVC = SceneType<Grintafy.RedeemCodeVC>(storyboard: Coins.self, identifier: "RedeemCodeVC")
        static let redeemProductDetailVC = SceneType<Grintafy.RedeemProductDetailVC>(storyboard: Coins.self, identifier: "RedeemProductDetailVC")
        static let redeemTermsOfUseVC = SceneType<Grintafy.RedeemTermsOfUseVC>(storyboard: Coins.self, identifier: "RedeemTermsOfUseVC")
        
        
    }
    enum Registration: StoryboardType {
        static let storyboardName = "Registration"
        
        static let initialScene = InitialSceneType<UINavigationController>(storyboard: Registration.self)
        
        static let registerLandingPageViewController = SceneType<Grintafy.RegisterLandingPageViewController>(storyboard: Registration.self, identifier: "RegisterLandingPageViewController")
        
        static let registrationLandingPasswordViewController = SceneType<Grintafy.RegistrationLandingPasswordViewController>(storyboard: Registration.self, identifier: "RegistrationLandingPasswordViewController")
        
        static let otpVerificationViewController = SceneType<Grintafy.OtpVerificationViewController>(storyboard: Registration.self, identifier: "OtpVerificationViewController")

        static let registrationSetupProfileViewController = SceneType<Grintafy.RegistrationSetupProfileViewController>(storyboard: Registration.self, identifier: "RegistrationSetupProfileViewController")
        
        static let forgotPasswordViewController = SceneType<Grintafy.ForgotPasswordViewController>(storyboard: Registration.self, identifier: "ForgotPasswordViewController")
        
        static let registrationPositionAndSkillsParentViewController = SceneType<Grintafy.RegistrationPositionAndSkillsParentViewController>(storyboard: Registration.self, identifier: "RegistrationPositionAndSkillsParentViewController")
        
        static let registrationSelectPositionsViewController = SceneType<Grintafy.RegistrationSelectPositionsViewController>(storyboard: Registration.self, identifier: "RegistrationSelectPositionsViewController")
        
        static let registrationAddSkillsViewController = SceneType<Grintafy.RegistrationAddSkillsViewController>(storyboard: Registration.self, identifier: "RegistrationAddSkillsViewController")
        
        static let biometricViewController = SceneType<Grintafy.BiometricViewController>(storyboard: Registration.self, identifier: "BiometricViewController")
        
        static let bioMetricPopUpViewController = SceneType<Grintafy.BioMetricPopUpVC>(storyboard: Registration.self, identifier: "BioMetricPopUpVC")
        
    }
    
    enum LoginAndSignup: StoryboardType {
        static let storyboardName = "LoginAndSignup"
        
        static let initialScene = InitialSceneType<UINavigationController>(storyboard: LoginAndSignup.self)
        
        static let agreementViewController = SceneType<Grintafy.AgreementViewController>(storyboard: LoginAndSignup.self, identifier: "AgreementViewController")
        
        static let countryCodeSearchViewController = SceneType<CountryCodeSearchViewController>(storyboard: LoginAndSignup.self, identifier: "CountryCodeSearchViewController")
        
        static let createLoginViewController = SceneType<Grintafy.CreateLoginViewController>(storyboard: LoginAndSignup.self, identifier: "CreateLoginViewController")
        
        static let customPopUpViewController = SceneType<Grintafy.CustomPopUpViewController>(storyboard: LoginAndSignup.self, identifier: "CustomPopUpViewController")
        
        static let customSTCPopUpViewController = SceneType<Grintafy.STCPayPopupViewController>(storyboard: LoginAndSignup.self, identifier: "STCPayPopupViewController")
        
        static let AcademyRegisterPopupVC = SceneType<Grintafy.AcademyRegisterPopupVC>(storyboard: LoginAndSignup.self, identifier: "AcademyRegisterPopupVC")
        
        static let newPopupAdViewController = SceneType<Grintafy.NewPopupAdVC>(storyboard:LoginAndSignup.self,identifier: "NewPopupAdVC")
        
        static let loginViewController = SceneType<Grintafy.LoginViewController>(storyboard: LoginAndSignup.self, identifier: "LoginViewController")
        
        static let LandingScreenViewController = SceneType<Grintafy.WalkThroughVC>(storyboard: LoginAndSignup.self, identifier: "WalkThroughVC")
        
        static let personalProfileViewController = SceneType<Grintafy.PersonalProfileViewController>(storyboard: LoginAndSignup.self, identifier: "PersonalProfileViewController")
        
        static let phoneNumberViewController = SceneType<Grintafy.PhoneNumberViewController>(storyboard: LoginAndSignup.self, identifier: "PhoneNumberViewController")
        
        static let setUpProfileViewController = SceneType<Grintafy.SetUpProfileViewController>(storyboard: LoginAndSignup.self, identifier: "SetUpProfileViewController")
        
        static let technicalSkillViewController = SceneType<Grintafy.TechnicalSkillViewController>(storyboard: LoginAndSignup.self, identifier: "TechnicalSkillViewController")
        
//        static let tutorialsController = SceneType<Grintafy.TutorialsController>(storyboard: LoginAndSignup.self, identifier: "TutorialsController")
        
        static let verifyViewController = SceneType<Grintafy.VerifyViewController>(storyboard: LoginAndSignup.self, identifier: "VerifyViewController")
        
        static let phoneVerifyPopup = SceneType<Grintafy.PhoneVerificationPopup>(storyboard: LoginAndSignup.self, identifier: "PhoneVerificationPopup")
        
        static let otpVerifyPopup = SceneType<Grintafy.OTPVerificationPopup>(storyboard: LoginAndSignup.self, identifier: "OTPVerificationPopup")
        
        static let deleteAccountVerificationPopup = SceneType<Grintafy.DeleteAccountVerificationPopup>(storyboard: LoginAndSignup.self, identifier: "DeleteAccountVerificationPopup")
        
         static let videoCheckPopup = SceneType<Grintafy.VideoPostPopUpViewController>(storyboard: LoginAndSignup.self, identifier: "VideoPostPopUpViewController")
        
    }
    enum MyBooking: StoryboardType {
        static let storyboardName = "MyBooking"
        
        static let initialScene = InitialSceneType<Grintafy.MyBookingResultsViewController>(storyboard: MyBooking.self)
        
        static let bookingCancelViewController = SceneType<Grintafy.BookingCancelViewController>(storyboard: MyBooking.self, identifier: "BookingCancelViewController")
        
        static let myBookedGameViewController = SceneType<Grintafy.MyBookedGameViewController>(storyboard: MyBooking.self, identifier: "MyBookedGameViewController")
        
        static let myBookingCalenderViewController = SceneType<Grintafy.MyBookingCalenderViewController>(storyboard: MyBooking.self, identifier: "MyBookingCalenderViewController")
        
        static let myBookingResultsViewController = SceneType<Grintafy.MyBookingResultsViewController>(storyboard: MyBooking.self, identifier: "MyBookingResultsViewController")
        
        static let paymentDetailsViewController = SceneType<Grintafy.PaymentDetailsViewController>(storyboard: MyBooking.self, identifier: "PaymentDetailsViewController")
        
        static let upComingBookingViewController = SceneType<Grintafy.UpComingBookingViewController>(storyboard: MyBooking.self, identifier: "UpComingBookingViewController")
    }
    enum MyGames: StoryboardType {
        static let storyboardName = "MyGames"
        
        static let initialScene = InitialSceneType<Grintafy.GameCalenderViewController>(storyboard: MyGames.self)
        
        static let anouncementViewController = SceneType<Grintafy.AnouncementViewController>(storyboard: MyGames.self, identifier: "AnouncementViewController")
        
        static let fieldRatingViewController = SceneType<Grintafy.FieldRatingViewController>(storyboard: MyGames.self, identifier: "FieldRatingViewController")
        
        static let gameCalenderViewController = SceneType<Grintafy.GameCalenderViewController>(storyboard: MyGames.self, identifier: "GameCalenderViewController")
        
        static let gameDetailViewController = SceneType<Grintafy.GameDetailViewController>(storyboard: MyGames.self, identifier: "GameDetailViewController")
        
        static let manOfMatchViewController = SceneType<Grintafy.ManOfMatchViewController>(storyboard: MyGames.self, identifier: "ManOfMatchViewController")
        
        static let myGamesHeaderViewController = SceneType<Grintafy.MyGamesHeaderViewController>(storyboard: MyGames.self, identifier: "MyGamesHeaderViewController")
        
        static let myGamesResultsViewController = SceneType<Grintafy.MyGamesResultsViewController>(storyboard: MyGames.self, identifier: "MyGamesResultsViewController")
        
        static let playerListForRateViewController = SceneType<Grintafy.PlayerListForRateViewController>(storyboard: MyGames.self, identifier: "PlayerListForRateViewController")
        
        static let playerRatingViewController = SceneType<Grintafy.PlayerRatingViewController>(storyboard: MyGames.self, identifier: "PlayerRatingViewController")
        
        static let teamStatusHeaderViewController = SceneType<Grintafy.TeamStatusHeaderViewController>(storyboard: MyGames.self, identifier: "TeamStatusHeaderViewController")
        
        static let teamStatusInvitesResultsViewController = SceneType<Grintafy.TeamStatusInvitesResultsViewController>(storyboard: MyGames.self, identifier: "TeamStatusInvitesResultsViewController")
        
        static let teamStatusResultsViewController = SceneType<Grintafy.TeamStatusResultsViewController>(storyboard: MyGames.self, identifier: "TeamStatusResultsViewController")
        
        static let teamStatusViewController = SceneType<Grintafy.TeamStatusViewController>(storyboard: MyGames.self, identifier: "TeamStatusViewController")
        
        static let teamStatusJoinedResultsViewController = SceneType<Grintafy.TeamStatusJoinedResultsViewController>(storyboard: MyGames.self, identifier: "TeamStatusJoinedResultsViewController")
        
        static let noShowNewViewController = SceneType<Grintafy.NoShowNewViewController>(storyboard: MyGames.self, identifier: "NoShowNewViewController")
        static let selectCaptainViewController = SceneType<Grintafy.SelectCaptainVC>(storyboard: MyGames.self, identifier: "SelectCaptainVC")
        
    }
    enum OtherVC: StoryboardType {
        static let storyboardName = "OtherVC"
        
        static let blockedUserListViewController = SceneType<Grintafy.BlockedUserListViewController>(storyboard: OtherVC.self, identifier: "BlockedUserListViewController")
        
        static let helpViewController = SceneType<Grintafy.HelpViewController>(storyboard: OtherVC.self, identifier: "HelpViewController")
        
        static let reportAProblemViewController = SceneType<Grintafy.ReportAProblemViewController>(storyboard: OtherVC.self, identifier: "ReportAProblemViewController")
        
        static let resetPasswordViewController = SceneType<Grintafy.ResetPasswordViewController>(storyboard: OtherVC.self, identifier: "ResetPasswordViewController")
    }
    enum PickupGame: StoryboardType {
        static let storyboardName = "PickupGame"
        
        static let bookFieldForThisGameViewController = SceneType<Grintafy.BookFieldForThisGameViewController>(storyboard: PickupGame.self, identifier: "BookFieldForThisGameViewController")
        
        static let createTryoutDetailViewController = SceneType<Grintafy.CreateTryoutDetailViewController>(storyboard: PickupGame.self, identifier: "CreateTryoutDetailViewController")
        
        static let createPickupGameViewController = SceneType<Grintafy.CreatePickupGameViewController>(storyboard: PickupGame.self, identifier: "CreatePickupGameViewController")
        
        static let invitePlayerByGroupsVC = SceneType<Grintafy.InvitePlayerByGroupsVC>(storyboard: PickupGame.self, identifier: "InvitePlayerByGroupsVC")
        
        
        static let followersListViewController = SceneType<Grintafy.FollowersListViewController>(storyboard: PickupGame.self, identifier: "FollowersListViewController")
        
        static let invitePlayerViewController = SceneType<Grintafy.InvitePlayerViewController>(storyboard: PickupGame.self, identifier: "InvitePlayerViewController")
        
        
        static let inviteNearbyVC = SceneType<Grintafy.InviteNearbyVC>(storyboard: PickupGame.self, identifier: "InviteNearbyVC")
                
        static let searchToFollowViewController = SceneType<Grintafy.SearchToFollowViewController>(storyboard: PickupGame.self, identifier: "SearchToFollowViewController")
    }
    
    enum Tryout: StoryboardType {
        
        static let storyboardName = "Tryout"
        
        static let createGameViewController = SceneType<Grintafy.CreateGameViewController>(storyboard: Tryout.self, identifier: "CreateGameViewController")
        
        static let createTryoutDetailViewController = SceneType<Grintafy.CreateTryoutDetailViewController>(storyboard: Tryout.self, identifier: "CreateTryoutDetailViewController")
        
        static let playVideoNewVC = SceneType<Grintafy.PlayVideoNewVC>(storyboard: Tryout.self, identifier: "PlayVideoNewVC")
        
        static let tryoutSettingsViewController = SceneType<Grintafy.TryoutSettingsViewController>(storyboard: Tryout.self, identifier: "TryoutSettingsViewController")
        
        static let createGameSettingsViewController = SceneType<Grintafy.CreateGameSettingsViewController>(storyboard: Tryout.self, identifier: "CreateGameSettingsViewController")
        
        static let tryoutInvitePlayerViewController = SceneType<Grintafy.TryoutInvitePlayerViewController>(storyboard: Tryout.self, identifier: "TryoutInvitePlayerViewController")
        
    }
    
    enum PremiumAccount: StoryboardType {
        
        static let storyboardName = "PremiumAccount"
        
        static let grintafyPremiumSubscriptionViewController = SceneType<Grintafy.GrintafyPremiumSubscriptionViewController>(storyboard: PremiumAccount.self, identifier: "GrintafyPremiumSubscriptionViewController")

        static let profileVisitListViewController = SceneType<Grintafy.ProfileVisitListViewController>(storyboard: PremiumAccount.self, identifier: "ProfileVisitListViewController")
        
        static let grintafyPremiumSubsibedViewController = SceneType<Grintafy.GrintafyPremiumSubsibedViewController>(storyboard: PremiumAccount.self, identifier: "GrintafyPremiumSubsibedViewController")
        
        static let quickOrganizerRatingViewController = SceneType<Grintafy.QuickOrganizerRatingViewController>(storyboard: PremiumAccount.self, identifier: "QuickOrganizerRatingViewController")

        static let organizerRatingSelectionViewController = SceneType<Grintafy.OrganizerRatingSelectionViewController>(storyboard: PremiumAccount.self, identifier: "OrganizerRatingSelectionViewController")

        static let organizerRatingViewController = SceneType<Grintafy.OrganizerRatingViewController>(storyboard: PremiumAccount.self, identifier: "OrganizerRatingViewController")

        static let premiumDetailRatingViewController = SceneType<Grintafy.PremiumDetailRatingViewController>(storyboard: PremiumAccount.self, identifier: "PremiumDetailRatingViewController")

        static let playerNewRatingViewController = SceneType<Grintafy.PlayerNewRatingViewController>(storyboard: PremiumAccount.self, identifier: "PlayerNewRatingViewController")

        
        
    }
    
    
    
    enum SideMenu: StoryboardType {
        static let storyboardName = "SideMenu"
        
        static let whatsNewViewController = SceneType<Grintafy.WhatsNewViewController>(storyboard: SideMenu.self, identifier: "WhatsNewViewController")
        
        
        static let editWhoIPlayedForVC = SceneType<Grintafy.EditWhoIPlayedForVC>(storyboard: SideMenu.self, identifier: "EditWhoIPlayedForVC")
        
        static let initialScene = InitialSceneType<Grintafy.PromotionsViewController>(storyboard: SideMenu.self)
        
        static let changePasswordViewController = SceneType<Grintafy.ChangePasswordViewController>(storyboard: SideMenu.self, identifier: "ChangePasswordViewController")

        static let feedDetailsVC = SceneType<Grintafy.FeedDetailsVC>(storyboard: SideMenu.self, identifier: "FeedDetailsVC")
        
        static let changeLanguageViewController = SceneType<Grintafy.ChangeLanguageViewController>(storyboard: SideMenu.self, identifier: "ChangeLanguageViewController")
        
        static let biometricsNewVC = SceneType<Grintafy.BiometricsNewVC>(storyboard: SideMenu.self, identifier: "BiometricsNewVC")
        
        
        static let editProfileViewController = SceneType<Grintafy.EditProfileViewController>(storyboard: SideMenu.self, identifier: "EditProfileViewController")
        
        static let profileNewViewController = SceneType<Grintafy.ProfileNewViewController>(storyboard: SideMenu.self, identifier: "ProfileNewViewController")
        
        static let successStoreViewController = SceneType<Grintafy.SuccessStoreVC>(storyboard: SideMenu.self, identifier: "SuccessStoreVC")
        
        static let discoverPlayerListNewViewController = SceneType<Grintafy.DiscoverPlayerListNewVC>(storyboard: SideMenu.self, identifier: "DiscoverPlayerListNewVC")
        
        static let discoverPlayerListingFilterNewViewController = SceneType<Grintafy.DiscoverPlayerListingFilterVC>(storyboard: SideMenu.self, identifier: "DiscoverPlayerListingFilterVC")
        
        static let playerListingSortNewViewController = SceneType<Grintafy.PlayerListingSortVC>(storyboard: SideMenu.self, identifier: "PlayerListingSortVC")
        

        static let profileStatsSegmentedViewController = SceneType<Grintafy.ProfileStatsSegmentedVC>(storyboard: SideMenu.self, identifier: "ProfileStatsSegmentedVC")
        
        static let followersListViewController = SceneType<Grintafy.FollowersListViewController>(storyboard: SideMenu.self, identifier: "FollowersListViewController")
        
        static let likedFieldsViewController = SceneType<Grintafy.LikedFieldsViewController>(storyboard: SideMenu.self, identifier: "LikedFieldsViewController")
        
        static let managePaymentViewController = SceneType<Grintafy.ManagePaymentViewController>(storyboard: SideMenu.self, identifier: "ManagePaymentViewController")
        
        static let privacyPolicyViewController = SceneType<Grintafy.PrivacyPolicyViewController>(storyboard: SideMenu.self, identifier: "PrivacyPolicyViewController")
        
        static let profilePostsViewController = SceneType<Grintafy.ProfilePostsViewController>(storyboard: SideMenu.self, identifier: "ProfilePostsViewController")
        
        static let profileNewPostViewController = SceneType<Grintafy.ProfileNewPostViewController>(storyboard: SideMenu.self, identifier: "ProfileNewPostViewController")
        
        
        static let profileStatsViewController = SceneType<Grintafy.ProfileStatsViewController>(storyboard: SideMenu.self, identifier: "ProfileStatsViewController")
        
        static let profileStatsNewViewController = SceneType<Grintafy.ProfileStatsNewVC>(storyboard: SideMenu.self, identifier: "ProfileStatsNewVC")
        
        static let profileInfoVC = SceneType<Grintafy.ProfileInfoVC>(storyboard: SideMenu.self, identifier: "ProfileInfoVC")
        
        static let profileVideosVC = SceneType<Grintafy.ProfileVideosVC>(storyboard: SideMenu.self, identifier: "ProfileVideosVC")

        static let profileDashboardVC = SceneType<Grintafy.ProfileDashboardVC>(storyboard: SideMenu.self, identifier: "ProfileDashboardVC")
        
        static let profileViewController = SceneType<Grintafy.ProfileViewController>(storyboard: SideMenu.self, identifier: "ProfileViewController")
        
        static let promotionsViewController = SceneType<Grintafy.PromotionsViewController>(storyboard: SideMenu.self, identifier: "PromotionsViewController")
        
        static let ratingByPeopleViewController = SceneType<Grintafy.RatingByPeopleViewController>(storyboard: SideMenu.self, identifier: "RatingByPeopleViewController")
        
        static let reportProblemViewController = SceneType<Grintafy.ReportProblemViewController>(storyboard: SideMenu.self, identifier: "ReportProblemViewController")
        
        static let settingsViewController = SceneType<Grintafy.SettingsViewController>(storyboard: SideMenu.self, identifier: "SettingsViewController")
        
        static let termsOfServiceViewController = SceneType<Grintafy.TermsOfServiceViewController>(storyboard: SideMenu.self, identifier: "TermsOfServiceViewController")
        
        static let eliteViewController = SceneType<Grintafy.TheEliteViewController>(storyboard: SideMenu.self, identifier: "TheEliteViewController")
        
        static let topViewController = SceneType<Grintafy.TopViewController>(storyboard: SideMenu.self, identifier: "TopViewController")
        
        static let topListViewController = SceneType<Grintafy.TopListViewController>(storyboard: SideMenu.self, identifier: "TopListViewController")
        
        static let organiserRatingDetailViewControler = SceneType<Grintafy.OrganiserRatingDetailViewControler>(storyboard: SideMenu.self, identifier: "OrganiserRatingDetailViewControler")
        
        static let topRatingsFilterVC = SceneType<Grintafy.TopRatingsFilterVC>(storyboard: SideMenu.self, identifier: "TopRatingsFilterVC")
        
        static let monthWeekFilterVC = SceneType<Grintafy.MonthWeekFilterVC>(storyboard: SideMenu.self, identifier: "MonthWeekFilterVC")
        
        static let gameRequestFilterVC = SceneType<Grintafy.GameRequestFilterViewController>(storyboard: SideMenu.self, identifier: "GameRequestFilterViewController")
        
        static let profileAchievementsVC = SceneType<Grintafy.ProfileAchievementsVC>(storyboard: SideMenu.self, identifier: "ProfileAchievementsVC")
        
        static let achievedPointsViewController = SceneType<Grintafy.AchievedPointsViewController>(storyboard: SideMenu.self, identifier: "AchievedPointsViewController")
        
        static let achivedPointsResultVC = SceneType<Grintafy.AchivedPointsResultVC>(storyboard: SideMenu.self, identifier: "AchivedPointsResultVC")
        
        static let achievmentJourneyInfoPopupVC = SceneType<Grintafy.AchievmentJourneyInfoPopupVC>(storyboard: SideMenu.self, identifier: "AchievmentJourneyInfoPopupVC")
        
        static let achievmentJourneyInfoShieldPopupVC = SceneType<Grintafy.AchievmentJourneyInfoShieldPopupVC>(storyboard: SideMenu.self, identifier: "AchievmentJourneyInfoShieldPopupVC")
        
        static let achievmentSummaryInfoPopupVC = SceneType<Grintafy.AchievmentSummaryPopupVC>(storyboard: SideMenu.self, identifier: "AchievmentSummaryPopupVC")
        
        static let playerShieldChangedPopupVC = SceneType<Grintafy.PlayerShieldChangedPopupVC>(storyboard: SideMenu.self, identifier: "PlayerShieldChangedPopupVC")
        
        static let categoryChangedPopupVC = SceneType<Grintafy.CategoryChangedPopupVC>(storyboard: SideMenu.self, identifier: "CategoryChangedPopupVC")

    }
    
    enum ChallengeV2: StoryboardType {
        static let storyboardName = "ChallengeV2"
        
        static let challengeDetail = SceneType<Grintafy.ChallengeDetail>(storyboard: ChallengeV2.self, identifier: "ChallengeDetail")
            
        static let postChallengeCategories = SceneType<Grintafy.PostChallengeCategories>(storyboard: ChallengeV2.self, identifier: "PostChallengeCategories")
        
        static let positionFeedFilterVC = SceneType<Grintafy.PositionFeedFilterVC>(storyboard: ChallengeV2.self, identifier: "PositionFeedFilterVC")
        
        static let challengeDetailVideoPlayerVC = SceneType<Grintafy.ChallengeDetailVideoPlayerVC>(storyboard: ChallengeV2.self, identifier: "ChallengeDetailVideoPlayerVC")

        
    }
    
    enum ClubV2: StoryboardType {
        static let storyboardName = "ClubV2"
        static let clubVc = SceneType<Grintafy.ClubVc>(storyboard: ClubV2.self, identifier: "ClubVc")
        static let clubNewVC = SceneType<Grintafy.ClubNewVC>(storyboard: ClubV2.self, identifier: "ClubNewVC")
        static let clubChallengesNewVC = SceneType<Grintafy.ClubChallengesNewVC>(storyboard: ClubV2.self, identifier: "ClubChallengesNewVC")
        static let clubChallengesWinnerAllNewVC = SceneType<Grintafy.WinnerAllNewVC>(storyboard: ClubV2.self, identifier: "WinnerAllNewVC")
        static let clubMarketPlaceVC = SceneType<Grintafy.ClubMarketPlaceVC>(storyboard: ClubV2.self, identifier: "ClubMarketPlaceVC")
        static let clubTryoutNewVC = SceneType<Grintafy.ClubTryoutNewVC>(storyboard: ClubV2.self, identifier: "ClubTryoutNewVC")
        static let allClubVc = SceneType<Grintafy.AllClubVc>(storyboard: ClubV2.self, identifier: "AllClubVc")
        static let clubProfileVc = SceneType<Grintafy.ClubProfileVc>(storyboard: ClubV2.self, identifier: "ClubProfileVc")
        static let allClubChallengesVc = SceneType<Grintafy.AllClubChallengesVc>(storyboard: ClubV2.self, identifier: "AllClubChallengesVc")
        static let clubChallengeWinnerSubmissionVC = SceneType<Grintafy.ClubChallengeWinnerSubmissionVC>(storyboard: ClubV2.self, identifier: "ClubChallengeWinnerSubmissionVC")
        static let clubChallengeSubmissionMXVC = SceneType<Grintafy.ChallengeSubmissionMXVC>(storyboard: ClubV2.self, identifier: "ChallengeSubmissionMXVC")
        static let allClubTryoutsVc = SceneType<Grintafy.AllClubTryoutsVc>(storyboard: ClubV2.self, identifier: "AllClubTryoutsVc")
        static let allClubCampVc = SceneType<Grintafy.AllClubCampVc>(storyboard: ClubV2.self, identifier: "AllClubCampVc")
        static let allClubPostVc = SceneType<Grintafy.AllClubPostVc>(storyboard: ClubV2.self, identifier: "AllClubPostVc")
        static let clubCampDetailVc = SceneType<Grintafy.ClubCampDetailVc>(storyboard: ClubV2.self, identifier: "ClubCampDetailVc")
        static let campAboutVc = SceneType<Grintafy.CampAboutVc>(storyboard: ClubV2.self, identifier: "CampAboutVc")
        static let campDescriptionVc = SceneType<Grintafy.CampDescriptionVc>(storyboard: ClubV2.self, identifier: "CampDescriptionVc")
        static let campCoachesVc = SceneType<Grintafy.CampCoachesVc>(storyboard: ClubV2.self, identifier: "CampCoachesVc")
        static let tryoutDetailVc = SceneType<Grintafy.TryoutDetailVc>(storyboard: ClubV2.self, identifier: "TryoutDetailVc")
        static let coachDescriptionVc = SceneType<Grintafy.CoachDescriptionVc>(storyboard: ClubV2.self, identifier: "CoachDescriptionVc")
        static let clubChallengeDetailVc = SceneType<Grintafy.ClubChallengeDetailVc>(storyboard: ClubV2.self, identifier: "ClubChallengeDetailVc")
        static let clubChallengeSubDetailVc = SceneType<Grintafy.ClubSubChallengeVC>(storyboard: ClubV2.self, identifier: "ClubSubChallengeVC")
        static let clubChallengeVoteVc = SceneType<Grintafy.ClubChallengeVoteVc>(storyboard: ClubV2.self, identifier: "ClubChallengeVoteVc")
        static let clubChallengeNewSubmissionVC = SceneType<Grintafy.ClubChallengeNewSubmissionVC>(storyboard: ClubV2.self, identifier: "ClubChallengeNewSubmissionVC")
        static let clubProfileTryoutVc = SceneType<Grintafy.ClubProfileTryoutVc>(storyboard: ClubV2.self, identifier: "ClubProfileTryoutVc")
    }
}

enum StoryboardSegue {
}
// swiftlint:enable explicit_type_interface identifier_name line_length type_body_length type_name

private final class BundleToken {}
