//
//  InvitePlayerHeaderViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 30/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import SDWebImage
import EZSwiftExtensions
import MessageUI
//import Branch
import BranchSDK
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


class InvitePlayerViewController: BaseViewController , DelegateInvitePeople , MFMessageComposeViewControllerDelegate{
    
    //MARK:-Outlets
    @IBOutlet weak var btnSkip2: UIButton!
    @IBOutlet weak var heightConstraintBottomBtn: NSLayoutConstraint!
    @IBOutlet weak var stackViewCreateGame: UIStackView!
    @IBOutlet weak var btnBack2: UIButton!
    @IBOutlet weak var imgFieldInvitation: AnimatableImageView?
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet var btnCollectionMyBooking: [UIButton]!
    @IBOutlet var btnCollectionInviteMethod: [UIButton]!
    @IBOutlet weak var btnSkip: UIButton!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var vwInvitePlayerBg: UIView!
    @IBOutlet weak var vwMenu: UIView!
    
    //MARK:- Properties
    var segmentedViewController = SJSegmentedViewController()
    var selectedSegment  : SJSegmentTab?
    var followingVC : InvitePlayersResultsViewController?
    var followersVC : InvitePlayersResultsViewController?
    var recentVC  : InvitePlayersResultsViewController?
    var lastGameVC  : InvitePlayersResultsViewController?
    
    var createPickupModal : CreatePickupData?
    var arrListToInviteUsers : ListToInviteData?
    var publicUrlToShare: String?
    
    var point : CGPoint?
    
    var inviteData:  (title : String? , date : String? , time : String?)
    
    var gameData : (gameId : String?, thumbnailURL : String?)
    var searchedText : String?
    var currentSegment = 0
    
    //    var gameId : String?
    
    var isFromGamePickUp = false
    let disposeBag = DisposeBag()
    var isFromDiscover:Bool = false
    var isFromMyGamePlaceHolder:Bool = false
    var isFromMyBooking:Bool = false
    var isFromSettings:Bool = false

    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.myGamesCardBgColor }, to: (vwInvitePlayerBg.rx.backgroundColor))
            .bind({ $0.vwDetails }, to: (vwMenu.rx.backgroundColor))
        
            .disposed(by: self.disposeBag)
        
        viewSlider.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL{
            if let btn = btnBack2 {
                btn.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        heightConstraintBottomBtn.constant = isFromSettings ? 64 : 0
        
        stackViewCreateGame.isHidden = !isFromSettings
        vwHeader.isHidden = isFromSettings
        
        imgFieldInvitation?.isUserInteractionEnabled = true
        setUpPagination()
        initialSetup()
        createPublicLink()
        
        if(L102Language.isRTL == true) {
            
            for btn in btnCollectionInviteMethod {
                
                setButtonLayout(button : btn , rightEdgeInset : 16 , leftEdgeInset : 0 , horizontalAlignment : .right)
                
            }
            
        }else {
            
            for btn in btnCollectionInviteMethod {
                
                setButtonLayout(button : btn , rightEdgeInset : 0 , leftEdgeInset : 16 , horizontalAlignment : .left)
            }
        }
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        self.apiListToInviteUsers()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        
        NotificationCenter.default.removeObserver(segmentedViewController)
        NotificationCenter.default.removeObserver(self)
    }
    
    
    //MARK:- Setup SJSegmentedScrollView
    func setUpPagination() {
        
        followingVC = StoryboardScene.CreateGame.invitePlayersResultsViewController.instantiate()
        followersVC = StoryboardScene.CreateGame.invitePlayersResultsViewController.instantiate()
        recentVC    = StoryboardScene.CreateGame.invitePlayersResultsViewController.instantiate()
        lastGameVC    = StoryboardScene.CreateGame.invitePlayersResultsViewController.instantiate()
        
        followingVC?.delegate = self
        followersVC?.delegate = self
        recentVC?.delegate = self
        lastGameVC?.delegate = self
        
        guard let  followingVC = followingVC , let followersVC = followersVC ,let recentVC = recentVC, let lastGameVC = lastGameVC else {return}
        
        segmentedViewController.segmentControllers = [followingVC , followersVC , recentVC, lastGameVC]
        
        segmentedViewController.segmentViewHeight = 0.0
        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
        
        segmentedViewController.delegate = self
        segmentedViewController.view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        segmentedViewController.segmentedScrollView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        //    segmentedViewController.selectedSegmentViewColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        
        containerView.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = containerView.bounds
    }
    
    func initialSetup() {
        
        if L102Language.isRTL {
            
            segmentedViewController.delegate?.didMoveToPage!(followingVC!, segment: segmentedViewController.segments[3], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(3 , animated: true)//todo sj
            
        } else {
            
            segmentedViewController.delegate?.didMoveToPage!(followingVC!, segment: segmentedViewController.segments[0], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)//todo sj
        }
        
        segmentedViewController.segmentedScrollView.layoutIfNeeded()
        
        
        
        if let img = gameData.thumbnailURL {
            
            let imgUrl = URL(string : img)
            imgFieldInvitation?.loadImageWithUrl(with: imgUrl)
        }
        //        self.gameId = self.createPickupModal?._id
        
        if !isFromGamePickUp {
            btnSkip.setTitle(L102Language.isRTL ? "تم" : "Done".localized , for: .normal)
            btnSkip2.setTitle(L102Language.isRTL ? "تم" : "Done".localized , for: .normal)
            
            
        }else{
            
            btnSkip.setTitle("Post".localized , for: .normal)
            btnSkip2.setTitle("Post".localized , for: .normal)
            
        }
    }
    
    //MARK: - setup Layout
    
    func setButtonLayout(button : UIButton? , rightEdgeInset : CGFloat? , leftEdgeInset : CGFloat? , horizontalAlignment :UIControl.ContentHorizontalAlignment?) {
        
        guard let btn = button , let left = leftEdgeInset , let right = rightEdgeInset , let alignment = horizontalAlignment else {return}
        btn.contentHorizontalAlignment = alignment
        btn.contentEdgeInsets.right = right
        btn.contentEdgeInsets.left = left
    }
    
    //MARK: - Select Segment Title Action
    func moveSegment(_ sender: UIButton) {
        
        var count = 0
        btnCollectionMyBooking.forEach { (button) in
            
            if count != sender.tag {
                button.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.6196078431, green: 0.6196078431, blue: 0.6196078431, alpha: 1.0) : #colorLiteral(red: 0.1254901961, green: 0.1254901961, blue: 0.1254901961, alpha: 0.4), for: .normal)
            }
            count += 1
        }
        btnCollectionMyBooking[sender.tag].setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        scrollViewAnimate(sender)
    }
    
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        
        UIView.animate(withDuration: 0.25) {
            
            let btn = self.btnCollectionMyBooking[sender.tag]
            //        if let frame = self.viewSlider?.frame {
            //            var barFrame = frame
            //            barFrame.origin.x = btn.frame.origin.x
            //            barFrame.size.width = btn.frame.size.width
            //            self.viewSlider?.frame.x = barFrame.x
            //            self.view.layoutIfNeeded()
            //            self.view.setNeedsLayout()
            //        }
            //
            UIView.animate(withDuration: 0.25) { [weak self] in
                self?.point = self?.viewSlider?.center
                self?.point?.x = (btn.center.x)
                self?.viewSlider?.center = (self?.point!)!
            }
            self.viewSlider?.layoutIfNeeded()
            
        }
    }
    
    //MARK: - API Invite Users List
    
    func apiListToInviteUsers() {
        
        APIManager.shared.request(with: GameEndPoint.listToInviteUsers(gameId: gameData.gameId), completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? ListToInviteUsersModel else {return}
                
                model.data?.following?.removeAll(where: {UserSingleton.shared.arrayEligibleAccounts.contains(^$0.username)})
                model.data?.followers?.removeAll(where: {UserSingleton.shared.arrayEligibleAccounts.contains(^$0.username)})
                model.data?.recent?.removeAll(where: {UserSingleton.shared.arrayEligibleAccounts.contains(^$0.username)})
                model.data?.lastGame?.removeAll(where: {UserSingleton.shared.arrayEligibleAccounts.contains(^$0.username)})
                
                guard let followingList = model.data?.following , let followersList = model.data?.followers , let recentList = model.data?.recent, let lastGameList = model.data?.lastGame  else {return}
                
                
                
                self.arrListToInviteUsers = model.data
                // Setting Following List data
                
                if (followingList.count == 0) {
                    
                    self.followingVC?.setupEmptySearchHeader()
                    
                } else {
                    
                    self.followingVC?.invitePlayersResultsTblView.backgroundView = nil
                    self.followingVC?.followingListModel = (isfollowingList :  true , followingListModel : followingList)
                    self.followingVC?.inviteResultstDataSource?.items = followingList
                    self.followingVC?.configureInviteAllButton()
                    self.followingVC?.invitePlayersResultsTblView.reloadData()
                }
                
                // Setting Followers List data
                if (followersList.count == 0) {
                    self.followersVC?.setupEmptySearchHeader()
                } else {
                    self.followersVC?.invitePlayersResultsTblView.backgroundView = nil
                    self.followersVC?.followersListModel = (isfollowersList :  true , followersListModel : followersList)
                    self.followersVC?.inviteResultstDataSource?.items = followersList
                    self.followersVC?.configureInviteAllButton()
                    self.followersVC?.invitePlayersResultsTblView.reloadData()
                }
                // Setting Recent List data
                if (recentList.count == 0) {
                    
                    self.recentVC?.setupEmptySearchHeader()
                    
                } else {
                    
                    self.recentVC?.invitePlayersResultsTblView.backgroundView = nil
                    self.recentVC?.recentListModel = (isrecentList :  true , recentListModel : recentList)
                    self.recentVC?.inviteResultstDataSource?.items = recentList
                    self.recentVC?.configureInviteAllButton()
                    self.recentVC?.invitePlayersResultsTblView.reloadData()
                }
                
                // Setting last game List data
                if (lastGameList.count == 0) {
                    
                    self.lastGameVC?.setupEmptySearchHeader()
                    
                } else {
                    
                    self.lastGameVC?.invitePlayersResultsTblView.backgroundView = nil
                    self.lastGameVC?.lastGameListModel = (isLastGameList :  true , lastGameListModel : lastGameList)
                    self.lastGameVC?.inviteResultstDataSource?.items = lastGameList
                    self.lastGameVC?.configureInviteAllButton()
                    self.lastGameVC?.invitePlayersResultsTblView.reloadData()
                }
                
                //            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "allPlayers.invited".localized, type: .info)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //API UnInvite All
    
    func apiUnInvitePeople(playerId:Any,gameId:String){
        APIManager.shared.request(with: GameEndPoint.unInviteAll(gameId: gameId, playerId: playerId), completion: { (response) in
            switch response{
            case .success(_):
                print("uninvited all")
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "allPlayers.unInvited".localized, type: .info)
                
                self.apiListToInviteUsers()
                
            case .failure(let str, let msg):
                self.apiListToInviteUsers()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiInvitePeople(playerId : Any , gameId : String, isForAll: Bool) {
        
        APIManager.shared.request(with: GameEndPoint.invitePlayer(gameId: gameId, playerId: playerId, isForAll: isForAll, captain: false), completion: { (response) in
            
            switch response {
                
            case .success(_):
                print("invitation sent")
                
                self.apiShare(type: ShareType.GameShare.rawValue) // Sonu Game Invite
                
                if isForAll{
                    Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "allPlayers.invited".localized, type: .info)
                }
                
                
                self.apiListToInviteUsers()
                
            case.failure(let str, let msg):
                self.apiListToInviteUsers()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiRemovePlayer(playerId : Any? , gameId : String?) {
        apiRemovePlayer(gameId: gameId, playerId: playerId as? String) { (status) in
            if status {
                self.apiListToInviteUsers()
            }
            else {
                
            }
        }
    }
    
    //MARK: - Invite From whatsapp
    
    func sharingLink() -> String? {
        
        
        let date = self.inviteData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let inviteSpanishLink = "Quieres jugar a un increíble juego?🔥?\n•\n\(^self.inviteData.title)\nOn \(^date) \(^self.inviteData.time)\nHaz clic en el enlace y mira quien está jugando 👥\nLocalización 🗺\nCompartir 💵\nDespués del juego puedes.. ...calificar a los jugadores con los que has jugado ⭐ Vota por el hombre del partido 🥇 Sube el marcador y las estadísticas del juego ⚽ Sube los videos de tus goles o las fotos 🎥📸-\n-\n-Muéstranos tu Grinta 🔥\n \(^publicUrlToShare)"
        

        let msg = getInviteShareMessage(title: ^self.inviteData.title, date: ^date, time: ^self.inviteData.time,url: ^publicUrlToShare)
        
        let text = L102Language.isSpanish ? inviteSpanishLink : msg
        
        let escapedString = text.addingPercentEncoding(withAllowedCharacters:CharacterSet.urlQueryAllowed)
        return escapedString
    }
    
    
    func inviteFromWhatsapp(url : String?) {
        
        let escapedString = sharingLink()
        guard let url  = URL(string: "whatsapp://send?text=\(String(describing: ^escapedString))") else {return}
        
        if UIApplication.shared.canOpenURL(url as URL) {
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
            
        }
        else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message:"YourDeviceDoesnotSupportWhatsapp".localized, type: .info)
            
        }
    }
    @IBAction func btnGroupInvite() {
        guard let vc = storyboard?.instantiateVC(InvitePlayerByGroupsVC.self),
              let gameLink = sharingLink()
        else { return }
        vc.gameId = gameData.gameId
        vc.gameLink = gameLink
        pushVC(vc)
    }
    
    @IBAction func btnInviteByDistance() {
        guard let vc = storyboard?.instantiateVC(InviteNearbyVC.self) else { return }
        vc.modalPresentationStyle = .overCurrentContext
        vc.gameId = gameData.gameId
        present(vc, animated: false, completion: nil)
    }
    
    //MARK: - Invite From SMS
    
    func inviteFromSMS(url : String?) {
        
        ez.runThisInMainThread {
            
            if MFMessageComposeViewController.canSendText() {
                
                let smsController = MFMessageComposeViewController()
                smsController.messageComposeDelegate = self
                
                //let date = self.inviteData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM YYYY " , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                
                //let dateAR = self.inviteData.date?.miliSecondToDateStringWithLocale(format: "dd MMMM YYYY" , locale : Keys.localeAr.rawValue)
                //let weekdayAR = self.inviteData.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale : Keys.localeAr.rawValue)
                
                
                //let originalString = L102Language.isRTL != true ? "You are invited to join game : \(String(describing: /self.inviteData.title)), on \(String(describing: /date)) at  \(String(describing:  /self.inviteData.time?.lowercased())). Please open the app join us. \(String(describing: /url))"  : " تمري \(String(describing: /self.inviteData.title)) , يوم  \(String(describing: /weekdayAR)) , الموافق  \(String(describing: /dateAR)), الساعه \(String(describing:  /self.inviteData.time?.lowercased())). افتح تطبيق قرنتافاي و شاركنا التمرين \(String(describing: /url))"
                
                let date = self.inviteData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                
                
                let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^self.inviteData.title) \n التاريخ و الوقت: \(^date) \(^self.inviteData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                
                let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^self.inviteData.title) \n Date & Time: \(^date) \(^self.inviteData.time) \n Click on the link for more details! \nGrintafy your game‼️"
                
                let msg = self.getShareMessage(title: ^self.inviteData.title, date: ^date, time: ^self.inviteData.time,type:"")
                
                let text = msg
                
                //            let originalString = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/self.inviteData.title)\n\(/date) \(/self.inviteData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥\n\(/url)" : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/self.inviteData.title)\nOn \(/date) \(/self.inviteData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥\n\(/url)"
                
                smsController.body = text
                self.present(smsController, animated: true)
                
            }else {
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message:"YourDeviceDoesnoSupportMessageService".localized, type: .info)
            }
        }
    }
    
    //MARK: - BranchIO Func
    func createPublicLink() {
        
        let type = DeeplinkType.gameShared.rawValue
        let gameId = ^gameData.gameId
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        
        branchUniversalObject.contentDescription =  "Checkout this link"
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")
        branchUniversalObject.contentMetadata.customMetadata.setValue(gameId, forKey: "productId")
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
        
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                self?.publicUrlToShare = url
            }
        }
    }
    
    //MARK: - Delegate of UIMessage
    
    func messageComposeViewController(_ controller: MFMessageComposeViewController, didFinishWith result: MessageComposeResult) {
        //... handle sms screen actions
        self.dismiss(animated: true, completion: nil)
    }
    
    //MARK:- Delegate From Invite Results
    
    func unInviteAll(){
        guard let gameId = gameData.gameId else {return}
        switch self.currentSegment{
        case 0:
            let players = (self.arrListToInviteUsers?.following)?.map() { return /$0._id }
            apiUnInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId)
        case 1:
            let players = (self.arrListToInviteUsers?.followers)?.map() { return /$0._id }
            apiUnInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId)
            
        case 2:
            let players = (self.arrListToInviteUsers?.recent)?.map() { return /$0._id }
            apiUnInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId)
            
        case 3:
            let players = (self.arrListToInviteUsers?.lastGame)?.map() { return /$0._id }
            apiUnInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId)
        default:
            break
        }
    }
    
    
    func inviteUser(indexPath: IndexPath?, isForAll: Bool, isRemoveRequest: Bool) {
        
        guard let gameId = gameData.gameId  else {return}
        
        switch self.currentSegment {
            
        case 0:
            if isForAll {
                let players = (self.arrListToInviteUsers?.following?.filter() { !$0.isInvited && !$0.isRequested })?.map() { return /$0._id }
                apiInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId, isForAll: true)
                
            } else if isRemoveRequest{
                guard let userId = self.arrListToInviteUsers?.following?[^indexPath?.row]._id  else {return}
                apiRemovePlayer(playerId: userId, gameId: gameId)
            }
            else {
                guard let userId = self.arrListToInviteUsers?.following?[^indexPath?.row]._id  else {return}
                apiInvitePeople(playerId: userId, gameId: gameId, isForAll: false)
            }
            
        case 1:
            if isForAll {
                let players = (self.arrListToInviteUsers?.followers?.filter() { !$0.isInvited && !$0.isRequested })?.map() { return /$0._id }
                apiInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId, isForAll: true)
                
            } else if isRemoveRequest{
                guard let userId = self.arrListToInviteUsers?.followers?[^indexPath?.row]._id  else {return}
                apiRemovePlayer(playerId: userId, gameId: gameId)
            }
            else {
                guard let userId = self.arrListToInviteUsers?.followers?[^indexPath?.row]._id  else {return}
                apiInvitePeople(playerId: userId, gameId: gameId, isForAll: false)
            }
            
        case 2:
            if isForAll {
                let players = (self.arrListToInviteUsers?.recent?.filter() { !$0.isInvited && !$0.isRequested })?.map() { return /$0._id }
                apiInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId, isForAll: true)
                
            } else if isRemoveRequest{
                guard let userId = self.arrListToInviteUsers?.recent?[^indexPath?.row]._id  else {return}
                apiRemovePlayer(playerId: userId, gameId: gameId)
            }
            else {
                guard let userId = self.arrListToInviteUsers?.recent?[^indexPath?.row]._id  else {return}
                apiInvitePeople(playerId: userId, gameId: gameId, isForAll: false)
            }
            
        case 3:
            if isForAll {
                let players = (self.arrListToInviteUsers?.lastGame?.filter() { !$0.isInvited && !$0.isRequested })?.map() { return /$0._id }
                apiInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId, isForAll: true)
                
            } else if isRemoveRequest{
                guard let userId = self.arrListToInviteUsers?.lastGame?[^indexPath?.row]._id  else {return}
                apiRemovePlayer(playerId: userId, gameId: gameId)
            }
            else {
                
                if (^indexPath?.row < ^self.arrListToInviteUsers?.lastGame?.count){
                    
                    guard let userId = self.arrListToInviteUsers?.lastGame?[^indexPath?.row]._id  else {return}
                    apiInvitePeople(playerId: userId, gameId: gameId, isForAll: false)
                }
            }
            
        default:
            break
        }
    }
    
    
    @IBAction func actnInvitePeopleOptions(_ sender: UIButton) {
        
        switch sender.tag {
            
        case 1 :
            let vc = StoryboardScene.PickupGame.searchToFollowViewController.instantiate()
            vc.gameId = gameData.gameId
            self.pushVC(vc)
            
        case 2:
            inviteFromWhatsapp(url: publicUrlToShare)
            
        case 3:
            inviteFromSMS(url: publicUrlToShare)
            
        default:
            break
        }
    }
    
    //MARK:- Button Action
    @IBAction func actionMyBookings(_ sender: UIButton) {
        
        segmentedViewController.setSelectedSegmentAt(sender.tag, animated: true) //L102Language.isRTL ? segmentedViewController.segments.count - 1 - sender.tag : sender.tag, animated: true)
    }
    
    @IBAction func actionSkip(_ sender: UIButton) {
        
        if !isFromGamePickUp {
            
            self.popVC()
            
        } else {
            
            if self.isFromMyGamePlaceHolder == false {
                
                let viewControllers: [UIViewController] = (self.navigationController!.viewControllers) as [UIViewController];
                
                _ = self.navigationController!.popToViewController(viewControllers[abs(viewControllers.count - (isFromMyBooking ? 5 : 4))], animated: true);
                
                if viewControllers.contains(where: {$0.isKind(of: LMRootViewController.self)}){
                    
                    self.popVC(to: LMRootViewController.self)
                    
                }
                
                
            } else {
                
                if self.navigationController?.isModal == true {
                    
                    self.navigationController?.dismiss(animated: false, completion: nil)
                    
                }
                
                self.popVC(to: LMRootViewController.self)
                
            }
            
            
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = .CreateGamePopUp
            ez.topMostVC?.presentVC(vc)
        }
        
    }
    
    @IBAction func actionBack(_ sender: Any) {
        //
        //    if isFromGamePickUp {
        //
        //        self.popVC(to: LMRootViewController.self)
        //
        //    } else {
        
        self.popVC()
        //    }
    }
}

//MARK:-  SJSegmented ViewController Delegate
extension InvitePlayerViewController: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        self.moveSegment(btnCollectionMyBooking[index])
        self.currentSegment = index
    }
}

