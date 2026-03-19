//
//  GameDetailPlayerViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 14/03/24.
//  Copyright © 2024 com.example. All rights reserved.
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

class GameDetailPlayerViewController: BaseViewController , fieldDetailViewControllerDelegate , UIGestureRecognizerDelegate , AnouncementViewControllerDelegate, InvitationRejectPopupDelegate {
    
    //Played Game detail Outlets
    @IBOutlet weak var lblAlreadyRatedPlayers: UILabel!
    @IBOutlet weak var lblAlreadyRatedOrganizer: UILabel!
    @IBOutlet weak var lblReviewsNoDataFound: UILabel!
    @IBOutlet weak var lblReviewAverageRating: UILabel!
    @IBOutlet weak var imageViewManOfTheMatchSideIcon: UIImageView!
    @IBOutlet weak var viewPlayedGameActionsTypes: UIView!
    @IBOutlet weak var viewSelectionSegmentsPlayedOrganizer: AnimatableView!
    @IBOutlet weak var viewBottomActionsParent: AnimatableView!
    @IBOutlet weak var tableViewReviews: UITableView!
    @IBOutlet weak var stackViewPlayed: UIStackView!
    @IBOutlet weak var btnGameSectionInPlayedGameDetail: UIButton!
    @IBOutlet weak var btnReviewSectionInPlayedGameDetail: UIButton!

    @IBOutlet weak var imageViewManOfTheMatchPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var viewDeclaredManOfTheMatchPlayer: UIView!
    @IBOutlet weak var viewPaymentSummary: UIView!
    @IBOutlet weak var viewRateOrganizer: UIView!
    @IBOutlet weak var viewRatePlayers: UIView!
    @IBOutlet weak var viewManOfMatch: UIView!
    @IBOutlet weak var viewNoShow: UIView!
    @IBOutlet weak var viewFieldRating: UIView!
    
    @IBOutlet weak var lblPlayersTxxxtt: UILabel!
    
    @IBOutlet weak var stackViewAnnouncementAndGroupChat: UIStackView!
    @IBOutlet weak var lblJoinedCount: UILabel!
    @IBOutlet weak var containerViewOrganizerViewSegmentController: UIView!
    @IBOutlet weak var tableViewJoinedPositions: UITableView!
    @IBOutlet weak var btnInvitePeople: UIButton!
    @IBOutlet weak var btnWithdraw: UIButton!
    @IBOutlet weak var btnPayOnline: UIButton!
    @IBOutlet weak var btnDecline: UIButton!
    @IBOutlet weak var btnAcceptedRequest: UIButton!
    @IBOutlet weak var btnCancelRequest: UIButton!
    @IBOutlet weak var btnSendRequest: UIButton!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var btnSupport: UIButton!
    @IBOutlet weak var btnShare: UIButton!
    @IBOutlet weak var imageViewBG: UIImageView!
    @IBOutlet weak var imageViewEditGame: UIImageView!
    @IBOutlet weak var viewDiscount: UIView!
    @IBOutlet weak var lblPercentageOff: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblGameLevel: UILabel!
    @IBOutlet weak var lblFieldSize: UILabel!
    @IBOutlet weak var imageViewPaymentType: UIImageView!
    @IBOutlet weak var imageViewGameLevel: UIImageView!
    @IBOutlet weak var imageViewMatchType: UIImageView!
    @IBOutlet weak var imageViewFieldType: UIImageView!
    @IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var lblMatchType: UILabel!
    @IBOutlet weak var lblFieldType: UILabel!
    @IBOutlet weak var imageViewMap: UIImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblKmDistance: UILabel!
    @IBOutlet weak var lblOrganizerUsername: UILabel!
    @IBOutlet weak var imageViewOrganizer: GrintafyPlayerCardImageView!
    @IBOutlet weak var imageViewCall: UIImageView!
    @IBOutlet weak var imageViewChat: UIImageView!
    @IBOutlet weak var viewAutoJoinNoNeedRequest: UIView!
    @IBOutlet weak var viewInviteAcceptReject: UIStackView!
    @IBOutlet weak var viewInvitePeople: UIView!
    @IBOutlet weak var viewCancelRequest: UIView!
    @IBOutlet weak var viewSendRequest: UIView!
    @IBOutlet weak var viewRequestAccepted: UIStackView!
    @IBOutlet weak var viewPayOnline: UIStackView!
    @IBOutlet weak var viewWithdraw: UIView!
    @IBOutlet weak var viewOnlineGameInviteAcceptReject: UIStackView!
    @IBOutlet weak var viewGameDetailTopHeightConstraint: NSLayoutConstraint! // 404 // 561
    @IBOutlet weak var viewMainCaptainVsCaptain: UIView!
    @IBOutlet weak var viewMainCaptainHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgViewCaptain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainrightback1: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainRightBack2: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblVS: UILabel!
    @IBOutlet weak var imgViewCaptain2: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback1Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback2Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var viewDiscountHeightConstraint: NSLayoutConstraint! //32
    @IBOutlet weak var viewCaptainVSCaptainTeam: UIView!
    @IBOutlet weak var viewContainerCaptainVSCaptain: UIView!
    @IBOutlet weak var viewCaptainVSCaptainBottomAction: UIView!
    @IBOutlet var btnSelectTeamAB: [UIButton]!
    @IBOutlet weak var btnJoinTeamA: UIButton!
    @IBOutlet weak var btnJoinTeamB: UIButton!
    @IBOutlet weak var lblQuestionMark: UILabel!
    @IBOutlet weak var imgViewOrganiser: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgQuestionMark: UIImageView!
    @IBOutlet weak var lblJoinNow: UILabel!
    @IBOutlet weak var lblJoinNowHeightConstraint: NSLayoutConstraint!//36//15
    @IBOutlet weak var viewScoreCard: UIView!
    @IBOutlet weak var lblScoreCardFirstCaptain: UILabel!
    @IBOutlet weak var lblScoreCardSecondCaptain: UILabel!
    @IBOutlet weak var captainRightViewLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var captainLeftViewTrailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var stackAnnounmentHieghtConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnAnnoucement: UIButton!
    @IBOutlet weak var btnGroupChat: UIButton!
    @IBOutlet weak var textViewDescription: UITextView!
    @IBOutlet weak var viewDesc: UIView!
    
    @IBOutlet weak var buttonMore: UIButton!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var lblAnouncementText: UILabel!
    @IBOutlet weak var lblGroupChatTxt: UILabel!
    
    @IBOutlet weak var lblOrganiserTxtt: UILabel!
    @IBOutlet weak var btnBackkk: UIButton!
    @IBOutlet weak var btnSendGameRequest: UIButton!
    
    @IBOutlet weak var lblManOfTheMatchSubtitle: UILabel!
    
    @IBOutlet weak var viewDescPlayer: UIView!
    @IBOutlet weak var txtViewPlayer: UITextView!
    
    @IBOutlet weak var viewDescTopConstraint: NSLayoutConstraint! //16
    
    @IBOutlet weak var viewDescHeightConstraint: NSLayoutConstraint! //33
    
    @IBOutlet weak var stackViewAnnounmentBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var labelNoResult: UILabel!
    @IBOutlet weak var lblRatePlayerSubtitle: UILabel!
    @IBOutlet weak var lblRatePlayerss: UILabel!
    
    @IBOutlet weak var lblNoShowtext: UILabel!
    @IBOutlet weak var lblNoShowSubtitleTxt: UILabel!
    
    @IBOutlet weak var lblUploadScoreTxt: UILabel!
    @IBOutlet weak var lblUploadScoreSubtitle: UILabel!
    
    @IBOutlet weak var lblSelectManOfMatchTxt: UILabel!
    
    @IBOutlet weak var lblFieldRatingtxr: UILabel!
    @IBOutlet weak var lblFieldRatingSubtitle: UILabel!
    
    @IBOutlet weak var lblRateOrganiserTxt: UILabel!
    @IBOutlet weak var lblRateOrganiserSubtitle: UILabel!
    
    @IBOutlet weak var lblPaymentSummaryTxt: UILabel!
    @IBOutlet weak var lblPaymentSummarySubtitle: UILabel!
    
    @IBOutlet weak var lblJoinedPlayerTxt: UILabel!
    @IBOutlet weak var lblJoinedPlayerSubtitlee: UILabel!
    @IBOutlet weak var viewNewJoinedPlayer: UIView!
    @IBOutlet weak var receiptBtn: UIButton!
  //  @IBOutlet weak var lblNoDataTxt: UILabel!
   // @IBOutlet weak var viewHeaderTopConstraint: NSLayoutConstraint! //20 //50
    
    @IBOutlet weak var viewHeaderInner: UIView!
    @IBOutlet weak var viewHeaderBg: UIView!
    
    @IBOutlet weak var imgUsersIconn: UIImageView!
    @IBOutlet weak var lblDot1: UILabel!
    @IBOutlet weak var lblDot2: UILabel!
    @IBOutlet weak var lblDot3: UILabel!
    @IBOutlet weak var lblDot4: UILabel!
    @IBOutlet weak var img18PlusIcon: UIImageView!
    
    @IBOutlet weak var lblAgeGroupNew: UILabel!
    @IBOutlet weak var imgClockDetail: UIImageView!
    
    @IBOutlet weak var scrollViewDetails: UIScrollView!
    @IBOutlet weak var btnInviteNewReject: UIButton!
    @IBOutlet weak var btnInviteNewAccept: UIButton!
    @IBOutlet weak var btnInviteOnlineDecline: UIButton!
    @IBOutlet weak var btnInviteOnlinePay: UIButton!
    @IBOutlet weak var viewTableContainerHeightConstraint: NSLayoutConstraint! //400
    
    @IBOutlet weak var scrollViewBottomConstraint: NSLayoutConstraint! //88
    
    @IBOutlet weak var lblNoReviewTxtt: UILabel!
    @IBOutlet weak var viewReviewNoData: UIView!
    
    @IBOutlet weak var lblGameTime: UILabel!
    @IBOutlet weak var lblDot5: UILabel!
    
    @IBOutlet weak var viewDescBG: UIView!
    @IBOutlet weak var textViewDescBG: UITextView!
    @IBOutlet weak var viewDescBGTopConstraint: NSLayoutConstraint!//440
    
    @IBOutlet weak var txtViewDescBGHeightConstraint: NSLayoutConstraint!//33
    
    @IBOutlet weak var btnSeeLess: UIButton!
    @IBOutlet weak var btnSeeMore: UIButton!
    @IBOutlet weak var btnSeeMoreWidthConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var lblGenderTxtt: UILabel!
    @IBOutlet weak var imgViewGenderIcons: UIImageView!
    
    @IBOutlet weak var lblOr: UILabel!
    @IBOutlet weak var lblEarnGCoin: UILabel!
    
    @IBOutlet weak var lblTeamSortingTxt: UILabel!
    
    //MARK: - GameDetail Model
    var titleText = "Game Detail"
    var gameDetailModel : GameDetailModel?{
        didSet{
            viewDiscount?.isHidden = (gameDetailModel?.data?.promo ?? false) == false
            if self.gameDetailModel?.data?.tryOut == true{
                self.titleText = "Tryout Detail".localized
            }
            self.isCreator = ^gameDetailModel?.data?.isCreator
            self.captainVSCaptain = ^gameDetailModel?.data?.captainVsCaptain
            self.captainSet = ^gameDetailModel?.data?.captainSet
            paymentDisplayData()
            initialSetUp()
        }
    }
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
            
           // lblReviewsNoDataFound.isHidden = !reviews.isEmpty
            tableViewReviews.reloadData()
            if ^(reviews.isEmpty){
                self.tableViewReviews.tableHeaderView = nil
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
  
    //MARK: - ViewController Lifecycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
  
//        initialSetUp()
        self.view.isHidden = true
        viewPlayedGameActionsTypes?.isHidden = true
        stackViewPlayed.isHidden = true
        tableViewJoinedPositions.delegate = self
        tableViewJoinedPositions.dataSource = self
        
        tableViewReviews.rowHeight = UITableView.automaticDimension
        tableViewReviews.estimatedRowHeight = 100
        tableViewReviews.delegate = self
        tableViewReviews.dataSource = self
        btnShare?.isHidden = ^gameDetailModel?.data?.completed
        if comeFrom == .clubHome {
            labelHeaderTitle.text = "Tryout details".localized
        }
        labelHeaderTitle?.text = titleText.localized
        lblJoinNow?.text = "Join Now".localized
        teamAVC?.lblCountTitleOfTableHeader.text = "Team A Players".localized
        btnSeeLess?.setTitle("seeLess".localized, for: .normal)
        btnSeeMore?.setTitle("seeMore".localized, for: .normal)
        lblGroupChatTxt?.text = "Group Chat".localized
        lblAnouncementText?.text = "Announcement".localized
        labelNoResult.text = "tryout.playerHidden".localized
//        lblNoDataTxt?.text = "No Results Found".localized
        btnSendRequest?.setTitle("tryout.sendrequest".localized, for: .normal)
        btnCancelRequest?.setTitle("Cancel request".localized, for: .normal)
        btnAcceptedRequest?.setTitle("Accepted".localized, for: .normal)
        btnInviteNewReject?.setTitle("Reject".localized, for: .normal)
        btnInviteNewAccept?.setTitle("Accept".localized, for: .normal)
        btnDecline?.setTitle("decline".localized, for: .normal)
        btnPayOnline?.setTitle("Pay Online".localized, for: .normal)
        btnInviteOnlineDecline?.setTitle("decline".localized, for: .normal)
        btnInviteOnlinePay?.setTitle("Pay Online".localized, for: .normal)
        btnSupport?.setTitle("Support".localized, for: .normal)
        btnWithdraw?.setTitle("Withdraw".localized, for: .normal)
        lblSelectManOfMatchTxt?.text = "Select man of the match".localized
        lblPlayersTxxxtt?.text = "Players".localized
        btnGameSectionInPlayedGameDetail?.setTitle("GameSectionn".localized, for: .normal)
        btnReviewSectionInPlayedGameDetail?.setTitle("ReviewsPlayed".localized, for: .normal)
        lblNoReviewTxtt.text = "No Data Found".localized
        lblOrganiserTxtt?.text = "Organizer".localized
        lblTeamSortingTxt?.text = "Team Sorting".localized
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if isRedirectedFromChat{
            self.apiGetGameDetail(gameId: gameIdFromChat, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )
        }else{
            if gameDetailModel?.data?._id == nil {
                self.apiGetGameDetail(gameId: ^gameId, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false")
            }
        }
        let screenBackCancel = UserDefaults.standard.value(forKey: "screenBackCancel") as? Bool
        if screenBackCancel == true{
            UserDefaults.standard.removeObject(forKey: "screenBackCancel")
            UserDefaults.standard.synchronize()
          //  self.popVC()
        }
        
        if #available(iOS 13.0, *) {
            
            let tag = 3848245
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                keyWindow?.addSubview(statusBarView)
            }
            
        }else{
            
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)  //UIColor.black
        }
    }
    
    func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat {
        let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byWordWrapping
        label.font = font
        label.text = text

        label.sizeToFit()
        return label.frame.height
    }

    
    func paymentDisplayData(){
        lblOr?.text = "or".localized
        if ^gameDetailModel?.data?.premium{
            
            var attributedText = NSMutableAttributedString()
              let str1 = "PayCoin".localized + " "
          
              let str2 = Int(^gameDetailModel?.data?.price * 1000)
          
             let coinsFinal = formatPoints(num: str2)
          
              let str3 = " " + "Coins".localized
            let attr1 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "FFEBB7")]
              let attr2 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "FEE661")]
            attributedText.append(NSAttributedString(string: str1, attributes: attr1 as [NSAttributedString.Key : Any]))
            attributedText.append(NSAttributedString(string: coinsFinal, attributes: attr2 as [NSAttributedString.Key : Any]))
            attributedText.append(NSAttributedString(string: str3, attributes: attr1 as [NSAttributedString.Key : Any]))
            
            
            
            lblOr?.textColor = UIColor(hexString: "FFEBB7")
            lblEarnGCoin?.textColor = UIColor(hexString: "FFEBB7")
            imageViewPaymentType?.image = (!(^gameDetailModel?.data?.isStcPay) ? #imageLiteral(resourceName: "ic_game_cash_premium") : #imageLiteral(resourceName: "ic_online_game_new"))
          
            if ^gameDetailModel?.data?.isStcPay{
                lblOr?.isHidden = false
                lblEarnGCoin?.isHidden = false
                lblEarnGCoin?.attributedText = attributedText
            }else{
                lblOr?.isHidden = true
                lblEarnGCoin?.isHidden = true
            }
            
        }else{
            
            var attributedText = NSMutableAttributedString()
            let str1 = "PayCoin".localized + " "
        
            let str2 = Int(^gameDetailModel?.data?.price * 1000)
        
           let coinsFinal = formatPoints(num: str2)
        
            let str3 = " " + "Coins".localized
          let attr1 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "B3E8BD")]
            let attr2 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "FEE661")]
          attributedText.append(NSAttributedString(string: str1, attributes: attr1 as [NSAttributedString.Key : Any]))
          attributedText.append(NSAttributedString(string: coinsFinal, attributes: attr2 as [NSAttributedString.Key : Any]))
          attributedText.append(NSAttributedString(string: str3, attributes: attr1 as [NSAttributedString.Key : Any]))
            
            lblOr?.textColor = UIColor(hexString: "B3E8BD")
            lblEarnGCoin?.textColor = UIColor(hexString: "B3E8BD")
            imageViewPaymentType?.image = (!(^gameDetailModel?.data?.isStcPay) ? #imageLiteral(resourceName: "ic_game_cash") : #imageLiteral(resourceName: "credit_card_outline"))
            
            if ^gameDetailModel?.data?.isStcPay{
                lblOr?.isHidden = false
                lblEarnGCoin?.isHidden = false
                lblEarnGCoin?.attributedText = attributedText
            }else{
                lblOr?.isHidden = true
                lblEarnGCoin?.isHidden = true
            }
            
        }

        
        
        
    }
    
    func refreshGameDetails() {
        if gameDetailModel?.data?._id == nil {
            self.apiGetGameDetail(gameId: ^gameId, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )
        }
    }

    
    //MARK: - Custom Method
    func initialSetUp () {
        
        self.view.isHidden = false
        
        btnSupport?.isHidden = !(^gameDetailModel?.data?.isStcPay && ^gameDetailModel?.data?.isPartOf)

        viewWithdraw.isHidden = true
        viewPayOnline.isHidden = true
        viewSendRequest.isHidden = true
        viewRequestAccepted.isHidden = true
        imageViewEditGame.isHidden = true
        buttonMore.isHidden = true
        txtViewPlayer?.textAlignment = L102Language.isRTL ? .right : .left
        textViewDescBG?.textAlignment = L102Language.isRTL ? .right : .left

        setUpPagination()
        isStandByPlayer = ^self.gameDetailModel?.data?.isStandBy
        if L102Language.isRTL {
            
            segmentedViewController.delegate?.didMoveToPage!(teamAVC!, segment: segmentedViewController.segments[1], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(3 , animated: true)//todo sj
            btnBackkk.transform = CGAffineTransform(scaleX: -1, y: 1)
            
        } else {
            
            segmentedViewController.delegate?.didMoveToPage!(teamAVC!, segment: segmentedViewController.segments[0], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)//todo sj
        }
        
        segmentedViewController.segmentedScrollView.layoutIfNeeded()

        imageViewMap.addTapGesture { _ in
            
            guard let lat = self.gameDetailModel?.data?.location?[1] , let long = self.gameDetailModel?.data?.location?[0] else {return}
            self.openGoogleMapApp(latitude: lat, longitude: long)
        }
        
        imageViewEditGame.addTapGesture { _ in
            self.actionGameEdit(self.imageViewEditGame!)
        }
        
        imageViewChat.addTapGesture { _ in
            self.actionMsgToOwner(self.imageViewChat!)
        }
        
        imageViewCall.addTapGesture { _ in
            self.actionCallToGameOwner(self.imageViewCall!)
        }
        
        imgViewOrganiser.addTapGesture {[weak self] (gesture) in
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            vc.otherUserId = ^self?.gameDetailModel?.data?.createdById
            
            self?.pushVC(vc)
            
        }
        
        guard let model = gameDetailModel?.data else { return }
        
        setCommonGameDetailData()
        
        
        if (gameSectionType == nil){
            gameSectionType = self.getGameType(keyType:^gameDetailModel?.data?.keyType)
         
        }
        
    //   textViewDescription.text = model.description
        txtViewPlayer?.text = model.description
        textViewDescBG?.text = model.description
        
        if let txt = textViewDescBG{
            let height = heightForView(text: txt.text, font: txt.font!, width: txt.frame.width)
            print(height)//Output : 41.0
            txtDescHeight = height
            
           
            
            if height > 33{
                btnSeeMore.isHidden = false
                btnSeeMoreWidthConstraint.constant = 75
              //  txtViewDescBGHeightConstraint?.constant = height
            }else{
                btnSeeMore.isHidden = true
                btnSeeMoreWidthConstraint.constant = 0
                txtViewDescBGHeightConstraint?.constant = 33
            }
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
        
//        if tableViewJoinedPositions.isHidden == true && gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0{
//            viewNoData.isHidden = false
//        }else{
//            viewNoData.isHidden = true
//        }
        
        
        if titleText == "Tryout Detail".localized {
            lblGroupChatTxt?.text = "Tryout group".localized
            lblOrganiserTxtt?.text = "OrganizerTryout".localized
            
            if gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0 && !isCreator{
                viewNoData.isHidden = false
            }else{
                viewNoData.isHidden = true
            }
        }
        
        if (gameDetailModel?.data?.tryOut == true && gameDetailModel?.data?.settings?.showPlayers == false) {
           // viewNoData.isHidden = true
            if gameDetailModel?.data?.joinedPositionNew?.count ?? 0 == 0 && !isCreator{
                viewNewJoinedPlayer?.isHidden = true
                tableViewJoinedPositions?.isHidden = true
                viewPlayedGameActionsTypes?.isHidden = true
                stackViewPlayed?.isHidden = true
                viewNoData?.isHidden = false
                labelNoResult?.text = "tryout.playerHidden".localized
            }
            else{
                if !isCreator{
                    viewNewJoinedPlayer?.isHidden = true
                    tableViewJoinedPositions?.isHidden = true
                    viewPlayedGameActionsTypes?.isHidden = true
                    stackViewPlayed?.isHidden = true
                    viewNoData?.isHidden = false
                    labelNoResult?.text = "tryout.playerHidden".localized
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
                viewDiscountHeightConstraint.constant = 32
//                if (!isCreator){
//                    viewGameDetailTopHeightConstraint.constant = 541 - 22
//                    stackAnnounmentHieghtConstraint.constant = 10
//                }else{
//                    viewGameDetailTopHeightConstraint.constant = 541
//                    stackAnnounmentHieghtConstraint.constant = 32
//                }
//                if isCreator == false{
//                    viewGameDetailTopHeightConstraint.constant = 541//588
//                }else{
//                    viewGameDetailTopHeightConstraint.constant = 588 + 22//541
//                }
                
                viewGameDetailTopHeightConstraint.constant = 588 + 22 + 16
                
            }else{
                viewDiscountHeightConstraint.constant = 0
                
                
//                if (!isCreator){
//                    viewGameDetailTopHeightConstraint.constant = 511 - 22
//                    stackAnnounmentHieghtConstraint.constant = 10
//                }else{
//                    viewGameDetailTopHeightConstraint.constant = 511
//                    stackAnnounmentHieghtConstraint.constant = 32
//                }
                //viewGameDetailTopHeightConstraint.constant = 511
                
                
//                if isCreator == false{
//                    viewGameDetailTopHeightConstraint.constant = 511
//                }else{
//                    viewGameDetailTopHeightConstraint.constant = 539 + 22
//                }
                //viewGameDetailTopHeightConstraint.constant = 511
                viewGameDetailTopHeightConstraint.constant = 539 + 22 + 16
            }
            
            viewMainCaptainVsCaptain.isHidden = false
            viewMainCaptainHeightConstraint.constant = 111
            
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
//            btnInvitePeople?.setTitle("Invite People".localized, for: .normal)
            
            btnInvitePeople?.setTitle("Invite Players".localized, for: .normal)
            
            
//            let captainSelected = UserDefaults.standard.value(forKey: "CaptainSelected") as? Bool
//            if captainSelected == true{
//                btnInvitePeople?.setTitle("Invite captain".localized, for: .normal)
//            }else{
//                btnInvitePeople?.setTitle("Invite People".localized, for: .normal)
//            }
            
            btnJoinTeamA?.setTitle("Join Team A".localized, for: .normal)
            if ^model.tryOut{
                lblOrganiserTxtt?.text = "OrganizerTryout".localized
            }else{
                lblOrganiserTxtt?.text = "Organizer".localized
            }
            
        
            
            if gameDetailModel?.data?.teamB?.count == 0{
                imgQuestionMark.isHidden = false
                if self.isCreator == false{
                    lblJoinNow.isHidden = false
                    lblJoinNowHeightConstraint.constant = 36
                }else{
                    lblJoinNow.isHidden = true
                    lblJoinNowHeightConstraint.constant = 20
                }
                btnJoinTeamB.setTitle("Challenge".localized, for: .normal)
                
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
                imgQuestionMark.isHidden = true
                lblJoinNow.isHidden = true
                btnJoinTeamB.setTitle("Join Team B".localized, for: .normal)
                btnSelectTeamAB[0].alpha = 1
                btnSelectTeamAB[0].isUserInteractionEnabled = true
                btnSelectTeamAB[1].alpha = 1
                btnSelectTeamAB[1].isUserInteractionEnabled = true
                
                btnSelectTeamAB.forEach { btn in
                    btn.alpha = 1
                    btn.isUserInteractionEnabled = true
                }
                
            }
            
            
         //   self.moveSegment(btnSelectTeamAB[0])
            
            
            if gameDetailModel?.data?.standByEnable == false && gameDetailModel?.data?.isPartOf == false && (gameDetailModel?.data?.teamA?.count ?? 0) - 1 == gameDetailModel?.data?.teamSize {
                btnJoinTeamA.alpha = 0.1
                btnJoinTeamA.isUserInteractionEnabled = false
            }
            
            if gameDetailModel?.data?.standByEnable == false && gameDetailModel?.data?.isPartOf == false && (gameDetailModel?.data?.teamB?.count ?? 0) == gameDetailModel?.data?.teamSize {
                btnJoinTeamB.alpha = 0.1
                btnJoinTeamB.isUserInteractionEnabled = false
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
                
                
                viewGameDetailTopHeightConstraint.constant = 422 + 30 + 16
                viewDiscountHeightConstraint.constant = 32
                
            }else{
                
                viewGameDetailTopHeightConstraint.constant = 422 + 16
                
                viewDiscountHeightConstraint.constant = 0
                
            }
            
            
//            if (!isCreator){
//                viewGameDetailTopHeightConstraint.constant = 404 - 22
//                stackAnnounmentHieghtConstraint.constant = 10
//            }else{
//                viewGameDetailTopHeightConstraint.constant = 404
//                stackAnnounmentHieghtConstraint.constant = 32
//            }
            
//            if isCreator == false{
//                viewGameDetailTopHeightConstraint.constant = 404//452
//            }else{
//                viewGameDetailTopHeightConstraint.constant = 452 + 22//404
//            }
            
              //452 + 22
            
         // viewGameDetailTopHeightConstraint.constant = 404
            viewMainCaptainVsCaptain.isHidden = true
            viewMainCaptainHeightConstraint.constant = 0
            btnInvitePeople?.setTitle("Invite People".localized, for: .normal)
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
        
//        btnSelectTeamAB[0].roundCorners([.bottomLeft,.topLeft], radius: 4)
//        btnSelectTeamAB[1].roundCorners([.bottomRight,.topRight], radius: 4)
        
        ez.runThisAfterDelay(seconds: 1) { [self] in
            
            /*let vc*/ teamStatusVC = StoryboardScene.MyGames.teamStatusViewController.instantiate()
            teamStatusVC?.gameData = (gameId : self.gameDetailModel?.data?._id , setSelectedIndexAt : 0)//L102Language.isRTL ? (^gameDetailModel?.data?.isStcPay ? 3 - index : 3 - index)  : index)
            teamStatusVC?.gameDetails = self.gameDetailModel?.data
            teamStatusVC?.controllerTypee = self.controllerTypee
            teamStatusVC?.isCreator = self.isCreator
            teamStatusVC?.gameSectionType = self.gameSectionType
            teamStatusVC?.clouserCaptain = { [self] value in
                let captainSelected = UserDefaults.standard.value(forKey: "CaptainSelected") as? Bool
                if captainSelected == true{
                    btnInvitePeople?.setTitle("Invite captain".localized, for: .normal)
                }else{
                    if value == "Invite Players"{
                  //      btnInvitePeople?.setTitle("Invite Players".localized, for: .normal)
                        btnInvitePeople?.setTitle("Team Sorting".localized, for: .normal)
                    }else{
                        btnInvitePeople?.setTitle("Invite People".localized, for: .normal)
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
        
        if let url = URL.init(string: ^self.gameDetailModel?.data?.coverPic?.original) {
            imageViewBG.loadImageWithUrl(with: url)
        }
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
    
    //MARK: - Button Actions
    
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
            pushVC(vc)
        }
        
    }
    
    @IBAction func didTapPaymentSummary(_ sender: UIButton) {
        
        let vc = StoryboardScene.Games.recieptViewController.instantiate()
        vc.modalPresentationStyle = .overCurrentContext
        vc.gameData = self.gameDetailModel?.data
        vc.isFromDetail = true
        self.present(vc, animated: true, completion: nil)
        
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
                    
                    self?.apiCommon(router: GameEndPoint.cancelEvent(gameId: ^self?.gameDetailModel?.data?._id, reason: reason))
                    
                }
                
                self?.presentVC(vc)
                
            }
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
        //    self.pushVC(vc)
            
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
            self.pushVC(vc)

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
            //        self.pushVC(vc)
                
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
            vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
            vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
            pushVC(vc)
            
        }else{
            
            openVoteForManOfTheMatch()

        }
    }
    
    @IBAction func didTapNoShow(_ sender: UIButton) {
        
        let vc = StoryboardScene.MyGames.noShowNewViewController.instantiate()
        vc.gameId = ^self.gameDetailModel?.data?._id
        self.pushVC(vc)
    }
    
    @IBAction func didTapJoinedPlayerss(_ sender: UIButton) {
        let vc  = StoryboardScene.Play.joinedPlayerPlayedNewViewController.instantiate()
        vc.gameId = gameDetailModel?.data?._id ?? ""
        self.pushVC(vc)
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
         self.pushVC(vc)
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
    
    @IBAction func didTapChatSupport(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        self.initiateGrintaChat(^gameDetailModel?.data?.supportId?._id, ^gameDetailModel?.data?.supportId?.fullName, ^gameDetailModel?.data?.supportId?.profilePicURL?.original, gameId: gameDetailModel?.data, askedForSupport: gameDetailModel?.data?.askedSupport)
        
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
    
    @IBAction func openDirections(_ sender: Any){
        guard let lat = self.gameDetailModel?.data?.location?[1] , let long = self.gameDetailModel?.data?.location?[0] else {return}
        self.openGoogleMapApp(latitude: lat , longitude: long)
    }
    
    // Initaiate Group Chat
    @IBAction func btnActionGroupChat(_ sender: Any) {
        
        EventsManager.logEvent(withNameString: "OpenGroupChat", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        self.initiateGrpChat(gameDetailModel?.data?._id, name: ^gameDetailModel?.data?.title, img: ^gameDetailModel?.data?.coverPic?.thumbnail , self.gameDetailModel?.data , true, chatType: .gameGroup)
    }
    
    
    
    @IBAction func teamSortingClicked(_ sender: UIButton) {
        sortingActionClicked()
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
    
    @IBAction func receiptClicked(_ sender: UIButton) {
        let vc = StoryboardScene.Games.recieptViewController.instantiate()
        vc.gameData = self.gameDetailModel?.data
        vc.isFromDetail = true
        vc.modalPresentationStyle = .overCurrentContext
        self.present(vc, animated: true, completion: nil)
    }
    
    
    @IBAction func actionWithDraw(_ sender: Any) {
        
        if isStcPayGame && ^gameDetailModel?.data?.isPartOf{
            
            if (^gameDetailModel?.data?.tryOut){
                
                self.showRejectPopup(gameId: ^self.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, senderId: UserSingleton.shared.loggedInUser?.data?._id,tryout: ^self.gameDetailModel?.data?.tryOut)
                
            }else{
                
                let completeString = "Are you sure you want to withdraw , grintafy will deduct  online payment fees 3.5 SAR , and will be returned to your account within maximum 5 days?".localized
                completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                    
                    if response == "Yes".localized {
                        
                        self?.showRejectPopup(gameId: ^self?.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, senderId: UserSingleton.shared.loggedInUser?.data?._id,tryout: ^self?.gameDetailModel?.data?.tryOut)
                        
                    }
                    
                }
            }
            
        }else{
            
            showRejectPopup(gameId: self.gameDetailModel?.data?._id, indexPath: nil, type: Constants.popupTypeWithdraw, senderId: UserSingleton.shared.loggedInUser?.data?._id,tryout: ^self.gameDetailModel?.data?.tryOut)
        }
    }
    
    
    func popAndDismissAllControllers12(animated: Bool) {
        var presentedController = navigationController?.presentedViewController

        while presentedController != nil {
            presentedController?.dismiss(animated: animated)
            presentedController = presentedController?.presentedViewController
        }

        navigationController?.popToRootViewController(animated: animated)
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
    
    @IBAction func backClicked(_ sender: UIButton) {
        if statusScreen == true{
            self.popVC()
//            self.navigationController?.popToRootViewController(animated: false)
//            let rootviewcontroller: UIWindow = ((UIApplication.shared.delegate?.window)!)!
//            
//            rootviewcontroller.rootViewController = StoryboardScene.Home.initialScene.instantiate()
//          
//            let mainwindow = (UIApplication.shared.delegate?.window!)!
//            mainwindow.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //UIColor(hue: 0.6477, saturation: 0.6314, brightness: 0.6077, alpha: 0.8)
//            
//            mainwindow.makeKeyAndVisible()
//            
//            UIView.transition(with: mainwindow, duration: 0.2, options: .transitionCrossDissolve, animations: { () -> Void in
//            }) { (finished) -> Void in
//            }
//            
//            self.tabBarController?.selectedIndex = 1
            
         //   self.dismiss(animated: true)
//            self.popVC()
//            self.popVC()
//            self.dismiss(animated: false)
//            self.dismiss(animated: true)
           // popAndDismissAllControllers12(animated: false)
          //  popAndDismissAllControllers(animated: false)
          //  view.window?.rootViewController?.dismiss(animated: true, completion: nil)
            //dismissPresentedControllersRecursively(controller: <#T##UIViewController#>, animated: <#T##Bool#>, completion: <#T##() -> Void#>)
            
           // UIApplication.shared.keyWindow?.rootViewController?.dismiss(animated: true, completion: nil)
            
          /* if controllerTypee == "MyGamesNewViewController"{
                for controller in self.navigationController!.viewControllers as Array {
                    if controller.isKind(of: LMRootViewController.self) {
                        self.navigationController!.popToViewController(controller, animated: true)
                        break
                    }
                }
            }else if controllerTypee == "NewSearchResultsVC"{
                for controller in self.navigationController!.viewControllers as Array {
                    if controller.isKind(of: LMRootViewController.self) {
                        self.navigationController!.popToViewController(controller, animated: true)
                        break
                    }
                }
            }else if controllerTypee == "DiscoverGamesViewController"{
                for controller in self.navigationController!.viewControllers as Array {
                    if controller.isKind(of: LMRootViewController.self) {
                        self.navigationController!.popToViewController(controller, animated: true)
                        break
                    }
                }
            }*/
        }else{
            self.popVC()
        }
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
    
    
    
    @IBAction func actionCancelRequest(_ sender: Any) {
        
        let completeString = L102Language.isRTL ? "هل أنت متأكد من الغاء الطلب ؟" : "Are you sure you want to cancel your request?".localized
        completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
            
            if response == "Yes".localized {
                
                self?.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: ^self?.gameDetailModel?.data?._id, playerId: nil, isAccepted: "false", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: ^self?.gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: ""))
                
            }
            
        }
    }
    
    
    @IBAction func rejectAcceptClick(_ sender: UIButton) {
        
        
        
    }
    
    
    @IBAction func seeMoreClick(_ sender: UIButton) {
        viewDescPlayer.isHidden = true
        viewDescBG.isHidden = false
        if textViewDescBG?.frame.height ?? 0.0 > 440 {
            self.viewDescTopConstraint.isActive = true
        }else{
           // self.viewDescTopConstraint.isActive = false
        }
    }
    
    @IBAction func seeLessClick(_ sender: UIButton) {
      //  self.viewDescTopConstraint.isActive = false
        viewDescPlayer.isHidden = false
        viewDescBG.isHidden = true
    }
    
    func openVoteForManOfTheMatch(isNeedRedirectionAnimation:Bool = true){
        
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
                self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: false)
            }
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.gameCompleted = ^gameDetailModel?.data?.completed
            vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById
            vc.isCreator = self.isCreator
            vc.gameSectionType = self.gameSectionType
            
            pushVC(vc)
        }
    }
    
    // alert for StandBy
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

    func setCreatedGameTypeData () {
        
        guard let model = gameDetailModel?.data else {return}
        
        imageViewCall.isHidden = true
        imageViewChat.isHidden = true
        imageViewEditGame.isHidden = false
        viewInvitePeople.isHidden = false
        if titleText == "Tryout Detail".localized{
            buttonMore.isHidden = false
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
            
            imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_match_type_dark_plus") : #imageLiteral(resourceName: "ic_match_type_dark")
                        
        }else if(matchType.contains("Competitive")) {
            
            imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_match_type_championship_dark_plus") : #imageLiteral(resourceName: "ic_match_type_championship_dark")
            
        }else {
            
            imageViewMatchType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_match_type_dark_plus") : #imageLiteral(resourceName: "ic_match_type_drills_dark")

        }
        
        
        if(fieldType.contains("Grass")) {
            
            imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_grass_dark_plus") : #imageLiteral(resourceName: "ic_field_type_grass_dark")
  
        }else if(fieldType.contains("Turf")) {
            
            imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_turf_dark_plus") : #imageLiteral(resourceName: "ic_field_type_turf_dark")

        }else if(fieldType.contains("Sand")) {
            
            imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_sand_dark_plus") : #imageLiteral(resourceName: "ic_field_type_sand_dark")
            
        }else {
            
            imageViewFieldType.image = ^gameDetailModel?.data?.premium ? #imageLiteral(resourceName: "ic_field_type_indoor_dark_plus") : #imageLiteral(resourceName: "ic_field_type_indoor_dark")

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
        
        let gameTime = gameData.date?.miliSecondToDateStringWithLocale(format: "hh:mm a"
            , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        lblGameTime?.text = gameTime
    }
    
    // Set Common Data
    func setCommonGameDetailData () {
        
        _ = UserSingleton.shared.loggedInUser?.data
        
        if let gameData = gameDetailModel?.data {
            
            lblJoinedCount.text = "\(^gameData.counts?.joined)" + "/" + ^gameData.playersNeeded?.toString  //^gameData.joinedPositionNew?.count.toString + "/" + ^gameData.playersNeeded?.toString
            
            
            
            if ^gameData.nextPage?.joined?.count > 0 {
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewJoinedPositions.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    if self?.isPagination == false{
                        self?.apiGetJoinedPaginationDetail(array: ^self?.convertArrayIntoJson(array: gameData.nextPage?.joined))
                    }else{
                        self?.apiGetJoinedPaginationDetail(array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                    }
                }
            }
            
            
            if self.isStandByPlayer == true {
                
                btnWithdraw.setTitle("btnTitle.WithDrawFromStandBy".localized, for: .normal)
            }
            
            lblGameTitle?.text = gameData.title
            if ^gameData.premium{
                imageViewPaymentType.image = (^gameData.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_game_cash_premium") : #imageLiteral(resourceName: "ic_online_game_new")
            }else{
                imageViewPaymentType.image = (^gameData.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_game_cash") : #imageLiteral(resourceName: "credit_card_outline")
            }

            setDate(gameData: gameData)
            
            guard let lat = gameData.location?[1] , let long = gameData.location?[0] else {return}
            
          /*  Utility.shared.calculateAddress(lat: lat, long: long) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
                
                if !(city?.isEmpty ?? true) {
                    
                    self?.lblAddress.text = ^city
                    
                }
                
            }*/
            
            self.lblAddress?.text = gameData.address
            
            if let distance = gameData.distance {
                if L102Language.isRTL{
                    lblKmDistance.text = "kmAway".localized + " " + String(format: "%.1f", distance/1000)  
                }else{
                    lblKmDistance.text = String(format: "%.1f", distance/1000) + " " + "kmAway".localized
                }
            }
            
            let currency =   L102Language.isRTL ? (^gameDetailModel?.data?.currencyId?.nameAr) : (^gameDetailModel?.data?.currencyId?.nameEn)
            let amountTxt = " " + currency + " " + ^gameDetailModel?.data?.price?.toString
            
            
            if ^gameDetailModel?.data?.currencyId?.nameEn == "SAR"{
                let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                lblPrice?.attributedText = NSAttributedString.withTextAndIcon(
                  text: "\(^gameDetailModel?.data?.price)",
                  icon: "\u{e900}",
                  textFont: textFont,
                  iconSize: 12,
                  textColor: UIColor(hexString: "B3E8BD"),
                  textLast: ""
                )
            }else{
                lblPrice.text = amountTxt
               // lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Cash".localized
            }
            
//            lblPrice.text = amountTxt
            lblDuration.text = " " + ^gameDetailModel?.data?.duration + " " + "string.hrs".localized
            
            lblMatchType.text  = L102Language.isRTL ? gameData.matchType?.ar : gameData.matchType?.en
            lblFieldType.text = L102Language.isRTL ? gameData.fieldType?.ar : gameData.fieldType?.en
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
                lblDot2?.isHidden = true
                lblGameLevel?.isHidden = true
            }else{
                imageViewGameLevel?.isHidden = false
                lblDot2?.isHidden = false
                lblGameLevel?.isHidden = false
            }
            
            if ^gameData.premium{
                btnShare?.setImage(UIImage(named: "ic_share_game_detail_premium"), for: .normal)
                imgUsersIconn?.image = UIImage(named: "ic_filed_size_new_premium")
                imgClockDetail?.image = UIImage(named: "Clock Yellow")
                lblDot1?.textColor = UIColor(hexString: "FEE661")
                lblDot2?.textColor = UIColor(hexString: "FEE661")
                lblDot3?.textColor = UIColor(hexString: "FEE661")
                lblDot4?.textColor = UIColor(hexString: "FEE661")
                lblDot5?.textColor = UIColor(hexString: "FEE661")
            }else{
                btnShare?.setImage(UIImage(named: "share_new"), for: .normal)
                imgUsersIconn?.image = UIImage(named: "Users")
                imgClockDetail?.image = UIImage(named: "Clock")
                lblDot1?.textColor = UIColor(hexString: "287636")
                lblDot2?.textColor = UIColor(hexString: "287636")
                lblDot3?.textColor = UIColor(hexString: "287636")
                lblDot4?.textColor = UIColor(hexString: "287636")
                lblDot5?.textColor = UIColor(hexString: "287636")
            }
            
            
            if (gameData.maxAge ?? 0 >= 18) {
                if ^gameData.premium == false{
                    img18PlusIcon.image = UIImage(named: "18plusIconnew")
                }else{
                    img18PlusIcon.image = UIImage(named: "ic_age_18_plus_group_new_gold")
                    
                }
            }else{
                if ^gameData.premium == false{
                    img18PlusIcon.image = UIImage(named: "ic_age_group_12_plus_dark_new")
                }else{
                    img18PlusIcon.image = UIImage(named: "ic_age_group_12_plus_dark_new_gold")
                    
                }
            }
            
            if (^gameData.maxAge >= 18 && ^gameData.minAge < 18) {
                if ^gameData.premium == false{
                    img18PlusIcon.image = UIImage(named: "ic_age_group_dark_new")
                }else{
                    img18PlusIcon.image = UIImage(named: "ic_age_group_dark_new_gold")
                }
            }
            
            if ^gameData.tryOut == true {
                
                if (^gameData.settings?.ageType == "range") {
                    
                    if L102Language.isRTL {
                        lblAgeGroupNew.text  = ^gameData.maxAge?.toString + " - " + ^gameData.minAge?.toString
                    } else {
                        lblAgeGroupNew.text  = ^gameData.minAge?.toString + " - " + ^gameData.maxAge?.toString
                    }
                    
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
            
            lblOrganizerUsername.text = ^gameData.createdBy?.fullName?.usernameFormat //^gameData.createdBy?.userName?.usernameFormat
            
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
            
            imgViewOrganiser.isRedShield = true
            imgViewOrganiser.data = gameDetailModel?.data?.createdBy
            imgViewOrganiser.updateProfileImage(gameDetailModel?.data?.createdBy?.profilePicURL?.thumbnail)
//                        
            imgViewOrganiser?.shield = ^gameDetailModel?.data?.shield
            imgViewOrganiser?.isFemale = ^gameDetailModel?.data?.isFemale
            
            
          //  imgViewOrganiser.data = gameDetailModel?.data?.teamA?[0].playerId
  //          imgViewOrganiser.updateProfileImage(^gameDetailModel?.data?.teamA?[0].playerId?.profilePicURL?.thumbnail)
//            imgViewOrganiser.shield = ^gameDetailModel?.data?.teamA?[0].playerId?.shield
//            imgViewOrganiser.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
            
//            imageViewOrganizer.isRedShield = true
//            imageViewOrganizer.data = gameData
            //imageViewOrganizer.updateProfileImage(gameData.createdBy?.profilePicURL?.thumbnail)
            
//            if let img = gameData.createdBy?.profilePicURL?.thumbnail{
//                
//                let imgUrl = URL(string : img)
//                
//                imageViewOrganizer.sd_setImage(with: imgUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder") , options: .highPriority, completed: nil)
//               
//                
//            }
            
            
//            
//            imageViewOrganizer?.shield = ^gameData.shield
//            imageViewOrganizer?.isFemale = ^gameData.isFemale
            
            tableViewJoinedPositions.reloadData()
            tableViewReviews.reloadData()
        }

    }
    
    //MARK: - APi's Get player Detail Of A Game
    func apiGetJoinedPaginationDetail(array:Any?) {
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
    }
    
    //Open User Profile
    func openProfile(userId : String?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
        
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
    
    func sortingActionClicked() {
        
        if gameDetailModel?.data?.isCreator == true ||  gameDetailModel?.data?.isPartOf == true{
            if UserSingleton.shared.isGrintafyPlus && UserSingleton.shared.menuModal?.packageEnum != .dreamer{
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
    
    
    
    
    
    func moveToJoinedList(){
        
//        isUpdationCountNeeded = self.isCreator
//        let vc = StoryboardScene.MyGames.teamStatusViewController.instantiate()
//
//        vc.gameData = (gameId : gameDetailModel?.data?._id , setSelectedIndexAt : ^gameDetailModel?.data?.isStcPay ? 2 - 0 : 3 - 0)//L102Language.isRTL ? (^gameDetailModel?.data?.isStcPay ? 2 - 0 : 3 - 0)  : 0)
//        vc.gameDetails = self.gameDetailModel?.data
//        //        vc.delegate =  self
//        vc.delegate = self
//        self.pushVC(vc)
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
    
    @IBAction func btnAcceptRejectClick(_ sender: UIButton) {
        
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
            if ^self.gameDetailModel?.data?.subType == "normal"{
                let vc = StoryboardScene.Chat.ChatMoreNewViewController.instantiate()
                vc.joinGame = true
                if ^self.gameDetailModel?.data?.teamB?.count == 0{
                    vc.disableView = true
                }else{
                    vc.disableView = false
                }
                
                vc.clouserGameJoinApi = { [self] value in
                    self.joinGame(team: value)
                }
                
                vc.modalPresentationStyle = .overCurrentContext
                self.presentVC(vc)
                
            }else  if ^self.gameDetailModel?.data?.subType == "captain"{
                joinGame(team: "B")
            } else{
                joinGame(team: "")
            }
        }else{
            showRejectPopup(gameId: gameDetailModel?.data?._id, indexPath: nil, type: nil, senderId: nil,tryout: ^self.gameDetailModel?.data?.tryOut)
        }
        
    }
    
    
    func validatingToJoinGame(team:String){
        
        let isFull = ^gameDetailModel?.data?.joinedCount == ^gameDetailModel?.data?.playersNeeded
        
        if isFull && ^gameDetailModel?.data?.standByEnable == false{
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^gameDetailModel?.data?.tryOut ? "Tryout is full , please try another tryouts".localized : "Game is full , please try another game".localized, type: .info)
            return
        }
        
        if ^gameDetailModel?.data?.premium && (^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && ^gameDetailModel?.data?.tryOut{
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
        
       /* if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^gameDetailModel?.data?.tryOut){
            showPhonePopup()
            return
        }*/
        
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


            let completeString = [thisMessage,
                                  (distance/1000).oneDecimalPlace,
                                  "fromLocation".localized].joined(separator: " ")
            completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                if response == "Yes".localized {

                    self?.continueToAccept(team: team)

                }
            }
        }
        else {

            if (^gameDetailModel?.data?.tryOut){
                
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
    
    func showRejectPopup(gameId: String?, indexPath: IndexPath?, type: String?, senderId: String?,tryout:Bool?) {
        let rejectionPopupVC = StoryboardScene.Feed.inviteRejectPopupViewController.instantiate()
        rejectionPopupVC.modalPresentationStyle = .overCurrentContext
        rejectionPopupVC.delegate = self
        rejectionPopupVC.gameId = gameId
        rejectionPopupVC.senderId = senderId
        rejectionPopupVC.type = type
        rejectionPopupVC.tryout = tryout
        rejectionPopupVC.isForWithdraw = type == Constants.popupTypeWithdraw
        self.present(rejectionPopupVC, animated: false, completion: nil)
    }
    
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
    
    @IBAction func actionInvitePeople(_ sender: UIButton) {
        
        isUpdationCountNeeded = self.isCreator
        let captainSelected = UserDefaults.standard.value(forKey: "CaptainSelected") as? Bool
     
        let vc = StoryboardScene.CreateGame.invitePlayersTOViewController.instantiate()
        vc.inviteData = (title :  ^self.gameDetailModel?.data?.title , date : ^self.gameDetailModel?.data?.date , time : ^self.gameDetailModel?.data?.time)
        vc.captainSelected = captainSelected ?? false
        vc.gameData = (gameId : ^gameDetailModel?.data?._id , thumbnailURL : nil)// Change it to image URL
        if ^gameDetailModel?.data?.tryOut{
            vc.comeFrom = .addTryout
        }
        
        pushVC(vc)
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
                
                
              /*  if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^self?.gameDetailModel?.data?.tryOut){
                    
                    self?.showPhonePopup()
                    completion(false)
                    return
                    //                return false
                }*/
                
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
        
        if ^gameDetailModel?.data?.premium && (^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && ^gameDetailModel?.data?.tryOut{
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
    
    func sendRequest(){
        
        if (^gameDetailModel?.data?.tryOut && ^gameDetailModel?.data?.settings?.autoJoin){
         
            
            if let gameData = self.gameDetailModel?.data{
              
                self.showSTCPayPopup(data: GameData(gameData: gameData),completion:nil)
                
            }
            
            
        }else if btnSendRequest.isSelected {
            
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
    
    @IBAction func actionGameEdit(_ sender: Any) {
        
        self.editGame()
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
      //  self.pushVC(vc)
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
    
    
    //MARK: - delegate
    func fieldLike (indexPath : IndexPath , isLiked : Bool?) {
        // nothing for use
    }
    
    //MARK: - Action BroaddCastOr TeamSorting
    @IBAction func actionBroadCastOrTeamSort(_ sender: UIButton) {
        self.openAnnouncementVC()
       // self.showSortingVC()
    }

    //AnnouncementVC Delegate
    func updateBroadCastCount(count: Int?) {
        
    }
    
    
    func updateGameListModel() {
        if Utility.shared.guestLogin() {
            setupUIForGuest()
            
        } else {
            self.getMyGamesData()
        }
    }
    
    func getMyGamesData() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
       /* APIManager.shared.request(with: GameEndPoint.getMyGamesDataV2(offset: String(format:"%i", dateOffset), tryOut: false), completion: { [weak self] (response) in
            
            self?.handleMyGameDataResponse(response: response)
            self?.shouldShowLoader = false
         
           // self?.scrollViewMyGames?.endHeaderRefreshing()
            
            }, loader: shouldShowLoader) */
    }
    
    func handleMyGameDataResponse(response: Response) {
        
        switch response {
            
        case .success(let responseValue):
            guard let model = responseValue  as? MyGamesModel else {return}
       //    myGamesData = model.data
            
//            btnRequestsCount?.setTitle(myGamesData?.requestedCount.toString, for: .normal)
//            btnInvitesCount?.setTitle(myGamesData?.requestCount.toString, for: .normal)
//            btnPendingPaymentCount?.setTitle(^myGamesData?.paymentPendingCount.toString, for: .normal)
//            btnCreatedViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.createdCount))", for: .normal)
//            btnUpcomingViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.upcomingCount))", for: .normal)
//            btnPastViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.playedCount))", for: .normal)
            
//            self.setupViewAllButton()
//            
//            if let createdGames = myGamesData?.created, !createdGames.isEmpty {
//                viewCreatedPlaceHolder?.isHidden = true
//                viewCreated?.isHidden = false
//                collectioDataSourceCreated?.items = createdGames
//                collectionViewCreated?.reloadData()
//            } else {
//                
//               // viewCreatedPlaceHolder?.isHidden = false
//                viewCreated?.isHidden = true
//                collectioDataSourceCreated?.items = []
//                collectionViewCreated?.reloadData()
//            }
            
//            if let upcomingGames = myGamesData?.upcoming, !upcomingGames.isEmpty {
//                
//                viewUpcomingPlaceHolder?.isHidden = true
//                collectioDataSourceUpcoming?.items = upcomingGames
//                collectionViewUpcoming?.reloadData()
//                
//            } else {
//                
//                viewUpcomingPlaceHolder?.isHidden = false
////                viewUpComing?.isHidden = true
//                collectioDataSourceUpcoming?.items = []
//                collectionViewUpcoming?.reloadData()
//            }
//            
//            if let pastGames = myGamesData?.played, !pastGames.isEmpty {
////                viiewPast?.isHidden = false
////                collectioDataSourcePast?.items = pastGames
////                collectionViewPast?.reloadData()
//            } else {
//                
////                 viiewPast?.isHidden = true
////                collectioDataSourcePast?.items = []
////                collectionViewPast?.reloadData()
//            }
            
            
            // unhide ScrollView
           // scrollViewMyGames?.isHidden = false
          
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.01 , execute: {
              //  self.rearrangeScreentoRTL()
            })


            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func setupUIForGuest() {
//        scrollViewMyGames?.isHidden = false
//        viewCreatedPlaceHolder?.isHidden = false
//        viewUpcomingPlaceHolder?.isHidden = false
//        viiewPast?.isHidden = true
//        btnCreatedViewAll?.isHidden = true
//        self.lblCreated?.isHidden = true
//        self.scrollViewMyGames?.endHeaderRefreshing()
    }

}

extension GameDetailPlayerViewController : CustomPopUpViewControllerDelegate {
    
    // MARK: ----------------- Game Type function block---------------------
    
    func disableBrodcastView() {
//        btnAnnoucement.isEnabled = false
//        btnGroupChat.isEnabled = false
//    
//        (btnAnnoucement.superview?.viewWithTag(131) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.6) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1) ,forState: .normal)
//        (btnGroupChat.superview?.viewWithTag(132) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.6) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1)  ,forState: .normal)
//
//        (btnAnnoucement.superview?.viewWithTag(134) as? UILabel)?.textColor = #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
//        (btnGroupChat.superview?.viewWithTag(135) as? UILabel)?.textColor = #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        
        stackViewAnnouncementAndGroupChat.isHidden = true
        stackAnnounmentHieghtConstraint?.constant = 0
        stackViewAnnounmentBottomConstraint?.constant = 0
          // viewDesc.isHidden = true
//            viewDescPlayer?.isHidden = true
//            viewDescHeightConstraint?.constant = 0
//            viewDescTopConstraint?.constant = 0
        
    }
    
    func enableBrodcastView() {
        stackViewAnnouncementAndGroupChat.isHidden = false
      //  viewDesc.isHidden = true
//        viewDescPlayer?.isHidden = false
//        viewDescHeightConstraint?.constant = 33
//        viewDescTopConstraint?.constant = 16
//        btnAnnoucement.isEnabled = true
//        btnAnnoucement.isEnabled = true
//        
//        (btnAnnoucement.superview?.viewWithTag(131) as? UIButton)?.isEnabled = true
//        (btnAnnoucement.superview?.viewWithTag(132) as? UIButton)?.isEnabled = true
//        
//        (btnAnnoucement.superview?.viewWithTag(131) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
//        (btnAnnoucement.superview?.viewWithTag(132) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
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
            receiptBtn.isHidden = false
        }else{
            receiptBtn.isHidden = true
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
                viewWithdraw?.isHidden = true
            }else{
                viewWithdraw.isHidden = false
            }
        }
        
        if gameDetailModel?.data?.isPartOf == false && !isStcPayGame{
    
            viewWithdraw?.isHidden = true
            
            if !isCreator {
                
                disableBrodcastView()
            }
            
        }
        
        
        if isStcPayGame && !(^gameDetailModel?.data?.isPartOf) && !isCreator{
            
            viewWithdraw?.isHidden = true
            viewPayOnline.isHidden = false
            
        }
        
        if isStcPayGame && ^gameDetailModel?.data?.isPartOf && !isCreator{
            
            viewWithdraw?.isHidden = false
            viewPayOnline?.isHidden = true
        }

        if gameDetailModel?.data?.isStandBy ?? false{
            viewWithdraw?.isHidden = false
        }
        
        self.view.layoutIfNeeded()
    }
    
    /// requested games -  jeh bnda ne request bheji te oh pending
    func requestedGame(model : GameDetailData) {
        if captainVSCaptain == true && isCreator == false{
            viewCaptainVSCaptainTeam.isHidden = false
            viewNoData?.isHidden = true
        }
        disableBrodcastView()
        viewCancelRequest.isHidden = false
    }
    
    /// request games - jeh bnda nu invite aya te oh pending h
    func requestGame(model : GameDetailData) {
        if captainVSCaptain == true && isCreator == false{
            viewCaptainVSCaptainTeam.isHidden = false
            viewNoData?.isHidden = true
        }
        
        disableBrodcastView()
        viewInviteAcceptReject.isHidden = isStcPayGame
        viewOnlineGameInviteAcceptReject.isHidden = !isStcPayGame
        
    }
    
    
    /// played games
    func playedGame(model: GameDetailData) {
        if captainVSCaptain != true{
            
            switch UIDevice().type {
            case .iPhone14Plus,.iPhone15Plus,.iPhone11ProMax,.iPhone12ProMax,.iPhone13ProMax,.iPhone14ProMax,.iPhone15ProMax: viewGameDetailTopHeightConstraint.constant = viewGameDetailTopHeightConstraint.constant + 70
                default:
                break
            }
            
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
        
        viewFieldRating.isHidden = !(^gameDetailModel?.data?.isField)
        tableViewJoinedPositions.isHidden = true
        containerViewOrganizerViewSegmentController.isHidden = true
     
        viewNoData?.isHidden = true
        viewBottomActionsParent.isHidden = true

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
                        viewNoData?.isHidden = false
                        labelNoResult.text = "tryout.playerHidden".localized
                        
                    }else{
                        tableViewJoinedPositions.isHidden = false
                        viewPlayedGameActionsTypes.isHidden = true
                        stackViewPlayed.isHidden = true
                        viewNoData?.isHidden = true
                    }
                }else{
                    tableViewJoinedPositions.isHidden = true
                    viewPlayedGameActionsTypes.isHidden = true
                    stackViewPlayed.isHidden = true
                    viewNoData?.isHidden = false
                    labelNoResult?.text = "No Results Found".localized
                    
                }
            }
            }
        }else{
            viewPlayedGameActionsTypes.isHidden = false
            stackViewPlayed.isHidden = false
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            self.scrollViewBottomConstraint?.constant = 0
        }
        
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
            
            //        viewCaptainVSCaptainTeam.isHidden = false
            //        viewCaptainVSCaptainBottomAction.isHidden = false
            
            viewNoShow.isHidden = !isCreator
            viewRateOrganizer.isHidden = isCreator
            viewPaymentSummary.isHidden = !(^model.isStcPay && ^model.isPartOf)
            viewSelectionSegmentsPlayedOrganizer.isHidden = !isCreator
            
            viewDeclaredManOfTheMatchPlayer.isHidden = model.manOfTheMatch == nil
            imageViewManOfTheMatchSideIcon.isHidden = model.manOfTheMatch != nil
            
            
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
                viewCaptainVSCaptainBottomAction.isHidden = false
                viewNoData?.isHidden = true
            }else{
                
                if (^gameDetailModel?.data?.settings?.autoJoin){
                    
                    btnSendGameRequest.setTitle(^gameDetailModel?.data?.tryOut ? "Join Tryout".localized : "Join Game".localized, for: .normal)
                    viewAutoJoinNoNeedRequest.isHidden = false
                    
                }else{
                    
                    viewSendRequest.isHidden = UserSingleton.isClubAccount//false
                    
                    if UserSingleton.isClubAccount{
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            self.scrollViewBottomConstraint?.constant = 0
                        }
                    }
                    
                    
                }
            }
           
            
        }
        self.view.layoutIfNeeded()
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
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType?.rawValue.toString, isCreator: isCreator, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.gameDetailModel = response
                if self?.gameDetailModel?.data?.tryOut == true{
                    self?.titleText = "Tryout Detail".localized//"Tryout details".localized
                }
                self?.labelHeaderTitle?.text = self?.titleText.localized
//                let vc = StoryboardScene.Games.recieptViewController.instantiate()
//                vc.gameData = self?.gameDetailModel?.data
//                vc.isFromDetail = true
//                vc.modalPresentationStyle = .overCurrentContext
//                self?.present(vc, animated: true, completion: nil)
                
//                if ^self?.isUpdationCountNeeded {
//                    self?.btnJoinedCount.setTitle (^response.data?.joined?.toString,for: .normal)
//                    self?.btnRequestCount.setTitle(^response.data?.requests?.toString, for: .normal)
//                    self?.btnInviteCount.setTitle (^response.data?.invites?.toString,  for: .normal)
//                    self?.btnStandbyCount.setTitle (^response.data?.standByPlayer?.count.toString,  for: .normal)
//                    self?.btnPendingPayments.setTitle (^response.data?.pendingPaymentCount?.toString,  for: .normal)
//                    self?.delegate?.updateGameListModel(gameIdFromDiscoverGame: self?.gameIdFromDiscoverGame)
                    
//                } else if ^self?.shouldRefreshTeam {
//                    self?.gameDetailModel?.data?.teamOne = response.data?.teamOne
//                    self?.gameDetailModel?.data?.teamTwo = response.data?.teamTwo
//                    self?.gameDetailModel?.data?.teamSetup = ^response.data?.teamSetup
//                }

                if self?.gameDetailModel?.data?.settings?.gender == "mixed"{
                    if self?.gameDetailModel?.data?.premium == false{
                        self?.imgViewGenderIcons?.image = UIImage(named: "mixGenderIcon")
                    }else{
                        self?.imgViewGenderIcons?.image = UIImage(named: "mixGenderIconPremuim")
                    }
                    self?.lblGenderTxtt?.text = "mixed".localized
                }else if self?.gameDetailModel?.data?.settings?.gender == "male"{
                    if self?.gameDetailModel?.data?.premium == false{
                        self?.imgViewGenderIcons?.image = UIImage(named: "maleGenderIcon")
                    }else{
                        self?.imgViewGenderIcons?.image = UIImage(named: "maleGenderIconPremium")
                    }
                    self?.lblGenderTxtt?.text = "Male".localized
                }else{
                    if self?.gameDetailModel?.data?.premium == false{
                        self?.imgViewGenderIcons?.image = UIImage(named: "FemaleGenderIcon")
                    }else{
                        self?.imgViewGenderIcons?.image = UIImage(named: "FemaleGenderIconPremium")
                    }
                    self?.lblGenderTxtt?.text = "Female".localized
                }
                
                if self?.gameDetailModel?.data?.captainVsCaptain == true{
                   // self?.viewHeaderTopConstraint.constant = 20
                }else{
                  //  self?.viewHeaderTopConstraint.constant = 20
                }
                
                if self?.isFromNotification ?? false{
                    self?.isFromNotification = false
                    self?.moveToJoinedList()
                }
                
                if (self?.isFromOpenInvite ?? false){
                    
                    self?.actionInvitePeople(UIButton())
                    
                }
                
                if self?.voteScreenRedirection == true{
                    self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: true)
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
          //              self?.pushVC(vc)
                    }
                    else{
                        self?.openVoteForManOfTheMatch(isNeedRedirectionAnimation: true)
//                        if (^self?.subViewVoteForManOfTheMatch.isHidden){
//                            self?.openVoteForManOfTheMatch()
//                            self?.openManOfTheMatch(UIButton())
//                            
//                        }else{
//                            
//                            self?.voteForManOfTheMatch(UIButton())
//
//                        }
                        
                    }
                    
                   
                }
                
                
                
                
                
                
                Analytics.logEvent(^response.data?.tryOut ? "open_tryout_page" : "open_game_detail_page", parameters: nil)

                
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
                    self.popVC()
                })
                self.declineDelegate?.gameDeclined()
                self.popVC()
            }
        } else {
            self.declineDelegate?.gameDeclined()
            self.popVC()
        }
    }
    
    func autoJoin(){
        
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
                
                let isSendRequest = !(^self?.btnSendGameRequest.isHidden)
                
                if isSendRequest{
                    
                    self?.actionSendGameRequest(UIButton())
                    
                }else {
                    
                    self?.actionGameJoinOrDecline((self?.btnAcceptedRequest)!)
                    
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

extension GameDetailPlayerViewController:PhoneVerificationPopupDelegate, OTPVerificationPopupDelegate{
    
    func otpVerifiedForEmail(email: String) {
        
    }
   
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool,isSTC:Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    func otpVerified(countryCode:String,phoneNum:String){
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
    }
}

extension GameDetailPlayerViewController:ProfilePicPopupDelegate{
    
    func popParent() {
        self.popVC()
    }
}


extension GameDetailPlayerViewController:UITextViewDelegate{
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
           
           if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
               
               _ = appDelegate.application(UIApplication.shared, open: URL, options: [:])
               
               return false
               
           }
           
           return true
           
       }
    
}

extension GameDetailPlayerViewController:OnlinePaymentViewControllerDelegate{
 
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

extension GameDetailPlayerViewController:TeamStatusDelegate{
    
    func teamStatusContollerClosed() {
        
        self.apiGetGameDetail(gameId: ^gameId, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false")
    }
    
}

//MARK: Table View Delegates
extension GameDetailPlayerViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if (tableView == tableViewReviews){
            
            let cell = tableView.dequeueReusableCell(withIdentifier: ReviewsTableViewCell.className) as? ReviewsTableViewCell
            cell?.configureCell(data: self.reviews[indexPath.row])
            cell?.selectionStyle = .none
            return cell!
            
        }else{
            
            let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.joinedPlayerTableViewCell.rawValue) as? JoinedPlayerTableViewCell
            let player = gameDetailModel?.data?.joinedPositionNew?[indexPath.row].playerId
            cell?.item2 = player
            cell?.lblPlayerName?.text = ^player?.fullName //^player?.userName?.usernameFormat
            cell?.selectionStyle = .none
            return cell!
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if (tableView == tableViewReviews){
            
            return self.reviews.count
            
        }else{
            
            return ^gameDetailModel?.data?.joinedPositionNew?.count
            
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
    
    
}

extension GameDetailPlayerViewController{
    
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
extension GameDetailPlayerViewController: SJSegmentedViewControllerDelegate {
    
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

extension GameDetailPlayerViewController:UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if  scrollView == scrollViewDetails {
            print("scrollview content y",scrollView.contentOffset.y)
         //   print("topButtonView content y",self.topButtonView.frame.origin.y)
         //   print("bannerView content y",self.bannerView.frame.origin.y)
            if scrollView.contentOffset.y > -5 {
                viewHeaderInner?.alpha = 1
            }else{
                viewHeaderInner?.alpha = 0
            }
            
            if scrollView.contentOffset.y > 310 {
                //teamStatusVC?.invitesResultVC?.tblViewTeamStatusInvitesResults.isScrollEnabled = true
               // scrollViewDetails?.isScrollEnabled = false
                
            }else{
              //  teamStatusVC?.invitesResultVC?.tblViewTeamStatusInvitesResults.isScrollEnabled = false
              //  scrollViewDetails?.isScrollEnabled = true
              //  teamStatusVC?.invitesResultVC?.tblViewTeamStatusInvitesResults.isScrollEnabled = false
            }
        }
    }
}

public extension UIViewController {

    func popAndDismissAllControllers(animated: Bool, completion: (() -> Void)? = nil) {
        if let presentedController = navigationController?.presentedViewController {
            presentedController.dismiss(animated: animated) {
                self.dismissPresentedControllersRecursively(controller: presentedController, animated: animated, completion: {
                    self.navigationController?.popToRootViewController(animated: animated)
                    self.dismiss(animated: animated, completion: completion)
                })
            }
        } else {
            self.navigationController?.popToRootViewController(animated: animated)
            self.dismiss(animated: animated, completion: completion)
        }
    }
    
    private func dismissPresentedControllersRecursively(controller: UIViewController, animated: Bool, completion: @escaping () -> Void) {
        if let presentedController = controller.presentedViewController {
            presentedController.dismiss(animated: animated) {
                self.dismissPresentedControllersRecursively(controller: presentedController, animated: animated, completion: completion)
            }
        } else {
            completion()
        }
    }
}
