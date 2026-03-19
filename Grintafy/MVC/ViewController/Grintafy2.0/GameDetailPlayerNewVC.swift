//
//  GameDetailPlayerNewVC.swift
//  Grintafy
//
//  Created by admin on 24/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh
import MXSegmentedPager
import EZSwiftExtensions
import SDWebImage
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import FirebaseAnalytics

var selectedIndexForGameDetail = 0

class GameDetailPlayerNewVC: MXSegmentedPagerController,AnouncementViewControllerDelegate {
    
    @IBOutlet var viewHeader: UIView!
    @IBOutlet weak var viewHeaderTC: NSLayoutConstraint!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var imageViewBG: UIImageView!
//    @IBOutlet weak var lblDesc: UILabel!
//    @IBOutlet weak var btnSeeMore: UIButton!
    @IBOutlet weak var btnShare: UIButton!
    @IBOutlet weak var imageViewGameLevel: UIImageView!
    @IBOutlet weak var lblGameLevel: UILabel!
    
    @IBOutlet weak var viewPlusWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblGameTime: UILabel!
    @IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var imgClockDetail: UIImageView!
    @IBOutlet weak var imgCalender: UIImageView!
    @IBOutlet weak var imageViewPaymentType: UIImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var imageViewMap: UIImageView!
    @IBOutlet weak var viewUserVS: UIView!
    @IBOutlet weak var viewUserVSWidthConstraint: NSLayoutConstraint!//50
    @IBOutlet weak var viewUserVSTrailingConstraint: NSLayoutConstraint!//8
    @IBOutlet weak var imgviewCoins: UIImageView!
    @IBOutlet weak var imageViewMatchType: UIImageView!
    @IBOutlet weak var lblMatchType: UILabel!
    @IBOutlet weak var imgUsersIconn: UIImageView!
    @IBOutlet weak var lblFieldSize: UILabel!
    @IBOutlet weak var img18PlusIcon: UIImageView!
    @IBOutlet weak var lblAgeGroupNew: UILabel!
    @IBOutlet weak var viewDiscount: UIView!
    @IBOutlet weak var lblPercentageOff: UILabel!
    @IBOutlet weak var viewFriendlyWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewCoinsLeadingConstraint: NSLayoutConstraint!
//    @IBOutlet weak var imgViewOrganiser: GrintafyPlayerCardImageView!
//    @IBOutlet weak var lblOrganiserTxtt: UILabel!
//    @IBOutlet weak var lblOrganizerUsername: UILabel!
//    @IBOutlet weak var imageViewCall: UIImageView!
//    @IBOutlet weak var imageViewChat: UIImageView!
//    @IBOutlet weak var viewUserNameBottomHeaderLine: UIImageView!
    @IBOutlet weak var viewAgeTrailingConstant: NSLayoutConstraint!
//    @IBOutlet weak var stackViewAnnouncementAndGroupChat: UIView!
//    @IBOutlet weak var btnAnnoucement: UIButton!
//    @IBOutlet weak var lblAnouncementText: UILabel!
//    @IBOutlet weak var btnGroupChat: UIButton!
//    @IBOutlet weak var lblGroupChatTxt: UILabel!
//    @IBOutlet weak var lblTeamSortingTxt: UILabel!
    
    @IBOutlet weak var viewDiscountWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewFriendly: UIView!
    
    @IBOutlet weak var lblDot1: UILabel!
    @IBOutlet weak var viewEarnCoins: UIView!
    @IBOutlet weak var lblEarnCoin: UILabel!
    
    @IBOutlet weak var lblGameDescriptionText: UILabel!
    
    @IBOutlet weak var imageViewEditGame: UIImageView!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblKmDistance: UILabel!

    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var buttonMore: UIButton!
    @IBOutlet weak var receiptBtn: UIButton!
    
    @IBOutlet weak var viewEmpty: UIView!
    
    @IBOutlet weak var viewMainCaptainVsCaptain: UIView!
    @IBOutlet weak var imgViewCaptain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainrightback1: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainRightBack2: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblVS: UILabel!
    @IBOutlet weak var imgViewCaptain2: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback1Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback2Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblScoreCardFirstCaptain: UILabel!
    @IBOutlet weak var lblScoreCardSecondCaptain: UILabel!
    @IBOutlet weak var imgQuestionMark: UIImageView!
    @IBOutlet weak var lblJoinNow: UILabel!
    @IBOutlet weak var lblJoinNowHeightConstraint: NSLayoutConstraint!//36//15
    @IBOutlet weak var captainRightViewLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var captainLeftViewTrailingConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewEarnCoinWidthConstraint: NSLayoutConstraint! //115
//    @IBOutlet weak var lblDescHeightConstraint: NSLayoutConstraint! //30
    
    @IBOutlet weak var captainVSCaptainViewBottomConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var discountViewTopConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewShield: UIView!
    
    //MARK: - GameDetail Model
    var titleText = "Game Detail"
    var gameDetailModel : GameDetailModel?{
        didSet{
            gameId = gameDetailModel?.data?._id
            viewDiscount?.isHidden = (gameDetailModel?.data?.promo ?? false) == false
            if self.gameDetailModel?.data?.tryOut == true{
                self.titleText = "Tryout Detail".localized
            }
        //    if L102Language.isRTL{
//                viewDiscountWidthConstraint?.constant = 88
           // }
           // lblPercentageOff?.text = "60% " + "off".localized
            
            if (gameDetailModel?.data?.promoData?.type == "percent") {
                lblPercentageOff.text = "\(gameDetailModel?.data?.promoData?.amount ?? 0) " + "% Off"
            } else {
                viewDiscountWidthConstraint?.constant = 90
                lblPercentageOff.text = "\(gameDetailModel?.data?.promoData?.amount ?? 0) " + "SAR Off"
            }
            
            self.isCreator = ^gameDetailModel?.data?.isCreator
            self.captainVSCaptain = ^gameDetailModel?.data?.captainVsCaptain
            self.captainSet = ^gameDetailModel?.data?.captainSet
            //  paymentDisplayData()
            initialSetUp()
        }
    }
    var clouserUpdateNotification:(()->())?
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
    private var isStcPayGame:Bool{
        return ^gameDetailModel?.data?.isStcPay
    }
    var isFirstTime = true
    var gameId:String? = nil
    var reviews:[ReviewData] = []{
        didSet{
            
            // tableViewReviews.reloadData()
            if ^(reviews.isEmpty){
                //     self.tableViewReviews.tableHeaderView = nil
            }
        }
    }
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
    
    var footerView: GameDetailFooterView!
    
    var buttonVote:UIButton?
    var gameDetailVC =  StoryboardScene.Play.gameDetailPlayerInnerNewVC.instantiate()
    var seconds = 0
    var timer : Timer?
    var footerHeightConstraint: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //     self.view.isHidden = true
        // Do any additional setup after loading the view.
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        configureSegmentation()
        gameDetailVC.gameId = gameId
        gameDetailVC.shouldOpenTeamSorting = shouldOpenTeamSorting
        gameDetailVC.isRedirectedFromChat = isRedirectedFromChat
        gameDetailVC.isRedirectedFromChatToRatePlayer = isRedirectedFromChatToRatePlayer
        gameDetailVC.voteScreenRedirection = voteScreenRedirection
        footerView = GameDetailFooterView.loadFromNib()
        footerView.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(footerView)
        footerHeightConstraint = footerView.heightAnchor.constraint(equalToConstant: 118)

        NSLayoutConstraint.activate([
            footerView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor),
            footerView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor),
            footerView.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: 50),
            footerHeightConstraint // or whatever height your XIB is
        ])
        
        if comeFrom == .clubHome {
            lblHeaderTitle.text = "Tryout details".localized
        }
        lblHeaderTitle?.text = titleText.localized
        lblJoinNow?.text = "Join Now".localized
        footerView.btnSendRequest?.setTitle("tryout.sendrequest".localized, for: .normal)
        footerView.btnCancelRequest?.setTitle("Cancel request".localized, for: .normal)
        footerView.btnAcceptedRequest?.setTitle("Accepted".localized, for: .normal)
        footerView.btnInviteNewReject?.setTitle("Reject".localized, for: .normal)
        footerView.btnInviteNewAccept?.setTitle("Accept".localized, for: .normal)
        footerView.btnDecline?.setTitle("decline".localized, for: .normal)
        footerView.btnPayOnline?.setTitle("Pay Online".localized, for: .normal)
        footerView.btnInviteOnlineDecline?.setTitle("decline".localized, for: .normal)
        footerView.btnInviteOnlinePay?.setTitle("Pay Online".localized, for: .normal)
        footerView.btnSupport?.setTitle("Support".localized, for: .normal)
        footerView.btnWithdraw?.setTitle("Withdraw".localized, for: .normal)
        footerView.btnWithrawElite?.setTitle("Withdraw".localized, for: .normal)
        footerView.lblJoinedTeamSortingTxt?.text = "Team Sorting".localized
        footerView.btnRequestReject?.setTitle("Reject".localized, for: .normal)
        footerView.btnRequestAccept?.setTitle("Accept".localized, for: .normal)

        footerView.imgViewInfo?.addTapGesture { [weak self] (gesture) in
            let vc = PayLaterPopUpVC()
            vc.modalPresentationStyle = .overFullScreen
            if let gameData = self?.gameDetailModel?.data{
                vc.popupData = GameData(gameData: gameData)
        }
            self?.presentVC(vc)
             
            /* let vc = GameWithdrawBefore1HourPopUp()
             vc.modalPresentationStyle = .overFullScreen
             self.presentVC(vc)*/
            
        }
        
        footerView.actionSendGameRequest = { [weak self] sender in
            if Utility.shared.guestLogin() {
                
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            let loggedInUser = UserSingleton.shared.loggedInUser
            if ^self?.gameDetailModel?.data?.paymentType == "stcPay" && gamePlayData?.emailRequiredForOnlineGame == true{
                if loggedInUser?.data?.email == nil || loggedInUser?.data?.email == ""{
                    self?.showOTPPopupForEmail(email: "")
                    return
                }
            }
            
            if ^self?.gameDetailModel?.data?.paymentType == "cash" && ^self?.gameDetailModel?.data?.tryOut == false{
                if !(^UserSingleton.shared.isGrintafyPlus) && UserSingleton.shared.menuModal?.gPlusForCashGame == true{
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.joinSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
            }
            
//            if ^self?.gameDetailModel?.data?.premium && (^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && ^self?.gameDetailModel?.data?.tryOut{
            if ^self?.gameDetailModel?.data?.premium && ^UserSingleton.shared.isGrintafyPlus == false && ^self?.gameDetailModel?.data?.tryOut{
                //                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "This tryout is available only for grintafy plus users".localized, type: .info)
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.premium_tryout_join_game
                ez.topMostVC?.present(vc, animated: false)
                return
            }
            
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
                //            vc.modalPresentationStyle = .overCurrentContext
                vc.block = { [weak self] in
                    self?.footerView.actionSendGameRequest?(sender)
                }
                self?.present(vc, animated: false)
                
            }else{
                
                _ = self?.validateSendRequest(completion: { [weak self] isValidated in
                    
                    if (isValidated){
                        self?.sendRequest()
                    }
                })
            }
        }
        
        footerView.actionCancelRequest = { [weak self] sender in
            let completeString = L102Language.isRTL ? "هل أنت متأكد من الغاء الطلب ؟" : "Are you sure you want to cancel your request?".localized
            completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                
                if response == "Yes".localized {
                    
                    self?.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: ^self?.gameDetailModel?.data?._id, playerId: nil, isAccepted: "false", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: ^self?.gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: ""))
                    
                }
            }
        }
        
        footerView.btnAcceptRejectClick = { [weak self] sender in
            
            let loggedInUser = UserSingleton.shared.loggedInUser
            if ^self?.gameDetailModel?.data?.paymentType == "stcPay" && gamePlayData?.emailRequiredForOnlineGame == true{
                if loggedInUser?.data?.email == nil || loggedInUser?.data?.email == ""{
                    self?.showOTPPopupForEmail(email: "")
                    return
                }
            }
            
            if sender.tag == 1 { //JOin
                if ^self?.gameDetailModel?.data?.paymentType == "cash" && ^self?.gameDetailModel?.data?.tryOut == false{
                    if !(^UserSingleton.shared.isGrintafyPlus) && UserSingleton.shared.menuModal?.gPlusForCashGame == true{
                        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                        vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                        vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.joinSubscribe
                        ez.topMostVC?.present(vc, animated: false)
                        return
                    }
                }
                if ^self?.gameDetailModel?.data?.subType == "normal"{
                    let vc = StoryboardScene.Chat.ChatMoreNewViewController.instantiate()
                    vc.joinGame = true
                    if ^self?.gameDetailModel?.data?.teamB?.count == 0{
                        vc.disableView = true
                    }else{
                        vc.disableView = false
                    }
                    
                    vc.clouserGameJoinApi = { [self] value in
                        self?.joinGame(team: value)
                    }
                    
                    vc.modalPresentationStyle = .overCurrentContext
                    self?.presentVC(vc)
                    
                }else  if ^self?.gameDetailModel?.data?.subType == "captain"{
                    self?.joinGame(team: "B")
                } else{
                    self?.joinGame(team: "")
                }
            }else{
                self?.showRejectPopup(gameId: self?.gameDetailModel?.data?._id, indexPath: nil, type: nil, senderId: nil,tryout: self?.gameDetailModel?.data?.tryOut)
            }
        }
        
        footerView.actionEliteWithDraw = { [weak self] sender in
            
//            if self?.isStcPayGame == true && self?.gameDetailModel?.data?.elite == true{
            if self?.isStcPayGame == true && self?.gameDetailModel?.data?.tryOut == false{
                self?.withdrawEliteStatusApi()
                return
            }
        }
        
        footerView.actionWithDraw = { [weak self] sender in
            
          //  if self?.isStcPayGame == true && self?.gameDetailModel?.data?.elite == true{
            if self?.isStcPayGame == true && self?.gameDetailModel?.data?.tryOut == false{
                self?.withdrawEliteStatusApi()
                return
            }

            self?.withdrawMethod()
        }
        
        footerView.actionGameJoinOrDecline = { [weak self] sender in
            
            let loggedInUser = UserSingleton.shared.loggedInUser
            if ^self?.gameDetailModel?.data?.paymentType == "stcPay" && gamePlayData?.emailRequiredForOnlineGame == true{
                if loggedInUser?.data?.email == nil || loggedInUser?.data?.email == ""{
                    self?.showOTPPopupForEmail(email: "")
                    return
                }
            }
            self?.actionGameJoinOrDecline(sender)
        }
        
        footerView.actionAutoJoin = { [weak self] sender in
            let loggedInUser = UserSingleton.shared.loggedInUser
            if ^self?.gameDetailModel?.data?.paymentType == "stcPay" && gamePlayData?.emailRequiredForOnlineGame == true{
                if loggedInUser?.data?.email == nil || loggedInUser?.data?.email == ""{
                    self?.showOTPPopupForEmail(email: "")
                    return
                }
            }
            self?.actionGameJoinOrDecline(sender)
        }
        
        footerView.didTapChatSupport = { [weak self] sender in
            self?.didTapChatSupport(sender)
        }
        
        gameDetailVC.clouserShowAcceptReject = {[self] show in
           footerView.requestAcceptRejectView?.isHidden = show
            footerView.isHidden = show
        }
        gameDetailVC.clouserInviteText = {[weak self] value in
            if value == "Team Sorting".localized{
                self?.footerView.btnInvitePeople?.setTitle("", for: .normal)
                self?.footerView.btnInvitePeople?.isHidden = false
                self?.footerView.teamSortingStackView?.isHidden = false
                self?.footerView.requestAcceptRejectView?.isHidden = true
                self?.footerView.isHidden = false
            }else if value == "Request".localized{
                self?.footerView.btnInvitePeople?.isHidden = true
                self?.footerView.teamSortingStackView?.isHidden = true
                //     if self?.gameDetailModel?.data?.counts?.requested ?? 0 > 0 {
                self?.footerView.requestAcceptRejectView?.isHidden = true
                self?.footerView.isHidden = true
                //                }else{
                //                    self?.footerView.requestAcceptRejectView?.isHidden = false
                //                }
            }else{
                self?.footerView.btnInvitePeople?.isHidden = false
                self?.footerView.btnInvitePeople?.setTitle(value, for: .normal)
                self?.footerView.teamSortingStackView?.isHidden = true
                self?.footerView.requestAcceptRejectView?.isHidden = true
                self?.footerView.isHidden = false
            }
        }
        
        
        footerView.actionInvitePeople = {[weak self] sender in
            self?.actionInvitePeople(sender)
        }
        
        
        footerView.joinTeamClick = {[weak self] sender in
            self?.joinTeamClick(sender)
        }
        
        gameDetailVC.clouserOpenVoteForManOfTheMatch = {[self] isNeedRedirectionAnimation in
            if gameDetailModel?.data?.completed == false  {
                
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
                    self?.gameDetailVC.clouserOpenVoteForManOfTheMatch?(false)
                    //self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: false)
                }
                vc.updateGameMOMData = {
                    self.gameDetailVC.viewTimerManOfMatch?.isHidden = true
                    self.gameDetailVC.lblManOfTheMatchSubtitle?.isHidden = false
                    self.gameDetailVC.viewManOfTheMatchAlreadyVoted?.isHidden = false
                    self.gameDetailVC.viewManOfMatchHeightConstraint?.constant = 90
                    self.gameDetailVC.VoteManOfTheMatchBGHeightConstraint?.constant = 90
                    self.gameDetailVC.viewAlreadyVotedTopConstarint?.isActive = true
                    self.gameDetailVC.stackViewVotedCenterConstraint?.isActive = false
                 //   stackViewVotedCenter2Constraint?.isActive = false
                    self.gameDetailVC.lblManOfTheMatchAlreadyVoted?.text = "You have already voted but voting period has not ended yet.".localized
                }
                vc.gameId =  ^self.gameDetailModel?.data?._id
                vc.gameCompleted = ^gameDetailModel?.data?.completed
                vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById
                vc.isCreator = self.isCreator
                vc.gameSectionType = self.gameSectionType
                
                pushVC(vc)
            }
            
        }
        
        gameDetailVC.clouserIsRedirectedFromChatToRatePlayer = {
            if (^self.gameDetailModel?.data?.joinedCount < 5){
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
                return
            }
            
            EventsManager.logEvent(withNameString: "RatePlayersTapped", infoDictionary: [ "gameName" : ^self.gameDetailModel?.data?.title])
            
            let vc = StoryboardScene.PremiumAccount.playerNewRatingViewController.instantiate()
            vc.gameDetailModel = self.gameDetailModel
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(vc)
        //    self.pushVC(vc)
        }
        
    }
    
    
    func withdrawMethod(){
        if self.isStcPayGame && ^self.gameDetailModel?.data?.isPartOf{
            
          //  if (^self.gameDetailModel?.data?.tryOut) || (^self.gameDetailModel?.data?.elite){
                
                self.showRejectPopup(gameId: ^self.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, senderId: UserSingleton.shared.loggedInUser?.data?._id,tryout: ^self.gameDetailModel?.data?.tryOut)
                
          /*  }else{
                
                let completeString = "Are you sure you want to withdraw , grintafy will deduct  online payment fees 3.5 SAR , and will be returned to your account within maximum 5 days?".localized
                completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [self] (response) in
                    
                    if response == "Yes".localized {
                        
                        self.showRejectPopup(gameId: ^self.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, senderId: UserSingleton.shared.loggedInUser?.data?._id,tryout: ^self.gameDetailModel?.data?.tryOut)
                        
                    }
                    
                }
            }*/
            
        }else{
            
            self.showRejectPopup(gameId: self.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, senderId: UserSingleton.shared.loggedInUser?.data?._id,tryout: ^self.gameDetailModel?.data?.tryOut)
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        stopTimer()
    }
    
    func updateFooterHeight(to height: CGFloat) {
        footerHeightConstraint.constant = height
        UIView.animate(withDuration: 0.25) {
            self.view.layoutIfNeeded()
        }
    }
    
    func showOTPPopupForEmail(email:String?){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.emailScreen = true
        vc.email = ""
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
    }
    
    func refreshGameDetails() {
        if gameDetailModel?.data?._id == nil {
            self.apiGetGameDetail(gameId: ^gameId, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )
        }
    }
    
    func withdrawEliteStatusApi(){
        APIManager.shared.request(with: GameEndPoint.getWithdrawStatus(gameId: self.gameDetailModel?.data?._id) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                let noShow = response.data?.noShowPopup
                print(noShow)
                if noShow == true{
                    let vc = GameWithdrawBefore1HourPopUp()
                    vc.modalPresentationStyle = .overFullScreen
                    vc.withdrawClouser = {
                        //   self.footerView.actionWithDraw?(UIButton())
//                        self.rejectInvitation1(gameId: self.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, remark: nil, senderId: UserSingleton.shared.loggedInUser?.data?._id)
                        
                        let vc = WithdrawReasonPopUpVC()
                        vc.modalPresentationStyle = .overFullScreen
                        vc.isForWithdraw = false
                        vc.clouserWithdraw = { [self] remark in
                            self.rejectInvitation1(gameId: self.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, remark: remark, senderId: UserSingleton.shared.loggedInUser?.data?._id)
                        }
                        ez.topMostVC?.present(vc, animated: false)
                        
                        
                    }
                    self.presentVC(vc)
                }else{
                    self.withdrawMethod()
                }
            case.failure(let str, let msg):
                break
            }
        }, loader: true)
    }
    
    func rejectInvitation1(gameId: String?, indexPath: IndexPath?, type: String?, remark: String?, senderId: String?) {
        if type == Constants.popupTypeWithdraw {
            if self.isStandByPlayer == true {
                self.apiCommon(router: GameEndPoint.standByExit(gameId: gameId, playerId: nil, remark: remark))
            } else {
                
                if isStcPayGame{
                    
                    self.apiCommon(router: GameEndPoint.stcPayWithdrawGame(gameId: gameId, playerId: nil, remark: remark, status: ^gameDetailModel?.data?.isPartOf ? "paid" : "notPaid"))
                    
                }else{
                    
                    self.apiCommon(router: GameEndPoint.withdrawGame(gameId: gameId, playerId: nil, remark: remark))
                }
            }
        } else {
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: gameId, playerId: nil, isAccepted:"false", remark: remark, amountPaid: nil, totalAmountPaid: nil,transactionId: nil,stcPayNo: nil, paymentMethod: nil, tryOut: gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: ""))
        }
    }
    
    func validateSendRequest(completion:@escaping ((Bool)->()))-> Bool {
        
        if Utility.shared.guestLogin() {
            
            Utility.shared.showGuestLoginPopUp()
            
            completion(false)
            
            return false
        }
        
        if ^gameDetailModel?.data?.premium && ^UserSingleton.shared.isGrintafyPlus == false && ^gameDetailModel?.data?.tryOut{
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "This tryout is available only for grintafy plus users".localized, type: .info)
            return false
        }
        
        if (^gameDetailModel?.data?.joinedCount == ^gameDetailModel?.data?.playersNeeded) && isStcPayGame{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^gameDetailModel?.data?.tryOut ? "Tryout is full , please try another tryouts".localized : "Game is full , please try another game".localized, type: .info)
            
            completion(false)
            
            return false
        }
        
        
        
        
        validateGame(team: "", isTryout: (^gameDetailModel?.data?.tryOut)) { [weak self] (isValidated) in
            
            if let value = isValidated{
                
                
//                if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^self?.gameDetailModel?.data?.tryOut){
//                    
//                    self?.showPhonePopup()
//                    completion(false)
//                    return
//                    //                return false
//                }
                
                if let eliteRequired = gamePlayData?.mobileRequiredForElite{
                    if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && eliteRequired && self?.gameDetailModel?.data?.elite == true{
                        self?.showPhonePopup()
                        completion(false)
                        return
                    }
                }
                
                if ^(self?.isJoinConditionRequired()){
                    
                    self?.showVideosRequiredPopup()
                    completion(false)
                    return
                    //                return false
                }
                
                completion(true)
                
            }else{
                
                completion(false)
                
            }
            
        }
        
        
        return true
    }
    
    func isJoinConditionRequired()->Bool{
        
        if ^gameDetailModel?.data?.tryOut{
            
            let userData = UserSingleton.shared.loggedInUser?.data
            let height = ^userData?.height
            let weight = ^userData?.weight
            let idCard = ^userData?.tryOut?.idNo
            let playerImage = ^userData?.profilePicURL?.original
            let playedFor = userData?.teams ?? []
            
            let isWeightRequired = ^gameDetailModel?.data?.settings?.weight
            let isHeightRequired = ^gameDetailModel?.data?.settings?.height
            let isIdCardRequired = ^gameDetailModel?.data?.settings?.idCard
            let isPlayerImageRequired = ^gameDetailModel?.data?.settings?.profilePic
            let isPlayedForRequired = ^gameDetailModel?.data?.settings?.playedFor
            
            let isVideoUploaded = ^gameDetailModel?.data?.videoFeed >= 3
            
            if (height == 0 && isHeightRequired || weight == 0 && isWeightRequired || idCard == "" && isIdCardRequired || playerImage == "" && isPlayerImageRequired || playedFor.isEmpty && isPlayedForRequired) {
                
                return true
                
            } else {
                
                return false
                
            }
            
        }else{
            return false
        }
        
    }
    
    func validateGame(team:String,isTryout:Bool,completion:@escaping ((Any?)->())){
        
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.checkGameCriteria(gameId: ^self.gameDetailModel?.data?._id, tryout: isTryout,promoId: UserSingleton.shared.currentSelectedPromoId ?? gameDetailModel?.data?.promoId, team: team), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                if let response = responseValue as? GameCriteriaData{
                    
                    self?.gameDetailModel?.data?.promoData = response.promoData
                    self?.gameDetailModel?.data?.promoData?.error = response.error
                    completion(true)
                    
                }else{
                    
                    completion(true)
                    
                }
                
            case.failure(let str, let msg):
                
                completion(nil)
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
        
    }
    
    func configureSegmentation() {
        segmentedPager.parallaxHeader.view = viewHeader
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = false
            segmentedPager.pager.contentInsetAdjustmentBehavior = .never
        }
        segmentedPager.pager.backgroundColor = UIColor.black
        
        segmentedPager.parallaxHeader.height = CGFloat(366)//CGFloat(416) //CGFloat(366) //CGFloat(616)
        segmentedPager.parallaxHeader.mode = .topFill
        //  segmentedPager.parallaxHeader.minimumHeight = 0
        let topSafeArea = UIApplication.shared.windows.first?.safeAreaInsets.top ?? 44
        segmentedPager.parallaxHeader.minimumHeight = topSafeArea
        segmentedPager.bounces = false
        
        segmentedPager.segmentedControl.selectionIndicatorHeight = 0.0
        
        gameDetailVC.gameDetail = {[weak self] gameDetail in
            self?.gameDetailModel = gameDetail
            //self?.handleHeaderData()
        }
        
        viewHeaderTC.constant = UIDevice.current.hasNotch ? -50 : -20
        
    }
        
    //MARK: - Custom Method
    func initialSetUp () {
        
        self.view.isHidden = false
        viewEmpty.isHidden = true
        footerView.btnSupport?.isHidden = !(^gameDetailModel?.data?.isStcPay && ^gameDetailModel?.data?.isPartOf)
        footerView.viewWithdraw.isHidden = true
        footerView.viewPayOnline.isHidden = true
        footerView.viewSendRequest.isHidden = true
        footerView.viewRequestAccepted.isHidden = true
        imageViewEditGame.isHidden = true
        buttonMore.isHidden = true
        // txtViewPlayer?.textAlignment = L102Language.isRTL ? .right : .left
        
        isStandByPlayer = ^self.gameDetailModel?.data?.isStandBy
        if L102Language.isRTL {
            
            
            btnBck.transform = CGAffineTransform(scaleX: -1, y: 1)
            
        } else {
            
            // segmentedViewController.delegate?.didMoveToPage!(teamAVC!, segment: segmentedViewController.segments[0], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)//todo sj
        }
        
        //   segmentedViewController.segmentedScrollView.layoutIfNeeded()
        
        imageViewMap.addTapGesture { _ in
            
            guard let lat = self.gameDetailModel?.data?.location?[1] , let long = self.gameDetailModel?.data?.location?[0] else {return}
            self.openGoogleMapApp(latitude: lat, longitude: long)
        }
        
        imageViewEditGame.addTapGesture { _ in
            self.actionGameEdit(self.imageViewEditGame!)
        }
        

        guard let model = gameDetailModel?.data else { return }
        
        setCommonGameDetailData()
        
        
        if (gameSectionType == nil){
            gameSectionType = self.getGameType(keyType:^gameDetailModel?.data?.keyType)
            
        }
        
        if ^model.tryOut{
            viewShield.isHidden = true
            lblGameDescriptionText?.text = "Tryout Description".localized
            viewUserVS?.isHidden = true
            viewUserVSWidthConstraint?.constant = 0
            viewUserVSTrailingConstraint?.constant = 0
        }else{
            lblGameDescriptionText?.text = "Game Description".localized
        }
        
        //   textViewDescription.text = model.description
        //  txtViewPlayer?.text = model.description
        
        
        if ^self.gameDetailModel?.data?.paymentType == "stcPay"{
            let coinOnline = UserSingleton.shared.menuModal?.coins?.game?.online
            lblEarnCoin.text = "Earn".localized + " \(coinOnline ?? 0) " + "Coin".localized
        }else{
            let coinCash = UserSingleton.shared.menuModal?.coins?.game?.cash
            lblEarnCoin.text = "Earn".localized + " \(coinCash ?? 0) " + "Coin".localized
        }
        
        if (isCreator){
            
            gameSectionType = .Created
            //            tableViewJoinedPositions.isHidden = true
            //            containerViewOrganizerViewSegmentController.isHidden = false
            //            stackViewPlayed.isHidden = true
            
        }else{
            //            tableViewJoinedPositions.isHidden = false
            //         //   viewNoData.isHidden = gameDetailModel?.data?.joinedPositionNew?.count ?? 0 > 0
            //            containerViewOrganizerViewSegmentController.isHidden = true
            //            stackViewPlayed.isHidden = true
        }
        
        //        if tableViewJoinedPositions.isHidden == true && gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0{
        //            viewNoData.isHidden = false
        //        }else{
        //            viewNoData.isHidden = true
        //        }
        
        
        if titleText == "Tryout Detail".localized {
            
            if gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0 && !isCreator{
                //viewNoData.isHidden = false
            }else{
                // viewNoData.isHidden = true
            }
        }
        
        if (gameDetailModel?.data?.tryOut == true && gameDetailModel?.data?.settings?.showPlayers == false) {
            // viewNoData.isHidden = true
            if gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0 && !isCreator{
                //                viewNewJoinedPlayer?.isHidden = true
                //                tableViewJoinedPositions?.isHidden = true
                //                viewPlayedGameActionsTypes?.isHidden = true
                //                stackViewPlayed?.isHidden = true
                //                viewNoData?.isHidden = false
                //                labelNoResult?.text = "tryout.playerHidden".localized
            }
            else{
                if !isCreator{
                    //                    viewNewJoinedPlayer?.isHidden = true
                    //                    tableViewJoinedPositions?.isHidden = true
                    //                    viewPlayedGameActionsTypes?.isHidden = true
                    //                    stackViewPlayed?.isHidden = true
                    //                    viewNoData?.isHidden = false
                    //                    labelNoResult?.text = "tryout.playerHidden".localized
                }else{
                    //  viewNoData?.isHidden = true
                }
            }
        } else {
            //  viewNoData.isHidden = false
            
            if isCreator{
                // tableViewJoinedPositions?.isHidden = true
            }else{
                // tableViewJoinedPositions?.isHidden = false
            }
            
            //            viewNewJoinedPlayer?.isHidden = false
            //            viewPlayedGameActionsTypes?.isHidden = true
            //            stackViewPlayed?.isHidden = true
            //            viewNoData?.isHidden = true
            
        }
        
        //
        if (^gameDetailModel?.data?.started){
            
            gameSectionType = .Played
        }
        
        if (^gameDetailModel?.data?.settings?.autoJoin && ^gameDetailModel?.data?.isPartOf){
            gameSectionType = .Upcoming
        }
        
        
        
        if captainVSCaptain == true || captainSet == true{
            
            viewMainCaptainVsCaptain.isHidden = false
            discountViewTopConstraint.isActive = false
            captainVSCaptainViewBottomConstraint.isActive = true
            segmentedPager.parallaxHeader.height = CGFloat(416)
            
            if gameDetailModel?.data?.teamAScore == nil {
                lblScoreCardFirstCaptain.text = ""
                lblScoreCardSecondCaptain.text = ""
                captainRightViewLeadingConstraint.constant = 28.33
                captainLeftViewTrailingConstraint.constant = 28.33
            }else{
                lblScoreCardFirstCaptain.text = "\(gameDetailModel?.data?.teamAScore ?? 0)"
                lblScoreCardSecondCaptain.text = "\(gameDetailModel?.data?.teamBScore ?? 0)"
                captainRightViewLeadingConstraint.constant = 0
                captainLeftViewTrailingConstraint.constant = 0
            }
            
            footerView.btnInvitePeople?.setTitle("Invite Players".localized, for: .normal)
            
            
            footerView.btnJoinTeamA?.setTitle("Join Team A".localized, for: .normal)
            
        
            
            if gameDetailModel?.data?.teamB?.count == 0{
                imgQuestionMark.isHidden = false
                if self.isCreator == false{
                    lblJoinNow.isHidden = false
                    lblJoinNowHeightConstraint.constant = 36
                }else{
                    lblJoinNow.isHidden = true
                    lblJoinNowHeightConstraint.constant = 20
                }
                footerView.btnJoinTeamB.setTitle("ChallengeGame".localized, for: .normal)
                
                
            }else{
                imgQuestionMark.isHidden = true
                lblJoinNow.isHidden = true
                footerView.btnJoinTeamB.setTitle("Join Team B".localized, for: .normal)
               
                
            }
            
            
         //   self.moveSegment(btnSelectTeamAB[0])
            
            
            if gameDetailModel?.data?.standByEnable == false && gameDetailModel?.data?.isPartOf == false && (gameDetailModel?.data?.teamA?.count ?? 0) - 1 == gameDetailModel?.data?.teamSize {
                footerView.btnJoinTeamA.alpha = 0.1
                footerView.btnJoinTeamA.isUserInteractionEnabled = false
            }
            
            if gameDetailModel?.data?.standByEnable == false && gameDetailModel?.data?.isPartOf == false && (gameDetailModel?.data?.teamB?.count ?? 0) == gameDetailModel?.data?.teamSize {
                footerView.btnJoinTeamB.alpha = 0.1
                footerView.btnJoinTeamB.isUserInteractionEnabled = false
            }
            
            if gameDetailModel?.data?.teamA?.count == 1{
              //  imgViewCaptain.isRedShield = true
                imgViewCaptain.data = gameDetailModel?.data?.teamA?[0].playerId
                imgViewCaptain.updateProfileImage(^gameDetailModel?.data?.teamA?[0].playerId?.profilePicURL?.thumbnail)
                imgViewCaptain?.shield = ^gameDetailModel?.data?.teamA?[0].playerId?.shield
             //   imgViewCaptain?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
                
                
                
                if gameDetailModel?.data?.settings?.gender == "female"{
                    imgViewCaptain?.isFemale = true
                    
                    imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                    imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                }else{
                    imgViewCaptain?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
                    imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                }
                
//                imgViewOrganiser.data = gameDetailModel?.data?.teamA?[0].playerId
//                imgViewOrganiser.updateProfileImage(^gameDetailModel?.data?.teamA?[0].playerId?.profilePicURL?.thumbnail)
//                imgViewOrganiser?.shield = ^gameDetailModel?.data?.teamA?[0].playerId?.shield
//                imgViewOrganiser?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
                
                
                
//                imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewCaptainrightback1.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewCaptainrightback1.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                
//                imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            }else if gameDetailModel?.data?.teamA?.count == 2{
               // imgViewCaptain.isRedShield = true
                imgViewCaptain.data = gameDetailModel?.data?.teamA?[0].playerId
                imgViewCaptain.updateProfileImage(^gameDetailModel?.data?.teamA?[0].playerId?.profilePicURL?.thumbnail)
                imgViewCaptain?.shield = ^gameDetailModel?.data?.teamA?[0].playerId?.shield
             //   imgViewCaptain?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
                
               // imgViewCaptainrightback1.isRedShield = true
                imgViewCaptainrightback1.data = gameDetailModel?.data?.teamA?[1].playerId
                imgViewCaptainrightback1.updateProfileImage(^gameDetailModel?.data?.teamA?[1].playerId?.profilePicURL?.thumbnail)
                imgViewCaptainrightback1?.shield = ^gameDetailModel?.data?.teamA?[1].playerId?.shield
//                imgViewCaptainrightback1?.isFemale = ^gameDetailModel?.data?.teamA?[1].playerId?.isFemale
                
                
                
                if gameDetailModel?.data?.settings?.gender == "female"{
                    imgViewCaptain?.isFemale = true
                    imgViewCaptainrightback1?.isFemale = true
                    
                    imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                }else{
                    imgViewCaptain?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale

                    imgViewCaptainrightback1?.isFemale = ^gameDetailModel?.data?.teamA?[1].playerId?.isFemale
                    imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                }
                
                
            //    imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            }else if gameDetailModel?.data?.teamA?.count ?? 0 >= 3{
               // imgViewCaptain.isRedShield = true
                imgViewCaptain.data = gameDetailModel?.data?.teamA?[0].playerId
                imgViewCaptain.updateProfileImage(^gameDetailModel?.data?.teamA?[0].playerId?.profilePicURL?.thumbnail)
                imgViewCaptain?.shield = ^gameDetailModel?.data?.teamA?[0].playerId?.shield
//                imgViewCaptain?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
                
               // imgViewCaptainrightback1.isRedShield = true
                imgViewCaptainrightback1.data = gameDetailModel?.data?.teamA?[1].playerId
                imgViewCaptainrightback1.updateProfileImage(^gameDetailModel?.data?.teamA?[1].playerId?.profilePicURL?.thumbnail)
                imgViewCaptainrightback1?.shield = ^gameDetailModel?.data?.teamA?[1].playerId?.shield
//                imgViewCaptainrightback1?.isFemale = ^gameDetailModel?.data?.teamA?[1].playerId?.isFemale
                
              //  imgViewCaptainRightBack2.isRedShield = true
                imgViewCaptainRightBack2.data = gameDetailModel?.data?.teamA?[2].playerId
                imgViewCaptainRightBack2.updateProfileImage(^gameDetailModel?.data?.teamA?[2].playerId?.profilePicURL?.thumbnail)
                imgViewCaptainRightBack2?.shield = ^gameDetailModel?.data?.teamA?[2].playerId?.shield
//                imgViewCaptainRightBack2?.isFemale = ^gameDetailModel?.data?.teamA?[2].playerId?.isFemale
                
                if gameDetailModel?.data?.settings?.gender == "female"{
                        imgViewCaptain?.isFemale = true
                        imgViewCaptainrightback1?.isFemale = true
                        imgViewCaptainRightBack2?.isFemale = true
                }else{
                    imgViewCaptain?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
                    imgViewCaptainrightback1?.isFemale = ^gameDetailModel?.data?.teamA?[1].playerId?.isFemale
                    imgViewCaptainRightBack2?.isFemale = ^gameDetailModel?.data?.teamA?[2].playerId?.isFemale
                }
                
            }
            
            if gameDetailModel?.data?.teamB?.count == 1{
               // imgViewCaptain2.isRedShield = true
                imgViewCaptain2.data = gameDetailModel?.data?.teamB?[0].playerId
                imgViewCaptain2.updateProfileImage(^gameDetailModel?.data?.teamB?[0].playerId?.profilePicURL?.thumbnail)
                imgViewCaptain2?.shield = ^gameDetailModel?.data?.teamB?[0].playerId?.shield
//                imgViewCaptain2?.isFemale = ^gameDetailModel?.data?.teamB?[0].playerId?.isFemale
                
                
                if gameDetailModel?.data?.settings?.gender == "female"{
                    imgViewCaptain2?.isFemale = true
                   
                    imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                    
                    
                    imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                }else{
                    imgViewCaptain2?.isFemale = ^gameDetailModel?.data?.teamB?[0].playerId?.isFemale
                    imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                }
                
                
               // imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                
             //   imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            }else if gameDetailModel?.data?.teamB?.count == 2{
               // imgViewCaptain2.isRedShield = true
                imgViewCaptain2.data = gameDetailModel?.data?.teamB?[0].playerId
                imgViewCaptain2.updateProfileImage(^gameDetailModel?.data?.teamB?[0].playerId?.profilePicURL?.thumbnail)
                imgViewCaptain2?.shield = ^gameDetailModel?.data?.teamB?[0].playerId?.shield
//                imgViewCaptain2?.isFemale = ^gameDetailModel?.data?.teamB?[0].playerId?.isFemale
                
               // imgViewLeftback1Captain.isRedShield = true
                imgViewLeftback1Captain.data = gameDetailModel?.data?.teamB?[1].playerId
                imgViewLeftback1Captain.updateProfileImage(^gameDetailModel?.data?.teamB?[1].playerId?.profilePicURL?.thumbnail)
                imgViewLeftback1Captain?.shield = ^gameDetailModel?.data?.teamB?[1].playerId?.shield
//                imgViewLeftback1Captain?.isFemale = ^gameDetailModel?.data?.teamB?[1].playerId?.isFemale
                
                
                if gameDetailModel?.data?.settings?.gender == "female"{
                    
                        imgViewCaptain2?.isFemale = true
                        imgViewLeftback1Captain?.isFemale = true
                    imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                }else{
                    imgViewCaptain2?.isFemale = ^gameDetailModel?.data?.teamB?[0].playerId?.isFemale
                    imgViewLeftback1Captain?.isFemale = ^gameDetailModel?.data?.teamB?[1].playerId?.isFemale
                    imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                }
                
                
              //  imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            }else if gameDetailModel?.data?.teamB?.count ?? 0 >= 3{
              //  imgViewCaptain2.isRedShield = true
                imgViewCaptain2.data = gameDetailModel?.data?.teamB?[0].playerId
                imgViewCaptain2.updateProfileImage(^gameDetailModel?.data?.teamB?[0].playerId?.profilePicURL?.thumbnail)
                imgViewCaptain2?.shield = ^gameDetailModel?.data?.teamB?[0].playerId?.shield
//                imgViewCaptain2?.isFemale = ^gameDetailModel?.data?.teamB?[0].playerId?.isFemale
                
               // imgViewLeftback1Captain.isRedShield = true
                imgViewLeftback1Captain.data = gameDetailModel?.data?.teamB?[1].playerId
                imgViewLeftback1Captain.updateProfileImage(^gameDetailModel?.data?.teamB?[1].playerId?.profilePicURL?.thumbnail)
                imgViewLeftback1Captain?.shield = ^gameDetailModel?.data?.teamB?[1].playerId?.shield
//                imgViewLeftback1Captain?.isFemale = ^gameDetailModel?.data?.teamB?[1].playerId?.isFemale
                
               // imgViewLeftback2Captain.isRedShield = true
                imgViewLeftback2Captain.data = gameDetailModel?.data?.teamB?[2].playerId
                imgViewLeftback2Captain.updateProfileImage(^gameDetailModel?.data?.teamB?[2].playerId?.profilePicURL?.thumbnail)
                imgViewLeftback2Captain?.shield = ^gameDetailModel?.data?.teamB?[2].playerId?.shield
//                imgViewLeftback2Captain?.isFemale = ^gameDetailModel?.data?.teamB?[2].playerId?.isFemale
                
                
                
                if gameDetailModel?.data?.settings?.gender == "female"{
                    
                        imgViewCaptain2?.isFemale = true
                        imgViewLeftback1Captain?.isFemale = true
                        imgViewLeftback2Captain?.isFemale = true
                  
                    
                }else{
                    imgViewCaptain2?.isFemale = ^gameDetailModel?.data?.teamB?[0].playerId?.isFemale

                    imgViewLeftback1Captain?.isFemale = ^gameDetailModel?.data?.teamB?[1].playerId?.isFemale
                    imgViewLeftback2Captain?.isFemale = ^gameDetailModel?.data?.teamB?[2].playerId?.isFemale
                }
                
            }else{
                
                if gameDetailModel?.data?.settings?.gender == "female"{
                    imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                    imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                    imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                    
                }else{
                    
                    imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    
                }
                
                
              ///  imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewCaptain2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewCaptain2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                
               // imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                
            //    imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                
            }
        }else{
            
            if gameDetailModel?.data?.promo == true{
               
                
            }else{
             
                
            }

            viewMainCaptainVsCaptain.isHidden = true
            discountViewTopConstraint.isActive = true
            captainVSCaptainViewBottomConstraint.isActive = false
            footerView.btnInvitePeople?.setTitle("Invite People".localized, for: .normal)
        }

 
        footerView.btnInvitePeople?.setTitle("Invite People".localized, for: .normal)
        if selectedIndexForGameDetail == 0 {
            footerView.btnInvitePeople?.setTitle("".localized, for: .normal)
            footerView.teamSortingStackView?.isHidden = false
        }
     
        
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
//        switch UIDevice().type {
//        case .iPhone14Plus,.iPhone15Plus,.iPhone11ProMax,.iPhone12ProMax,.iPhone13ProMax,.iPhone14ProMax,.iPhone15ProMax: //imgGameBackgroundHeightConstraint.constant = 365
//        default:
//        break
//        }
        
        if let url = URL.init(string: ^self.gameDetailModel?.data?.coverPic?.original) {
            imageViewBG.loadImageWithUrl(with: url)
        }
    }
    
    func openGoogleMapApp(latitude : Double , longitude : Double) {
        let appName = Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as! String
        
        guard let url = URL(string:"http://maps.google.com/maps?q=loc:\(latitude),\(longitude)%20(\(appName))") else {return}
        
        if (UIApplication.shared.canOpenURL(url)) {
       //     UIApplication.shared.openURL(url)
         //   UIApplication.shared.open(url, options: [:], completionHandler: nil)
            
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }

            
        } else {
            let msg = L102Language.isRTL ? "لا يحتوي جهازك على خدمة خرائط Google" : "Your device doesn't have Google Maps Service".localized
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: msg, type: .info)
        }
    }
    
    // Send Game Request
    @IBAction func actionSendGameRequest(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if ^gameDetailModel?.data?.paymentType == "cash" && ^gameDetailModel?.data?.tryOut == false{
            if !(^UserSingleton.shared.isGrintafyPlus) && UserSingleton.shared.menuModal?.gPlusForCashGame == true{
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.joinSubscribe
                ez.topMostVC?.present(vc, animated: false)
                return
            }
        }
        
        if ^gameDetailModel?.data?.premium && ^UserSingleton.shared.isGrintafyPlus == false && ^gameDetailModel?.data?.tryOut{
//                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "This tryout is available only for grintafy plus users".localized, type: .info)
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.premium_tryout_join_game
            ez.topMostVC?.present(vc, animated: false)
            return
        }
        
        if !(^UserSingleton.shared.menuModal?.dataEnter){
            
            let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//            vc.modalPresentationStyle = .overCurrentContext
            vc.block = { [weak self] in
                self?.actionSendGameRequest(sender)
            }
            self.present(vc, animated: false)
            
          
            
        }else{
            
            _ = validateSendRequest(completion: { [weak self] isValidated in
                
                if (isValidated){
                    
                    self?.sendRequest()
                    
                }
                
            })
            
        }
        
        
    }
    
    @IBAction func actionGameJoinOrDecline(_ sender: UIButton) {

        if sender.tag == 1 { //JOin
            if ^gameDetailModel?.data?.paymentType == "cash" && ^gameDetailModel?.data?.tryOut == false{
                if !(^UserSingleton.shared.isGrintafyPlus) && UserSingleton.shared.menuModal?.gPlusForCashGame == true{
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.joinSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
            }

            if (^UserSingleton.shared.menuModal?.dataEnter){
                if ^self.gameDetailModel?.data?.subType == "normal"{
                    let vc = StoryboardScene.Chat.ChatMoreNewViewController.instantiate()
                    vc.joinGame = true
                    if ^self.gameDetailModel?.data?.teamB?.count == 0{
                        vc.disableView = true
                    }else{
                        vc.disableView = false
                    }
                    
                    vc.clouserGameJoinApi = { [self] value in
                        self.validatingToJoinGame(team: value)
                    }
                    
                    vc.modalPresentationStyle = .overCurrentContext
                    self.presentVC(vc)
                    
                }else  if ^self.gameDetailModel?.data?.subType == "captain"{
                    validatingToJoinGame(team: "B")
                }
                else{
                    validatingToJoinGame(team: "")
                }
                    //  validatingToJoinGame()
                
            }else{
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .overCurrentContext
                vc.block = { [weak self] in
                    self?.validatingToJoinGame(team: "")
                }
                self.present(vc, animated: false)
                
            }

        } else { //reject

            showRejectPopup(gameId: gameDetailModel?.data?._id, indexPath: nil, type: nil, senderId: nil,tryout: ^self.gameDetailModel?.data?.tryOut)

        }
    }
    
    func showRejectPopup(gameId: String?, indexPath: IndexPath?, type: String?, senderId: String?,tryout:Bool?) {
      //  let rejectionPopupVC = StoryboardScene.Feed.inviteRejectPopupViewController.instantiate()
        //rejectionPopupVC.modalPresentationStyle = .overCurrentContext

        let rejectionPopupVC = RejectGameWithdrawNewPopUpVC()
        rejectionPopupVC.modalPresentationStyle = .overFullScreen
        rejectionPopupVC.delegate = self
        rejectionPopupVC.gameId = gameId
        if footerView.btnInviteNewReject.titleLabel?.text == "Reject".localized{
            rejectionPopupVC.textReject = true
        }
        rejectionPopupVC.senderId = senderId
        rejectionPopupVC.type = type
        rejectionPopupVC.tryout = tryout
        if type == Constants.popupTypeWithdraw || type == "PAY_STC_TO_JOIN"{
            rejectionPopupVC.isForWithdraw = true
        }
        self.present(rejectionPopupVC, animated: false, completion: nil)
    }
    
    func validatingToJoinGame(team:String){
        
        let isFull = ^gameDetailModel?.data?.joinedCount == ^gameDetailModel?.data?.playersNeeded
        
        
            if isFull && ^gameDetailModel?.data?.standByEnable == false && gameDetailModel?.data?.paymentStatus != .notPaid {
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^gameDetailModel?.data?.tryOut ? "Tryout is full , please try another tryouts".localized : "Game is full , please try another game".localized, type: .info)
            return
        }
        
        if ^gameDetailModel?.data?.premium && ^UserSingleton.shared.isGrintafyPlus == false && ^gameDetailModel?.data?.tryOut{
            //                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "This tryout is available only for grintafy plus users".localized, type: .info)
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.premium_tryout_join_game
            ez.topMostVC?.present(vc, animated: false)
            return
        }
        
        
        validateGame(team:team,isTryout: ^gameDetailModel?.data?.tryOut, completion: { [weak self] (isValidated) in
            
            if let value = (isValidated){
                
                self?.joinGame(team: team) //join tryout
                
            }
            
        })
        
    }
    
    func joinGame(team:String){
        
//        if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^gameDetailModel?.data?.tryOut){
//            showPhonePopup()
//            return
//        }
        
        if let eliteRequired = gamePlayData?.mobileRequiredForElite{
            if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && eliteRequired && self.gameDetailModel?.data?.elite == true{
                showPhonePopup()
                return
            }
        }

        if isJoinConditionRequired(){

            showVideosRequiredPopup()

            return
        }

        if let distance = gameDetailModel?.data?.distance, distance/1000 > 100 {

            let thisMessage = ^gameDetailModel?.data?.tryOut ? "This Tryout is".localized : "thisGameIs".localized

            if isStcPayGame{
                self.continueToAccept(team: team)
            }else{
                
                let completeString = [thisMessage,
                                      (distance/1000).oneDecimalPlace,
                                      "fromLocation".localized].joined(separator: " ")
                completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                    if response == "Yes".localized {
                        
                        self?.continueToAccept(team: team)
                        
                    }
                }
            }
        }
        else {

            if (^gameDetailModel?.data?.tryOut){
                
                self.continueToAccept(team: team)
                
            }else{
                
                if isStcPayGame{
                    self.continueToAccept(team: team)
                }else{
                    
                    let completeString = "Are you sure you want to join this game?".localized
                    completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                        if response == "Yes".localized {
                            self?.continueToAccept(team: team)
                        }
                    }
                }
            }

        }
    }
    
    func continueToAccept(team:String) {
        
        EventsManager.logEvent(withNameString: "JoinGameTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        if isStcPayGame{
            
            if let gameData = self.gameDetailModel?.data{
                
                self.showSTCPayPopup(data: GameData(gameData: gameData),completion:nil)
            }
            
        }else{
            
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: gameDetailModel?.data?._id, playerId: nil, isAccepted:"true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil,stcPayNo: nil, paymentMethod: nil, tryOut: gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: team))
            
        }
        
        
    }
    
    func sendRequest(){
        
        if (^gameDetailModel?.data?.tryOut && ^gameDetailModel?.data?.settings?.autoJoin){
            
            
            if let gameData = self.gameDetailModel?.data{
                
                self.showSTCPayPopup(data: GameData(gameData: gameData),completion:nil)
                
            }
            
            
        }else if footerView.btnSendRequest.isSelected {
            
            isWithDrawSpecial = true
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: gameDetailModel?.data?._id, playerId: nil, isAccepted: "false", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil,stcPayNo: nil, paymentMethod: nil, tryOut: gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: ""))
            
        } else {
            
            if let distance = gameDetailModel?.data?.distance, distance/1000 > 100 {
                
                let thisMessage = ^self.gameDetailModel?.data?.tryOut ? "This Tryout is".localized : "thisGameIs".localized
                let second = ^self.gameDetailModel?.data?.tryOut ? "fromLocationTryout".localized : "fromLocation".localized
                let completeString = [thisMessage,
                                      (distance/1000).oneDecimalPlace,
                                      second].joined(separator: " ")
                completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                    if response == "Yes".localized {
                        
                        self?.apiCommon(router: GameEndPoint.requestToJoinGame(gameId: ^self?.gameDetailModel?.data?._id, tryout: self?.gameDetailModel?.data?.tryOut,promoId: UserSingleton.shared.currentSelectedPromoId))
                        
                    }
                }
                
            }else{
                
                self.apiCommon(router: GameEndPoint.requestToJoinGame(gameId: ^gameDetailModel?.data?._id, tryout: self.gameDetailModel?.data?.tryOut,promoId: UserSingleton.shared.currentSelectedPromoId))
                
            }
        }
    }
    
    func showSTCPayPopup(data:Any?,completion: ((Any?)->())?){
        
        if ez.topMostVC is STCPayPopupViewController {
            return
        }
        
        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.popUpType = PopType.stc_payment_detail
        vc.delegate = self
        vc.popupData = data
        vc.blockDataUpdate = completion
        vc.blockProceedToPayment = { (blockData)  in
            
            var totalAmount:Double{
                
                let gameData = (data as? GameData)
                
                let promoData = (data as? GameData)?.promoData
                
                let promoCodeAppliedAmount = (^promoData?.stcFee + ^gameData?.price + ^promoData?.vat) - (^promoData?.discount)
                
                let withoutPromo = (^gameData?.stcFee + ^gameData?.price + ^gameData?.vat)
                
                return (^promoData?.code == "") ? withoutPromo : promoCodeAppliedAmount
                
            }
            
            let vc = StoryboardScene.BookAField.onlinePaymentViewController.instantiate()
            
            vc.originalAmount = self.getOriginalPrice(data: data as? GameData)
            vc.amountToPay = totalAmount
            vc.blockDataUpdate = completion
            vc.popupData = data
            if let gameData = self.gameDetailModel?.data{
                if gameData.tryOut == true {
                    vc.checkoutType = ^(data as? GameData)?.settings?.autoJoin ? .autoJoin : .game
                }else{
                    vc.checkoutType = ^(data as? GameData)?.settings?.autoJoin ? .autoJoin : .game
                }
            }else{
                vc.checkoutType = ^(data as? GameData)?.settings?.autoJoin ? .autoJoin : .game
            }
            vc.delegate = self
            vc.apiWithCoinsCallBack = { [weak self] in
                guard let weakSelf = self else {return}
                weakSelf.popVC()
                //                weakSelf.gameSectionType = nil
                //                weakSelf.apiGetGameDetail(gameId: weakSelf.gameId ?? "", gameType: weakSelf.gameSectionType , isCreator: weakSelf.isCreator ? "true" : "false" )
                
            }
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.present(vc, animated: true, completion: nil)
            
        }
        
        ez.topMostVC?.presentVC(vc)
        
    }
    
    func getOriginalPrice(data:GameData?) -> Double{
        
        let price = ^(data)?.price?.rounded(toPlaces: 2)
        let stcFee = ^(data)?.stcFee?.rounded(toPlaces: 2)
        let vat = ^(data)?.vat?.rounded(toPlaces: 2)
        
        let total = (stcFee + price + vat)
        
        return total
    }
    
    // Set Common Data
    func setCommonGameDetailData () {
        
        _ = UserSingleton.shared.loggedInUser?.data
        
        if let gameData = gameDetailModel?.data {
            
           //   lblJoinedCount.text = "\(^gameData.counts?.joined)" + "/" + ^gameData.playersNeeded?.toString  //^gameData.joinedPositionNew?.count.toString + "/" + ^gameData.playersNeeded?.toString
            
            
            
            if ^gameData.nextPage?.joined?.count > 0 {
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                /*  tableViewJoinedPositions.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                 if self?.isPagination == false{
                 self?.apiGetJoinedPaginationDetail(array: ^self?.convertArrayIntoJson(array: gameData.nextPage?.joined))
                 }else{
                 self?.apiGetJoinedPaginationDetail(array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                 }
                 }*/
            }
            
            
            if self.isStandByPlayer == true {
                
                footerView.btnWithdraw.setTitle("btnTitle.WithDrawFromStandBy".localized, for: .normal)
            }
            
            lblGameTitle?.text = gameData.title
            if ^gameData.premium{
                imageViewPaymentType.image = (^gameData.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_game_cash_premium") : #imageLiteral(resourceName: "ic_online_game_new")
            }else{
                imageViewPaymentType.image = (^gameData.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_game_cash") : #imageLiteral(resourceName: "credit_card_outline")
            }
            
            lblDot1.textColor = ^gameData.premium ? UIColor(hexString: "FEE661") : UIColor(hexString: "287636")
            
            setDate(gameData: gameData)
            
            guard let lat = gameData.location?[1] , let long = gameData.location?[0] else {return}
            
            
            
            
            if let distance = gameData.distance {
                if L102Language.isRTL{
                     lblKmDistance.text = "Km".localized + " " + String(format: "%.0f", distance/1000)
                }else{
                      lblKmDistance.text = String(format: "%.0f", distance/1000) + " " + "Km".localized
                }
            }
            
            let currency =   L102Language.isRTL ? (^gameDetailModel?.data?.currencyId?.nameAr) : (^gameDetailModel?.data?.currencyId?.nameEn)
            let amountTxt = " " + currency + " " + ^gameDetailModel?.data?.totalPrice?.toString
            
            
            if ^gameDetailModel?.data?.currencyId?.nameEn == "SAR"{
                let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                lblPrice?.attributedText = NSAttributedString.withTextAndIcon(
                    text: "\(^gameDetailModel?.data?.totalPrice)",
                    icon: "\u{e900}",
                    textFont: textFont,
                    iconSize: 12,
                    textColor: UIColor(hexString: "D9F3DE"),
                    textLast: ""
                )
            }else{
                lblPrice.text = amountTxt
            }
            
            lblDuration.text = " " + ^gameDetailModel?.data?.duration + " " + "string.hrs".localized
            
            lblMatchType.text  = L102Language.isRTL ? gameData.matchType?.ar : gameData.matchType?.en
            //  lblFieldType.text = L102Language.isRTL ? gameData.fieldType?.ar : gameData.fieldType?.en
            lblFieldSize.text = L102Language.isRTL ? gameData.fieldSize?.ar : gameData.fieldSize?.en
            lblGameLevel.text = ^gameData.gameType?.localized
            
            if(^gameData.gameType?.contains("amateur")) {
                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_amateur_plus") : #imageLiteral(resourceName: "ic_level_amateur")
            }else if (^gameData.gameType?.contains("intermediate")) {
                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_intermediate_plus") : #imageLiteral(resourceName: "ic_level_intermediate")
            }else {
                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_pro_plus") : #imageLiteral(resourceName: "ic_level_pro")
            }
            
            if ^gameData.tryOut == true{
                imageViewGameLevel?.isHidden = true
                //                lblDot2?.isHidden = true
                lblGameLevel?.isHidden = true
            }else{
                imageViewGameLevel?.isHidden = false
                //                lblDot2?.isHidden = false
                lblGameLevel?.isHidden = false
            }
            
            if ^gameData.premium{
                btnShare?.setImage(UIImage(named: "share_new"), for: .normal)
              //  btnShare?.setImage(UIImage(named: "ic_share_game_detail_premium"), for: .normal)
                imgUsersIconn?.image = UIImage(named: "ic_filed_size_new_premium")
                imgClockDetail?.image = UIImage(named: "Clock Yellow")
                imgCalender?.image = UIImage(named: "ic_calendar_gold")
                //                lblDot1?.textColor = UIColor(hexString: "FEE661")
                //                lblDot2?.textColor = UIColor(hexString: "FEE661")
                //                lblDot3?.textColor = UIColor(hexString: "FEE661")
                //                lblDot4?.textColor = UIColor(hexString: "FEE661")
                //                lblDot5?.textColor = UIColor(hexString: "FEE661")
            }else{
                btnShare?.setImage(UIImage(named: "share_new"), for: .normal)
                imgUsersIconn?.image = UIImage(named: "Users")
                imgClockDetail?.image = UIImage(named: "Clock")
                imgCalender?.image = UIImage(named: "calendar")
                //                lblDot1?.textColor = UIColor(hexString: "287636")
                //                lblDot2?.textColor = UIColor(hexString: "287636")
                //                lblDot3?.textColor = UIColor(hexString: "287636")
                //                lblDot4?.textColor = UIColor(hexString: "287636")
                //                lblDot5?.textColor = UIColor(hexString: "287636")
            }
            
            
        /*    if (gameData.maxAge ?? 0 >= 18) {
                if ^gameData.premium == false{
                    img18PlusIcon.image = UIImage(named: "18plusIconnew")
                }else{
                    img18PlusIcon.image = UIImage(named: "ic_age_18_plus_group_new_gold")
                    
                }
            }else{
                if ^gameData.premium == false{
                    img18PlusIcon.image = UIImage(named: "ic_age_group_12_plus_dark_new")
                }else{
                   // img18PlusIcon.image = UIImage(named: "ic_age_group_12_plus_dark_new_gold")
                    
                }
            }
            
            if (^gameData.maxAge >= 18 && ^gameData.minAge < 18) {
                if ^gameData.premium == false{
                    img18PlusIcon.image = UIImage(named: "ic_age_group_dark_new")
                }else{
                    img18PlusIcon.image = UIImage(named: "ic_age_group_dark_new_gold")
                }
            }*/
            
            if ^gameData.premium == false{
                img18PlusIcon.image = UIImage(named: "18plusIconnew")
            }else{
                img18PlusIcon.image = UIImage(named: "ic_age_18_plus_group_new_gold")
                
            }
            
            if ^gameData.tryOut == true {
                
                if (^gameData.settings?.ageType == "range") {
                    
                    if L102Language.isRTL {
                        lblAgeGroupNew.text  = ^gameData.maxAge?.toString + " - " + ^gameData.minAge?.toString
                    } else {
                        lblAgeGroupNew.text  = ^gameData.minAge?.toString + " - " + ^gameData.maxAge?.toString
                    }
                    viewPlusWidthConstraint.isActive = true
                } else if (^gameData.settings?.ageType == "dob") {
                    lblAgeGroupNew.text = "\("Date of birth".localized) \(^gameData.settings?.dob?.stringToFullDateFormat().toString(format: "dd MMMM, yyyy"))"
                    
                } else if (^gameData.settings?.ageType == "yob") {
                    lblAgeGroupNew.text = "\("Year of Birth".localized) \(^gameData.settings?.yob?.map({$0.toString}).joined(separator: " · "))"
                }
            }else{
                if L102Language.isRTL {
                    lblAgeGroupNew.text  = ^gameData.maxAge?.toString + " - " + ^gameData.minAge?.toString
                } else {
                    lblAgeGroupNew.text  = ^gameData.minAge?.toString + " - " + ^gameData.maxAge?.toString
                }
            }
            
            //Updated
            self.setupProperties(matchType: gameData.matchType, fieldType: gameData.fieldType, gameLevel: gameData.gameType)
            
            
            if isCreator{
            }
            else{
                //                if gameData.tryOut == true{
                //                    imageViewCall.isHidden = gameData.showContact ? false : true
                //                }
            }
            
            
            lblGameLevel?.textColor =  ^gameData.premium ? UIColor(hexString: "FFEBB7") : UIColor(hexString: "B3E8BD")
            
            
        }
        
    }
    
    //MARK: - Setup properties
    func setupProperties(matchType : LanguageHandlerString? , fieldType  : LanguageHandlerString?, gameLevel  : String?) {
        
        guard let matchType = matchType?.en else {return}
        guard let fieldType = fieldType?.en else {return}
        if let gameData = gameDetailModel?.data {
            if gameData.tryOut != true{
                guard let gameLevel = gameLevel else {return}
                if(gameLevel.contains("amateur")) {
                    
                    imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_level_amateur_plus") : #imageLiteral(resourceName: "ic_level_amateur")
                    
                }else if(gameLevel.contains("intermediate")) {
                    
                    imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_level_intermediate_plus") : #imageLiteral(resourceName: "ic_level_intermediate")
                    
                }else {
                    
                    imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_level_pro_plus") : #imageLiteral(resourceName: "ic_level_pro")
                    
                }
            }
        }
        
        
        
        if(matchType.contains("Friendly")) {
            
            imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "HandshakePremiumFriendlyIcon") : #imageLiteral(resourceName: "HandshakeFriendlyIcon")
            
        }else if(matchType.contains("Competitive")) {
            
            imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_match_type_championship_dark_plus") : #imageLiteral(resourceName: "ic_match_type_championship_dark")
            
        }else {
            
            imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_match_type_drills_dark_plus") : #imageLiteral(resourceName: "ic_match_type_drills_dark")
            
        }
        
        
        if(fieldType.contains("Grass")) {
            
            //  imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_grass_dark_plus") : #imageLiteral(resourceName: "ic_field_type_grass_dark")
            
        }else if(fieldType.contains("Turf")) {
            
            //  imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_turf_dark_plus") : #imageLiteral(resourceName: "ic_field_type_turf_dark")
            
        }else if(fieldType.contains("Sand")) {
            
            //  imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_sand_dark_plus") : #imageLiteral(resourceName: "ic_field_type_sand_dark")
            
        }else {
            
            //  imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_indoor_dark_plus") : #imageLiteral(resourceName: "ic_field_type_indoor_dark")
            
        }
    }
    
    func setDate(gameData:GameDetailData){
        
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(gameData.date ?? "0") ?? 0)/1000))
        if Calendar.current.isDateInToday(dateVar) {
            
            if L102Language.isRTL {
                lblDate?.text =  "Today".localized.lowercased()
            }
            else {
                lblDate?.text =  "Today".localized.lowercased()
            }
            
        }else{
            
            let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                                                                       , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            lblDate?.text =  ^date
            //            if L102Language.isRTL {
            //                lblDate?.text =  ^weekday?.capitalizedFirst()
            //            }
            //            else {
            //                lblDate?.text =  ^weekday?.capitalizedFirst()
            //            }
            
        }
        
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                                                                   , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        let gameTime = gameData.date?.miliSecondToDateStringWithLocale(format: "hh:mm a"
                                                                       , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        lblGameTime?.text =  gameTime
    }
    
    @IBAction func actionGameEdit(_ sender: Any) {
        
        self.editGame()
    }
    
    @IBAction func actionInvitePeople(_ sender: UIButton) {
        
        if selectedIndexForGameDetail == 0 {
            sortingActionClicked()
        }else{
            
            isUpdationCountNeeded = self.isCreator
            let captainSelected = UserDefaults.standard.value(forKey: "CaptainSelected") as? Bool
            
            let vc = StoryboardScene.CreateGame.invitePlayersTOViewController.instantiate()
            vc.inviteData = (title :  ^self.gameDetailModel?.data?.title , date : ^self.gameDetailModel?.data?.date , time : ^self.gameDetailModel?.data?.time)
            vc.isGameEdit = true
            vc.clouserBack = {[self] value in
                if value == true{
                    gameDetailModel?.data?.nearByInvite = true
                    NotificationCenter.default.post(name: .notifyGameUpdateNotification, object: nil)
                }
            }
            vc.nearByInvite = ^self.gameDetailModel?.data?.nearByInvite
            vc.captainSelected = captainSelected ?? false
            vc.gameData = (gameId : ^gameDetailModel?.data?._id , thumbnailURL : nil)// Change it to image URL
            if ^gameDetailModel?.data?.tryOut{
                vc.comeFrom = .addTryout
            }
            
            pushVC(vc)
        }
    }
    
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
    
    func editGame() {
        
        if !(^UserSingleton.shared.menuModal?.dataEnter){
            
            // Add your desired action here
            let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
            vc.block = { [weak self] in
                self?.openCreateGame()
            }
            self.present(vc, animated: false)
            
        }else{
            if titleText == "Tryout Detail".localized{
                openCreateTryout()
            }else{
                openCreateGame()
            }
        }
    }
    
    func openCreateGame(){
        let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
        vc.isGameEdit = true
        vc.gameDetailModel = self.gameDetailModel
        self.pushVC(vc)
    }
    
    func openCreateTryout(){
        let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
        vc.isGameEdit = true
        vc.isFromTryout = true
        vc.gameDetailModel = self.gameDetailModel
        vc.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(vc)
       // self.pushVC(vc)
    }
    
    func actionCancelEvent() {
        
        let isGameFull = ^self.gameDetailModel?.data?.playersNeeded == ^self.gameDetailModel?.data?.joined
        let isAnyPlayerJoied = ^self.gameDetailModel?.data?.joined > 0
        let isStcGame = ^self.gameDetailModel?.data?.isStcPay
        
        let gameFullMsg = "All players have paid, Are you sure you want to cancel the game?".localized
        let playerPaidMsg = "Some player have paid. Are you sure you want to cancel?".localized
        
        let msg = ^self.gameDetailModel?.data?.tryOut ? ("Are you sure you want to cancel this Tryout?".localized) : (L102Language.isRTL ?  "هل أنت متأكد من إلغاء التمرين ؟" : "alert.cancelGameEvent".localized)
        
        
        if isStcGame{
            
            UtilityFunctions.show(alert: Alert.alert.getLocalised() , message: isGameFull ? gameFullMsg : isAnyPlayerJoied ? playerPaidMsg : msg , buttonText: "alertTitle.ok".localized) { [weak self] in
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.selectReason
                vc.cancelReasonType = .games
                vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
                    
                    let reason = selectedReason?._id != nil ? ^selectedReason?._id : text
                    
                    self?.apiCommon(router: GameEndPoint.cancelEvent(gameId: ^self?.gameDetailModel?.data?._id, reason: reason))
                    
                }
                
                self?.presentVC(vc)
                
                
            }
            
        }else{
            
            UtilityFunctions.show(alert: Alert.alert.getLocalised() , message: msg , buttonText: "alertTitle.ok".localized) { [weak self] in
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.selectReason
                vc.cancelReasonType = .games
                vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
                    
                    let reason = selectedReason?._id != nil ? ^selectedReason?._id : text
                    UserDefaults.standard.setValue(true, forKey: "screenBackCancel")
                    UserDefaults.standard.synchronize()
                    self?.apiCommon(router: GameEndPoint.cancelEvent(gameId: ^self?.gameDetailModel?.data?._id, reason: reason))
                    
                }
                
                self?.presentVC(vc)
                
            }
        }
    }
    
    func sortingActionClicked() {
        
        if gameDetailModel?.data?.isCreator == true ||  gameDetailModel?.data?.isPartOf == true || gameDetailModel?.data?.paymentStatus == .notPaid || gameDetailModel?.data?.paymentStatus == .cashPaid  {
            if UserSingleton.shared.isGrintafyPlus /* && UserSingleton.shared.menuModal?.packageEnum != .dreamer*/{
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
                    
                    self.pushVC(teamSortingVC)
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
    
    ///MARK:- TO Start Grop Chat with Player in A game
    func initiateGrpChat(_ gameId : String? , name : String? , img : String? , _ model : GameDetailData? , _ isFromDetails : Bool? = false, chatType: ChatType) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.chatType = chatType
        vc.isGameDetailOpen = ^isFromDetails
        vc.recieverData = (id : gameId , name : name, profilePicURL : img)
        ez.topMostVC?.pushVC(vc)
    }
    
    
    //MARK: - Action BroaddCastOr TeamSorting
    @IBAction func actionBroadCastOrTeamSort(_ sender: UIButton) {
        self.openAnnouncementVC()
        // self.showSortingVC()
    }
    
    //Open aanounceMent VC
    func openAnnouncementVC() {
        if let type = gameSectionType {
            let vc  = StoryboardScene.MyGames.anouncementViewController.instantiate()
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.isOwner = (type == .Played) ? false : self.isCreator
            vc.delegate = self
            vc.gameData = self.gameDetailModel
            self.pushVC(vc)
        }
    }
    
    //AnnouncementVC Delegate
    func updateBroadCastCount(count: Int?) {
        
    }
    
    //MARK: IBActions
    
    // Initaiate Group Chat
    @IBAction func btnActionGroupChat(_ sender: Any) {
        
        EventsManager.logEvent(withNameString: "OpenGroupChat", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        self.initiateGrpChat(gameDetailModel?.data?._id, name: ^gameDetailModel?.data?.title, img: ^gameDetailModel?.data?.coverPic?.thumbnail , self.gameDetailModel?.data , true, chatType: .gameGroup)
    }
    
    
    @IBAction func bckClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    @objc func actionVote(sender:UIButton) {
        
        let vc = StoryboardScene.ClubV2.clubChallengeVoteVc.instantiate()
        //        vc.detailChallenge = detailChallenge
        //        vc.voteSuccess = { [weak self] in
        //            guard let weakSelf = self else {return}
        //            weakSelf.getChallengeDetail()
        //        }
        self.pushVC(vc)
    }
    
    
    
    @IBAction func btnShareCliecked() {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        /* sortingActionClicked()*/
        
        
        guard let gameData = gameDetailModel?.data else {return}
        GIFLoader.shared.showGIFLoaderXib()
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";
        
        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        if titleText == "Tryout Detail".localized {
            let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"tryout")
            
            let text = L102Language.isSpanish ? spanishMsg : msg
            
            //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
            self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData._id, txt: ^text)
        }else{
            
            let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"")
            
            let text = L102Language.isSpanish ? spanishMsg : msg
            
            //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
            self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData._id, txt: ^text)
        }
    }
    
    @IBAction func actionMore(_ sender: UIButton) {
        UtilityFunctions.showActionSheetWithStringButtons(buttons: ["Edit Tryout".localized, "Cancel Tryout".localized]) { [weak self] (str) in
            
            if str == "Edit Tryout".localized {
                
                self?.editGame()
                
            } else if str == "Cancel Tryout".localized {
                
                self?.actionCancelEvent()
                
            }
        }
    }
    
    @IBAction func receiptClicked(_ sender: UIButton) {
        let vc = StoryboardScene.Games.recieptViewController.instantiate()
        vc.gameData = self.gameDetailModel?.data
        vc.isFromDetail = true
        vc.modalPresentationStyle = .overCurrentContext
        self.present(vc, animated: true, completion: nil)
    }
    
    
    @IBAction func teamSortingClicked(_ sender: UIButton) {
        sortingActionClicked()
    }
    
    @IBAction func joinTeamClick(_ sender: UIButton) {
        if ^gameDetailModel?.data?.paymentType == "cash" && ^gameDetailModel?.data?.tryOut == false{
            if !(^UserSingleton.shared.isGrintafyPlus) && UserSingleton.shared.menuModal?.gPlusForCashGame == true{
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.joinSubscribe
                ez.topMostVC?.present(vc, animated: false)
                return
            }
        }
        
        switch sender.tag {
        case 0:
            teamCaptain = "A"
        case 1:
            teamCaptain = "B"
        default:
            break
        }
        
        if let distance = gameDetailModel?.data?.distance, distance/1000 > 100 {
            
            let thisMessage = ^self.gameDetailModel?.data?.tryOut ? "This Tryout is".localized : "thisGameIs".localized
            let second = ^self.gameDetailModel?.data?.tryOut ? "fromLocationTryout".localized : "fromLocation".localized
            let completeString = [thisMessage,
                                  (distance/1000).oneDecimalPlace,
                                  second].joined(separator: " ")
            completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                if response == "Yes".localized {
                    
                    self?.apiCommon(router: GameEndPoint.requestToJoinCaptainGame(gameId: ^self?.gameDetailModel?.data?._id, tryout: self?.gameDetailModel?.data?.tryOut,promoId: UserSingleton.shared.currentSelectedPromoId,team: self?.teamCaptain))
                    
                }
            }
            
        }else{
            self.apiCommon(router: GameEndPoint.requestToJoinCaptainGame(gameId: ^gameDetailModel?.data?._id, tryout: self.gameDetailModel?.data?.tryOut,promoId: UserSingleton.shared.currentSelectedPromoId,team: self.teamCaptain))
        }
        
    }
    
}

// MARK: - Segment Delegate
extension GameDetailPlayerNewVC {
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        let arr = [""]
        return L102Language.isRTL ? arr.reversed()[index] : arr[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {
        
    }
    
    override func heightForSegmentedControl(in segmentedPager: MXSegmentedPager) -> CGFloat {
        return 0
    }
    
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        
    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        return 1
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {
        
        let controllers = [gameDetailVC]
        
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
    }
    
}

extension GameDetailPlayerNewVC : CustomPopUpViewControllerDelegate,InvitationRejectPopupDelegate {
    
    func rejectInvitation(gameId: String?, indexPath: IndexPath?, type: String?, remark: String?, senderId: String?) {
        if type == Constants.popupTypeWithdraw {
            if self.isStandByPlayer == true {
                self.apiCommon(router: GameEndPoint.standByExit(gameId: gameId, playerId: nil, remark: remark))
            } else {
                
                if isStcPayGame{
                    
                    self.apiCommon(router: GameEndPoint.stcPayWithdrawGame(gameId: gameId, playerId: nil, remark: remark, status: ^gameDetailModel?.data?.isPartOf ? "paid" : "notPaid"))
                    
                }else{
                    
                    self.apiCommon(router: GameEndPoint.withdrawGame(gameId: gameId, playerId: nil, remark: remark))
                }
            }
        } else {
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: gameId, playerId: nil, isAccepted:"false", remark: remark, amountPaid: nil, totalAmountPaid: nil,transactionId: nil,stcPayNo: nil, paymentMethod: nil, tryOut: gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: ""))
        }
    }
    
    
    // MARK: ----------------- Game Type function block---------------------
    
    
    func disableBrodcastView() {
        
        
//        stackViewAnnouncementAndGroupChat.isHidden = true
//        viewUserNameBottomHeaderLine.isHidden = false
        //        stackAnnounmentHieghtConstraint?.constant = 0
        //        stackViewAnnounmentBottomConstraint?.constant = 0
        
       if ^gameDetailModel?.data?.tryOut  {
            viewEarnCoinWidthConstraint.constant = 75
           imgviewCoins.image = ^gameDetailModel?.data?.premium ? UIImage(named: "MapPinYellow") :  UIImage(named: "map_pin")
           lblEarnCoin?.text = ^gameDetailModel?.data?.city
           
           viewFriendlyWidthConstraint?.constant = 0
           viewFriendly.isHidden = true
           viewCoinsLeadingConstraint?.constant = 0
          /*  if let gameData = gameDetailModel?.data?.fieldType {
                
                guard let fieldType = gameData.en else {return}
                
                lblEarnCoin.text = L102Language.isRTL ? gameData.ar : gameData.en
                
                if(fieldType.contains("Grass")) {
                    
                    imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_grass_dark_plus") : #imageLiteral(resourceName: "ic_field_type_grass_dark")
                    
                }else if(fieldType.contains("Turf")) {
                    
                    imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_turf_dark_plus") : #imageLiteral(resourceName: "ic_field_type_turf_dark")
                    
                }else if(fieldType.contains("Sand")) {
                    
                    imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_sand_dark_plus") : #imageLiteral(resourceName: "ic_field_type_sand_dark")
                    
                }else {
                    
                    imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_indoor_dark_plus") : #imageLiteral(resourceName: "ic_field_type_indoor_dark")
                    
                }
            }*/
        }
        
    }
    
    func enableBrodcastView() {
//        stackViewAnnouncementAndGroupChat.isHidden = false
//        viewUserNameBottomHeaderLine.isHidden = true
//        gameDetailVC.mainInnerViewBottomConstraint.constant = 0
//        footerView.viewBottomActionsParent.isHidden = true
        
        if ^gameDetailModel?.data?.tryOut  {
            viewEarnCoinWidthConstraint.constant = 75
            imgviewCoins.image = ^gameDetailModel?.data?.premium ? UIImage(named: "MapPinYellow") :  UIImage(named: "map_pin")
            lblEarnCoin?.text = ^gameDetailModel?.data?.city
        }
 
        
        if isCreator ||  ^gameDetailModel?.data?.tryOut  {
            
            
            if !isCreator && ^gameDetailModel?.data?.tryOut{
                viewEarnCoinWidthConstraint?.constant = 0
                viewCoinsLeadingConstraint?.constant = 0
                viewFriendlyWidthConstraint?.isActive = true
                viewFriendlyWidthConstraint?.constant = 0
                viewFriendly.isHidden = true
                viewAgeTrailingConstant?.isActive = false
                viewEarnCoinWidthConstraint.constant = 75
                imgviewCoins.image = ^gameDetailModel?.data?.premium ? UIImage(named: "MapPinYellow") :  UIImage(named: "map_pin")
                lblEarnCoin?.text = ^gameDetailModel?.data?.city
                
                return
            }
            if ^gameDetailModel?.data?.tryOut {
                viewEarnCoinWidthConstraint.constant = 0
                viewFriendlyWidthConstraint?.constant = 0
                viewFriendly.isHidden = true
            }
            
            
            if let gameData = gameDetailModel?.data?.fieldType {
                
                guard let fieldType = gameData.en else {return}
                
              //  lblEarnCoin.text = L102Language.isRTL ? gameData.ar : gameData.en
                
                if(fieldType.contains("Grass")) {
                    
                 //   imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_grass_dark_plus") : #imageLiteral(resourceName: "ic_field_type_grass_dark")
                    
                }else if(fieldType.contains("Turf")) {
                    
                 //   imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_turf_dark_plus") : #imageLiteral(resourceName: "ic_field_type_turf_dark")
                    
                }else if(fieldType.contains("Sand")) {
                    
                  //  imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_sand_dark_plus") : #imageLiteral(resourceName: "ic_field_type_sand_dark")
                    
                }else {
                 
//imgviewCoins.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_indoor_dark_plus") : #imageLiteral(resourceName: "ic_field_type_indoor_dark")
                    
                }
            }
        }
        
    }
    
    func setCreatedGameTypeData () {
        
        guard let model = gameDetailModel?.data else {return}
        
//        imageViewCall.isHidden = true
//        imageViewChat.isHidden = true
        imageViewEditGame.isHidden = false
        lblKmDistance.isHidden = true
        footerView.viewInvitePeople.isHidden = false
        if titleText == "Tryout Detail".localized{
            buttonMore.isHidden = false
        }
        
    }
    
    func createdGame() {
        
        setCreatedGameTypeData()
        Utility.shared.guestLogin() ? disableBrodcastView() : enableBrodcastView()
    }
    
    /// upcoming Game
    func upcomingGame(model: GameDetailData) {
        
        Utility.shared.guestLogin() ? disableBrodcastView() : enableBrodcastView()
        
        
        if ^model.isPartOf{
            receiptBtn.isHidden = false
        }else{
            receiptBtn.isHidden = true
        }
        
        if (isCreator) {
            
            createdGame()
            
        } else {
            
            if captainVSCaptain == true && isCreator == false{
                //                viewCaptainVSCaptainTeam.isHidden = false
                //                viewNoData?.isHidden = true
            }
            
            // Hide With Draw button
            let date = gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM yyyy" , locale : Keys.localeEN.rawValue)
            
            let time = gameDetailModel?.data?.time
            
            let dateTime = ^date + " " +  ^time?.uppercased()
            
            let date2 = dateTime.stringToDateWithFormatWithLocaleAndTimeZone(format: "dd MMMM yyyy h:mm a" , locale: Keys.localeEN.rawValue)
            
            if (Date().compare(date2) == .orderedDescending) {
                footerView.viewWithdraw?.isHidden = true
            }else{
                footerView.viewWithdraw.isHidden = false
            }
        }
        
        if gameDetailModel?.data?.isPartOf == false && !isStcPayGame{
            
            footerView.viewWithdraw?.isHidden = true
            
            if !isCreator {
                
                disableBrodcastView()
            }
            
        }
        
        
        if isStcPayGame && !(^gameDetailModel?.data?.isPartOf) && !isCreator{
         
//            if ^gameDetailModel?.data?.elite == true && gameDetailModel?.data?.paymentStatus == .notPaid{
            
            if ^gameDetailModel?.data?.tryOut == false && gameDetailModel?.data?.paymentStatus == .notPaid{
            
//                NSLayoutConstraint.activate([
//                    footerView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor),
//                    footerView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor),
//                    footerView.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: 50),
//                    footerView.heightAnchor.constraint(equalToConstant: 149) // or whatever height your XIB is
//                ])
                footerView.isHidden = false
                updateFooterHeight(to: 149)
                footerView.payNowViewHeigntConstraint?.constant = 31
                footerView.viewPayLater?.isHidden = false
                seconds = CLong((^gameDetailModel?.data?.timer)) / 1000 //- NSTimeZone.local.secondsFromGMT()
                runTimer()
                footerView.btnDecline?.isHidden = true
                footerView.btnWithrawElite?.isHidden = false
            }
            footerView.viewPayOnline.isHidden = false
            footerView.viewWithdraw?.isHidden = true
            
        }
        
        if isStcPayGame && ^gameDetailModel?.data?.isPartOf && !isCreator{
            
            footerView.viewWithdraw?.isHidden = false
            footerView.viewPayOnline?.isHidden = true
        }
        
        if gameDetailModel?.data?.isStandBy ?? false{
            footerView.viewWithdraw?.isHidden = false
        }
        
        self.view.layoutIfNeeded()
    }
    
    /// requested games -  jeh bnda ne request bheji te oh pending
    func requestedGame(model : GameDetailData) {
        if captainVSCaptain == true && isCreator == false{
            //            viewCaptainVSCaptainTeam.isHidden = false
            //            viewNoData?.isHidden = true
        }
        disableBrodcastView()
        footerView.viewCancelRequest.isHidden = false
    }
    
    /// request games - jeh bnda nu invite aya te oh pending h
    func requestGame(model : GameDetailData) {
        if captainVSCaptain == true && isCreator == false{
            //            viewCaptainVSCaptainTeam.isHidden = false
            //            viewNoData?.isHidden = true
        }
        
        disableBrodcastView()
        
        if isStcPayGame && model.elite == false{
//            footerView.viewOnlineGameInviteAcceptReject.isHidden = !isStcPayGame
//            footerView.viewInviteAcceptReject.isHidden = isStcPayGame
            footerView.viewInviteAcceptReject.isHidden = !isStcPayGame
            if model.tryOut == false{
               gameDetailModel?.data?.paymentType = "cash"
            }
        }else if !isStcPayGame{
            footerView.viewInviteAcceptReject.isHidden = false
        }else{
            footerView.viewInviteAcceptReject.isHidden = !isStcPayGame
            if model.elite == true{
               gameDetailModel?.data?.paymentType = "cash"
            }
        }
    }
    
    
    /// played games
    func playedGame(model: GameDetailData) {
        if captainVSCaptain != true{
            
            /*   switch UIDevice().type {
             case .iPhone14Plus,.iPhone15Plus,.iPhone11ProMax,.iPhone12ProMax,.iPhone13ProMax,.iPhone14ProMax,.iPhone15ProMax: //viewGameDetailTopHeightConstraint.constant = viewGameDetailTopHeightConstraint.constant + 70
             default:
             break
             }*/
            
        }
        if (isCreator){
            //  apiGetReviews()
        }
        
        if captainVSCaptain == true && isCreator == false{
            //            viewCaptainVSCaptainTeam.isHidden = false
            //            viewNoData?.isHidden = true
        }
        
        if captainVSCaptain == true && isCreator == true{
            
            if gameDetailModel?.data?.teamAScore != nil || gameDetailModel?.data?.completed == false{
                //                viewScoreCard.alpha = 0.5
                //                viewScoreCard.isUserInteractionEnabled = false
            }else{
                //                viewScoreCard.alpha = 1
                //                viewScoreCard.isUserInteractionEnabled = true
            }
            
            //  viewScoreCard.isHidden = false
        }else{
            //  viewScoreCard.isHidden = true
        }
        
        
        
        //        lblAlreadyRatedPlayers.isHidden = !(^model.playersRated)
        //        lblAlreadyRatedOrganizer.isHidden = !(^model.organizerRated)
        
        enableBrodcastView()
        
        //        viewFieldRating.isHidden = !(^gameDetailModel?.data?.isField)
        //        tableViewJoinedPositions.isHidden = true
        //        containerViewOrganizerViewSegmentController.isHidden = true
        //
        //        viewNoData?.isHidden = true
        footerView.viewBottomActionsParent?.isHidden = true
        footerView.isHidden = true
        gameDetailVC.mainInnerViewBottomConstraint?.constant = 0
        
        
        if ^model.isPartOf && isStcPayGame && model.isCreator == false {
            receiptBtn.isHidden = false
        }else{
            receiptBtn.isHidden = true
        }

        if isStcPayGame && !(^gameDetailModel?.data?.isPartOf) && !isCreator{
         
//            if ^gameDetailModel?.data?.elite == true && gameDetailModel?.data?.paymentStatus == .notPaid{
            if ^gameDetailModel?.data?.tryOut == false && gameDetailModel?.data?.paymentStatus == .notPaid{
            
//                NSLayoutConstraint.activate([
//                    footerView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor),
//                    footerView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor),
//                    footerView.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: 50),
//                    footerView.heightAnchor.constraint(equalToConstant: 149) // or whatever height your XIB is
//                ])
                footerView.isHidden = false
                updateFooterHeight(to: 149)
                footerView.payNowViewHeigntConstraint?.constant = 31
                footerView.viewPayLater?.isHidden = false
                seconds = CLong((^gameDetailModel?.data?.timer)) / 1000 //- NSTimeZone.local.secondsFromGMT()
                runTimer()
                footerView.btnDecline?.isHidden = true
                footerView.btnWithrawElite?.isHidden = true
                footerView.viewPayOnline.isHidden = false
                footerView.viewWithdraw?.isHidden = true
                footerView.viewBottomActionsParent?.isHidden = false
            }

            
        }
//         if ^model.tryOut{
//         if ^model.isPartOf{
//         imageViewCall?.isHidden = false
//         imageViewChat?.isHidden = false
//         }else{
//         imageViewCall?.isHidden = true
//         imageViewChat?.isHidden = true
//         }
//         imageViewCall?.isHidden = ^model.showContact ? false : true
//         }
         
         //        viewCaptainVSCaptainTeam.isHidden = false
         //        viewCaptainVSCaptainBottomAction.isHidden = false
         

         //        if let thumbnailURl = model.manOfTheMatch?.profilePicURL?.thumbnail {
         //            imageViewManOfTheMatchPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
         //        } else {
         //            imageViewManOfTheMatchPlayer.image = ^model.manOfTheMatch?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
         //        }
         
    
         
      
         

         
      
         
       //  didTapGameSection(btnGameSectionInPlayedGameDetail)
        
        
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
                //                viewCaptainVSCaptainTeam.isHidden = false
                footerView.viewCaptainVSCaptainBottomAction.isHidden = false
                //                viewNoData?.isHidden = true
            }else{
                
                if (^gameDetailModel?.data?.settings?.autoJoin){
                    
                    footerView.btnSendGameRequest.setTitle(^gameDetailModel?.data?.tryOut ? "Join Tryout".localized : "Join Game".localized, for: .normal)
                    footerView.viewAutoJoinNoNeedRequest.isHidden = false
                    
                }else{
                    
                    footerView.viewSendRequest.isHidden = UserSingleton.isClubAccount//false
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
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func runTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(updateTimer)), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            timer?.invalidate()
            if gameSectionType == .Played{
                footerView.viewBottomActionsParent?.isHidden = true
                footerView.viewPayLater?.isHidden = true
            }
        } else {
            seconds -= 1
            
            let (days,hours,minute,second) = Utility.shared.timeStringfromDays2(time: TimeInterval(seconds))
            
         /*   if days > 0 {
                labelHours.text = "days".localized.capitalized
                labelMinutes.text =  "hours".localized.capitalized
                labelSeconds.text =  ""//"minutes".localized.capitalized
                labelHourValue?.text = String(format: "%02d",days)
                labelMinValue?.text = String(format: "%02d",hours)
                labelSecValues?.text = ""//String(format: "%02d",minutes)
            }else{
                labelHours.text = "hours".localized.capitalized
                labelMinutes.text =  "minutes".localized.capitalized
                labelSeconds.text =  ""//"seconds".localized.capitalized
                labelHourValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0
                labelMinValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1
                labelSecValues?.text = ""//Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).2
            }*/
            
            if days > 0 {
//                labelHours.text = "days".localized.capitalized
//                labelMinutes.text =  "hours".localized.capitalized
//                labelHourValue?.text = String(format: "%02d",days)
//                labelMinValue?.text = String(format: "%02d",hours)
                
                footerView.lblTime?.text = String(format: "%02d",days) + " " + "days".localized + " : " + String(format: "%02d",hours) + " " + "hours".localized
                
            }else{
                if Int(Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0) ?? 0 > 0{
//                    labelHours.text = "hours".localized.capitalized
//                    labelMinutes.text = "minutes".localized.capitalized
//                    labelHourValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0
//                    labelMinValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1
                    
                    footerView.lblTime?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0 + " " + "hours".localized + " : " + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1 + " " + "minutes".localized
                    
                }else{
//                    labelHours.text = "minutes".localized.capitalized
//                    labelMinutes.text = "seconds".localized.capitalized
//                    labelHourValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1
//                    labelMinValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).2
                    
                    footerView.lblTime?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1 + " " + "minutes".localized + " : " + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).2 + " " + "seconds".localized
                    
                }
            }
        }
        self.gameDetailModel?.data?.seconds = seconds
      //  updateTimerCallBack?(seconds)
    }
    
    //MARK: --------------CustomPopUpViewControllerDelegate------------
    func openChat(userId: String?, userName: String?, profilePic: String?) {
        
        ez.runThisAfterDelay(seconds: 0.50) { [weak self] in
            self?.initiateChat(^userId, ^userName, ^profilePic)
        }
    }
    
    // initiate Single Chat
    func initiateChat(_ userId : String ,_  name : String ,_ profilePicURL : String?) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        pushVC(vc)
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
        pushVC(vc)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetail(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.gameDetailModel = response
                if self?.gameDetailModel?.data?.tryOut == true{
                    self?.titleText = "Tryout Detail".localized//"Tryout details".localized
                }
                self?.lblHeaderTitle?.text = self?.titleText.localized
                
                
                if self?.gameDetailModel?.data?.settings?.gender == "mixed"{
                    if self?.gameDetailModel?.data?.premium == false{
                        //  self?.imgViewGenderIcons?.image = UIImage(named: "mixGenderIcon")
                    }else{
                        //  self?.imgViewGenderIcons?.image = UIImage(named: "mixGenderIconPremuim")
                    }
                    //  self?.lblGenderTxtt?.text = "mixed".localized
                }else if self?.gameDetailModel?.data?.settings?.gender == "male"{
                    if self?.gameDetailModel?.data?.premium == false{
                        //  self?.imgViewGenderIcons?.image = UIImage(named: "maleGenderIcon")
                    }else{
                        // self?.imgViewGenderIcons?.image = UIImage(named: "maleGenderIconPremium")
                    }
                    // self?.lblGenderTxtt?.text = "Male".localized
                }else{
                    if self?.gameDetailModel?.data?.premium == false{
                        //  self?.imgViewGenderIcons?.image = UIImage(named: "FemaleGenderIcon")
                    }else{
                        //  self?.imgViewGenderIcons?.image = UIImage(named: "FemaleGenderIconPremium")
                    }
                    //  self?.lblGenderTxtt?.text = "Female".localized
                }
                
                if self?.gameDetailModel?.data?.captainVsCaptain == true{
                }else{
                }
                
                if self?.isFromNotification ?? false{
                    self?.isFromNotification = false
                    // self?.moveToJoinedList()
                }
                
                if (self?.isFromOpenInvite ?? false){
                    
                      self?.actionInvitePeople(UIButton())
                    
                }
                
                if self?.voteScreenRedirection == true{
                    // self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: true)
                }
                
                if ^self?.isRedirectedFromChat{
                    self?.gameDetailModel = response
                    //  self?.setupData()
                    
                    
                    self?.isRedirectedFromChat = false
                    
                    if ^self?.isRedirectedFromChatToRatePlayer{
                        
                        if (^self?.gameDetailModel?.data?.joinedCount < 5){
                            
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
                        vc.modalPresentationStyle = .fullScreen
                        ez.topMostVC?.presentVC(vc)
                      //  self?.pushVC(vc)
                    }
                    else{
                        //self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: true)
                        
                        
                    }
                    
                    
                }
                
                //  Analytics.logEvent(^response.data?.tryOut ? "open_tryout_page" : "open_game_detail_page", parameters: nil)
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    
    //MARK: - api's Common
    func apiCommon(router : Router,isPayment:Bool = false,paymentSuccessMessage:String = "",transaction:TransactionData? = nil) {
        
        APIManager.shared.request(with: router , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                
                
                self?.handleApiCommonResponse(responses: responses,router:router,isPayment:isPayment,paymentSuccessMessage:paymentSuccessMessage,transaction:transaction)
                
                
            case.failure(let str, let msg):
                
                if msg == "402" {
                    
                    self?.showStandByAlert(gameId : router.parameters?["gameId"] as? String)
                    
                } else {
                    
                    Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
                    
                }
            }
            
        }, loader: true)
    }
    
    func handleApiCommonResponse(responses:AnyObject?,router : Router,isPayment:Bool = false,paymentSuccessMessage:String = "",transaction:TransactionData? = nil){
        
        
        if isPayment{ //isCome from payment success
            
            guard let route = router as? GameEndPoint else {return}
            
            let data = UserSingleton.shared.loggedInUser
            data?.data?.stcPayNo = transaction?.stcPayNo ?? ""
            UserSingleton.shared.loggedInUser = data
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                
                let vc = StoryboardScene.Games.recieptViewController.instantiate()
                vc.gameData = self.gameDetailModel?.data
                //                var promo = PromoData2()
                //
                //                switch route {
                //
                //                case .acceptRejectInvitation(let gameId, let playerId, let isAccepted, let remark, let amountPaid, let totalAmountPaid, let transactionId, let stcPayNo, let paymentMethod, let tryOut, let promoId, let discount):
                //
                //                    promo.discount = discount
                //                    promo.stcFee = transaction?.promoData?.stcFee
                //                    promo.vat = transaction?.promoData?.vat
                //
                //
                //                default:
                //
                //                    break
                //                }
                
                vc.promo = transaction?.promoData
                vc.isFromGameBooking = true
                vc.isFromDetail = true
                vc.modalPresentationStyle = .overCurrentContext
                ez.topMostVC?.present(vc, animated: true, completion: nil)
                GIFLoader.shared.hideGIFLoaderXib()
                
            }
        }
        
        if router.route == APIConstants.requestToJoinGame || (self.isWithDrawSpecial) {
            
            //            if (/self.gameDetailModel?.data?.settings?.autoJoin){
            //
            //                self.autoJoin()
            //
            //            }else
            
            if router.route == APIConstants.requestToJoinGame && (UserSingleton.shared.loggedInUser?.data?.profilePicURL?.original?.isBlank ?? true) {
                
                if let profilePicPopupVC = R.storyboard.miscellaneous.profilePicPopupViewController() {
                    profilePicPopupVC.modalPresentationStyle = .overCurrentContext
                     profilePicPopupVC.delegate = self
                    self.present(profilePicPopupVC, animated: false, completion: nil)
                }
                
            }else{
                
                if ^(self.gameDetailModel?.data?.tryOut){
                    
                    
                    
                    //                    Alerts.shared.popUp(with: "Tryout request".localized,
                    //                                        message: "Your request has been sent to tryout organizer, you will receive  a reply soon".localized,
                    //                                        btnTitle: nil)
                    
                    
                    Alerts.shared.show(alert: "Tryout request".localized, message: "Your request has been sent to tryout organizer, you will receive  a reply soon".localized, type: .info)
                    DispatchQueue.main.asyncAfter(wallDeadline: .now() + 0.5) {
                        self.popVC()
                    }
                    
                }else{
                    
                    Alerts.shared.show(alert: "", message: "bookingConfirmPopUp".localized, type: .info)
                    
                    DispatchQueue.main.asyncAfter(wallDeadline: .now() + 0.5) {
                        self.popVC()
                    }
                    //
                    //                    Alerts.shared.popUp(with: "gameRequest".localized,
                    //                                        message: "bookingConfirmPopUp".localized,
                    //                                        btnTitle: nil)
                }
            }
            
        }
        else if (router.route == APIConstants.cancelEvent) {
            
            Alerts.shared.show( alert : Alert.success.getLocalised() , message : "EventHasBeenCancelled".localized , type : .info)
            self.declineDelegate?.gameDeclined()
            self.popVC()
            
            
        } else if router.route == APIConstants.joinAsStandBy {
            
            if let dict = responses as? Dictionary<AnyHashable, Any> {
                
                UtilityFunctions.showWithOk(alert: Alert.success.getLocalised(), message: dict["data"] as! String, buttonTitle: Alert.ok.getLocalised(), buttonOk: {() in
                    self.clouserUpdateNotification?()
                    self.popVC()
                })
                self.declineDelegate?.gameDeclined()
                self.clouserUpdateNotification?()
                self.popVC()
            }
        } else {
            self.declineDelegate?.gameDeclined()
            self.clouserUpdateNotification?()
            self.popVC()
        }
    }
    
    func autoJoin(){
        
    }
    
    func showStandByAlert(gameId : String? ) {
        
        let msg = L102Language.isRTL ? "قائمة التمرين اكتملت، حابب تسجل قي قائمة الانتظار؟" : "Game player position are full , Do you want to join as stand-by player?".localized
        
        UtilityFunctions.showWithCancelAction(alert: Alert.confirm.getLocalised(), message: msg , buttonText:L102Language.isRTL ? "انضم" : "Join".localized) { (value) in
            
            if value {
                self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId: gameId, isJoin: "true", remark: nil))
                
            } else {
                self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId: gameId, isJoin: "false", remark: nil))
                
            }
        }
    }
    
    func showPhonePopup(){
        let vc = StoryboardScene.LoginAndSignup.phoneVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
    }
    
    func showVideosRequiredPopup() {
        
        let vc = StoryboardScene.LoginAndSignup.videoCheckPopup.instantiate()
        vc.gameData = self.gameDetailModel
        
        vc.blockJoinTryout = { [weak self] in
            
            //            if let gameData = self?.gameDetailModel?.data,^self?.isStcPayGame,self?.stackJoinOrDecline.isHidden == false {
            if let gameData = self?.gameDetailModel?.data,^self?.isStcPayGame {
                
                if ^self?.gameDetailModel?.data?.settings?.autoJoin{
                    
                         self?.showSTCPayPopup(data: GameData(gameData: gameData),completion:nil)
                }else{
                        self?.actionSendGameRequest(UIButton())
                }
                
            }else{
                
                let isSendRequest = !(^self?.footerView.btnSendGameRequest.isHidden)
                 
                 if isSendRequest{
                 
                 self?.actionSendGameRequest(UIButton())
                 
                 }else {
                 
                     self?.actionGameJoinOrDecline((self?.footerView.btnAcceptedRequest)!)
                 
                 }
            }
            
        }
        
        let navigationVC = UINavigationController(rootViewController: vc)
        navigationVC.navigationBar.isTranslucent = false
        navigationVC.navigationBar.isHidden = true
        navigationVC.modalPresentationStyle = .overCurrentContext
        //        vc.delegate = self
        self.present(navigationVC, animated: false, completion: nil)
        
    }
    
    func showOTPPopup(countryCode:String,phoneNum:String,isSaudi:Bool){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        vc.countryCode = countryCode
        vc.phoneNumber = phoneNum
        vc.isSaudiNumber = isSaudi
        self.present(vc, animated: false, completion: nil)
    }
}

extension GameDetailPlayerNewVC:OnlinePaymentViewControllerDelegate{
    
    func didCompleteOnlinePayment(data: Any?, notificationModel: NotificationListModel?, notificationListIndexPath: IndexPath?, tranaction: TransactionData?, paymentType: ENUM_ONLINE_PAYMENT_TYPE?) {
        
        guard let transaction = data as? TransactionData else {return}
        
        let (valid,msg) = Validation.sharedInstance.validateSTCPayment(resultCode: ^transaction.resultCode)
        
        switch valid{
            
        case .success:
            
            if (^gameDetailModel?.data?.tryOut && ^gameDetailModel?.data?.settings?.autoJoin){ //auto join
                
                let isAppliedPromo = ^transaction.promoData?.code != ""
                
                let totalAmountPaidToGatewayWithoutPromo = (^self.gameDetailModel?.data?.price + ^self.gameDetailModel?.data?.stcFee + ^self.gameDetailModel?.data?.vat) - (^transaction.promoData?.discount)
                
                let totalAmountPaidToGatewayWithPromo = (^self.gameDetailModel?.data?.price + ^tranaction?.promoData?.stcFee + ^transaction.promoData?.vat) - (^transaction.promoData?.discount)
                
                let endPoint = GameEndPoint.autoJoin(gameId: ^self.gameDetailModel?.data?._id, amountPaid: ^self.gameDetailModel?.data?.price, totalAmountPaid: isAppliedPromo ? totalAmountPaidToGatewayWithPromo : totalAmountPaidToGatewayWithoutPromo, transactionId: transaction.transactionId, paymentMethod: transaction.paymentMethod,promoId: transaction.promoData?._id,discount:^transaction.promoData?.discount,receiptId: transaction.receiptId)
                
                self.gameDetailModel?.data?.receiptId = transaction.receiptId
                
                self.apiCommon(router: endPoint,isPayment: true,paymentSuccessMessage: msg,transaction: transaction)
                
            }else{
                
                let promoId = ^transaction.promoData?._id
                
                let totalAmountPaidToGatewayWithoutPromo = (^self.gameDetailModel?.data?.price + ^self.gameDetailModel?.data?.stcFee + ^self.gameDetailModel?.data?.vat) - (^transaction.promoData?.discount)
                
                let totalAmountPaidToGatewayWithPromo = (^self.gameDetailModel?.data?.price + ^tranaction?.promoData?.stcFee + ^transaction.promoData?.vat) - (^transaction.promoData?.discount)
                
                let isAppliedPromo = ^transaction.promoData?.code != ""
                
                //amountPaid to send original game price amount (there ios some name confusion)
                
                let request = GameEndPoint.acceptRejectInvitation(gameId: ^self.gameDetailModel?.data?._id, playerId: nil, isAccepted:"true", remark: nil, amountPaid: ^self.gameDetailModel?.data?.price, totalAmountPaid: isAppliedPromo ? totalAmountPaidToGatewayWithPromo : totalAmountPaidToGatewayWithoutPromo,transactionId: transaction.transactionId,stcPayNo: transaction.stcPayNo, paymentMethod: transaction.paymentMethod, tryOut: self.gameDetailModel?.data?.tryOut,promoId: promoId == "" ? nil : promoId,discount: ^transaction.promoData?.discount, team: "")
                
                self.gameDetailModel?.data?.receiptId = transaction.receiptId
                
                self.apiCommon(router: request,isPayment: true,paymentSuccessMessage: msg,transaction: transaction)
                
            }
            
            
        case .failure(_):
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                Utils.showResult(presenter: self, success: false, message: msg)
            }
        }
        
    }
    
}


extension GameDetailPlayerNewVC: PhoneVerificationPopupDelegate,OTPVerificationPopupDelegate{
    
    func otpSent(countryCode: String, phoneNum: String, isSaudi: Bool, isSTC: Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    
    func otpVerifiedSTC(countryCode: String, phoneNum: String) {
        
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.stcPayNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
       // saveDataApi()
        
    }
    
    func otpVerified(countryCode:String,phoneNum:String){
        
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
        
       // dispatchSemaphore.signal()
        
        //        saveDataApi()
        
    }
    
    func otpVerifiedForEmail(email: String) {
        
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.email = email
        UserSingleton.shared.loggedInUser = loggedInUser
      //  dispatchSemaphore.signal()
    }
}

extension GameDetailPlayerNewVC:ProfilePicPopupDelegate{
    
    func popParent() {
        self.popVC()
    }
}
