//
//  GameDetailViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.

import UIKit
import EZSwiftExtensions
import SDWebImage
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import FirebaseAnalytics

protocol GameDetailViewControllerDelegate: class {
    func updateGameListModel(gameIdFromDiscoverGame : String?)
}

protocol GameDeclinedProtocol:class{
    func gameDeclined()
}


class GameDetailViewController: BaseViewController , fieldDetailViewControllerDelegate , UIGestureRecognizerDelegate , AnouncementViewControllerDelegate, InvitationRejectPopupDelegate {
    
    @IBOutlet weak var pinIcon: UIImageView!
    @IBOutlet weak var grintafyPlusLogo: UIImageView!
    @IBOutlet weak var widthConstaintDiscountLabel: NSLayoutConstraint!
    @IBOutlet weak var viewDiscountLabel: UIView!
    @IBOutlet weak var viewStandByPlayers: UIView!
    @IBOutlet weak var viewJoinedPlayer: UIView!
    @IBOutlet weak var viewChatGroup: UIView!
    @IBOutlet weak var lblYearOfBirth: UILabel!
    
    @IBOutlet weak var stackViewEmpty: UIStackView!
    @IBOutlet weak var stackViewAgeGroup: UIStackView!
    @IBOutlet weak var stackViewYear: UIStackView!
    @IBOutlet weak var lblYear: UILabel!
    @IBOutlet weak var btnCalendar: UIButton!
    @IBOutlet weak var lblPendingPaymentTitle: UILabel!
    @IBOutlet weak var btnPendingPayments: UIButton!
    @IBOutlet weak var viewPendingPayments: UIView!
    @IBOutlet weak var imageViewChatSupport: UIImageView!
    @IBOutlet weak var imageViewReceipt: UIImageView!
    @IBOutlet weak var lblGamePaymentType: LabelTitleGreen!

    @IBOutlet weak var stackViewPayment: UIStackView!
    @IBOutlet weak var viewRecieptHeader: UIView!
    
    @IBOutlet weak var viewStandBy: UIView!
    @IBOutlet weak var btnGrintaChatSupport: UIView!
    @IBOutlet weak var btnPlayerRequestJoin: IphoneXUIButtons!
    @IBOutlet weak var stackViewWithdraw: UIStackView!
    @IBOutlet weak var stcPayIcon: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    //MARK: - IBOutlets
    
    @IBOutlet weak var imageViewForwardArrow: UIImageView!
    @IBOutlet var stackViewBroadcastChatTeamSorting: UIStackView!
    @IBOutlet var tableViewJoinedPlayers: UITableViewWithReloadCompletion!
    @IBOutlet var tableViewStandbyPlayers: UITableViewWithReloadCompletion!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblPriceAndDistance: UILabel!
    @IBOutlet weak var lblDateTime: UILabel!
    @IBOutlet weak var lblAgeGroup : UILabel!
    @IBOutlet weak var lblGameType : UILabel!
    @IBOutlet weak var lblFieldType: UILabel!
    @IBOutlet weak var imageViewOwnerPic: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblGameOwnerType: UILabel!
    @IBOutlet weak var lblGameOwnerTypeName: UILabel!
    @IBOutlet weak var lblGamePosition: UILabel!
    @IBOutlet weak var textViewGameDesc: UITextView!
    @IBOutlet weak var lblJoinedPlayerCount: UILabel!
    @IBOutlet weak var lblStandbyPlayer: UILabel!
    @IBOutlet weak var imageViewFieldLocation: UIImageView!
    @IBOutlet weak var btnCallOwner: UIButton!
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var lblFieldAddress: UILabel!
    @IBOutlet var imgGameProperties: [UIButton]!
    @IBOutlet weak var btnMsgToOwner: UIButton!
    @IBOutlet weak var btnJoinedCount : UIButton!
    @IBOutlet weak var btnRequestCount: UIButton!
    @IBOutlet weak var btnInviteCount : UIButton!
    @IBOutlet weak var btnStandbyCount : UIButton!
    @IBOutlet weak var btnShare : UIButton?
    @IBOutlet weak var subViewAllCounts : UIView!
    @IBOutlet weak var subViewStandByPlayer : UIView!
    @IBOutlet weak var btnSendGameRequest: UIButton!
    @IBOutlet weak var btnViewFieldDetail: UIButton!
    @IBOutlet weak var btnEditGame: UIButton!
    @IBOutlet weak var btnViewJoinedPosition: UIButton!
    @IBOutlet var btnTeamSorting: UIButton!
    @IBOutlet var btnChatGroup: UIButton!
    @IBOutlet var btnBrodcasts: UIButton!
    @IBOutlet var lcJoinedPlayerTableHeight: NSLayoutConstraint!
    @IBOutlet var lcStandbyPlayerTableHeight: NSLayoutConstraint!
    @IBOutlet var stackJoinOrDecline: UIStackView!
    @IBOutlet var btnInvitePeople: UIButton!
    @IBOutlet var btnCancelRequest: UIButton!
    @IBOutlet var btnWithdraw: UIButton!
    @IBOutlet var btnJoinGame: UIButton!
    @IBOutlet var subViewOrganizer: UIView!
    @IBOutlet var imgGliveBanner: UIImageView!
    @IBOutlet var btnCity: UIButton!
    @IBOutlet var lblPlayers: UILabel?
    @IBOutlet weak var btnListGrid: UIButton!
    @IBOutlet weak var lblJoined: UILabel!
    @IBOutlet weak var lblRequested: UILabel!
    @IBOutlet weak var lblInvited: UILabel!
    @IBOutlet weak var lblStandby: UILabel!
    @IBOutlet var vwTopDetailsBg: UIView!
    @IBOutlet weak var btnBroadcasts: UIButton!
    @IBOutlet weak var btnChatGrp: UIButton!
    @IBOutlet weak var btnTeamSort: UIButton!
    @IBOutlet weak var lblBroadcas: UILabel!
    @IBOutlet weak var lblChatGrp: UILabel!
    @IBOutlet weak var lblTeamSort: UILabel!
    @IBOutlet weak var btnViewDirx: UIButton!
    @IBOutlet weak var vwFootballFieldDesc: UIView!
    @IBOutlet weak var vwDescHeading: UIView!
    @IBOutlet weak var vwFieldDetailBg: UIView!
    
    //MARK: - GameDetail Model
    
    var gameDetailModel : GameDetailModel?{
        didSet{
                        
            if (^gameDetailModel?.data?.premium){
                btnInvitePeople?.setGrintafyPlusColor()
                btnJoinGame?.setGrintafyPlusColor()
                btnSendGameRequest?.setGrintafyPlusColor()
                btnPlayerRequestJoin?.setGrintafyPlusColor()
                btnMsgToOwner?.borderWidth = 1
                btnMsgToOwner?.borderColor = UIColor.colorGrintafyPlusYellow
                btnMsgToOwner?.tintColor = UIColor.colorGrintafyPlusYellow
                btnMsgToOwner?.backgroundColor = UIColor.colorChatBackgroundColor
                
                if ^btnPlayerRequestJoin?.isHidden{
                    btnWithdraw?.setGrintafyPlusColor()
                }else{
                    var color = #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
                    btnWithdraw?.backgroundColor = color
                    btnWithdraw?.setTitleColor(UIColor.white, for: .normal)
                }
                
            }else{
                
                if ^btnPlayerRequestJoin?.isHidden || btnPlayerRequestJoin == nil{
                    btnWithdraw?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
                }else{
                    var color = #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
                    btnWithdraw?.setBackgroundColor(color, forState: .normal)
                    btnWithdraw?.setTitleColor(UIColor.white, for: .normal)
                }
                
            }
            
            
            
            (viewDiscountLabel?.subviews.last as? UILabel)?.text = "Discount".localized
            if let imgBar = (viewDiscountLabel?.subviews.first as? UIImageView){
                if L102Language.isRTL{
                    imgBar.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                } else {
                    imgBar.transform = CGAffineTransform.init(scaleX: 1, y: 1)
                }
            }
            viewDiscountLabel?.isHidden = (gameDetailModel?.data?.promo ?? false) == false
            
            ez.runThisAfterDelay(seconds: 0.1) {
                self.widthConstaintDiscountLabel?.constant = self.viewDiscountLabel.frame.size.width
            }
            
            self.isCreator = ^gameDetailModel?.data?.isCreator
            lblTitle?.text = ^gameDetailModel?.data?.tryOut ? "Tryout details".localized : "Game details".localized
            paymentDisplayData()
            
            if !isJoinConditionRequired(){
                
                if ^ez.topMostVC?.navigationController?.viewControllers.first?.isKind(of: VideoPostPopUpViewController.self){
                    
                    ez.topMostVC?.dismiss(animated: false, completion: { [weak self] in
                        
                        let isSendRequest = !(^self?.btnSendGameRequest.isHidden)
                        
                        if isSendRequest{
                            
                            self?.actionSendGameRequest(UIButton())
                            
                        }else{
                        
                            self?.actionGameJoinOrDecline((self?.btnJoinGame)!)
                            
                        }
                        
                        
                    })
                    
                }
                
            }
            
            pinIcon?.isHidden = ^gameDetailModel?.data?.pinned == false
            
//            if (^gameDetailModel?.data?.tryOut){
//                grintafyPlusLogo?.isHidden = false
//            }else{
                grintafyPlusLogo?.isHidden = ^gameDetailModel?.data?.premium == false
//            }
//            vc.totalVideoPosted = /gameDetailModel?.data?.videoFeed
        }
    }
    var gameSectionType : GameSectionType?
    var playerPositionListDataSource : TableViewDataSource?
    var arrDataSource : [LanguageHandlerString?]?
    var arrDataSourceJoinedPosition : [JoinedPosition]?
    
    var isCreator = false // only for flow not used this paramter for foward screen check
    
    var collectionDataSource : CollectionViewDataSource?
    var collectionDataSourceStandBy : CollectionViewDataSource?
    
    var arrProfileBubble = [JoinedPosition]()
    var arrStandByPlayer = [JoinedPosition]()
    var gameIdFromDiscoverGame : String?
    
    weak var delegate : GameDetailViewControllerDelegate?
    weak var declineDelegate:GameDeclinedProtocol?
    
    var isWithDrawSpecial = false // this is used when user first click on send Request Button - > change that title to 'WithDraw' -> api hit to show with draw game popUp
    
    var isGroundID : String?
    var isFromUpComingBooking = false
    var isUpdationCountNeeded = false
    var isStandByPlayer : Bool?
    var isFromDiscover = false
    var isOpenVoting = false
    var shouldOpenTeamSorting = false
    var shouldRefreshTeam = false
    var shouldShowTeamFormation = false
    var shouldHitAutoShuffle = false
    var gradientLayer: CAGradientLayer?
    var kCellHeight: CGFloat = 54.0
    var estimateHeaderHeight: CGFloat {
        //Don't show header size if count == 0 or list view enabled.
        let inThisCaseWeWontShowHeader = (isListViewEnabled || gameDetailModel?.data?.joinedPosition?.count == 0)
        return inThisCaseWeWontShowHeader ? 0.0 : ^gameDetailModel?.data?.tryOut ? 360 : 600
    }
    
    var isFromNotification = false
    var isRequest = false
    let vc = StoryboardScene.LoginAndSignup.videoCheckPopup.instantiate()
    
    var estimateHeaderHeightStandby: CGFloat {
        return 0;
        
        //Don't show header size if count == 0 or list view enabled.
        //        let inThisCaseWeWontShowHeader = (isListViewEnabledForStandBy || gameDetailModel?.data?.standByPlayer?.count == 0)
        //        return inThisCaseWeWontShowHeader ? 0.0 : 600
    }
    
    var isListViewEnabled: Bool = false {
        didSet {
            UIView.animate(withDuration: 0.5, delay: 0,
                           options: UIView.AnimationOptions.curveEaseInOut,
                           animations: { [weak self] in
                            self?.tableViewJoinedPlayers.reloadData()
                            let tableHeight = CGFloat(^self?.arrDataSourceJoinedPosition?.count) * ^self?.kCellHeight
                            self?.lcJoinedPlayerTableHeight?.constant = ^self?.isListViewEnabled ? CGFloat(tableHeight) :  ^self?.estimateHeaderHeight
                }, completion: nil)
        }
    }
    
    var isListViewEnabledForStandBy: Bool = false {
        didSet {
            UIView.animate(withDuration: 0.5, delay: 0,
                           options: UIView.AnimationOptions.curveEaseInOut,
                           animations: { [weak self] in
                            self?.tableViewStandbyPlayers.reloadData()
                            let tableHeight = CGFloat(^self?.arrStandByPlayer.count) * ^self?.kCellHeight
                            self?.lcStandbyPlayerTableHeight?.constant = ^self?.isListViewEnabledForStandBy ? ^self?.estimateHeaderHeightStandby : CGFloat(tableHeight)
                }, completion: nil)
        }
    }
    var autoJoinRequestAlreadySent = false
    var isFromOpenInvite = false
    let disposeBag = DisposeBag()
    
    private var isStcPayGame:Bool{
        return ^gameDetailModel?.data?.isStcPay
    }
    @IBOutlet weak var vwHeader: UIView!
    var isFirstTime = true
    
    func setUpTheme() {
        
//        viewDiscountLabel?.cornerSides = L102Language.isRTL ? [.topLeft,.bottomLeft] : [.topRight,.bottomRight]
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imageViewOwnerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //            imageViewFieldLocation.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        btnMsgToOwner?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1) //  setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1), forState: .normal)
        btnCallOwner.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1), forState: .normal)
        
        btnBroadcasts.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
        btnChatGrp.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
        btnTeamSort.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
        
        btnCallOwner.setImage(AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_call"):  #imageLiteral(resourceName: "ic_call"), for: .normal)
        btnMsgToOwner?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_org"):#imageLiteral(resourceName: "ic_chat_org") , for: .normal)
        
        btnBroadcasts.setImage(AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_broadcast_dark.png"):  #imageLiteral(resourceName: "ic_broadcasts.png"), for: .normal)
        btnChatGrp.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_org"):#imageLiteral(resourceName: "ic_chat_group.png") , for: .normal)
        btnTeamSort.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_tshirt"):#imageLiteral(resourceName: "ic_team_sorting") , for: .normal)
        
        
        btnJoinedCount.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.7568627451, green: 0.9019607843, blue: 0.6509803922, alpha: 1) , forState: .normal)
        btnRequestCount.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.8352941176, green: 0.8352941176, blue: 0.8352941176, alpha: 1) , forState: .normal)
        
        btnInviteCount.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : UIColor(hexString: "38FD3333") , forState: .normal)
        btnStandbyCount.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.7176470588, green: 0.7647058824, blue: 0.8823529412, alpha: 1) , forState: .normal)
        
        btnPendingPayments.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.7176470588, green: 0.7647058824, blue: 0.8823529412, alpha: 1) , forState: .normal)

        
        btnJoinedCount.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
        btnRequestCount.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.3843137255, green: 0.3843137255, blue: 0.3843137255, alpha: 1) , for: .normal)
   
        btnInviteCount.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.9921568627, green: 0.2, blue: 0.2, alpha: 1) , for: .normal)
        btnStandbyCount.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.3411764706, green: 0.4, blue: 0.5529411765, alpha: 1) , for: .normal)

        btnPendingPayments.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.3411764706, green: 0.4, blue: 0.5529411765, alpha: 1) , for: .normal)

        // 0.7568627451 0.9019607843 0.6509803922
        // 0.8352941176
        // 1 1 0.8235294118
        // 0.7176470588 0.7647058824 0.8823529412
        subViewStandByPlayer.backgroundColor = AppMode.isDarkMode ? .clear : .white
        
        btnCity.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), forState: .normal)
        btnViewDirx.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        
        btnCancelRequest.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        if (^gameDetailModel?.data?.premium){
            if btnPlayerRequestJoin.isHidden{
                btnWithdraw?.setGrintafyPlusColor()
            }
            btnInvitePeople.setGrintafyPlusColor()
            btnSendGameRequest.setGrintafyPlusColor()
            btnJoinGame.setGrintafyPlusColor()
            btnSendGameRequest.setTitleColor(UIColor.black, for: .normal)
            btnJoinGame.setTitleColor(UIColor.black, for: .normal)
            btnPlayerRequestJoin.setGrintafyPlusColor()
            btnPlayerRequestJoin.setTitleColor(UIColor.black, for: .normal)

        }else{
            btnWithdraw.backgroundColor = #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
            
//            btnWithdraw.setBackgroundColor(#colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1), forState: .normal)

            btnInvitePeople.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnSendGameRequest.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnJoinGame.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnPlayerRequestJoin.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)

        }
        btnCity.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)  , for: .normal)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.vwDetails }, to: (vwFootballFieldDesc.rx.backgroundColor))
            .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwTopDetailsBg.rx.backgroundColor))
            .bind({ $0.gameDetailsVwTopDetailsSubBg }, to: (subViewOrganizer.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblJoined.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblRequested.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblInvited.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPendingPaymentTitle.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblStandby.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTitle.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblYearOfBirth.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblDateTime.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAgeGroup.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblYear.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameType.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblFieldType.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPriceAndDistance.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameOwnerTypeName.rx.textColor))
            .disposed(by: self.disposeBag)
        
        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: (lblBroadcas.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblChatGrp.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblTeamSort.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblFieldName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblFieldAddress.rx.textColor))
            .bind({ $0.myGamesGameRequestTextColor }, to: (lblStandbyPlayer.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (vwFieldDetailBg.rx.backgroundColor))
            .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwDescHeading.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        
        lblGameOwnerTypeName.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    //MARK: - ViewController Lifecycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
               
        grintafyPlusLogo.addTapGesture { [weak self] _  in
                        
            EventsManager.logEvent(withNameString: ^self?.gameDetailModel?.data?.tryOut ? "tryout_details_g_plus" : "game_details_g_plus", infoDictionary: nil)
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ^self?.gameDetailModel?.data?.tryOut ? ENUM_GRINTAFY_PLUS_ALERT_TYPE.premium_tryout : ENUM_GRINTAFY_PLUS_ALERT_TYPE.premium_game
            ez.topMostVC?.present(vc, animated: false)
            
        }
        
        initialSetUp()

        setUpTheme()
        
        EventsManager.logEvent(withNameString: "GameDetailsOpened", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        
        
        btnListGrid.isHidden = ^self.gameDetailModel?.data?.joinedCount > 300
        
        addGradient()
//        self.addBottomView()
        btnShare?.isHidden = ^gameDetailModel?.data?.completed
        
        // Do any additional setup after loading the view.
        if L102Language.isRTL {
            
            textViewGameDesc.textAlignment = .right
            lblGameTitle.textAlignment = .center
            lblFieldName.textAlignment = .right
            lblFieldAddress.textAlignment = .right
            lblGameOwnerType.textAlignment = .right
            imageViewForwardArrow.transform = imageViewForwardArrow.transform.rotated(by: CGFloat(Double.pi))
            
        } else {
            
            lblGameOwnerType.textAlignment = .left
            
            textViewGameDesc.textAlignment = .left
            lblGameTitle.textAlignment = .center
        }
        tableViewJoinedPlayers.isScrollEnabled = false
        
        if UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById {
            kCellHeight = 70.0
        }
        
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if ((ez.topMostVC?.isKind(of: ProfileViewController.self)) != nil) && self.gameDetailModel != nil && isFirstTime == false{
            
            return
        }
        //        if(isUpdationCountNeeded || shouldRefreshTeam) {
        self.apiGetGameDetail(gameId: /self.gameDetailModel?.data?._id, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false")
        //        }
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        var frame = self.imageViewFieldLocation?.frame ?? .zero
        frame.origin = .zero
        frame.size.width = Screen.WIDTH
        
        if ^gradientLayer?.frame.size.height != frame.size.height || ^gradientLayer?.frame.size.width != frame.size.width {
            gradientLayer?.frame = frame
        }
        isListViewEnabled = btnListGrid.isSelected
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        
        var frame = self.imageViewFieldLocation?.frame ?? .zero
        frame.origin = .zero
        frame.size.width = Screen.WIDTH
        
        if ^gradientLayer?.frame.size.height != frame.size.height || ^gradientLayer?.frame.size.width != frame.size.width {
            gradientLayer?.frame = frame
        }
    }
    
    @IBAction func didTapReciept(_ sender: UIButton) {
        
        let vc = StoryboardScene.Games.recieptViewController.instantiate()
        vc.modalPresentationStyle = .overCurrentContext
        vc.gameData = self.gameDetailModel?.data
        vc.isFromDetail = true
        self.present(vc, animated: true, completion: nil)
        
    }
    
    func paymentDisplayData(){
        
        stcPayIcon?.isHidden = false
        let gameType = ^gameDetailModel?.data?.tryOut ? "Tryout" : "Game"
        lblGamePaymentType?.text = getPaymentTypeText(paymentType: ^gameDetailModel?.data?.paymentType, isTryout: ^gameDetailModel?.data?.tryOut)
        stcPayIcon?.image = (!(^gameDetailModel?.data?.isStcPay) ? #imageLiteral(resourceName: "ic_cash_card-1") : #imageLiteral(resourceName: "ic_online_card-2"))
        stcPayIcon?.image = stcPayIcon.image?.withRenderingMode(.alwaysTemplate)
    }
    
    func addGradient() {
        
        gradientLayer = CAGradientLayer()
        var frame = self.imageViewFieldLocation?.frame ?? .zero
        frame.origin = .zero
        frame.size.width = Screen.WIDTH
        gradientLayer?.frame = frame
        gradientLayer?.colors = [AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:1).cgColor, AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:0.9).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:0.9).cgColor, AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:0).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:0).cgColor, AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:0.8).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:0.8).cgColor]
        gradientLayer?.locations = [0, 0.28, 0.5, 1]
        gradientLayer?.zPosition = 564
        imageViewFieldLocation?.layer.masksToBounds = true
        if let gradLayer = gradientLayer {
            self.imageViewFieldLocation?.layer.addSublayer(gradLayer)
        }
    }
    
    func refreshGameDetails() {
        self.apiGetGameDetail(gameId: ^self.gameDetailModel?.data?._id, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if (isFirstTime){
            
            tableViewJoinedPlayers.reloadDataWithCompletion { [weak self] in
                self?.tableViewStandbyPlayers.reloadDataWithCompletion { [weak self] in
                    let cellsHeight = (CGFloat(^self?.arrDataSourceJoinedPosition?.count) * CGFloat(^self?.kCellHeight))
                    let expectedTblHeight = ^self?.isListViewEnabled ? cellsHeight : ^self?.estimateHeaderHeight
                    self?.lcJoinedPlayerTableHeight?.constant = expectedTblHeight
                    let cellsHeightStandby = (CGFloat(^self?.arrStandByPlayer.count) * CGFloat(^self?.kCellHeight))
                    let expectedTblHeightStandBy = ^self?.isListViewEnabledForStandBy ? ^self?.estimateHeaderHeightStandby : cellsHeightStandby
                    self?.lcStandbyPlayerTableHeight?.constant = expectedTblHeightStandBy
                    self?.view.layoutIfNeeded()
                }
            }
            
            isFirstTime = false
        }
            
        if shouldOpenTeamSorting {
            shouldOpenTeamSorting = false
            teamSortingAction(btnTeamSorting)
        }
            
            
    }
    
    
    override func updateViewConstraints() {
        super.updateViewConstraints()
    }
    
    //MARK: - Custom Method
    func initialSetUp () {
        
        if (^gameDetailModel?.data?.tryOut){
            
            viewChatGroup.isUserInteractionEnabled = ^gameDetailModel?.data?.settings?.chatWithSupport == false
            viewChatGroup.alpha = ^gameDetailModel?.data?.settings?.chatWithSupport == false || ^gameDetailModel?.data?.isPartOf == false ? 1.0 : 0.5
            
            viewJoinedPlayer.isHidden = ^gameDetailModel?.data?.settings?.showPlayers == false && isCreator == false
            viewStandByPlayers.isHidden = ^gameDetailModel?.data?.settings?.showPlayers == false && isCreator == false
            
        }
        
        stackViewYear.isHidden = true
        stackViewEmpty.isHidden = true
        imageViewReceipt?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_receipt") : #imageLiteral(resourceName: "ic_receipt_light")
        imageViewChatSupport?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_support") : #imageLiteral(resourceName: "ic_support")
        
        stackViewPayment.isHidden = false
        
        stcPayIcon.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblGamePaymentType.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        textViewGameDesc.delegate = self
        
        viewStandBy.isHidden = ^gameDetailModel?.data?.isStcPay
        viewPendingPayments.isHidden = !(^gameDetailModel?.data?.isStcPay)
        
        
        btnGrintaChatSupport.isHidden = !(^gameDetailModel?.data?.isStcPay && ^gameDetailModel?.data?.isPartOf)
        
        viewRecieptHeader.isHidden = btnGrintaChatSupport.isHidden
        
        if (L102Language.isRTL && ^gameDetailModel?.data?.tryOut){
            lblChatGrp.text = "قروب التجربة"
        }
        
        lblTitle.text = ^gameDetailModel?.data?.tryOut ? "Tryout details".localized : "Game details".localized
        
        if isStcPayGame{
            
            btnJoinGame.setTitle("Pay Online".localized, for: .normal)
//            btnJoinGame.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_online_card") : #imageLiteral(resourceName: "ic_online_card_black"), for: .normal)
            
            btnPlayerRequestJoin.setTitle("Pay Online".localized, for: .normal)
//            btnPlayerRequestJoin.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_online_card") : #imageLiteral(resourceName: "ic_online_card_black"), for: .normal)
            
//            stcPayIcon.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_online_card") : #imageLiteral(resourceName: "ic_online_card_black")
            
            btnPlayerRequestJoin.isHidden = ^gameDetailModel?.data?.isPartOf
//            var color = btnPlayerRequestJoin.isHidden ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
//            btnWithdraw.backgroundColor = color
            
        }
        
//        imgGliveBanner.isHidden = !GLiveConstants.isGliveEnabled
//        stcPayIcon.isHidden = !(/gameDetailModel?.data?.isStcPay)
        
        btnInvitePeople.isHidden = true
        stackJoinOrDecline.isHidden = true
        btnCancelRequest.isHidden = true
        stackViewWithdraw.isHidden = true
        subViewAllCounts.isHidden = true
        btnSendGameRequest.isHidden = true
        self.btnEditGame.isHidden = true
        
        let nib = UINib(nibName: CellIdentifiers.grintaCardHeaderView.rawValue, bundle: nil)
        tableViewJoinedPlayers?.register(nib, forHeaderFooterViewReuseIdentifier: CellIdentifiers.grintaCardHeaderView.rawValue)
        
        isStandByPlayer = ^self.gameDetailModel?.data?.isStandBy
        
        
        
        //setupReadMoreTextView()
        guard let model = gameDetailModel?.data else {return}
        
        //        if model.membersChanged && !model.completed{
        //
        //            let isCreator: Bool = /UserSingleton.shared.loggedInUser?.data?._id == /gameDetailModel?.data?.createdById
        //
        //            if isCreator &&  /gameDetailModel?.data?.joined != 0{
        //
        //                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: {
        //                    UtilityFunctions.showWithOk(alert: "alertTitle.alert".localized, message: "sorting.memberChanged".localized, buttonTitle: "alertTitle.ok".localized, buttonOk: {
        //                        self.shouldHitAutoShuffle = true
        //                        self.teamSortingAction(self as Any)
        //                    })
        //                })
        //            }
        //        }
        
        imageViewOwnerPic.addTapGesture {[weak self] (gesture) in
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            vc.otherUserId = ^self?.gameDetailModel?.data?.createdById
            
            self?.pushVC(vc)
            
        }
        
        arrStandByPlayer = model.standByPlayer ?? []
        arrDataSource = model.position
        setCommonGameDetailData()
        setStandByPlayerView()
        subViewStandByPlayer.isHidden = arrStandByPlayer.count == 0
        
        if isStandByPlayer == true {
            
            btnWithdraw.setTitle("btnTitle.WithDrawFromStandBy".localized, for: .normal)
            
        }else{
            
        }
        
        if (gameSectionType == nil){
            gameSectionType = self.getGameType(keyType:^gameDetailModel?.data?.keyType)
        }
        
        if (^gameDetailModel?.data?.settings?.autoJoin && ^gameDetailModel?.data?.isPartOf){
            
            gameSectionType = .Upcoming
            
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
        
        
        //Is Open Voting From Push that is not saved on DB
        if isOpenVoting == true {
            openSelectManOfMatch()
        }
        
        guard let lat = model.location?[1] , let long = model.location?[0] else {return}
        
        btnCity.isHidden = true
        
        Utility.shared.calculateAddress(lat: lat, long: long) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
            
            if !(city?.isEmpty ?? true) {
                
                self?.btnCity.setTitle(city, for: .normal)
                self?.btnCity.isHidden = false
                
            }
            
        }
        
    }
    
    @IBAction func didTapChatSupport(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        self.initiateGrintaChat(^gameDetailModel?.data?.supportId?._id, ^gameDetailModel?.data?.supportId?.fullName, ^gameDetailModel?.data?.supportId?.profilePicURL?.original, gameId: gameDetailModel?.data, askedForSupport: gameDetailModel?.data?.askedSupport)
        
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
        
        btnMsgToOwner?.isHidden = true
        
        subViewAllCounts.isHidden = false
        btnJoinedCount.setTitle (model.joined?.toString,   for: .normal)
        btnRequestCount.setTitle(model.requests?.toString, for: .normal)
        btnInviteCount.setTitle (model.invites?.toString,  for: .normal)
        btnStandbyCount.setTitle (^model.standByPlayer?.count.toString,  for: .normal)
        btnPendingPayments.setTitle(^model.pendingPaymentCount?.toString,  for: .normal)

        guard let lat = model.location?[1] , let long = model.location?[0] else {return}
        plotMapsScreenshot(latitude: lat, longitude: long)
        
        btnInvitePeople.isHidden = false
        subViewOrganizer.isHidden = true
        btnInvitePeople.isHidden = false
        
        self.btnEditGame.isHidden = false
    }
    
    //MARK: - Setup properties
    func setupProperties(matchType : LanguageHandlerString? , fieldType  : LanguageHandlerString?) {
        
        guard let matchType = matchType?.en else {return}
        guard let fieldType = fieldType?.en else {return}
        
        if(matchType.contains("Friendly")) {
            
            imgGameProperties[1].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_match_type_dark") : #imageLiteral(resourceName: "ic_match_type"), for: .normal)
            
        }else if(matchType.contains("Competitive")) {
            
            imgGameProperties[1].setImage(AppMode.isDarkMode ?   #imageLiteral(resourceName: "ic_match_type_championship_dark") : #imageLiteral(resourceName: "ic_match_type_championship"), for: .normal)
            
        }else {
            imgGameProperties[1].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_match_type_drills_dark") : #imageLiteral(resourceName: "ic_match_type_drills"), for: .normal)
        }
        
        
        if(fieldType.contains("Grass")) {
            
            imgGameProperties[2].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_field_type_grass_dark") : #imageLiteral(resourceName: "ic_field_type_grass_dark"), for: .normal)
            
        }else if(fieldType.contains("Turf")) {
            
            imgGameProperties[2].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_field_type_turf_dark") : #imageLiteral(resourceName: "ic_field_type_turf_dark"), for: .normal)
            
        }else if(fieldType.contains("Sand")) {
            imgGameProperties[2].setImage(AppMode.isDarkMode ?#imageLiteral(resourceName: "ic_field_type_sand_dark") : #imageLiteral(resourceName: "ic_field_type_sand_dark"), for: .normal)
            
        }else {
            imgGameProperties[2].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_field_type_indoor_dark") : #imageLiteral(resourceName: "ic_field_type_indoor"), for: .normal)
        }
    }
    
    func setJoinedPlayerView() {
        
        guard let model = gameDetailModel?.data else {return}
        
        if model.joinedPeople?.count == 0  {
            
        } else {
            
            if let arr = model.joinedPosition {
                arrProfileBubble = arr
            }
        }
    }
    
    func setStandByPlayerView() {
        
        guard let model = gameDetailModel?.data else {return}
        
        if L102Language.isRTL {
            lblStandbyPlayer.text =  "قائمة الانتظار" + " • " + ^model.standByPlayer?.count.toString
            
        } else {
            lblStandbyPlayer.text = "Stand-by player".localized + " • " + ^model.standByPlayer?.count.toString
        }
        if model.standByPlayer?.count != 0 {
            if let arr = model.standByPlayer {
                arrStandByPlayer = arr
                subViewStandByPlayer.isHidden = (arr.count == 0)
                isListViewEnabledForStandBy = false
            }
        }
    }
    
    
    // Set Common Data
    func setCommonGameDetailData () {
        
        _ = UserSingleton.shared.loggedInUser?.data
        
        if let gameData = gameDetailModel?.data {
            
            lblGameTitle.text = gameData.title
            lblPlayers?.text = ["JoinedPlayer".localized, "\(^gameData.joinedPosition?.count)"].joined(separator: " • ")
            
            if let distance = gameData.distance {
                
                _ = String(format: "%.1f", distance/1000) + " " + "kmAway".localized
                
                let currency =   L102Language.isRTL ? (^gameDetailModel?.data?.currencyId?.nameAr) : (^gameDetailModel?.data?.currencyId?.nameEn)
                let amountTxt = " " + currency + " " + ^gameDetailModel?.data?.price?.toString + " · "
                
                
                //                let amountTxt = " " + "string.SAR".localized + " " + /gameDetailModel?.data?.price?.toString + " · "
                let durationTxt = " " + ^gameDetailModel?.data?.duration + " " + "string.hrs".localized
                
                lblPriceAndDistance.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Price:".localized , amountTxt,  "Duration:".localized, durationTxt], arrColor: [AppMode.isDarkMode ? .white : .black , AppMode.isDarkMode ? .white : .black, AppMode.isDarkMode ? .white : .black, AppMode.isDarkMode ? .white : .black], arrFont: [AppFontName.bold.get(), AppFontName.normal.get() , AppFontName.bold.get(), AppFontName.normal.get()] , arrSize: [16.0 ,16.0, 16.0 ,16.0], arrNextLineCheck: [false , false, false , false])
            }
            
            let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            
            let dayName = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            if L102Language.isRTL {
                
                lblDateTime.text = ^date  +  " · "  + "\u{200E}" + ^gameData.time  +  " · " + ^dayName
                
            } else {
                
                lblDateTime.text = ^date  +  " · "   + ^gameData.time + " · " +  ^dayName
            }
            
            lblFieldAddress.numberOfLines = 2
            lblFieldAddress.text = gameData.address
            
            if gameData.tryOut ?? false {
                
                if (^gameData.settings?.ageType == "range") {
                    
                    if L102Language.isRTL {
                        lblAgeGroup.text  = ^gameData.maxAge?.toString + " - " + ^gameData.minAge?.toString
                        
                    } else {
                        
                        lblAgeGroup.text  = ^gameData.minAge?.toString + " - " + ^gameData.maxAge?.toString
                    }
                    
                    self.setupProperties(matchType: gameData.matchType, fieldType: gameData.fieldType)
//                    imgGameProperties[0].setImage(^gameData.maxAge >= 18 ? AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_age_group_dark") : #imageLiteral(resourceName: "ic_age_group"): AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_age_group_12+_dark") : #imageLiteral(resourceName: "ic_age_group_12+"), for: .normal)
                    
                    if (^gameData.maxAge >= 18 && ^gameData.minAge < 18) {
                        imgGameProperties[0].setImage( AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_age_group_dark") : #imageLiteral(resourceName: "ic_age_group_8"), for: .normal)
                    }
                    
                }else if (^gameData.settings?.ageType == "dob"){
                    
                    lblYear.text = ^gameData.settings?.dob?.stringToFullDateFormat().toString(format: "dd MMMM, yyyy")  // "Need design"///gameData.settings?.yob?.toString
                    btnCalendar.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_calender_view_detail_light") : #imageLiteral(resourceName: "ic_calender_view_detail"), for: .normal)
                    stackViewEmpty.isHidden = false
                    stackViewYear.isHidden = false
                    stackViewAgeGroup.isHidden = true
                    lblYearOfBirth.text = "Date of birth".localized

                    
                }else if(^gameData.settings?.ageType == "yob"){
                    
                    lblYear.text = ^gameData.settings?.yob?.map({$0.toString}).joined(separator: " · ")  // "Need design"//^gameData.settings?.yob?.toString

                    btnCalendar.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_calender_view_detail_light") : #imageLiteral(resourceName: "ic_calender_view_detail"), for: .normal)
                    stackViewEmpty.isHidden = false
                    stackViewYear.isHidden = false
                    stackViewAgeGroup.isHidden = true
                    
                }
                
                
            }else{
                
                if L102Language.isRTL {
                    lblAgeGroup.text  = ^gameData.maxAge?.toString + " - " + ^gameData.minAge?.toString
                    
                } else {
                    
                    lblAgeGroup.text  = ^gameData.minAge?.toString + " - " + ^gameData.maxAge?.toString
                }
                
            }
            
            lblGameType.text  = L102Language.isRTL ? gameData.matchType?.ar : gameData.matchType?.en
            lblFieldType.text = L102Language.isRTL ? gameData.fieldType?.ar : gameData.fieldType?.en
            
            //Updated
            
            if ^gameData.tryOut{
                
                self.setupProperties(matchType: gameData.matchType, fieldType: gameData.fieldType)
                
            }else{
                
                self.setupProperties(matchType: gameData.matchType, fieldType: gameData.fieldType)
//                imgGameProperties[0].setImage(^gameData.maxAge >= 18 ? AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_age_group_dark") : #imageLiteral(resourceName: "ic_age_group"): AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_age_group_12+_dark") : #imageLiteral(resourceName: "ic_age_group_12+"), for: .normal)
                
                if (^gameData.maxAge >= 18 && ^gameData.minAge < 18) {
                    imgGameProperties[0].setImage( AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_age_group_dark") : #imageLiteral(resourceName: "ic_age_group_8"), for: .normal)
                }
            }
            
            
            lblGameOwnerTypeName.text = gameData.creatorFullName
            
            if isCreator{
                btnCallOwner.isHidden = true
            }
            else{
                btnCallOwner.isHidden = gameData.showContact ? false : true
            }
            
            btnMsgToOwner?.isHidden = isCreator ? true : false
            
            imageViewOwnerPic.isRedShield = true
            imageViewOwnerPic.data = gameData
            imageViewOwnerPic.updateProfileImage(gameData.creatorImage?.thumbnail)
            
            //            let  lineCount = textViewGameDesc.detectRightToLeft()
            //
            //            if lineCount >= 3{
            //             textViewGameDesc.textAlignment = .right
            //            }
            imageViewOwnerPic?.shield = ^gameData.shield
            imageViewOwnerPic?.isFemale = ^gameData.isFemale

            textViewGameDesc.text = gameData.description
            
            
            
            if let totalCount = gameData.playersNeeded , let joinedCount = gameData.joined {
                let isEnable = ((totalCount - joinedCount) != totalCount)
                btnViewJoinedPosition.isEnabled = isEnable
                btnViewJoinedPosition.alpha = isEnable ? 1.0 : 0.6
                if self.isRequest{
                    let positionString = L102Language.isRTL ? "مطلوب \(totalCount - joinedCount) لاعب" : L102Language.isSpanish ? "\(totalCount - joinedCount)jugadores necesarios" : "\(totalCount - joinedCount) players needed"
                    lblGamePosition.text = positionString
                }else{
                    lblGamePosition.text = (totalCount - joinedCount).toString + " " + "positionsLeftOf".localized  + " " + totalCount.toString
                }
                
            }
            
            if let totalCount = gameData.playersNeeded , let joinedCount = gameData.joinedCount {
                let isEnable = ((totalCount - joinedCount) != totalCount)
                btnViewJoinedPosition.isEnabled = isEnable
                btnViewJoinedPosition.alpha = isEnable ? 1.0 : 0.6
                if self.isRequest{
                    let positionString = L102Language.isRTL ? "مطلوب \(totalCount - joinedCount) لاعب" : L102Language.isSpanish ? "\(totalCount - joinedCount)jugadores necesarios" : "\(totalCount - joinedCount) players needed"
                    lblGamePosition.text = positionString
                }else{
                    lblGamePosition.text = (totalCount - joinedCount).toString + " " + "positionsLeftOf".localized  + " " + totalCount.toString
                }
                
            }
            
            arrDataSourceJoinedPosition = gameData.joinedPosition
            btnViewFieldDetail.superview?.isHidden = ^gameData.isField != true
        }
        tableViewJoinedPlayers.reloadDataWithCompletion { [weak self] in
            self?.tableViewStandbyPlayers.reloadDataWithCompletion { [weak self] in
                self?.lcJoinedPlayerTableHeight?.constant = CGFloat(^self?.arrDataSourceJoinedPosition?.count) * CGFloat(^self?.kCellHeight)
                self?.lcStandbyPlayerTableHeight?.constant = CGFloat(^self?.arrStandByPlayer.count) * CGFloat(^self?.kCellHeight)
                self?.view.layoutIfNeeded()
            }
        }
    }
    
    //OnGoing PopUp
    func openGameOnGoingPopUp(text: String) {
        
        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
        vc.popUpType = PopType.GameOnGoing
        vc.gameOngoingText = text
        presentVC(vc)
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
    
    
    //Open select Man Of Match VC
    func openSelectManOfMatch(isNeedRedirectAnimation:Bool = true) {
        
        if gameDetailModel?.data?.completed == false  {
            self.openGameOnGoingPopUp(text: "Game is ongoing, you can vote for man of the match after the game is finished".localized)
            return
            
        } else if gameDetailModel?.data?.expired == true {
            return
        }
        
        
        if self.arrProfileBubble.count != 0 {
            
            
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
                self.navigationController?.pushViewController(vc, animated: isNeedRedirectAnimation)
                
//                if (^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById){
//
//                    if self.gameDetailModel?.data?.joinedCount == 0{return}
//
//                    let vc = StoryboardScene.Games.manOfTheMatchOrganizerViewController.instantiate()
//                    vc.gameId =  ^self.gameDetailModel?.data?._id
//                    vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//                    if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
//                        vc.momDeclared = true
//
//                    }
//                    vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
//                    vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
//                    vc.isFromVoteManOfTheMatch = true
//                    self.navigationController?.pushViewController(vc, animated: isNeedRedirectAnimation)
//
//                }else{
//
//                    if self.gameDetailModel?.data?.joinedCount == 0{return}
//
//                    let vc = StoryboardScene.Games.manOfTheMatchViewController.instantiate()
//                    vc.gameId =  ^self.gameDetailModel?.data?._id
//                    vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//                    if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
//                        vc.momDeclared = true
//                    }
//                    vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
//                    vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
//                    vc.isFromVoteManOfTheMatch = true
//                    self.navigationController?.pushViewController(vc, animated: isNeedRedirectAnimation)
//
//                }
            }else{
                
                if (^self.gameDetailModel?.data?.joinedCount < 5){
                    
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Ineligible to rate or vote".localized, type: .info)
                    return
                }
                
                let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
                vc.gameId =  ^self.gameDetailModel?.data?._id
                vc.gameCompleted = ^gameDetailModel?.data?.completed
                vc.isCreator = self.isCreator
                vc.gameSectionType = self.gameSectionType
                vc.blockOpenLeftForVoting = { [weak self] (dataGame) in
                    self?.gameDetailModel = dataGame
                    self?.openSelectManOfMatch(isNeedRedirectAnimation: false)
                }
                vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById
                pushVC(vc)
            }
            
//            let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
//
//            vc.gameId =  /self.gameDetailModel?.data?._id
//            vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById
//
//            pushVC(vc)
        }
    }
    
    //MARK: - Btn's Action
    @IBAction func actionRatePlayerFieldOrScoreCard(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        switch sender.tag {
            
        case 1:
            
            if (^gameDetailModel?.data?.joinedCount < 5){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Ineligible to rate or vote".localized, type: .info)

                return
            }
            
            if gameDetailModel?.data?.completed == false {
                
                self.openGameOnGoingPopUp(text: "Game is ongoing, you can rate players after the game is finished".localized)
                return
            }
            EventsManager.logEvent(withNameString: "RatePlayersTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
            let vc = StoryboardScene.MyGames.playerListForRateViewController.instantiate()
            vc.gameId = gameDetailModel?.data?._id
            vc.gameDetailModel = gameDetailModel
            pushVC(vc)
            
        case 2:
            if gameDetailModel?.data?.completed == false {
                
                self.openGameOnGoingPopUp(text: "Game is ongoing, you can rate field after the game is finished".localized)
                return
            }
            if ^gameDetailModel?.data?.isField {
                EventsManager.logEvent(withNameString: "RateFieldTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
                
                let vc = StoryboardScene.MyGames.fieldRatingViewController.instantiate()
                vc.gameDetailModel = gameDetailModel?.data
                pushVC(vc)
                
            }else {
            }
            
        case 3:
            if gameDetailModel?.data?.completed == false {
                
                self.openGameOnGoingPopUp(text: "Game is ongoing, you can upload score card after game is finished".localized)
                return
            }
            EventsManager.logEvent(withNameString: "ViewScoreCardTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
            
            let vc = StoryboardScene.Feed.createScoreCardViewController.instantiate()
            vc.isFromGameDetail = true
            vc.gameId = gameDetailModel?.data?._id
            pushVC(vc)
            
        default: break
        }
    }
    
    // Joined , Request , invite Btn Action
    @IBAction func actionCommonUserList (_ sender: UIButton) {
        
        var index = 0
        
        switch sender.tag {
            
        case 1 :
            index = 0
            
        case 2: // Requests
            index = 1
            
        case 3:
            index = 2
            
        default:
            index = 0
        }
        
        isUpdationCountNeeded = self.isCreator
        let vc = StoryboardScene.MyGames.teamStatusViewController.instantiate()
        
        vc.gameData = (gameId : gameDetailModel?.data?._id , setSelectedIndexAt : index)//L102Language.isRTL ? (^gameDetailModel?.data?.isStcPay ? 3 - index : 3 - index)  : index)
        vc.gameDetails = self.gameDetailModel?.data
        vc.delegate = self
        //        vc.delegate =  self
        
        self.pushVC(vc)
    }
    
    func moveToJoinedList(){
        
        isUpdationCountNeeded = self.isCreator
        let vc = StoryboardScene.MyGames.teamStatusViewController.instantiate()
        
        vc.gameData = (gameId : gameDetailModel?.data?._id , setSelectedIndexAt : ^gameDetailModel?.data?.isStcPay ? 2 - 0 : 3 - 0)//L102Language.isRTL ? (^gameDetailModel?.data?.isStcPay ? 2 - 0 : 3 - 0)  : 0)
        vc.gameDetails = self.gameDetailModel?.data
        //        vc.delegate =  self
        vc.delegate = self
        self.pushVC(vc)
    }
    
    
    // Call To Game organiser
    @IBAction func actionCallToGameOwner(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            
            Utility.shared.showGuestLoginPopUp()
       
            return
        }
        
        if let countryCode = gameDetailModel?.data?.creatorCountryCode , let phoneNumber =  gameDetailModel?.data?.creatorMobileNo {
            self.callToANumber(number : countryCode + phoneNumber)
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
    
    
    @IBAction func actionViewPosition(_ sender: Any) {
        
        if let positions = arrDataSource {
            
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = .ReviewPopUp  // reuse
            vc.popUpCellType = .PlayerPositionCell
            
            vc.isRecurrentPopUp = true
            vc.arrDataSourcePosition = positions
            vc.delegate = self
            
            presentVC(vc)
        }
    }
    
    @IBAction func btnShareCliecked() {
        guard let gameData = gameDetailModel?.data else {return}
        GIFLoader.shared.showGIFLoaderXib()
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
//        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData._id, txt: ^text)
    }
    
    // View Game Field Detail
    @IBAction func actionViewFieldDetail(_ sender: Any) {
        
        let dateJson = self.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString])
        
        self.getFieldDetails(grpId: ^gameDetailModel?.data?.fieldId, index: 0, dates :dateJson ,  isFromDiscoverTab : true , bookingDetail:  (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil), delegate: self , indexPath : IndexPath() , isHideBottomBtn : true) // definition in Base Class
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
    
    @IBAction func actionCancelRequest(_ sender: Any) {
        

            let completeString = L102Language.isRTL ? "هل أنت متأكد من الغاء الطلب ؟" : "Are you sure you want to cancel your request?".localized
            completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                
                if response == "Yes".localized {
                    
                    self?.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: ^self?.gameDetailModel?.data?._id, playerId: nil, isAccepted: "false", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: ^self?.gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: ""))
                    
                }
                
            }

    }
    
    func validateGame(isTryout:Bool,completion:@escaping ((Any?)->())){

        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.checkGameCriteria(gameId: ^self.gameDetailModel?.data?._id, tryout: isTryout,promoId: UserSingleton.shared.currentSelectedPromoId ?? gameDetailModel?.data?.promoId,team: ""), completion: { [weak self] (response) in
            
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

            if (^UserSingleton.shared.menuModal?.dataEnter){
                
                validatingToJoinGame()
                
            }else{
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .overCurrentContext
                vc.block = { [weak self] in
                    self?.validatingToJoinGame()
                }
                self.present(vc, animated: false)
                
            }

        } else { //reject

            showRejectPopup(gameId: gameDetailModel?.data?._id, indexPath: nil, type: nil, senderId: nil,tryout: ^self.gameDetailModel?.data?.tryOut)

        }
    }
    
    func validatingToJoinGame(){
        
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
        
        
        validateGame(isTryout: ^gameDetailModel?.data?.tryOut, completion: { [weak self] (isValidated) in
            
            if let value = (isValidated){
                
                self?.joinGame() //join tryout
                
            }
            
        })
        
    }
    
    func joinGame(){
        
//        if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^gameDetailModel?.data?.tryOut){
        if let eliteRequired = gamePlayData?.mobileRequiredForElite{
            if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && eliteRequired && gameDetailModel?.data?.elite == true{
                showPhonePopup()
                return
            }
        }
//        if !gamePlayData?.mobileRequiredForElite  {
//            showPhonePopup()
//            return
//        }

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

                    self?.continueToAccept()

                }
            }
        }
        else {

            if (^gameDetailModel?.data?.tryOut){
                
                self.continueToAccept()
                
            }else{
                
                let completeString = "Are you sure you want to join this game?".localized
                completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                    if response == "Yes".localized {
                        self?.continueToAccept()
                    }
                }
            }

        }
    }
    
    func continueToAccept() {
        
        EventsManager.logEvent(withNameString: "JoinGameTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        
        if isStcPayGame{
            
            if let gameData = self.gameDetailModel?.data{
                
                self.showSTCPayPopup(data: GameData(gameData: gameData),completion:nil)
            }
            
        }else{
            
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: gameDetailModel?.data?._id, playerId: nil, isAccepted:"true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil,stcPayNo: nil, paymentMethod: nil, tryOut: gameDetailModel?.data?.tryOut,promoId: nil,discount: nil, team: ""))
            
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
            vc.checkoutType = ^(data as? GameData)?.settings?.autoJoin ? .autoJoin : .game
            vc.delegate = self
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
        
        let vc = StoryboardScene.CreateGame.invitePlayersTOViewController.instantiate()
        vc.inviteData = (title :  ^self.gameDetailModel?.data?.title , date : ^self.gameDetailModel?.data?.date , time : ^self.gameDetailModel?.data?.time)
        vc.gameData = (gameId : ^gameDetailModel?.data?._id , thumbnailURL : nil)// Change it to image URL
        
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
        

        
 
        validateGame(isTryout: (^gameDetailModel?.data?.tryOut)) { [weak self] (isValidated) in
            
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
            
            
        }else if btnSendGameRequest.isSelected {
            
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
        
        if ^gameDetailModel?.data?.tryOut {
            
            UtilityFunctions.showActionSheetWithStringButtons(buttons: ["Edit Tryout".localized, "Cancel Tryout".localized]) { [weak self] (str) in
                
                if str == "Edit Tryout".localized {
                    
                    self?.editGame()
                    
                } else if str == "Cancel Tryout".localized {
                    
                    self?.actionCancelEvent()
                    
                }
            }
            
        }else{
            
            UtilityFunctions.showActionSheetWithStringButtons(buttons: ["Edit Game".localized, "Cancel Event".localized]) { [weak self] (str) in
                
                if str == "Edit Game".localized {
                    
                    self?.editGame()
                    
                } else if str == "Cancel Event".localized {
                    
                    self?.actionCancelEvent()
                    
                }
            }
        }
    }
    
    func editGame() {
       
        
        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount

        if clubAccount{
                        
            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
            vc.isGameEdit = true
            vc.isFromTryout = true
            vc.gameDetailModel = self.gameDetailModel
            vc.isFromDiscover = self.isFromDiscover
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(vc)
        //    self.pushVC(vc)
            
        }else{
            
            if !(^UserSingleton.shared.menuModal?.dataEnter) {
                
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .overCurrentContext
                vc.block = { [weak self] in
                    self?.openCreateGame()
                }
                self.present(vc, animated: false)
                
            }else{
                openCreateGame()
            }
                        
        }
    }
    
    func openCreateGame(){
        
        let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()

        vc.isGameEdit = true
        vc.gameDetailModel = self.gameDetailModel
        vc.isFromDiscover = self.isFromDiscover
        
        self.pushVC(vc)
    }
    
    func openVotingList(isNeedRedirectAnimation:Bool = true){
        
        if (^gameDetailModel?.data?.iVoted){
            
//            if (^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById){
//
//                if self.gameDetailModel?.data?.joinedCount == 0{return}
//
//                let vc = StoryboardScene.Games.manOfTheMatchOrganizerViewController.instantiate()
//                vc.gameId =  ^self.gameDetailModel?.data?._id
//                vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//                if self.gameDetailModel?.data?.manOfTheMatch?.userName != ""{
//                    vc.momDeclared = true
//
//                }
//                vc.manOfTheMatch = self.gameDetailModel?.data?.manOfTheMatch
//                vc.isOwner = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetailModel?.data?.createdById
//                vc.isFromVoteManOfTheMatch = true
//                self.navigationController?.pushViewController(vc, animated: isNeedRedirectAnimation)
//
//            }else{
//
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
                self.navigationController?.pushViewController(vc, animated: isNeedRedirectAnimation)

                
//            }
        }else{
            
            if (^self.gameDetailModel?.data?.joinedCount < 5){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Ineligible to rate or vote".localized, type: .info)
                return
            }
            
            let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
            vc.gameId =  ^self.gameDetailModel?.data?._id
            vc.gameCompleted = ^gameDetailModel?.data?.completed
            vc.isCreator = self.isCreator
            vc.gameSectionType = self.gameSectionType
            vc.blockOpenLeftForVoting = { [weak self] (dataGame) in
                self?.gameDetailModel = dataGame
                self?.openVotingList(isNeedRedirectAnimation: false)
            }
            vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == self.gameDetailModel?.data?.createdById
            pushVC(vc)
        }
        
    }
    
    @IBAction func openVotingList(_ sender: Any) {
        
        self.openVotingList()
        
        
//        let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
//
//        vc.gameId =  /self.gameDetailModel?.data?._id
//        vc.gameCompleted = self.gameDetailModel?.data?.completed ?? false
//        vc.isOwner = /UserSingleton.shared.loggedInUser?.data?._id == /self.gameDetailModel?.data?.createdById
//
//        pushVC(vc)
    }
    
    // msg to Owner
    @IBAction func actionMsgToOwner(_ sender: Any){
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (^self.gameDetailModel?.data?.settings?.chatWithSupport){
            
            self.didTapChatSupport(UIButton())
            
        }else{
            
//            if ((^UserSingleton.shared.isGrintafyPlus == false || (UserSingleton.shared.menuModal?.packageEnum == .organizer || UserSingleton.shared.menuModal?.packageEnum == .goat)) && UserSingleton.shared.isGrintafyPlusAvail && ^gameDetailModel?.data?.tryOut){
//                
//                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
//                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.chat_club
//                ez.topMostVC?.present(vc, animated: false)
//                return
//            }
            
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
    }
    
    @IBAction func btnListGridAction(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        isListViewEnabled = sender.isSelected
    }
    
    @IBAction func actionSelectManOfMatch(_ sender: UIButton) {
        EventsManager.logEvent(withNameString: "SelectManOfTheMatchTapped", infoDictionary: [ "gameName" : ^gameDetailModel?.data?.title])
        self.openSelectManOfMatch()
    }
    
    //AnnouncementVC Delegate
    func updateBroadCastCount(count: Int?) {
    }
    
    @IBAction func teamSortingAction(_ sender: Any) {
        guard let gameDetails = self.gameDetailModel, let type = gameSectionType else {
            return
        }
        
        if gameDetails.data?.joined == 0{
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "noPlayerJoined".localized, type: .info)
            return
        }
        
        
        let isCreator: Bool = ^UserSingleton.shared.loggedInUser?.data?._id == ^gameDetails.data?.createdById
        
        if type == .Played {
            if gameDetails.data?.teamOne?.players?.isEmpty ?? true {
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "Team was not setup".localized, type: .info)
                return
            }
            
        } else {
            if !isCreator && !(gameDetails.data?.teamSetup ?? false) {
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "Team not setup yet.".localized, type: .info)
                return
            }
        }
        
        if ^gameDetails.data?.membersChanged  && !(^gameDetails.data?.completed) {
            
            if isCreator && ^gameDetails.data?.joined != 0{
                shouldHitAutoShuffle = true
            }
        }
        
        func showSortingVC() {
            let teamSortingVC = UIStoryboard(name: "TeamSorting", bundle: nil).instantiateViewController(withIdentifier: "TeamSortingViewController") as! TeamSortingViewController
            teamSortingVC.gameDetails = gameDetails
            teamSortingVC.gameSectionType = gameSectionType
            if shouldShowTeamFormation{
                teamSortingVC.shouldShowTeamFormation = shouldShowTeamFormation
                shouldShowTeamFormation = false
            }
            
            teamSortingVC.shouldAutoShuffle = self.shouldHitAutoShuffle
            self.shouldHitAutoShuffle = false
            
            self.pushVC(teamSortingVC)
            shouldRefreshTeam = true
        }
        
        if shouldHitAutoShuffle {
            UtilityFunctions.showWithOk(alert: "alertTitle.alert".localized, message: "sorting.memberChanged".localized, buttonTitle: "buttonTitle.ok".localized, buttonOk: {
                showSortingVC()
            })
        }
        else {
            showSortingVC()
        }
    }
    
    @IBAction func openStandByPlayerList(_ sender: Any) {
        guard ^UserSingleton.shared.loggedInUser?.data?._id == ^gameDetailModel?.data?.createdById else {return}
        let index = 3
        let vc = StoryboardScene.MyGames.teamStatusViewController.instantiate()
        vc.gameData = (gameId : gameDetailModel?.data?._id , setSelectedIndexAt : index)//L102Language.isRTL ? 3 - index  : index)
        vc.gameDetails = self.gameDetailModel?.data
        vc.delegate = self
        self.pushVC(vc)
    }
    
    @IBAction func openJoinedPlayers(_ sender: UIButton) {
        
        guard ^UserSingleton.shared.loggedInUser?.data?._id == ^gameDetailModel?.data?.createdById else {return}
        guard let vc = R.storyboard.pickupGame.joinedPlayersViewController() else {return}
        vc.arrJoinedPlayers = self.arrDataSourceJoinedPosition ?? []
        self.pushVC(vc)
        
    }
    
    @IBAction func markAsNoShow(_ sender: Any) {
        
        if self.arrProfileBubble.count != 0 {
            if let vc = R.storyboard.miscellaneous.noShowViewController() {
                vc.gameId =  ^self.gameDetailModel?.data?._id
                self.pushVC(vc)
            }
        } else {
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "No player available".localized, type: .info)
        }
        
    }
}

extension GameDetailViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.joinedPlayerTableViewCell.rawValue) as? JoinedPlayerTableViewCell
        cell?.isTryout = ^gameDetailModel?.data?.tryOut
        let player = tableView.tag == tableViewJoinedPlayers.tag ? gameDetailModel?.data?.joinedPosition?[indexPath.row] : gameDetailModel?.data?.standByPlayer?[indexPath.row]
        cell?.btnChat?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_new_dark"):#imageLiteral(resourceName: "ic_chat_group.png") , for: .normal)
        cell?.imgPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        
        if tableView.tag == tableViewJoinedPlayers.tag {
            cell?.btnChat?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), forState: .normal)
            cell?.lblKeyPosition?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            cell?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            cell?.lblPlayerName?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            cell?.lblRating?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            cell?.lblKeyPosition?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            cell?.lblPhoneNumber?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            
        } else {
            cell?.btnChat?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), forState: .normal)
            cell?.lblKeyPosition?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1)
            cell?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            cell?.lblPlayerName?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            cell?.lblRating?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            cell?.lblPhoneNumber?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.8374395967, green: 0.837977469, blue: 0.8538339138, alpha: 0.08)
            cell?.lblKeyPosition?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : .lightGray
            
        }
        cell?.backgroundColor = UIColor.clear
        cell?.item = player
        cell?.lblPlayerName?.text = player?.fullName
        cell?.lblPhoneNumber?.isHidden = UserSingleton.shared.loggedInUser?.data?._id != self.gameDetailModel?.data?.createdById
        cell?.selectionStyle = .none
        
        //        cell?.imgPlayer?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        return cell!
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView.tag == tableViewJoinedPlayers.tag {
            
            return isListViewEnabled ? ^gameDetailModel?.data?.joinedPosition?.count : 0
            
        }
        else {
            return ^gameDetailModel?.data?.standByPlayer?.count
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let player = tableView.tag == tableViewJoinedPlayers.tag ? gameDetailModel?.data?.joinedPosition?[indexPath.row] : gameDetailModel?.data?.standByPlayer?[indexPath.row]
        player?.openOtherUserProfile()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return kCellHeight
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if tableView == tableViewJoinedPlayers {
            
            guard let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: "GrintaCardHeaderView") as? GrintaCardHeaderView else {
                fatalError()
            }
            
            headerView.gameData = self.gameDetailModel
            headerView.gameId = self.gameDetailModel?.data?._id
            headerView.backgroundColor = UIColor.clear
            headerView.contentView.backgroundColor = UIColor.clear
            headerView.backgroundView?.backgroundColor = UIColor.clear
            headerView.joindedPlayers = gameDetailModel?.data?.joinedPosition
            headerView.tryout = ^gameDetailModel?.data?.tryOut
            headerView.expectedCellHeight =  ^gameDetailModel?.data?.tryOut ? 360 : 610
            return headerView
        }
        return nil
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView.tag == tableViewJoinedPlayers.tag {
            return estimateHeaderHeight
        }
        else {
            return estimateHeaderHeightStandby
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        appDel?.easyTip?.dismiss() // Hide tip which appears cards of palyer are appearing.
    }
}

extension GameDetailViewController : CustomPopUpViewControllerDelegate {
    
    // MARK: ----------------- Game Type function block---------------------
    
    func disableBrodcastView() {
        btnBrodcasts.isEnabled = false
        btnChatGroup.isEnabled = false
        btnTeamSorting.isEnabled = false
        
        btnBroadcasts.isEnabled = false
        btnChatGrp.isEnabled = false
        btnTeamSort.isEnabled = false
        
        //        (btnBrodcasts.superview?.viewWithTag(131) as? UIButton)?.isEnabled = false
        //        (btnChatGroup.superview?.viewWithTag(132) as? UIButton)?.isEnabled = false
        //        (btnTeamSorting.superview?.viewWithTag(133) as? UIButton)?.isEnabled = false
        
        
        
        (btnBrodcasts.superview?.viewWithTag(131) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.6) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1) ,forState: .normal)
        (btnChatGroup.superview?.viewWithTag(132) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.6) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1)  ,forState: .normal)
        (btnTeamSorting.superview?.viewWithTag(133) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.6) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1)  ,forState: .normal)
        
        (btnBrodcasts.superview?.viewWithTag(134) as? UILabel)?.textColor = #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        (btnChatGroup.superview?.viewWithTag(135) as? UILabel)?.textColor = #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        (btnTeamSorting.superview?.viewWithTag(136) as? UILabel)?.textColor = #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        
        
    }
    
    func enableBrodcastView() {
        btnBrodcasts.isEnabled = true
        btnChatGroup.isEnabled = true
        btnTeamSorting.isEnabled = true
        
        btnBroadcasts.isEnabled = true
        btnChatGrp.isEnabled = true
        btnTeamSort.isEnabled = true
        
        (btnBrodcasts.superview?.viewWithTag(131) as? UIButton)?.isEnabled = true
        (btnChatGroup.superview?.viewWithTag(132) as? UIButton)?.isEnabled = true
        (btnTeamSorting.superview?.viewWithTag(133) as? UIButton)?.isEnabled = true
        
        (btnBrodcasts.superview?.viewWithTag(131) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
        (btnChatGroup.superview?.viewWithTag(132) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
        (btnTeamSorting.superview?.viewWithTag(133) as? UIButton)?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
        
        //        (btnBrodcasts.superview?.viewWithTag(134) as? UILabel)?.textColor = UIColor(red:0, green:0, blue:0, alpha:0.6)
        //        (btnChatGroup.superview?.viewWithTag(135) as? UILabel)?.textColor = UIColor(red:0, green:0, blue:0, alpha:0.6)
        //        (btnTeamSorting.superview?.viewWithTag(136) as? UILabel)?.textColor = UIColor(red:0, green:0, blue:0, alpha:0.6)
    }
    
    /// Created Game
    func createdGame() {
        setCreatedGameTypeData()
        Utility.shared.guestLogin() ? disableBrodcastView() : enableBrodcastView()
        setStandByPlayerView()
    }
    
    /// upcoming Game
    func upcomingGame(model: GameDetailData) {
        
        Utility.shared.guestLogin() ? disableBrodcastView() : enableBrodcastView()
        setStandByPlayerView()
        
        if (isCreator) {
            setCreatedGameTypeData()
        } else {
            guard let lat = model.location?[1] , let long = model.location?[0] else {return}
            
            plotMapsScreenshot(latitude: lat, longitude: long)
            stackViewWithdraw?.isHidden = false
            
            setJoinedPlayerView()
            
            // Hide With Draw button
            let date = gameDetailModel?.data?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM yyyy" , locale : Keys.localeEN.rawValue)
            
            let time = gameDetailModel?.data?.time
            
            let dateTime = ^date + " " +  ^time?.uppercased()
            
            let date2 = dateTime.stringToDateWithFormatWithLocaleAndTimeZone(format: "dd MMMM yyyy h:mm a" , locale: Keys.localeEN.rawValue)
            
            if (Date().compare(date2) == .orderedDescending) {
                stackViewWithdraw?.isHidden = true
            }
        }
        
        if gameDetailModel?.data?.isPartOf == false && !isStcPayGame{
    
            stackViewWithdraw?.isHidden = true
            
            if !isCreator {
                
                disableBrodcastView()
            }
            
            // Popup in case of Pending Approval for StandBy
            //            UtilityFunctions.showWithOk(alert: Alert.alert.getLocalised(), message: L102Language.isRTL ? "انت مش من ضمن لاعبي التمرين" : "You are not a part of this game.", buttonTitle: Alert.ok.getLocalised(), buttonOk: {[weak self] () in
            //                self?.popVC()
            //            })
        }
        
        
        if isStcPayGame && !(^gameDetailModel?.data?.isPartOf) && !isCreator{
            
            stackViewWithdraw?.isHidden = false
            btnPlayerRequestJoin?.isHidden = false
            
        }
        
        if isStcPayGame && ^gameDetailModel?.data?.isPartOf && !isCreator{
            
            stackViewWithdraw?.isHidden = false
            btnPlayerRequestJoin?.isHidden = true
        }
        
        var color = ^btnPlayerRequestJoin?.isHidden ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
//        btnWithdraw?.setBackgroundColor(color, forState: .normal)
        btnWithdraw?.backgroundColor = color
        
        if gameDetailModel?.data?.isStandBy ?? false{
            stackViewWithdraw?.isHidden = false
        }
        
        self.view.layoutIfNeeded()
    }
    
    /// requested games
    func requestedGame(model : GameDetailData) {
        disableBrodcastView()
        btnCancelRequest.isHidden = false
        
//        if (/gameDetailModel?.data?.settings?.autoJoin){
//
//            self.autoJoinRequestAlreadySent = true
//
//            btnCancelRequest.setTitle("Join Game".localized, for: .normal)
//
//        }
        
        setJoinedPlayerView()
        setStandByPlayerView()
        guard let lat = model.location?[1] , let long = model.location?[0] else {return}
        plotMapsScreenshot(latitude: lat, longitude: long)
    }
    
    /// request games
    func requestGame(model : GameDetailData) {
        
        disableBrodcastView()
        guard let lat = model.location?[1] , let long = model.location?[0] else {return}
        plotMapsScreenshot(latitude: lat, longitude: long)
        stackJoinOrDecline.isHidden = false
        setJoinedPlayerView()
        setStandByPlayerView()
    }
    
    
    /// played games
    func playedGame(model: GameDetailData) {
        
        stackViewBroadcastChatTeamSorting.isHidden = false
        
        guard let lat = model.location?[1] , let long = model.location?[0] else {return}
        
        plotMapsScreenshot(latitude: lat, longitude: long)
        
        setJoinedPlayerView()
    }
    
    /// send RequestGame
    func sendRequestGame(model : GameDetailData) {
        
        if (!isCreator){
            disableBrodcastView()
        }
        setStandByPlayerView()
        
        if (isCreator) {
            setCreatedGameTypeData()
            
        }else {
            
            guard let lat = model.location?[1] , let long = model.location?[0] else {return}
            plotMapsScreenshot(latitude: lat, longitude: long)
            btnSendGameRequest.isHidden = UserSingleton.isClubAccount//false
            
            if (^gameDetailModel?.data?.settings?.autoJoin){
                
                btnSendGameRequest.setTitle(^gameDetailModel?.data?.tryOut ? "Join Tryout".localized : "Join Game".localized, for: .normal)
                
            }
            
            setJoinedPlayerView()
        }
        self.view.layoutIfNeeded()
    }
    
    //MARK: - ----------------------- Map ScreenShot--------------------------------
    func plotMapsScreenshot(latitude : Double , longitude : Double) {
        
        do {
            let staticMapUrl: String =  "https://maps.google.com/maps/api/staticmap?markers=icon:https://s3-us-west-2.amazonaws.com/grintafybucket/profilePic_1550754872552.png|\(latitude),\(longitude)&sensor=true&maptype=satellite&zoom=16&key=AIzaSyAJOPZwX4i6qZLpX-Wod7xjlr0wtaIrdOI"
            let mapUrl = staticMapUrl.mapURL//staticMapUrl.darkThemeURL
            
            imageViewFieldLocation.loadImageWithUrl(with: mapUrl, completed: { (image, error, cacheType, url) in
                if let error = error {
                    debugPrint("ERROR: game map image- \(error.localizedDescription)")
                }
            })
        }
            
        catch let error {
            print("\(error.localizedDescription)")
        }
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
    func apiGetGameDetail(gameId: String?, gameType: GameSectionType?, isCreator: String? ) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.gameDetailModel = response
                
                self?.imgGliveBanner.isHidden = !(^self?.gameDetailModel?.data?.enableGLive)
                
                if ^self?.isUpdationCountNeeded {
                    self?.btnJoinedCount.setTitle (^response.data?.joined?.toString,for: .normal)
                    self?.btnRequestCount.setTitle(^response.data?.requests?.toString, for: .normal)
                    self?.btnInviteCount.setTitle (^response.data?.invites?.toString,  for: .normal)
                    self?.btnStandbyCount.setTitle (^response.data?.standByPlayer?.count.toString,  for: .normal)
                    self?.btnPendingPayments.setTitle (^response.data?.pendingPaymentCount?.toString,  for: .normal)
                    self?.delegate?.updateGameListModel(gameIdFromDiscoverGame: self?.gameIdFromDiscoverGame)
                    
                } else if ^self?.shouldRefreshTeam {
                    self?.gameDetailModel?.data?.teamOne = response.data?.teamOne
                    self?.gameDetailModel?.data?.teamTwo = response.data?.teamTwo
                    self?.gameDetailModel?.data?.teamSetup = ^response.data?.teamSetup
                }
                
                if self?.isFromNotification ?? false{
                    self?.isFromNotification = false
                    self?.moveToJoinedList()
                }
                
                if (self?.isFromOpenInvite ?? false){
                    
                    self?.actionInvitePeople(UIButton())
                    
                }
                
                
                Analytics.logEvent(^response.data?.tryOut ? "open_tryout_page" : "open_game_detail_page", parameters: nil)

                
            case.failure(let str, let msg):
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
                    
                    self?.delegate?.updateGameListModel(gameIdFromDiscoverGame: self?.gameIdFromDiscoverGame)
                    Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
                    
                }
            }
                
            }, loader: true)
    }
    
    func handleApiCommonResponse(responses:AnyObject?,router : Router,isPayment:Bool = false,paymentSuccessMessage:String = "",transaction:TransactionData? = nil){
        
        self.delegate?.updateGameListModel(gameIdFromDiscoverGame:self.gameIdFromDiscoverGame)
        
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
                    
                    
                    
                    Alerts.shared.popUp(with: "Tryout request".localized,
                                        message: "Your request has been sent to tryout organizer, you will receive  a reply soon".localized,
                                        btnTitle: nil)
                    
                    
                }else{
                    
                    Alerts.shared.popUp(with: "gameRequest".localized,
                                        message: "bookingConfirmPopUp".localized,
                                        btnTitle: nil)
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
  
            if let gameData = self?.gameDetailModel?.data,^self?.isStcPayGame,self?.stackJoinOrDecline.isHidden == false {
                
                self?.showSTCPayPopup(data: GameData(gameData: gameData),completion:nil)
                
            }else{
                
                let isSendRequest = !(^self?.btnSendGameRequest.isHidden)
                
                if isSendRequest{
                    
                    self?.actionSendGameRequest(UIButton())
                    
                }else {
                    
                    self?.actionGameJoinOrDecline((self?.btnJoinGame)!)
                    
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

extension GameDetailViewController:PhoneVerificationPopupDelegate, OTPVerificationPopupDelegate{
    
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


extension UITextView {
    func detectRightToLeft() -> Int {
        if let text = self.text, !text.isEmpty { // Set text, make sure it is not nil
            let cleanFile = text.replacingOccurrences(of: "\r", with: "\n")
            var newLineIndices:Array<Int> = []
            for (index, char) in cleanFile.enumerated() {
                if char == "\n" {
                    newLineIndices.append(index) // Get location of all newline characters
                }
            }
            newLineIndices.insert(-1, at: 0) // Place position 0 at the beginning of the array
            newLineIndices.append(cleanFile.count) // Add the location after last character
            
            let tagschemes = NSArray(objects: NSLinguisticTagScheme.language)
            let tagger = NSLinguisticTagger(tagSchemes: tagschemes as! [NSLinguisticTagScheme], options: 0)
            tagger.string = cleanFile
            
            var countRTL = 0
            
            for i in 0..<newLineIndices.count-1 {
                // Determine direction by the last character of paragraph
                var taggerCounter = newLineIndices[i+1]-1
                var language = tagger.tag(at: taggerCounter, scheme: NSLinguisticTagScheme.language, tokenRange: nil, sentenceRange: nil)
                // Neutral characters should make the tagger look at the character before
                while language == nil && taggerCounter >= 1 {
                    taggerCounter -= 1
                    language = tagger.tag(at: taggerCounter, scheme: NSLinguisticTagScheme.language, tokenRange: nil, sentenceRange: nil)
                }
                
                if String(describing: language).range(of: "he") != nil || String(describing: language).range(of: "ar") != nil || String(describing: language).range(of: "fa") != nil {
                    self.setBaseWritingDirection(.rightToLeft, for: self.textRange(from: self.position(from: self.beginningOfDocument, offset: newLineIndices[i]+1)!, to: self.position(from: self.beginningOfDocument, offset: newLineIndices[i+1])!)!)
                    print ("Right to Left Paragraph at character \(newLineIndices[i]+1)")
                    countRTL += 1
                    
                } else {
                    self.setBaseWritingDirection(.leftToRight, for: self.textRange(from: self.position(from: self.beginningOfDocument, offset: newLineIndices[i]+1)!, to: self.position(from: self.beginningOfDocument, offset: newLineIndices[i+1])!)!)
                    print ("Left to Right Paragraph at character \(newLineIndices[i]+1)")
                    countRTL -= 1
                }
            }
            return countRTL
        }
        return 0
    }
    
    
}

extension GameDetailViewController:ProfilePicPopupDelegate{
    
    func popParent() {
        self.popVC()
    }
}



extension GameDetailViewController:UITextViewDelegate{
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
           
           if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
               
               _ = appDelegate.application(UIApplication.shared, open: URL, options: [:])
               
               return false
               
           }
           
           return true
           
       }
    
}

extension GameDetailViewController:OnlinePaymentViewControllerDelegate{
 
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

extension GameDetailViewController:TeamStatusDelegate{
    
    func teamStatusContollerClosed() {
        
        self.apiGetGameDetail(gameId: ^self.gameDetailModel?.data?._id, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false")
    }
    
}
