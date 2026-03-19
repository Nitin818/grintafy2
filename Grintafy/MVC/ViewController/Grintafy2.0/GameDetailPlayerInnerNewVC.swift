//
//  GameDetailPlayerInnerNewVC.swift
//  Grintafy
//
//  Created by admin on 24/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import SDWebImage
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import FirebaseAnalytics

class GameDetailPlayerInnerNewVC: UIViewController,AnouncementViewControllerDelegate {
    
    @IBOutlet weak var lblNoDataPlayer: UILabel!
    @IBOutlet weak var viewNoDataPlayer: UIView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var containerViewOrganizerViewSegmentController: UIView!
    @IBOutlet weak var tableViewJoinedPositions: UITableView!
    @IBOutlet weak var lblPlayersTxxxtt: UILabel!
    @IBOutlet weak var lblJoinedCount: UILabel!
    @IBOutlet weak var viewCaptainVSCaptainTeam: UIView!
    @IBOutlet var btnSelectTeamAB: [UIButton]!
    @IBOutlet weak var viewContainerCaptainVSCaptain: UIView!
    
    @IBOutlet weak var stackViewPlayed: UIStackView!
    @IBOutlet weak var viewSelectionSegmentsPlayedOrganizer: AnimatableView!
    @IBOutlet weak var viewPlayedGameActionsTypes: UIView!
    @IBOutlet weak var viewReview: UIView!
    
    @IBOutlet weak var btnGameSectionInPlayedGameDetail: UIButton!
    @IBOutlet weak var btnReviewSectionInPlayedGameDetail: UIButton!
    
    
    @IBOutlet weak var viewNoShow: UIView!
    @IBOutlet weak var lblNoShowtext: UILabel!
    @IBOutlet weak var lblNoShowSubtitleTxt: UILabel!
    
    @IBOutlet weak var viewNewJoinedPlayer: UIView!
    @IBOutlet weak var lblJoinedPlayerTxt: UILabel!
    @IBOutlet weak var lblJoinedPlayerSubtitlee: UILabel!
    
    @IBOutlet weak var viewScoreCard: UIView!
    @IBOutlet weak var lblUploadScoreTxt: UILabel!
    @IBOutlet weak var lblUploadScoreSubtitle: UILabel!
    
    @IBOutlet weak var viewManOfMatch: UIView!
    @IBOutlet weak var lblSelectManOfMatchTxt: UILabel!
    @IBOutlet weak var lblManOfTheMatchSubtitle: UILabel!
    @IBOutlet weak var viewDeclaredManOfTheMatchPlayer: UIView!
    @IBOutlet weak var imageViewManOfTheMatchPlayer: GrintafyPlayerCardImageView!
    
    
    @IBOutlet weak var viewRatePlayers: UIView!
    @IBOutlet weak var lblRatePlayerSubtitle: UILabel!
    @IBOutlet weak var lblRatePlayerss: UILabel!
    @IBOutlet weak var lblAlreadyRatedPlayers: UILabel!
    
    @IBOutlet weak var viewFieldRating: UIView!
    @IBOutlet weak var lblFieldRatingtxr: UILabel!
    @IBOutlet weak var lblFieldRatingSubtitle: UILabel!
    
    @IBOutlet weak var viewRateOrganizer: UIView!
    @IBOutlet weak var lblRateOrganiserTxt: UILabel!
    @IBOutlet weak var lblRateOrganiserSubtitle: UILabel!
    @IBOutlet weak var lblAlreadyRatedOrganizer: UILabel!
    
    @IBOutlet weak var viewPaymentSummary: UIView!
    @IBOutlet weak var lblPaymentSummaryTxt: UILabel!
    @IBOutlet weak var lblPaymentSummarySubtitle: UILabel!
    
    @IBOutlet weak var tableViewReviews: UITableView!
    @IBOutlet weak var lblReviewsNoDataFound: UILabel!
    @IBOutlet weak var lblNoReviewTxtt: UILabel!
    @IBOutlet weak var viewReviewNoData: UIView!
    @IBOutlet weak var lblReviewAverageRating: UILabel!
    @IBOutlet weak var lblAllReviewText: UILabel!
    
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var labelNoResult: UILabel!
    
    @IBOutlet weak var imgGrid: UIImageView!
    @IBOutlet weak var btnGrid: UIButton!
    @IBOutlet weak var mainInnerViewBottomConstraint: NSLayoutConstraint!
    
    
    
    @IBOutlet weak var imgViewOrganiser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblOrganiserTxtt: UILabel!
    @IBOutlet weak var lblOrganizerUsername: UILabel!
    @IBOutlet weak var imageViewCall: UIImageView!
    @IBOutlet weak var imageViewChat: UIImageView!
    @IBOutlet weak var viewUserNameBottomHeaderLine: UIImageView!
    @IBOutlet weak var stackViewAnnouncementAndGroupChat: UIView!
    @IBOutlet weak var btnAnnoucement: UIButton!
    @IBOutlet weak var lblAnouncementText: UILabel!
    @IBOutlet weak var btnGroupChat: UIButton!
    @IBOutlet weak var lblGroupChatTxt: UILabel!
    @IBOutlet weak var lblTeamSortingTxt: UILabel!
    
    @IBOutlet weak var lblGameDescriptionText: UILabel!
    @IBOutlet weak var lblDesc: UILabel!
    @IBOutlet weak var btnSeeMore: UIButton!
    @IBOutlet weak var lblDescHeightConstraint: NSLayoutConstraint! //30

    @IBOutlet weak var organiserStackview: UIStackView!
    @IBOutlet weak var descriptionView: UIView!
    @IBOutlet weak var viewTeamSorting: UIView!
    
    @IBOutlet weak var viewAttendence: UIView!
    @IBOutlet weak var lblAttendenceTitle: UILabel!
    @IBOutlet weak var lblAttendenceDesc: UILabel!
    
    @IBOutlet weak var viewTimerManOfMatch: UIView!
    @IBOutlet weak var lblManOfMatchTimer: UILabel!
    
    @IBOutlet weak var viewManOfTheMatchAlreadyVoted: UIView!
    @IBOutlet weak var lblManOfTheMatchAlreadyVoted: UILabel!
    @IBOutlet weak var viewManOfMatchHeightConstraint: NSLayoutConstraint! //82
    @IBOutlet weak var VoteManOfTheMatchBGHeightConstraint: NSLayoutConstraint!//82
    
    @IBOutlet weak var viewAlreadyVotedTopConstarint: NSLayoutConstraint!
    @IBOutlet weak var stackViewVotedCenterConstraint: NSLayoutConstraint!
    @IBOutlet weak var stackViewVotedCenter2Constraint: NSLayoutConstraint!
    @IBOutlet weak var viewVoteTimerWidthConstraint: NSLayoutConstraint!
    
    //MARK: - GameDetail Model
    var titleText = "Game Detail"
    var gameDetailModel : GameDetailModel?{
        didSet{
            //  viewDiscount?.isHidden = (gameDetailModel?.data?.promo ?? false) == false
            mainView?.isHidden = false
            organiserStackview?.isHidden = false
            descriptionView?.isHidden = false
            if self.gameDetailModel?.data?.tryOut == true{
                self.titleText = "Tryout Detail".localized
            }
            self.isCreator = ^gameDetailModel?.data?.isCreator
            self.captainVSCaptain = ^gameDetailModel?.data?.captainVsCaptain
            self.captainSet = ^gameDetailModel?.data?.captainSet
            //            paymentDisplayData()
                        initialSetUp()
        }
    }
    var clouserOpenVoteForManOfTheMatch:((Bool)->())?
    var clouserIsRedirectedFromChatToRatePlayer:(()->())?
    var clouserShowAcceptReject:((Bool)->())?
    var txtDescHeight = 0.0
    var controllerTypee = ""
    var statusScreen = false
    var currentCaptainTeamSegment = 0
    var gameSectionType : GameSectionType?
    var isCreator = false // only for flow not used this paramter for foward screen check
    var captainVSCaptain = false
    var captainSet = false
    weak var delegate : GameDetailViewControllerDelegate?
    weak var declineDelegate:GameDeclinedProtocol?
    var voteScreenRedirection = false
    var nextPageEmpty = false
    
    var isWithDrawSpecial = false // this is used when user first click on send Request Button - > change that title to 'WithDraw' -> api hit to show with draw game popUp
    
    var isGroundID : String?
    var isFromUpComingBooking = false
    var isUpdationCountNeeded = false
    var isStandByPlayer : Bool?
    var isFromNotification = false
    var isRequest = false
    var isFromDiscover = false
    var isOpenVoting = false
    let vc = StoryboardScene.LoginAndSignup.videoCheckPopup.instantiate()
    var autoJoinRequestAlreadySent = false
    var isFromOpenInvite = false
    var teamCaptain = "A"
    var shouldOpenTeamSorting = false
    var shouldRefreshTeam = false
    var shouldShowTeamFormation = false
    var shouldHitAutoShuffle = false
    var isPagination = false
    var gamePlayerData : GamePlayerDetailData?
    var loadFirstTime = true
    
    private var isStcPayGame:Bool{
        return ^gameDetailModel?.data?.isStcPay
    }
    var isFirstTime = true
    var gameId:String? = nil
    var reviews:[ReviewData] = []{
        didSet{
            
              tableViewReviews.reloadData()
            if ^(reviews.isEmpty){
                  self.tableViewReviews.tableHeaderView = nil
            }
        }
    }
    var clouserInviteText:((String)->())?
    var shouldShowLoader = true
    var isRedirectedFromChat = false
    var isRedirectedFromChatToRatePlayer = false
    var gameIdFromChat:String?
    var segmentedViewController = SJSegmentedViewController()
    var selectedSegment  : SJSegmentTab?
    var teamAVC : CaptainVSCaptainTeamVC?
    var teamBVC  : CaptainVSCaptainTeamVC?
    var comeFrom: Comefrom?
    var teamStatusVC :TeamStatusViewController?
    
    var gameDetail:((GameDetailModel)->())?
    var estimateHeaderHeight: CGFloat = 0
    var grintaHeaderView: GrintaCardHeaderView?
    var dataShow = true
    var timer = Timer()
    var isTimerRunning = false
    var seconds = 60
    
    @IBOutlet weak var tableInsideView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        let nib = UINib(nibName: CellIdentifiers.grintaCardHeaderView.rawValue, bundle: nil)
        tableViewJoinedPositions?.register(nib, forHeaderFooterViewReuseIdentifier: CellIdentifiers.grintaCardHeaderView.rawValue)
        
        tableViewReviews.rowHeight = UITableView.automaticDimension
        tableViewReviews.estimatedRowHeight = 100
        tableViewReviews.delegate = self
        tableViewReviews.dataSource = self
        
        tableViewJoinedPositions.delegate = self
        tableViewJoinedPositions.dataSource = self
        
        if #available(iOS 15.0, *) {
            tableViewJoinedPositions.sectionHeaderTopPadding = 0
        }
        
        lblNoReviewTxtt.text = "No Data Found".localized
        lblNoDataPlayer.text = "No Data Found".localized
        lblAllReviewText.text = "All Reviews".localized
        lblPlayersTxxxtt?.text = "Players".localized
        btnGameSectionInPlayedGameDetail?.setTitle("GameSectionn".localized, for: .normal)
        btnReviewSectionInPlayedGameDetail?.setTitle("ReviewsPlayed".localized, for: .normal)
        
        btnSeeMore?.setTitle("seeMore".localized, for: .normal)
        lblGroupChatTxt?.text = "Group Chat".localized
        lblAnouncementText?.text = "Announcement".localized
        lblTeamSortingTxt?.text = "Team Sorting".localized
        btnSelectTeamAB?[0].setTitle("Team A".localized, for: .normal)
        btnSelectTeamAB?[1].setTitle("Team B".localized, for: .normal)
    }
    
//    override func viewDidDisappear(_ animated: Bool) {
//        super.viewDidDisappear(animated)
//        timer.invalidate()
//        isTimerRunning = false
//    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if isRedirectedFromChat{
            self.apiGetGameDetail(gameId: ^gameId, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )
        }else{
            if gameDetailModel?.data?._id == nil {
                self.apiGetGameDetail(gameId: ^gameId, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false")
            }
        }
    }
    
    //MARK:- Select Segment Title Action
    func moveSegment(_ sender: UIButton) {
        
        var count = 0
        btnSelectTeamAB.forEach { (button) in
            
            if count != sender.tag {
                
                //button.setTitleColor(UIColor(hexString: "#CCCCCC"), for: .normal)
                button.setBackgroundColor(UIColor(hexString: "333333"), forState: .normal)
            }
            
            count += 1
        }
        
        //        btnSelectTeamAB[sender.tag].setTitleColor(UIColor.white, for: .normal)
        //scrollViewAnimate(sender)
        btnSelectTeamAB[sender.tag].setBackgroundColor(UIColor(hexString: "42C55A"), forState: .normal)
    }
    
    func openVoteForManOfTheMatch(isNeedRedirectionAnimation:Bool = true){
        
        clouserOpenVoteForManOfTheMatch?(isNeedRedirectionAnimation)
        
      /*  if gameDetailModel?.data?.completed == false  {
            
            Alerts.shared.show(alert: "Alert".localized, message: "Game is ongoing, you can vote for man of the match after the game is finished".localized, type: .info)
            
            return
            
        } else if gameDetailModel?.data?.expired == true {
            
            return
        }
        
        if gameDetailModel?.data?.joinedCount == 0 {return}
        
        
        if (^gameDetailModel?.data?.iVoted){
            
            
            if self.gameDetailModel?.data?.joinedCount == 0{return}
            
            let vc = StoryboardScene.Games.manOfTheMatchViewController.instantiate()
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
            if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
                vc.momDeclared = true
            }
            vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
            vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
            vc.isFromVoteManOfTheMatch = true
            self.navigationController?.pushViewController(vc, animated: isNeedRedirectionAnimation)
            
        }else{
            
            if (^self.gameDetailModel?.data?.joinedCount < 5){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
                return
            }
            
            let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
            vc.blockOpenLeftForVoting = { [weak self] (gameData) in
                self?.gameDetailModel = gameData
                self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: false)
            }
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.gameCompleted = ^gameDetailModel?.data?.completed
            vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById
            vc.isCreator = self.isCreator
            vc.gameSectionType = self.gameSectionType
            
            pushVC(vc)
        }*/
    }
    
    //MARK: - Custom Method
    
    
    func isSingleLine(label: UILabel) -> Bool {
        guard let text = label.text, let font = label.font else { return true }
        
        let maxWidth = label.bounds.width
        let textAttributes: [NSAttributedString.Key: Any] = [.font: font]
        
        let size = (text as NSString).boundingRect(
            with: CGSize(width: CGFloat.greatestFiniteMagnitude, height: label.bounds.height),
            options: [.usesLineFragmentOrigin, .usesFontLeading],
            attributes: textAttributes,
            context: nil
        )
        
        return size.width <= maxWidth
    }
    
    func updateLabelHeight(for text: String,heightIncrease:Bool) {
        lblDesc.text = text
        if heightIncrease == true{
            lblDesc.numberOfLines = 0
        }else{
            lblDesc.numberOfLines = 1
        }
        
        let maxWidth = lblDesc.frame.width
        let font = lblDesc.font ?? UIFont.systemFont(ofSize: 17)

        let size = CGSize(width: maxWidth, height: .greatestFiniteMagnitude)
        let estimatedSize = NSString(string: text).boundingRect(
            with: size,
            options: [.usesLineFragmentOrigin, .usesFontLeading],
            attributes: [.font: font],
            context: nil
        ).size
        if heightIncrease == true{
            lblDescHeightConstraint.constant = ceil(estimatedSize.height)
        }else{
            lblDescHeightConstraint.constant = 30
        }
        view.layoutIfNeeded()
    }
    
    func initialSetUp () {
        
        self.view.isHidden = false
        
//        btnSupport?.isHidden = !(^gameDetailModel?.data?.isStcPay && ^gameDetailModel?.data?.isPartOf)

        setUpPagination()
        isStandByPlayer = ^self.gameDetailModel?.data?.isStandBy
        if L102Language.isRTL {
            
            segmentedViewController.delegate?.didMoveToPage!(teamAVC!, segment: segmentedViewController.segments[1], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(3 , animated: true)//todo sj
            
        } else {
            
            segmentedViewController.delegate?.didMoveToPage!(teamAVC!, segment: segmentedViewController.segments[0], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)//todo sj
        }
        
        segmentedViewController.segmentedScrollView.layoutIfNeeded()
        lblDesc?.textAlignment = L102Language.isRTL ? .right : .left

        
        guard let model = gameDetailModel?.data else { return }
        lblDesc?.text = model.description
        lblDesc.numberOfLines = 1
        
        if let desc = self.lblDesc{
            if self.isSingleLine(label: desc) {
                print("Text is single line")
                self.btnSeeMore?.isHidden = true
            } else {
                print("Text is multi-line or overflows")
            }
        }
        
        
        setCommonGameDetailData()
        
        
        if ^model.tryOut{
            lblGameDescriptionText?.text = "Tryout Description".localized
        }else{
            lblGameDescriptionText?.text = "Game Description".localized
        }
        
        if (gameSectionType == nil){
            gameSectionType = self.getGameType(keyType:^gameDetailModel?.data?.keyType)
         
        }

        if (isCreator){
            
            gameSectionType = .Created
            tableViewJoinedPositions.isHidden = true
            containerViewOrganizerViewSegmentController.isHidden = false
            stackViewPlayed.isHidden = true
            
        }else{
            tableViewJoinedPositions.isHidden = false
         //   viewNoData.isHidden = gameDetailModel?.data?.joinedPositionNew?.count ?? 0 > 0
            containerViewOrganizerViewSegmentController.isHidden = true
            stackViewPlayed.isHidden = true
        }
        
        
        imageViewCall.addTapGesture { _ in
            self.actionCallToGameOwner(self.imageViewCall!)
        }
        
        imageViewChat.addTapGesture { _ in
            self.actionMsgToOwner(self.imageViewChat!)
        }
        
        imgViewOrganiser.addTapGesture {[weak self] (gesture) in
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            vc.otherUserId = ^self?.gameDetailModel?.data?.createdById
            
            ez.topMostVC?.pushVC(vc)
            
        }
        

        
        
        if titleText == "Tryout Detail".localized {
            
            lblGroupChatTxt?.text = "Tryout group".localized
            lblOrganiserTxtt?.text = "OrganizerTryout".localized
            
            if gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0 && !isCreator{
                viewNoData.isHidden = true
                viewNoDataPlayer?.isHidden = false
            }else{
                viewNoData.isHidden = true
                viewNoDataPlayer?.isHidden = true
            }
        }
        
        if (gameDetailModel?.data?.tryOut == true && gameDetailModel?.data?.settings?.showPlayers == false) {
           // viewNoData.isHidden = true
            if gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0 && !isCreator{
                viewNewJoinedPlayer?.isHidden = true
                tableViewJoinedPositions?.isHidden = true
                viewPlayedGameActionsTypes?.isHidden = true
                stackViewPlayed?.isHidden = true
                viewNoData?.isHidden = true
                viewNoDataPlayer?.isHidden = false
                labelNoResult?.text = "tryout.playerHidden".localized
            }
            else{
                if !isCreator{
                    viewNewJoinedPlayer?.isHidden = true
                    tableViewJoinedPositions?.isHidden = false
                    viewPlayedGameActionsTypes?.isHidden = true
                    stackViewPlayed?.isHidden = true
                    viewNoData?.isHidden = true
                    viewNoDataPlayer?.isHidden = false
                    labelNoResult?.text = "tryout.playerHidden".localized
                    lblNoDataPlayer?.text = "tryout.playerHidden".localized
                }else{
                    viewNoData?.isHidden = true
                }
            }
        } else {
          //  viewNoData.isHidden = false
            
            if isCreator{
                tableViewJoinedPositions?.isHidden = true
            }else{
                tableViewJoinedPositions?.isHidden = false
                
            
                imgGrid.image = UIImage(named: "GridPlayerNewIcon")
                estimateHeaderHeight = 500
                tableViewJoinedPositions.isHidden = false
                viewNoDataPlayer.isHidden = true
                
                if gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0 && !isCreator{
                    viewNoDataPlayer?.isHidden = false
                }
                
            }
            
            viewNewJoinedPlayer?.isHidden = false
            viewPlayedGameActionsTypes?.isHidden = true
            stackViewPlayed?.isHidden = true
            viewNoData?.isHidden = true
            
        }
        
//
        if (^gameDetailModel?.data?.started){
            
            gameSectionType = .Played
        }
        
        if (^gameDetailModel?.data?.settings?.autoJoin && ^gameDetailModel?.data?.isPartOf){
            gameSectionType = .Upcoming
        }

        if captainVSCaptain == true || captainSet == true{
            if gameDetailModel?.data?.promo == true{

                
            }else{

            }
            
            if ^model.tryOut{
                lblOrganiserTxtt?.text = "OrganizerTryout".localized
            }else{
                lblOrganiserTxtt?.text = "Organizer".localized
            }
            
            if gameDetailModel?.data?.teamB?.count == 0{
                btnSelectTeamAB.forEach { btn in
                    if btn.tag == 0{
                        btn.alpha = 1
                        btn.isUserInteractionEnabled = true
                    }else{
                        btn.alpha = 0.5
                        btn.isUserInteractionEnabled = false
                    }
                }
            }else{
                btnSelectTeamAB[0].alpha = 1
                btnSelectTeamAB[0].isUserInteractionEnabled = true
                btnSelectTeamAB[1].alpha = 1
                btnSelectTeamAB[1].isUserInteractionEnabled = true
                
                btnSelectTeamAB.forEach { btn in
                    btn.alpha = 1
                    btn.isUserInteractionEnabled = true
                }
            }
        }
        
        if ^model.tryOut{
            lblOrganiserTxtt?.text = "OrganizerTryout".localized
        }else{
            lblOrganiserTxtt?.text = "Organizer".localized
        }

        
        if L102Language.isRTL{
            if ^model.tryOut{
                lblSelectManOfMatchTxt?.text = "صوت لأفضل لاعب في تجربة الأداء"
                lblManOfTheMatchSubtitle?.isHidden = false
                
            }else{
                lblSelectManOfMatchTxt?.text = "Select man of the match".localized
                lblManOfTheMatchSubtitle?.isHidden = false
            }
            
        }else{
            
            lblSelectManOfMatchTxt?.text = "Select man of the match".localized
            lblManOfTheMatchSubtitle?.isHidden = false
        }
        
        
        lblJoinedPlayerTxt.text = "Joined Players".localized
        lblJoinedPlayerSubtitlee.text = "joined players View the list of joined players".localized
        
        lblNoShowtext.text = "No show".localized
        lblNoShowSubtitleTxt.text = "Select the no show players".localized//"Select the hidden players".localized
        
        lblPaymentSummaryTxt.text = "Payment Summary".localized
        if L102Language.isRTL{
            lblPaymentSummarySubtitle.text = "تنزيل الفاتوره الالكترونية"
        }else{
            lblPaymentSummarySubtitle.text = "Download the electronic invoice"
        }
        
        lblFieldRatingtxr.text = "Field Rating".localized
        lblFieldRatingSubtitle.text = "Share your thoughts on the field and its services, this will help players pick suitable fields in future.".localized
        
        lblUploadScoreTxt.text = "Upload The Score".localized
        lblUploadScoreSubtitle.text = "Share the games score card, your goals, assists and nutmegs… show them that you have Grinta!".localized
        
        lblRateOrganiserTxt.text = "Rate Organizer".localized
        lblRateOrganiserSubtitle.text = ^gameDetailModel?.data?.tryOut ? "Organiser rating will help them in enhancing their Tryout experience".localized : "Organiser rating will help them in enhancing their game experience".localized
        
        lblRatePlayerss.text = "Rate players".localized
        lblRatePlayerSubtitle.text = ^gameDetailModel?.data?.tryOut ? "Rating motivate players to improve their skills and helps organizers choose skills players for their Tryout".localized : "Rating motivate players to improve their skills and helps organizers choose skills players for their games".localized
        
        lblAlreadyRatedOrganizer.text = "You already rated the organizer".localized
        
        lblAlreadyRatedPlayers.text = "You already rated the players".localized
        lblManOfTheMatchSubtitle.text = "your vote makes future games more competitive and helps players enhance their football CV".localized
        
        lblAttendenceTitle.text = "Attendance".localized
        lblAttendenceDesc.text = "Select the players who did not attend".localized
        
        if let type = gameSectionType {
            
            switch type {
                
            case .Created:
                createdGame()
                
            case .Upcoming :
                upcomingGame(model : model)
                
            case .Requested:
                requestedGame(model : model)
                
            case .Request:
                requestGame(model : model)
                
            case .Played:
                playedGame(model: model)
                
            case .SendRequest :
                sendRequestGame(model: model)
                
            case .PendingPayment:
                break
                
            default:
                break
            }
        }
        
        btnSelectTeamAB.forEach { btn in
            if btn.tag == 0{
                btn.roundCorners([.bottomLeft,.topLeft], radius: 4)
            }else{
                btn.roundCorners([.bottomRight,.topRight], radius: 4)
            }
        }
        
        
        if self.isCreator {
            viewTeamSorting?.isHidden = true
        }
        
//        btnSelectTeamAB[0].roundCorners([.bottomLeft,.topLeft], radius: 4)
//        btnSelectTeamAB[1].roundCorners([.bottomRight,.topRight], radius: 4)
        
        ez.runThisAfterDelay(seconds: 1) { [self] in
            
            /*let vc*/ teamStatusVC = StoryboardScene.MyGames.teamStatusViewController.instantiate()
            teamStatusVC?.gameData = (gameId : self.gameDetailModel?.data?._id , setSelectedIndexAt : 0)//L102Language.isRTL ? (^gameDetailModel?.data?.isStcPay ? 3 - index : 3 - index)  : index)
            teamStatusVC?.gameDetails = self.gameDetailModel?.data
            teamStatusVC?.controllerTypee = self.controllerTypee
            teamStatusVC?.isCreator = self.isCreator
            teamStatusVC?.gameSectionType = self.gameSectionType
            teamStatusVC?.clouserShowAcceptReject = {[self] value in
                if value == false{
                    mainInnerViewBottomConstraint?.constant = 100
                }else{
                    mainInnerViewBottomConstraint?.constant = 0
                }
                clouserShowAcceptReject?(value)
            }
            teamStatusVC?.clouserCaptain = { [self] value in
                let captainSelected = UserDefaults.standard.value(forKey: "CaptainSelected") as? Bool
                if captainSelected == true{
                  //  btnInvitePeople?.setTitle("Invite captain".localized, for: .normal)
                    if value == "Request"{
                        clouserInviteText?("Request".localized)
                        mainInnerViewBottomConstraint?.constant = 0
                    }else{
                        clouserInviteText?("Invite captain".localized)
                        mainInnerViewBottomConstraint?.constant = 100
                    }
                }else{
                    if value == "Invite Players"{
                      //  btnInvitePeople?.setTitle("Invite Players".localized, for: .normal)
                        clouserInviteText?("Team Sorting".localized)
                        mainInnerViewBottomConstraint?.constant = 100
                    }else if value == "Team Sorting"{
                        clouserInviteText?("Team Sorting".localized)
                        mainInnerViewBottomConstraint?.constant = 100
                    }else if value == "Request"{
                        clouserInviteText?("Request".localized)
                        mainInnerViewBottomConstraint?.constant = 0
                    }else{
                       // btnInvitePeople?.setTitle("Invite People".localized, for: .normal)
                        clouserInviteText?("Invite People".localized)
                        mainInnerViewBottomConstraint?.constant = 100
                    }
                }
            }
            teamStatusVC?.clouserViewHeight = { [self] value in
                if value == "Joined"{
                    if let countt = self.gameDetailModel?.data?.joinedPosition?.count{
                        if countt > 0{
                           // viewTableContainerHeightConstraint?.constant = CGFloat(countt * 83) + 50.0
                        }
                    }
                }else if value == "Invite"{
                    if let countt = self.gameDetailModel?.data?.invited?.count{
                        if countt > 0{
                          //  viewTableContainerHeightConstraint?.constant = CGFloat(countt * 83) + 100
                        }
                    }
                }
                
            }
            if let vcc = teamStatusVC{
                self.containerViewOrganizerViewSegmentController.addSubview(vcc.view)
                vcc.view.frame = self.containerViewOrganizerViewSegmentController.bounds
            }
           
        }
    
    }
    
    /// Created Game
    func createdGame() {
        
        setCreatedGameTypeData()
        Utility.shared.guestLogin() ? disableBrodcastView() : enableBrodcastView()

    }
    
    /// upcoming Game
    func upcomingGame(model: GameDetailData) {
        
        Utility.shared.guestLogin() ? disableBrodcastView() : enableBrodcastView()
        
        
        if ^model.isPartOf{
          //  receiptBtn.isHidden = false
        }else{
          //  receiptBtn.isHidden = true
        }
        
        if (isCreator) {
            
            createdGame()
            
        } else {
            
            if captainVSCaptain == true && isCreator == false{
                viewCaptainVSCaptainTeam.isHidden = false
                viewNoData?.isHidden = true
            }
                                    
            // Hide With Draw button
            let date = gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM yyyy" , locale : Keys.localeEN.rawValue)
            
            let time = gameDetailModel?.data?.time
            
            let dateTime = ^date + " " +  ^time?.uppercased()
            
            let date2 = dateTime.stringToDateWithFormatWithLocaleAndTimeZone(format: "dd MMMM yyyy h:mm a" , locale: Keys.localeEN.rawValue)
            
            if (Date().compare(date2) == .orderedDescending) {
               // viewWithdraw?.isHidden = true
            }else{
               // viewWithdraw.isHidden = false
            }
        }
        
        if gameDetailModel?.data?.isPartOf == false && !isStcPayGame{
    
          //  viewWithdraw?.isHidden = true
            
            if !isCreator {
                
                disableBrodcastView()
            }
            
        }
        
        
        if isStcPayGame && !(^gameDetailModel?.data?.isPartOf) && !isCreator{
            
//            viewWithdraw?.isHidden = true
//            viewPayOnline.isHidden = false
            
        }
        
        if isStcPayGame && ^gameDetailModel?.data?.isPartOf && !isCreator{
            
//            viewWithdraw?.isHidden = false
//            viewPayOnline?.isHidden = true
        }

        if gameDetailModel?.data?.isStandBy ?? false{
          //  viewWithdraw?.isHidden = false
        }
        
        if isStcPayGame && !(^gameDetailModel?.data?.isPartOf) && !isCreator{
//            if ^gameDetailModel?.data?.elite == true && gameDetailModel?.data?.paymentStatus == .notPaid{
            if ^gameDetailModel?.data?.tryOut == false && gameDetailModel?.data?.paymentStatus == .notPaid{
                if ^gameDetailModel?.data?.joinedPositionNew?.count > 5{
                    tableViewJoinedPositions.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 32, right: 0)
                }
            }
        }
        
        self.view.layoutIfNeeded()
    }
    
    
    func runTimer() {
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(GameDetailPlayerInnerNewVC.updateTimer)), userInfo: nil, repeats: true)
        isTimerRunning = true
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            
            timer.invalidate()
            
            self.viewTimerManOfMatch.isHidden = true

        } else {
            
//            self.viewTimerManOfMatch.isHidden = false
            seconds -= 1
            lblManOfMatchTimer.text = "Time Left".localized + ": " + Utility.shared.timeString(time: TimeInterval(seconds))
        }
    }
    
    
    /// requested games -  jeh bnda ne request bheji te oh pending
    func requestedGame(model : GameDetailData) {
        if captainVSCaptain == true && isCreator == false{
            viewCaptainVSCaptainTeam.isHidden = false
            viewNoData?.isHidden = true
        }
        disableBrodcastView()
      //  viewCancelRequest.isHidden = false
    }
    
    /// request games - jeh bnda nu invite aya te oh pending h
    func requestGame(model : GameDetailData) {
        if captainVSCaptain == true && isCreator == false{
            viewCaptainVSCaptainTeam.isHidden = false
            viewNoData?.isHidden = true
        }
        
        disableBrodcastView()
//        viewInviteAcceptReject.isHidden = isStcPayGame
//        viewOnlineGameInviteAcceptReject.isHidden = !isStcPayGame
        
    }
    
    
    /// played games
    func playedGame(model: GameDetailData) {
        if captainVSCaptain != true{
            
           /* switch UIDevice().type {
            case .iPhone14Plus,.iPhone15Plus,.iPhone11ProMax,.iPhone12ProMax,.iPhone13ProMax,.iPhone14ProMax,.iPhone15ProMax: viewGameDetailTopHeightConstraint.constant = viewGameDetailTopHeightConstraint.constant + 70
                default:
                break
            }*/
            
        }
        if (isCreator){
            apiGetReviews()
        }
        
        if captainVSCaptain == true && isCreator == false{
            viewCaptainVSCaptainTeam.isHidden = false
            viewNoData?.isHidden = true
        }
        
        if captainVSCaptain == true && isCreator == true{
            
            if gameDetailModel?.data?.teamAScore != nil || gameDetailModel?.data?.completed == false{
                viewScoreCard.alpha = 0.5
                viewScoreCard.isUserInteractionEnabled = false
            }else{
                viewScoreCard.alpha = 1
                viewScoreCard.isUserInteractionEnabled = true
            }
            
            viewScoreCard.isHidden = false
        }else{
            viewScoreCard.isHidden = true
        }
        
//        if !isCreator && ^model.isStcPay && ^model.isPartOf{
//            viewNewJoinedPlayer.isHidden = false
//        }else{
//            viewNewJoinedPlayer.isHidden = true
//        }
        
        lblAlreadyRatedPlayers.isHidden = !(^model.playersRated)
        lblAlreadyRatedOrganizer.isHidden = !(^model.organizerRated)
        
        enableBrodcastView()
        
        if ^model.tryOut{
        if ^model.isPartOf{
        imageViewCall?.isHidden = false
        imageViewChat?.isHidden = false
        }else{
        imageViewCall?.isHidden = true
        imageViewChat?.isHidden = true
        }
        imageViewCall?.isHidden = ^model.showContact ? false : true
        }
        
        viewFieldRating.isHidden = !(^gameDetailModel?.data?.isField)
        tableViewJoinedPositions.isHidden = true
        viewNoDataPlayer?.isHidden = true
        containerViewOrganizerViewSegmentController.isHidden = true
        viewNoDataPlayer?.isHidden = true
        viewNoData?.isHidden = true
       // viewBottomActionsParent.isHidden = true

        if ^model.tryOut{
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
            if ^model.isPartOf{
                viewPlayedGameActionsTypes.isHidden = false
                stackViewPlayed.isHidden = false
                viewNoData?.isHidden = true
                labelNoResult?.text = ""
            }else{
                
                if ^model.joinedPositionNew?.count > 0 {
                    
                    if ^model.settings?.showPlayers == false{
                        tableViewJoinedPositions.isHidden = true
                        viewPlayedGameActionsTypes.isHidden = true
                        stackViewPlayed.isHidden = true
                        viewNoDataPlayer?.isHidden = true
                        if isCreator{
                            viewPlayedGameActionsTypes.isHidden = false
                            stackViewPlayed.isHidden = false
                            viewNoData?.isHidden = true
                            labelNoResult?.text = ""
                        }else{
                            viewNoData?.isHidden = false
                            labelNoResult.text = "tryout.playerHidden".localized
                        }
                        
                    }else{
                        tableViewJoinedPositions.isHidden = false
                        viewPlayedGameActionsTypes.isHidden = true
                        stackViewPlayed.isHidden = true
                        viewNoData?.isHidden = true
                        viewNoDataPlayer?.isHidden = true
                    }
                }else{
                    tableViewJoinedPositions.isHidden = false
                    viewPlayedGameActionsTypes.isHidden = true
                    stackViewPlayed.isHidden = true
                    viewNoData?.isHidden = true
                    viewNoDataPlayer?.isHidden = false
                    labelNoResult?.text = "No Results Found".localized
                    
                }
            }
            }
        }else{
            viewPlayedGameActionsTypes.isHidden = false
            stackViewPlayed.isHidden = false
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
           // self.scrollViewBottomConstraint?.constant = 0
        }
        
        
            
            //        viewCaptainVSCaptainTeam.isHidden = false
            //        viewCaptainVSCaptainBottomAction.isHidden = false
            
        
//        if model.isStcPay && model.elite == true{
        if model.isStcPay && model.tryOut == false{
            viewNoShow.isHidden = true
            viewAttendence.isHidden = !isCreator
            viewNewJoinedPlayer?.isHidden = isCreator
        }else{
            viewNoShow.isHidden = !isCreator
        }
        
            viewRateOrganizer.isHidden = isCreator
            viewPaymentSummary.isHidden = !(^model.isStcPay && ^model.isPartOf)
            viewSelectionSegmentsPlayedOrganizer.isHidden = !isCreator
            
            viewDeclaredManOfTheMatchPlayer.isHidden = model.manOfTheMatch == nil
          //  imageViewManOfTheMatchSideIcon.isHidden = model.manOfTheMatch != nil
            
            
            imageViewManOfTheMatchPlayer.data = model.manOfTheMatch
            imageViewManOfTheMatchPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            //        if let thumbnailURl = model.manOfTheMatch?.profilePicURL?.thumbnail {
            //            imageViewManOfTheMatchPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
            //        } else {
            //            imageViewManOfTheMatchPlayer.image = ^model.manOfTheMatch?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            //        }
            
            self.imageViewManOfTheMatchPlayer?.shield = ^model.manOfTheMatch?.shield
            self.imageViewManOfTheMatchPlayer?.isFemale = ^model.manOfTheMatch?.isFemale
            
            let isNotCompletedYet = ^model.completed == false
            let isJoinedLessThan5 = ^model.joinedCount < 5
            
            viewRatePlayers.isUserInteractionEnabled = (isNotCompletedYet || isJoinedLessThan5 || ^model.playersRated) ? false : true
            viewManOfMatch.isUserInteractionEnabled = isNotCompletedYet || isJoinedLessThan5 ? false : true
        
        
        if viewManOfMatch.isUserInteractionEnabled == true{
            viewManOfTheMatchAlreadyVoted?.isHidden = true
            if (gameDetailModel?.data?.manOfTheMatch == nil){
                if gameDetailModel?.data?.expired == true {
                    lblSelectManOfMatchTxt?.text = "No man of the match selected".localized
                    lblManOfTheMatchSubtitle?.isHidden = true
                }else{
                    if L102Language.isRTL{
                        if ^model.tryOut{
                            lblSelectManOfMatchTxt?.text = "صوت لأفضل لاعب في تجربة الأداء"
                            lblManOfTheMatchSubtitle?.isHidden = false
                            
                        }else{
                            lblSelectManOfMatchTxt?.text = "Select man of the match".localized
                            lblManOfTheMatchSubtitle?.isHidden = false
                        }
                        
                    }else{
                        
                        lblSelectManOfMatchTxt?.text = "Select man of the match".localized
                        lblManOfTheMatchSubtitle?.isHidden = false
                    }
                                        
                    if ^gameDetailModel?.data?.timeLeft > 0 && ^gameDetailModel?.data?.iVoted == false {
                        
                        if L102Language.isRTL{
                            viewVoteTimerWidthConstraint?.constant = 120
                        }
                        
                        viewTimerManOfMatch?.isHidden = false
                        lblManOfTheMatchSubtitle?.isHidden = true
                        self.seconds = Int(^gameDetailModel?.data?.timeLeft/1000.0)
                        runTimer()
                    }else{
                        viewManOfTheMatchAlreadyVoted?.isHidden = false
                        viewManOfMatchHeightConstraint?.constant = 90
                        VoteManOfTheMatchBGHeightConstraint?.constant = 90
                        viewAlreadyVotedTopConstarint?.isActive = true
                        stackViewVotedCenterConstraint?.isActive = false
                     //   stackViewVotedCenter2Constraint?.isActive = false
                        lblManOfTheMatchAlreadyVoted?.text = "You have already voted but voting period has not ended yet.".localized
                        
//                        lblSelectManOfMatchTxt?.text = "You have already voted but voting period has not ended yet.".localized
//                        lblManOfTheMatchSubtitle?.isHidden = false

                    }
                }
            }else{
                
                
                if L102Language.isRTL{
                    if ^model.tryOut{
                        lblSelectManOfMatchTxt?.text = "صوت لأفضل لاعب في تجربة الأداء"
                        lblManOfTheMatchSubtitle?.isHidden = false
                        
                    }else{
                        lblSelectManOfMatchTxt?.text = "Select man of the match".localized
                        lblManOfTheMatchSubtitle?.isHidden = false
                    }
                    
                }else{
                    
                    lblSelectManOfMatchTxt?.text = "Select man of the match".localized
                    lblManOfTheMatchSubtitle?.isHidden = false
                }
                
//
//                lblSelectManOfMatchTxt?.text = "Select man of the match".localized
//                lblManOfTheMatchSubtitle?.isHidden = false
            }
        }
        
            viewRateOrganizer.isUserInteractionEnabled = (isNotCompletedYet || ^gameDetailModel?.data?.creatorDeleted || ^model.organizerRated) ? false : true
            viewNoShow.isUserInteractionEnabled = true//isNotCompletedYet || ^gameDetailModel?.data?.creatorDeleted ? false : true
            
            viewRatePlayers.alpha = isNotCompletedYet || isJoinedLessThan5 ? 0.4 : 1
            viewManOfMatch.alpha = isNotCompletedYet || isJoinedLessThan5 ? 0.4 : 1
            viewRateOrganizer.alpha = isNotCompletedYet || ^gameDetailModel?.data?.creatorDeleted ? 0.4 : 1
            viewNoShow.alpha = 1//(isNotCompletedYet || ^gameDetailModel?.data?.creatorDeleted) ? 0.4 : 1
            
            didTapGameSection(btnGameSectionInPlayedGameDetail)
        
        
        
//        if !isCreator && ^gameDetailModel?.data?.elite == true && gameDetailModel?.data?.paymentStatus == .notPaid && isStcPayGame{
        if !isCreator && ^gameDetailModel?.data?.tryOut == false && gameDetailModel?.data?.paymentStatus == .notPaid && isStcPayGame{
        
            viewRateOrganizer.alpha = 0.4
            viewRateOrganizer.isUserInteractionEnabled = false
            
            viewRatePlayers.alpha = 0.4
            viewRatePlayers.isUserInteractionEnabled = false
            
            viewManOfMatch.alpha = 0.4
            viewManOfMatch.isUserInteractionEnabled = false
            
            viewFieldRating.alpha = 0.4
            viewFieldRating.isUserInteractionEnabled = false
            
            viewNewJoinedPlayer.alpha = 0.4
            viewNewJoinedPlayer.isUserInteractionEnabled = false
            
        }
        
        
        
        
    }
    
    func setCreatedGameTypeData () {
        guard let model = gameDetailModel?.data else {return}
        imageViewCall.isHidden = true
        imageViewChat.isHidden = true
    }
    
    /// send RequestGame
    func sendRequestGame(model : GameDetailData) {
        
        if (!isCreator){
            disableBrodcastView()
        }
        
        if (isCreator) {
            setCreatedGameTypeData()
            
        }else {
            if captainVSCaptain == true && isCreator == false{
                viewCaptainVSCaptainTeam.isHidden = false
            //    viewCaptainVSCaptainBottomAction.isHidden = false
                viewNoData?.isHidden = true
            }else{
                
                if (^gameDetailModel?.data?.settings?.autoJoin){
                    
//                    btnSendGameRequest.setTitle(^gameDetailModel?.data?.tryOut ? "Join Tryout".localized : "Join Game".localized, for: .normal)
//                    viewAutoJoinNoNeedRequest.isHidden = false
                    
                }else{
                    
//                    viewSendRequest.isHidden = UserSingleton.isClubAccount//false
//                    
//                    if UserSingleton.isClubAccount{
//                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
//                            self.scrollViewBottomConstraint?.constant = 0
//                        }
//                    }
                    
                    
                }
            }
           
            
        }
        self.view.layoutIfNeeded()
    }
    
    //MARK:- Setup SJSegmentedScrollView
    func setUpPagination() {
        teamAVC = StoryboardScene.Play.captainVSCaptainTeamViewController.instantiate()
        teamBVC = StoryboardScene.Play.captainVSCaptainTeamViewController.instantiate()
        teamAVC?.gameDetails = self.gameDetailModel?.data
        teamAVC?.type = .TeamA
        teamBVC?.gameDetails = self.gameDetailModel?.data
        teamBVC?.type = .TeamB
//        teamAVC?.delegate = self
//        teamBVC?.delegate = self
        
        guard let  teamAVC = teamAVC , let teamBVC = teamBVC else {return}
        
        segmentedViewController.segmentControllers = [teamAVC, teamBVC]
        
        segmentedViewController.segmentViewHeight = 0.0
        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
        
        segmentedViewController.delegate = self
        segmentedViewController.view.backgroundColor = UIColor.clear
        segmentedViewController.segmentedScrollView.backgroundColor = UIColor.clear

        viewContainerCaptainVSCaptain.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = viewContainerCaptainVSCaptain.bounds
    }
    
    // Set Common Data
    func setCommonGameDetailData () {
        
        _ = UserSingleton.shared.loggedInUser?.data
        btnGrid.isSelected = !btnGrid.isSelected

        if let gameData = gameDetailModel?.data {
            
            
            
            imgViewOrganiser.isRedShield = true
            imgViewOrganiser?.openCardProfile = true
            imgViewOrganiser.data = gameDetailModel?.data?.createdBy
            imgViewOrganiser.updateProfileImage(gameDetailModel?.data?.createdBy?.profilePicURL?.thumbnail)
            
            imgViewOrganiser?.shield = ^gameDetailModel?.data?.shield
            imgViewOrganiser?.isFemale = ^gameDetailModel?.data?.isFemale
            
            lblOrganizerUsername.text = ^gameData.createdBy?.fullName //^gameData.createdBy?.userName?.usernameFormat

            
            lblJoinedCount.text = "\(^gameData.counts?.joined)" + "/" + ^gameData.playersNeeded?.toString  //^gameData.joinedPositionNew?.count.toString + "/" + ^gameData.playersNeeded?.toString
            
            if isCreator{
                imageViewCall.isHidden = true
            }
            else{
                //                if gameData.tryOut == true{
                //                    imageViewCall.isHidden = gameData.showContact ? false : true
                //                }
            }
            
            if ^gameData.isPartOf{
                imageViewCall?.isHidden = false
                imageViewChat?.isHidden = false
            }else{
                imageViewCall?.isHidden = true
                imageViewChat?.isHidden = true
            }
            
            
            
            if ^gameData.nextPage?.joined?.count > 0 {
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewJoinedPositions.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    if self?.isPagination == false{
                        self?.apiGetJoinedPaginationDetail(array: self?.convertArrayIntoJson(array: gameData.nextPage?.joined))
                    }else{
                        self?.apiGetJoinedPaginationDetail(array: self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                    }
                }
            }
            
            
            if self.isStandByPlayer == true {
                
              //  btnWithdraw.setTitle("btnTitle.WithDrawFromStandBy".localized, for: .normal)
            }
            
            if ^gameData.premium{
            }else{
            }

            
            guard let lat = gameData.location?[1] , let long = gameData.location?[0] else {return}
            
          /*  Utility.shared.calculateAddress(lat: lat, long: long) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
                
                if !(city?.isEmpty ?? true) {
                    
                    self?.lblAddress.text = ^city
                    
                }
                
            }*/
            
            
            let currency =   L102Language.isRTL ? (^gameDetailModel?.data?.currencyId?.nameAr) : (^gameDetailModel?.data?.currencyId?.nameEn)
            let amountTxt = " " + currency + " " + ^gameDetailModel?.data?.price?.toString
            
            

            //Updated
          //  self.setupProperties(matchType: gameData.matchType, fieldType: gameData.fieldType, gameLevel: gameData.gameType)
            

            tableViewJoinedPositions.reloadData()
            tableViewReviews.reloadData()
        }

    }
    
    @IBAction func actionInvitePeople(_ sender: UIButton) {
        
        isUpdationCountNeeded = self.isCreator
        let captainSelected = UserDefaults.standard.value(forKey: "CaptainSelected") as? Bool
        
        let vc = StoryboardScene.CreateGame.invitePlayersTOViewController.instantiate()
        vc.inviteData = (title :  ^self.gameDetailModel?.data?.title , date : ^self.gameDetailModel?.data?.date , time : ^self.gameDetailModel?.data?.time)
        vc.captainSelected = captainSelected ?? false
        vc.isGameEdit = true
        vc.nearByInvite = ^self.gameDetailModel?.data?.nearByInvite
        vc.gameData = (gameId : ^gameDetailModel?.data?._id , thumbnailURL : nil)// Change it to image URL
        if ^gameDetailModel?.data?.tryOut{
            vc.comeFrom = .addTryout
        }
        
        ez.topMostVC?.pushVC(vc)
    }
    

    //Open aanounceMent VC
    func openAnnouncementVC() {
        if let type = gameSectionType {
            let vc  = StoryboardScene.MyGames.anouncementViewController.instantiate()
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.isOwner = self.isCreator /*(type == .Played) ? false : self.isCreator*/
            vc.delegate = self
            vc.gameData = self.gameDetailModel
            ez.topMostVC?.pushVC(vc)
           // self.pushVC(vc)
        }
    }
    
    //AnnouncementVC Delegate
    func updateBroadCastCount(count: Int?) {
        
    }
    
    ///MARK:- TO Start Grop Chat with Player in A game
    func initiateGrpChat(_ gameId : String? , name : String? , img : String? , _ model : GameDetailData? , _ isFromDetails : Bool? = false, chatType: ChatType) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.chatType = chatType
        vc.isGameDetailOpen = ^isFromDetails
        vc.recieverData = (id : gameId , name : name, profilePicURL : img)
        ez.topMostVC?.pushVC(vc)
    }
    
    
    func sortingActionClicked() {
        
        if gameDetailModel?.data?.isCreator == true ||  gameDetailModel?.data?.isPartOf == true{
            if UserSingleton.shared.isGrintafyPlus /*&& UserSingleton.shared.menuModal?.packageEnum != .dreamer*/{
                guard let gameDetails = self.gameDetailModel, let type = gameSectionType else {
                    return
                }
                
                if gameDetails.data?.counts?.joined == 0{
                    Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "noPlayerJoined".localized, type: .info)
                    return
                }
                
                
                // let isCreator: Bool = ^UserSingleton.shared.loggedInUser?.data?._id == ^gameDetails.data?.createdById
                
                let isCreator: Bool = gameDetails.data?.isCreator ?? false
                
                if type == .Played {
                    if gameDetails.data?.counts?.teamOne == 0 {
                        Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "Team was not setup".localized, type: .info)
                        return
                    }
                    
                } else {
                    if !isCreator && !(gameDetails.data?.teamSetup ?? false) {
                        Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "Team not setup yet.".localized, type: .info)
                        return
                    }
                }
                
                if ^gameDetails.data?.membersChanged  && !(^gameDetails.data?.started) {
                    
                    if isCreator && ^gameDetails.data?.joined != 0{
                        shouldHitAutoShuffle = true
                    }
                }
                
                func showSortingVC() {
                    let teamSortingVC = UIStoryboard(name: "TeamSorting", bundle: nil).instantiateViewController(withIdentifier: "TeamSortingViewController") as! TeamSortingViewController
                    teamSortingVC.gameDetails = self.gameDetailModel
                    teamSortingVC.gameSectionType = gameSectionType
                    teamSortingVC.gameStarted = ^self.gameDetailModel?.data?.started
                    //        if shouldShowTeamFormation{
                    //            teamSortingVC.shouldShowTeamFormation = shouldShowTeamFormation
                    //            shouldShowTeamFormation = false
                    //        }
                    
                    teamSortingVC.clouserUpdateGameDetail = {
                        if let vcc = self.teamStatusVC{
                            vcc.updateTeamStatus()
                        }
                    }
                    
                    teamSortingVC.shouldAutoShuffle = self.shouldHitAutoShuffle
                    self.shouldHitAutoShuffle = false
                    
                    ez.topMostVC?.pushVC(teamSortingVC)
                    shouldRefreshTeam = true
                }
                
                
                if shouldHitAutoShuffle {
                    UtilityFunctions.showWithOk(alert: "alertTitle.alert".localized, message: "sorting.memberChanged".localized, buttonTitle: "buttonTitle.ok".localized, buttonOk: {[] in
                        showSortingVC()
                    })
                }
                else {
                    showSortingVC()
                }
            }else{
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.teamSortingSubscribe
                ez.topMostVC?.present(vc, animated: false)
            }
        }
    }
    
    func disableBrodcastView() {
        stackViewAnnouncementAndGroupChat.isHidden = true
        viewUserNameBottomHeaderLine.isHidden = false
    }
    
    func enableBrodcastView() {
        stackViewAnnouncementAndGroupChat.isHidden = false
        viewUserNameBottomHeaderLine.isHidden = true
    }
    
    // initiate Single Chat
    func initiateChat(_ userId : String ,_  name : String ,_ profilePicURL : String?) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        ez.topMostVC?.pushVC(vc)
    }
    
    // initiate Single Chat
    func initiateGrintaChat(_ userId : String ,_  name : String ,_ profilePicURL : String?,gameId:GameDetailData?,askedForSupport:Bool?) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        vc.gameId = gameId
        vc.isAskedForSupport = ^askedForSupport
        vc.isGrintaSupport = true
        ez.topMostVC?.pushVC(vc)
    }
    
    
    //MARK: IBActions
    
    // Call To Game organiser
    @IBAction func actionCallToGameOwner(_ sender: Any) {
        
        if ez.topMostVC is STCPayPopupViewController {
            return
        }
        
        if let countryCode = gameDetailModel?.data?.createdBy?.countryCode , let phoneNumber = gameDetailModel?.data?.createdBy?.mobileNo {
            
            let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
            vc.popUpType = PopType.callOrganizer
            vc.organizerNumber = countryCode + phoneNumber
            ez.topMostVC?.presentVC(vc)
            
        }
        
    }
    
    // msg to Owner
    @IBAction func actionMsgToOwner(_ sender: Any){
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
            
        }
        
        if (^self.gameDetailModel?.data?.settings?.chatWithSupport) {
            
            self.didTapChatSupport(UIButton())
            
        }else{
            
            self.initiateChat(^gameDetailModel?.data?.createdById, ^gameDetailModel?.data?.creatorName, ^gameDetailModel?.data?.creatorImage?.original)
        }
    }
    
    @IBAction func didTapChatSupport(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        self.initiateGrintaChat(^gameDetailModel?.data?.supportId?._id, ^gameDetailModel?.data?.supportId?.fullName, ^gameDetailModel?.data?.supportId?.profilePicURL?.original, gameId: gameDetailModel?.data, askedForSupport: gameDetailModel?.data?.askedSupport)
        
    }
    
    @IBAction func actionBroadCastOrTeamSort(_ sender: UIButton) {
        self.openAnnouncementVC()
        // self.showSortingVC()
    }
    
    // Initaiate Group Chat
    @IBAction func btnActionGroupChat(_ sender: Any) {
        
        EventsManager.logEvent(withNameString: "OpenGroupChat", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        self.initiateGrpChat(gameDetailModel?.data?._id, name: ^gameDetailModel?.data?.title, img: ^gameDetailModel?.data?.coverPic?.thumbnail , self.gameDetailModel?.data , true, chatType: .gameGroup)
    }
    
    @IBAction func teamSortingClicked(_ sender: UIButton) {
        sortingActionClicked()
    }
    
    
    @IBAction func seeMoreClicked(_ sender: UIButton) {
        btnSeeMore.isSelected = !btnSeeMore.isSelected
        guard let model = gameDetailModel?.data else { return }
        if btnSeeMore.isSelected{
            lblDesc.numberOfLines = 0
            updateLabelHeight(for: model.description ?? "",heightIncrease:true)
            btnSeeMore.setTitle("seeLess".localized, for: .normal)
        }else{
            lblDesc.numberOfLines = 1
            updateLabelHeight(for: model.description ?? "",heightIncrease:false)
            btnSeeMore.setTitle("seeMore".localized, for: .normal)
        }
    }
    
    @IBAction func gridClicked(_ sender: UIButton) {
        btnGrid.isSelected = !btnGrid.isSelected
        if btnGrid.isSelected{
            imgGrid.image = UIImage(named: "GridPlayerNewIcon")
            estimateHeaderHeight = 500
            
            if gameDetailModel?.data?.joinedPositionNew?.count == 0 {
                tableViewJoinedPositions.isHidden = false
                viewNoDataPlayer.isHidden = false
            }else{
                if (gameDetailModel?.data?.tryOut == true && gameDetailModel?.data?.settings?.showPlayers == false) {
                    if !isCreator{
                        tableViewJoinedPositions.isHidden = false
                        viewNoDataPlayer.isHidden = false
                      //  tableInsideView.isHidden = false
                        dataShow = false
                        tableViewJoinedPositions.reloadData()

                    }
                }else{
                    tableViewJoinedPositions.isHidden = false
                      viewNoDataPlayer.isHidden = true
                    tableViewJoinedPositions.reloadData()
                }
            }
        }else{
            imgGrid.image = UIImage(named: "GridPlayerSelectedIcon")
            estimateHeaderHeight = 0
            if gameDetailModel?.data?.joinedPositionNew?.count == 0 {
                tableViewJoinedPositions.isHidden = false
                viewNoDataPlayer.isHidden = false
            }else{
                if (gameDetailModel?.data?.tryOut == true && gameDetailModel?.data?.settings?.showPlayers == false) {
                    if !isCreator{
                        tableViewJoinedPositions.isHidden = false
                        viewNoDataPlayer.isHidden = false
                       // tableInsideView.isHidden = false
                        dataShow = false
                        tableViewJoinedPositions.reloadData()

                    }
                }else{
                    tableViewJoinedPositions.isHidden = false
                    viewNoDataPlayer.isHidden = true
                    tableViewJoinedPositions.reloadData()
                }
            }
        }
    }
    
    @IBAction func selectTeamClick(_ sender: UIButton) {
        moveSegment(btnSelectTeamAB[sender.tag])
        
        switch sender.tag {
        case 0:
            teamAVC?.configureCaptainTeamResultsTable(arr: gameDetailModel?.data?.teamA)
            teamAVC?.lblCountTitleOfTableHeader.text = "Team A Players".localized
            teamAVC?.lblJoinedCountOfTableHeader.text = "\(gameDetailModel?.data?.teamA?.count ?? 0)/" + "\(gameDetailModel?.data?.teamSize ?? 0)"
            
        case 1:
            teamAVC?.configureCaptainTeamResultsTable(arr: gameDetailModel?.data?.teamB)
            teamAVC?.lblCountTitleOfTableHeader.text = "Team B Players".localized
            teamAVC?.lblJoinedCountOfTableHeader.text = "\(gameDetailModel?.data?.teamB?.count ?? 0)/" + "\(gameDetailModel?.data?.teamSize ?? 0)"
            
        default:
            break
        }
    }
    
    @IBAction func didTapGameSection(_ sender: UIButton) {
        
        viewPlayedGameActionsTypes.isHidden = false
        tableViewReviews.superview?.isHidden = true
        viewReviewNoData.superview?.isHidden = true
        btnGameSectionInPlayedGameDetail.borderWidth = 1
        btnReviewSectionInPlayedGameDetail.borderWidth = 0
    }
    
    @IBAction func didTapReviews(_ sender: UIButton) {
        
        viewPlayedGameActionsTypes.isHidden = true
        tableViewReviews.superview?.isHidden = false
        if self.reviews.count == 0 {
            viewReviewNoData.isHidden = false
        }else{
            viewReviewNoData.isHidden = true
        }
        btnGameSectionInPlayedGameDetail.borderWidth = 0
        btnReviewSectionInPlayedGameDetail.borderWidth = 1
    }
    
    @IBAction func didTapNoShow(_ sender: UIButton) {
        
        let vc = StoryboardScene.MyGames.noShowNewViewController.instantiate()
        vc.gameId = ^self.gameDetailModel?.data?._id
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func didTapJoinedPlayerss(_ sender: UIButton) {
        let vc  = StoryboardScene.Play.joinedPlayerPlayedNewViewController.instantiate()
        vc.gameId = gameDetailModel?.data?._id ?? ""
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func didTapUploadScoreBoard(_ sender: UIButton) {
        let vc = R.storyboard.play.captainVSCaptainScroreVardVC()!
        vc.gameDetailModel = gameDetailModel
        vc.updateScoreClouser = { [self] in
            if captainVSCaptain == true && isCreator == true{
                //   if gameDetailModel?.data?.teamAScore != nil{
                viewScoreCard.alpha = 0.5
                viewScoreCard.isUserInteractionEnabled = false
                //                }else{
                //                    viewScoreCard.alpha = 1
                //                    viewScoreCard.isUserInteractionEnabled = true
                //                }
                
            }
        }
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func didTapSelectManOfMatch(_ sender: UIButton) {
        
        if (gameDetailModel?.data?.manOfTheMatch != nil){
            
            if (self.gameDetailModel?.data?.manOfTheMatch?._id == nil){
                return
            }
            
            if (^self.gameDetailModel?.data?.joinedCount < 5){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
                return
            }
            
            let vc = StoryboardScene.Games.manOfTheMatchViewController.instantiate()
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
            if self.gameDetailModel?.data?.manOfTheMatch?.userName != "" {
                vc.momDeclared = true
            }
//            vc.updateGameMOMData = {
//                
//            }
            vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
            vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
            ez.topMostVC?.pushVC(vc)
            
        }else{
            
            openVoteForManOfTheMatch()
            
        }
    }
    
    @IBAction func didTapRatePlayers(_ sender: UIButton) {
        
        let vc = StoryboardScene.PremiumAccount.playerNewRatingViewController.instantiate()
        vc.gameDetailModel = gameDetailModel
        vc.playerRated = { [weak self] (_) in
            //                self?.subViewOrganiserAlreadyRated?.isHidden = false
        }
        vc.updateRateClouser = {[weak self] value in
            if value == true {
                self?.viewRatePlayers?.alpha = 1
                self?.lblAlreadyRatedPlayers?.isHidden = false
                self?.viewRatePlayers?.isUserInteractionEnabled = false
            }
        }
        vc.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(vc)
      //  ez.topMostVC?.pushVC(vc)
        
    }
    
    @IBAction func didTapFieldRating(_ sender: UIButton) {
        
        if gameDetailModel?.data?.completed == false {
            //            self.openGameOnGoingPopUp(text: isTryout ? "Tryout is ongoing, you can rate field after the game is finished".localized : "Game is ongoing, you can rate field after the game is finished".localized)
            //            "Game is ongoing, you can rate field after the game is finished".localized
            Alerts.shared.show(alert: "Alert", message: "Game is ongoing, you can rate field after the game is finished".localized, type: .info)
            return
        }
        
        if ^gameDetailModel?.data?.isField {
            
            if (^gameDetailModel?.data?.fieldRated) {
                return // Already rate the field
            }
            
            EventsManager.logEvent(withNameString: "RateFieldTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
            
            let vc = StoryboardScene.MyGames.fieldRatingViewController.instantiate()
            vc.gameDetailModel = gameDetailModel?.data
            ez.topMostVC?.pushVC(vc)
        }
        
    }
    
    @IBAction func didTapRateOrganizer(_ sender: UIButton) {
        
        
        if (^gameDetailModel?.data?.premium){
            
            let vc = StoryboardScene.PremiumAccount.premiumDetailRatingViewController.instantiate()
            vc.gameDetailModel = gameDetailModel
            vc.playerRated = { [weak self] (value) in
                //                self?.subViewOrganiserAlreadyRated?.isHidden = false
                if value == true{
                    self?.viewRateOrganizer?.isUserInteractionEnabled = false
                    self?.lblAlreadyRatedOrganizer?.isHidden = false
                }
            }
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(vc)
         //   ez.topMostVC?.pushVC(vc)
            
        }else{
            
            let vc = StoryboardScene.PremiumAccount.quickOrganizerRatingViewController.instantiate()
            vc.gameDetailModel = gameDetailModel
            vc.playerRated = { [weak self] (value) in
                //                self?.subViewOrganiserAlreadyRated?.isHidden = false
                if value == true{
                    self?.viewRateOrganizer?.isUserInteractionEnabled = false
                    self?.lblAlreadyRatedOrganizer?.isHidden = false
                }
            }
            ez.topMostVC?.pushVC(vc)
            
        }
        
    }
    
    @IBAction func didTapPaymentSummary(_ sender: UIButton) {
        
        let vc = StoryboardScene.Games.recieptViewController.instantiate()
        vc.modalPresentationStyle = .overCurrentContext
        vc.gameData = self.gameDetailModel?.data
        vc.isFromDetail = true
    //    self.present(vc, animated: true, completion: nil)
        ez.topMostVC?.present(vc, animated: true)
        
    }
    
    
    @IBAction func didTapAttendence(_ sender: UIButton) {
        let vc = StoryboardScene.Play.attendenceNoShowVC.instantiate()
        vc.gameData = self.gameDetailModel?.data
        ez.topMostVC?.pushVC(vc)
    }
}

extension GameDetailPlayerInnerNewVC{
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetail(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        //        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType?.rawValue.toString, isCreator: isCreator, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.gameDetailModel = response
                self?.gameDetail?(response)
                if self?.gameDetailModel?.data?.tryOut == true{
                    self?.titleText = "Tryout Detail".localized//"Tryout details".localized
                }
                
                
                if self?.gameDetailModel?.data?.captainVsCaptain == true{
                    // self?.viewHeaderTopConstraint.constant = 20
                }else{
                    //  self?.viewHeaderTopConstraint.constant = 20
                }
                
                if self?.isFromNotification ?? false{
                    self?.isFromNotification = false
                    // self?.moveToJoinedList()
                }
                
                if (self?.isFromOpenInvite ?? false){
                    
                    self?.actionInvitePeople(UIButton())
                    
                }
                
                if self?.voteScreenRedirection == true{
                    self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: true)
                }
                
                if self?.shouldOpenTeamSorting == true{
                    self?.sortingActionClicked()
                }
                
                if ^self?.isRedirectedFromChat{
                    self?.gameDetailModel = response
                    //  self?.setupData()
                    
                    
                    self?.isRedirectedFromChat = false
                    
                    if ^self?.isRedirectedFromChatToRatePlayer{
                        self?.clouserIsRedirectedFromChatToRatePlayer?()
                    /*    if (^self?.gameDetailModel?.data?.joinedCount < 5){
                            
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
                            
                            return
                        }
                        
                        EventsManager.logEvent(withNameString: "RatePlayersTapped", infoDictionary: [ "gameName" : ^self?.gameDetailModel?.data?.title])
                        // let vc = StoryboardScene.MyGames.playerListForRateViewController.instantiate()
                        
                        
                        let vc = StoryboardScene.PremiumAccount.playerNewRatingViewController.instantiate()
                        vc.gameDetailModel = self?.gameDetailModel
                        
                        
                        // vc.achievementData = self?.achievementData
                        // vc.gameId = self?.gameIdFromChat
                        //                        vc.gameDetailModel = self?.gameDetailModel
                        self?.pushVC(vc)*/
                    }
                    else{
                        self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: true)
                    }
                }
                
                Analytics.logEvent(^response.data?.tryOut ? "open_tryout_page" : "open_game_detail_page", parameters: nil)
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
                ez.topMostVC?.popVC()
            }
        }, loader: true)
    }
    
    //MARK: - APi's Get player Detail Of A Game
  /*  func apiGetJoinedPaginationDetail(array:Any?) {
        APIManager.shared.request(with: GameEndPoint.getGameJoinedDetails(gameId: gameDetailModel?.data?._id,type: "joined",ids: array) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameJoinedlistDetailModel else {return}
                self?.isPagination = false
              //  self?.gameDetailModel = response
                if let list = response.data?.list{
                    if let arr = self?.gameDetailModel?.data?.joinedPositionNew{
                        self?.gameDetailModel?.data?.joinedPositionNew = arr + list
                     //   self?.tableDataSource?.items =  gameDetailModel?.data?.joinedPositionNew
                        
                        UIView.performWithoutAnimation {
                            self?.tableViewJoinedPositions.reloadData()
                        }
                        
                       // self?.tblViewteamStatusResults.setContentOffset(.zero, animated: true)
//                        if self?.joinedTeamModel.joinedTeamModel?.count ?? 0 > 11{
//                            self?.tblViewteamStatusResults.scrollToRow(at: IndexPath(row: 11, section: 0), at: .middle, animated: false)
//                        }
                        
                        
                      //  self?.tblViewteamStatusResults.reloadData()
                        
                    }
                }
                
                if let list = response.data?.nextPage{
                    if list.isEmpty{
                        self?.tableViewJoinedPositions.switchRefreshFooter(to: .noMoreData)
                    }else{
                        self?.isPagination = true
                        self?.gamePlayerData = response.data
                        self?.tableViewJoinedPositions.switchRefreshFooter(to: .normal)
                        
                    }
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }*/
    
    func apiGetJoinedPaginationDetail(array: Any?) {
        APIManager.shared.request(with: GameEndPoint.getGameJoinedDetails(
            gameId: gameDetailModel?.data?._id,
            type: "joined",
            ids: array),
        completion: { [weak self] response in
            guard let self = self else { return }

            switch response {
            case .success(let responseValue):
                guard let response = responseValue as? GameJoinedlistDetailModel else { return }

                self.isPagination = false
                if let newList = response.data?.list {
                    // Append to your model (optional)
                //    self.gameDetailModel?.data?.joinedPositionNew?.append(contentsOf: newList)
                    if let arr = self.gameDetailModel?.data?.joinedPositionNew{
                        self.gameDetailModel?.data?.joinedPositionNew = arr + newList
                    }
                 //   self?.tableDataSource?.items =  gameDetailModel?.data?.joinedPositionNew
                    
                    UIView.performWithoutAnimation {
                        self.tableViewJoinedPositions.reloadData()
                    }

                    // Append to collection view directly
                    self.grintaHeaderView?.appendNewPlayers(newList)
                }

                // Handle pagination state
                if let nextPage = response.data?.nextPage {
                    if nextPage.isEmpty {
                        nextPageEmpty = true
                        self.loadFirstTime = false
                        self.tableViewJoinedPositions.switchRefreshFooter(to: .noMoreData)
                    } else {
                        self.loadFirstTime = true
                        self.isPagination = true
                        self.gamePlayerData = response.data
                        self.tableViewJoinedPositions.switchRefreshFooter(to: .normal)
                    }
                }

            case .failure(let message, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^message, type: .info)
            }
        }, loader: false)
    }
    
    func apiGetReviews(){

        
        APIManager.shared.request(with: GameEndPoint.getReviewList(gameId: gameDetailModel?.data?._id), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                if let response = responseValue as? ReviewGameModel{
                    
                    self?.reviews = response.reviews ?? []
                    
                    self?.lblReviewAverageRating?.text = response.average?.toString
                    
                    if self?.reviews.count == 0 {
                        self?.viewReviewNoData.isHidden = false
                    }else{
                        self?.viewReviewNoData.isHidden = true
                    }
                    
                }

            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        

    }
}

//MARK:-  SJSegmented ViewController Delegate
extension GameDetailPlayerInnerNewVC: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        if index == 1{
            if gameDetailModel?.data?.teamB?.count == 0{
            }else{
                self.moveSegment(btnSelectTeamAB[index])
                self.currentCaptainTeamSegment = index
             
//                teamAVC?.lblCountTitleOfTableHeader.text = "Team B Players".localized
//                teamAVC?.lblJoinedCountOfTableHeader.text = "\(gameDetailModel?.data?.teamB?.count ?? 0)/" + "\(gameDetailModel?.data?.teamSize ?? 0)"
//                self.teamAVC?.teamCaptainDataSource?.items =  gameDetailModel?.data?.teamB
//                self.teamAVC?.tblViewteamTeamResults.reloadData()
            }
        }else{
            self.moveSegment(btnSelectTeamAB[index])
            self.currentCaptainTeamSegment = index
            
//            self.teamAVC?.lblCountTitleOfTableHeader.text = "Team A Players".localized
//            self.teamAVC?.lblJoinedCountOfTableHeader.text = "\(gameDetailModel?.data?.teamA?.count ?? 0)/" + "\(gameDetailModel?.data?.teamSize ?? 0)"
//            self.teamAVC?.teamCaptainDataSource?.items =  gameDetailModel?.data?.teamA
//            self.teamAVC?.tblViewteamTeamResults.reloadData()
          
            
        }
        
      
    }
}

//MARK: Table View Delegates
extension GameDetailPlayerInnerNewVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if (tableView == tableViewReviews){
            
            let cell = tableView.dequeueReusableCell(withIdentifier: ReviewsTableViewCell.className) as? ReviewsTableViewCell
            cell?.configureCell(data: self.reviews[indexPath.row])
            cell?.selectionStyle = .none
            return cell!
            
        }else{
            
            let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.joinedPlayerTableViewCell.rawValue) as? JoinedPlayerTableViewCell
            if dataShow == true{
                let player = gameDetailModel?.data?.joinedPositionNew?[indexPath.row].playerId
                cell?.item2 = player
                cell?.lblPlayerName?.text = ^player?.fullName //^player?.userName?.usernameFormat
            }
            cell?.selectionStyle = .none
            return cell!
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if (tableView == tableViewReviews){
            
            return self.reviews.count
            
        }else{
            if btnGrid.isSelected{
                return 0
            }
            if dataShow == true{
                return ^gameDetailModel?.data?.joinedPositionNew?.count
            }else{
                return 0
            }
            
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
 
        
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if (tableView == tableViewReviews){
            
            return UITableView.automaticDimension
            
        }else{
            
            return 74
            
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if tableView == tableViewJoinedPositions {
            
            if grintaHeaderView == nil {
                guard let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: "GrintaCardHeaderView") as? GrintaCardHeaderView else {
                    fatalError()
                }
                
                headerView.gameData = self.gameDetailModel
                headerView.gameId = self.gameDetailModel?.data?._id
                headerView.backgroundColor = .clear
                headerView.contentView.backgroundColor = .clear
                headerView.backgroundView?.backgroundColor = .clear
                headerView.joindedNewPlayers = gameDetailModel?.data?.joinedPositionNew
                headerView.tryout = gameDetailModel?.data?.tryOut ?? false
                headerView.expectedCellHeight = headerView.tryout ? 360 : 610
                
                headerView.fetchingData = { [weak self] in
                    guard let self = self else { return }
                    if let gameData = gameDetailModel?.data {
                        if !self.isPagination {
                            if nextPageEmpty == false{
                                if gameData.nextPage?.joined?.count ?? 0 > 0{
                                    if loadFirstTime == true{
                                        loadFirstTime = false
                                        self.apiGetJoinedPaginationDetail(array: self.convertArrayIntoJson(array: gameData.nextPage?.joined))
                                    }
                                }
                            }
                        } else {
                            if nextPageEmpty == false{
                                if loadFirstTime == true{
                                    loadFirstTime = false
                                    self.apiGetJoinedPaginationDetail(array: self.convertArrayIntoJson(array: self.gamePlayerData?.nextPage))
                                }
                            }
                        }
                    }
                }
                
                grintaHeaderView = headerView
            }
            
            return grintaHeaderView
        }
        
        return nil
    }

    
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//        
//        if tableView == tableViewJoinedPositions {
//            
//            guard let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: "GrintaCardHeaderView") as? GrintaCardHeaderView else {
//                fatalError()
//            }
//            
//            headerView.gameData = self.gameDetailModel
//            headerView.gameId = self.gameDetailModel?.data?._id
//            headerView.backgroundColor = UIColor.clear
//            headerView.contentView.backgroundColor = UIColor.clear
//            headerView.backgroundView?.backgroundColor = UIColor.clear
//            headerView.joindedNewPlayers = gameDetailModel?.data?.joinedPositionNew
//            headerView.tryout = ^gameDetailModel?.data?.tryOut
//            headerView.expectedCellHeight =  ^gameDetailModel?.data?.tryOut ? 360 : 610
//            
//            headerView.fetchingData = { [self] in
//                if let gameData = gameDetailModel?.data {
//                    if self.isPagination == false{
//                        self.apiGetJoinedPaginationDetail(array: self.convertArrayIntoJson(array: gameData.nextPage?.joined))
//                    }else{
//                        self.apiGetJoinedPaginationDetail(array: self.convertArrayIntoJson(array: self.gamePlayerData?.nextPage))
//                    }
//                }
//            }
//            
//            return headerView
//        }
//        return nil
//    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == tableViewJoinedPositions {
            if dataShow == true{
                return estimateHeaderHeight
            }else{
                return 0
            }
        }
        return 0
    }
    
    
}
