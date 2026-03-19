//
//  InvitePlayersTOViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 06/03/24.
//  Copyright © 2024 com.example. All rights reserved.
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


class InvitePlayersTOViewController: BaseViewController , DelegateInvitePeople , MFMessageComposeViewControllerDelegate{
    
    //MARK:- Delegate From Invite Results
    func unInviteAll(){
        guard let gameId = gameData.gameId else {return}
        switch self.currentSegment{
        case 0:
            let players = (self.arrListToInviteUsers?.recommended)?.map() { return /$0._id }
            apiUnInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId)
            
        case 1:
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
                let players = (self.arrListToInviteUsers?.recommended?.filter() { !$0.isInvited && !$0.isRequested })?.map() { return /$0._id }
                apiInvitePeople(playerId: ^convertArrayIntoJson(array: players), gameId: gameId, isForAll: true)
                
            } else if isRemoveRequest{
                guard let userId = self.arrListToInviteUsers?.recommended?[^indexPath?.row]._id  else {return}
                apiRemovePlayer(playerId: userId, gameId: gameId)
            }
            else {
                guard let userId = self.arrListToInviteUsers?.recommended?[^indexPath?.row]._id  else {return}
                apiInvitePeople(playerId: userId, gameId: gameId, isForAll: false)
            }
            
        case 1:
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
    
    //MARK:-Outlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet var btnCollectionSegments: [UIButton]!
 
    @IBOutlet weak var viewGameInviteStep: UIView!
    
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var viewTryoutIviteStep: UIView!
    @IBOutlet weak var joinYourGameOrTryout: UILabel!
    @IBOutlet weak var lblSearchPeopleUsernameTxt: UILabel!
    @IBOutlet weak var lblInvitePlayersTxt: UILabel!
    @IBOutlet weak var viewPinNearBy: UIView!
    // @IBOutlet weak var viewNoData: UIView!
    //@IBOutlet weak var lblNoDataTxt: UILabel!
    
    //MARK:- Properties
    var segmentedViewController = SJSegmentedViewController()
    var selectedSegment  : SJSegmentTab?
    var recommededVC : InvitePlayersResultsViewController?
    var lastGameVC  : InvitePlayersResultsViewController?
    
    var createPickupModal : CreatePickupData?
    var gameDetailData:GameDetailData?
    var arrListToInviteUsers : ListToInviteUsersModelNew?
    var publicUrlToShare: String?
    
    var point : CGPoint?
    
    var inviteData:  (title : String? , date : String? , time : String?)
    
    var gameData : (gameId : String?, thumbnailURL : String?)
    var searchedText : String?
    var currentSegment = 0
    var captainSelected = false
    var isGameEdit:Bool = false
    //    var gameId : String?
    
    var isFromGamePickUp = false
    var isFromDiscover:Bool = false
    var isFromMyGamePlaceHolder:Bool = false
    var isFromMyBooking:Bool = false
    var isFromSettings:Bool = false
    var comeFrom: Comefrom?
    var clouserBack:((Bool)->())?
    var nearByInvite = false
    var backInviteUpdate = false

    override func viewDidLoad() {
        super.viewDidLoad()

        setUpPagination()
        initialSetup()
        createPublicLink()
        handleLocalizationAndView()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        self.apiListToInviteUsers(type: "recommended")
        self.apiListToInviteUsers(type: "lastGame")

    }
    
    override func viewWillDisappear(_ animated: Bool) {
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        
        NotificationCenter.default.removeObserver(segmentedViewController)
        NotificationCenter.default.removeObserver(self)
      //  self.clouserBack?()

    }
    
    
    //MARK:- Setup SJSegmentedScrollView
    func setUpPagination() {
        
        recommededVC = StoryboardScene.CreateGame.invitePlayersResultsViewController.instantiate()
        lastGameVC    = StoryboardScene.CreateGame.invitePlayersResultsViewController.instantiate()
        
        recommededVC?.delegate = self
        lastGameVC?.delegate = self
        
        guard let  recommededVC = recommededVC , let lastGameVC = lastGameVC else {return}
        
        segmentedViewController.segmentControllers = [recommededVC, lastGameVC]
        
        segmentedViewController.segmentViewHeight = 0.0
        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
        
        segmentedViewController.delegate = self
        segmentedViewController.view.backgroundColor = UIColor.clear
        segmentedViewController.segmentedScrollView.backgroundColor = UIColor.clear

        containerView.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = containerView.bounds
    }
    
    func initialSetup() {
        
        if L102Language.isRTL {
            
            segmentedViewController.delegate?.didMoveToPage!(recommededVC!, segment: segmentedViewController.segments[1], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(3 , animated: true)//todo sj
            joinYourGameOrTryout.textAlignment = .right
        } else {
            
            segmentedViewController.delegate?.didMoveToPage!(recommededVC!, segment: segmentedViewController.segments[0], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)//todo sj
        }
        
        lblSearchPeopleUsernameTxt?.text = "Search People by Username".localized
        segmentedViewController.segmentedScrollView.layoutIfNeeded()
        
        if nearByInvite == true{
            viewPinNearBy?.alpha = 0.3
            viewPinNearBy?.isUserInteractionEnabled = false
        }
    }
    
    @IBAction func didTapSearchPeople(_ sender: UIButton) {
        
        let vc = StoryboardScene.PickupGame.searchToFollowViewController.instantiate()
        vc.gameId = gameData.gameId
        vc.captainSelected = captainSelected
        self.pushVC(vc)
        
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
        btnCollectionSegments.forEach { (button) in
            
            if count != sender.tag {
                
                button.setTitleColor(UIColor(hexString: "#CCCCCC"), for: .normal)
                
            }
            
            count += 1
        }
        
        btnCollectionSegments[sender.tag].setTitleColor(UIColor.white, for: .normal)
        scrollViewAnimate(sender)
    }
    
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        
        UIView.animate(withDuration: 0.25) {
            
            let btn = self.btnCollectionSegments[sender.tag]
 
            UIView.animate(withDuration: 0.25) { [weak self] in
                self?.point = self?.viewSlider?.center
                self?.point?.x = (btn.center.x)
                self?.viewSlider?.center = (self?.point!)!
            }
            self.viewSlider?.layoutIfNeeded()
            
        }
    }
    
    func handleLocalizationAndView() {
        if isGameEdit{
            labelHeaderTitle.text = "Invite Players".localized
        }else{
            labelHeaderTitle.text = comeFrom == .addTryout ? "tryout.createATryout".localized : "game.createANewGame".localized
        }
        joinYourGameOrTryout.text = comeFrom == .addTryout ? "tryout.invitePeopleJoin".localized : "Invite players to your group".localized
        viewGameInviteStep.isHidden = comeFrom == .addTryout
        viewTryoutIviteStep.isHidden = !viewGameInviteStep.isHidden
        btnCollectionSegments[1].setTitle(comeFrom == .addTryout ? "tryout.lasttryout".localized : "game.lastgame".localized, for: .normal)
        if comeFrom == .addTryout{
            if L102Language.isRTL{
                lblInvitePlayersTxt?.text = "ادعوا اللاعبين"
            }
        }
    }
    
    //MARK: - API Invite Users List
    
    fileprivate func handleInviteListResponse(_ model: ListToInviteUsersModelNew,type:String) {
        
        switch (type){
            
        case "recommended":
            
            self.arrListToInviteUsers?.recommended = model.data ?? []
          
            self.recommededVC?.invitePlayersResultsTblView.backgroundView = nil
            self.recommededVC?.recommendedListModel = (isRecommededeList :  true , recommendedListModel : model.data ?? [])
            self.recommededVC?.inviteResultstDataSource?.items = model.data ?? []
            self.recommededVC?.configureInviteAllButton()
            self.recommededVC?.invitePlayersResultsTblView.reloadData()
            if (^model.data?.isEmpty){
                self.recommededVC?.setupEmptySearchHeader()
                self.recommededVC?.viewNoData.isHidden = false
            }else{
                self.recommededVC?.viewNoData.isHidden = true
            }
            
            break
            
        case "lastGame":
            
            self.arrListToInviteUsers?.lastGame = model.data ?? []
            
         
            self.lastGameVC?.invitePlayersResultsTblView.backgroundView = nil
            self.lastGameVC?.lastGameListModel = (isLastGameList :  true , lastGameListModel : model.data ?? [])
            self.lastGameVC?.inviteResultstDataSource?.items = model.data ?? []
            self.lastGameVC?.configureInviteAllButton()
            self.lastGameVC?.invitePlayersResultsTblView.reloadData()
            if (^model.data?.isEmpty){
                self.lastGameVC?.setupEmptySearchHeader()
                self.lastGameVC?.viewNoData.isHidden = false
            }else{
                self.lastGameVC?.viewNoData.isHidden = true
            }
            
            break
            
        default:
            break
        }
        
    }
    
    func apiListToInviteUsers(type:String) {
        
        APIManager.shared.request(with: GameEndPoint.inviteList(gameId: gameData.gameId, type: type), completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let model = responseValue  as? ListToInviteUsersModelNew else {return}
                
                model.data?.removeAll(where: {UserSingleton.shared.arrayEligibleAccounts.contains(^$0.username)})
                
                if (self.arrListToInviteUsers == nil){
                    
                    self.arrListToInviteUsers = model
                }
                
                self.handleInviteListResponse(model,type:type)
                
                //            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "allPlayers.invited".localized, type: .info)
                
                break
                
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
                
                self.apiListToInviteUsers(type: self.currentSegment == 0 ? "recommended" : "lastGame")
                
            case .failure(let str, let msg):
                self.apiListToInviteUsers(type: self.currentSegment == 0 ? "recommended" : "lastGame")
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiInvitePeople(playerId : Any , gameId : String, isForAll: Bool) {
        
        APIManager.shared.request(with: GameEndPoint.invitePlayer(gameId: gameId, playerId: playerId, isForAll: isForAll, captain: captainSelected), completion: { (response) in
            
            switch response {
                
            case .success(_):
                print("invitation sent")
                
                self.apiShare(type: ShareType.GameShare.rawValue) // Sonu Game Invite
                
                if isForAll{
                    Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "allPlayers.invited".localized, type: .info)
                }
                
                
                self.apiListToInviteUsers(type: self.currentSegment == 0 ? "recommended" : "lastGame")
                
            case.failure(let str, let msg):
                self.apiListToInviteUsers(type: self.currentSegment == 0 ? "recommended" : "lastGame")
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiRemovePlayer(playerId : Any? , gameId : String?) {
        apiRemovePlayer(gameId: gameId, playerId: playerId as? String) { (status) in
            if status {
                self.apiListToInviteUsers(type: self.currentSegment == 0 ? "recommended" : "lastGame")
            }
            else {
                
            }
        }
    }
    
    //MARK: - Invite From whatsapp
    
    func sharingLink() -> String? {
        
        
        let date = self.inviteData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let inviteSpanishLink = "Quieres jugar a un increíble juego?🔥?\n•\n\(^self.inviteData.title)\nOn \(^date) \(^self.inviteData.time)\nHaz clic en el enlace y mira quien está jugando 👥\nLocalización 🗺\nCompartir 💵\nDespués del juego puedes.. ...calificar a los jugadores con los que has jugado ⭐ Vota por el hombre del partido 🥇 Sube el marcador y las estadísticas del juego ⚽ Sube los videos de tus goles o las fotos 🎥📸-\n-\n-Muéstranos tu Grinta 🔥\n \(^publicUrlToShare)"
        
        //        let originalString = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/self.inviteData.title)\n\(/date) \(/self.inviteData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥\n\(/publicUrlToShare)" : L102Language.isSpanish ? inviteSpanishLink : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/self.inviteData.title)\nOn \(/date) \(/self.inviteData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥\n\(/publicUrlToShare)"
        
        
        let msg = getInviteShareMessage(title: ^self.inviteData.title, date: ^date, time: ^self.inviteData.time,url: ^publicUrlToShare)
        
        let text = L102Language.isSpanish ? inviteSpanishLink : msg
        
//        let escapedString = text.addingPercentEncoding(withAllowedCharacters:CharacterSet.urlQueryAllowed)
//        return escapedString
        return text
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
    
    @IBAction func didTapInvite(_ sender: UIButton) {
        
        let escapedString = sharingLink()
        // Create an instance of UIActivityViewController
        let activityViewController = UIActivityViewController(activityItems: [^escapedString], applicationActivities: nil)
        
        // Present the UIActivityViewController
        if let popoverController = activityViewController.popoverPresentationController {
            popoverController.sourceView = sender
            popoverController.sourceRect = sender.bounds
        }
        present(activityViewController, animated: true, completion: nil)
    }
    
//    @IBAction func btnGroupInvite() {
//        guard let vc = storyboard?.instantiateVC(InvitePlayerByGroupsVC.self),
//              let gameLink = sharingLink()
//        else { return }
//        vc.gameId = gameData.gameId
//        vc.gameLink = gameLink
//        pushVC(vc)
//    }
    
    @IBAction func didTapDone(_ sender: UIButton) {
        
        if !isFromGamePickUp {
            
            self.popVC()
            
        } else {
            
            /*if self.isFromMyGamePlaceHolder == false {
                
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
                
            }*/
            
            if self.isFromMyGamePlaceHolder == false {

                if let nav = self.navigationController {

                    let vcs = nav.viewControllers
                    let popIndex = vcs.count - (isFromMyBooking ? 5 : 4)

                    dismissAllPresented {

                        if popIndex >= 0 && popIndex < vcs.count {
                            nav.popToViewController(vcs[popIndex], animated: true)
                        } else {
                            nav.popViewController(animated: true)
                        }

                        // If LMRootViewController exists → go there
                        if let rootVC = vcs.first(where: { $0 is LMRootViewController }) {
                            nav.popToViewController(rootVC, animated: true)
                        }
                    }

                } else {

                    // Presented only
                    dismissAllPresented { }
                }

            } else {

                // Always close all presented controllers and go to root
                dismissAllPresented {
                    if let nav = self.navigationController {
                        nav.popToRootViewController(animated: true)
                    }
                }
            }
            
            
//            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
//            vc.popUpType = .CreateGamePopUp
//            ez.topMostVC?.presentVC(vc)
            UserDefaults.standard.setValue(true, forKey: "screenBackCancel")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.CreateGame.gameCreationSuccessViewController.instantiate()
            vc.gameDetailData = gameDetailData
            vc.comeFrom = comeFrom
            ez.topMostVC?.presentVC(vc)
        }
        
    }
    
    func dismissAllPresented(_ completion: @escaping () -> Void) {
        if let rootVC = getRootViewController() {
            rootVC.dismiss(animated: true, completion: completion)
        } else {
            completion()
        }
    }
    
    @IBAction func btnGroupInvite() {
//        guard let vc = storyboard?.instantiateVC(InvitePlayerByGroupsVC.self),
//              let gameLink = sharingLink()
//        else { return }
        
        let vc = StoryboardScene.PickupGame.invitePlayerByGroupsVC.instantiate()
        let gameLink = sharingLink()
        vc.gameId = gameData.gameId
        vc.gameLink = gameLink
        pushVC(vc)
    }
    
    
    @IBAction func btnNearbyClick(_ sender: UIButton) {
      //  guard let vc = storyboard?.instantiateVC(InviteNearbyVC.self) else { return }
        let vc = StoryboardScene.PickupGame.inviteNearbyVC.instantiate()
        vc.modalPresentationStyle = .overCurrentContext
        vc.gameId = gameData.gameId
        vc.clouserNearBtnUpdate = {[self] in
            viewPinNearBy?.alpha = 0.3
            viewPinNearBy?.isUserInteractionEnabled = false
            backInviteUpdate = true
        }
        present(vc, animated: false, completion: nil)
    }
    
    
    //MARK: - Invite From SMS
   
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

    
    //MARK:- Button Action
    @IBAction func actionSelectSegment(_ sender: UIButton) {
        
        segmentedViewController.setSelectedSegmentAt(sender.tag, animated: true) //L102Language.isRTL ? segmentedViewController.segments.count - 1 - sender.tag : sender.tag, animated: true)
    }
    
    @IBAction func actionSkip(_ sender: UIButton) {
        
        if !isFromGamePickUp {
            
            self.popVC()
            
        } else {
            
         /*   if self.isFromMyGamePlaceHolder == false {
                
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
                
            }*/
            
            if self.isFromMyGamePlaceHolder == false {

                if let nav = self.navigationController {

                    // 🔹 PUSH FLOW
                    let vcs = nav.viewControllers
                    let popIndex = vcs.count - (isFromMyBooking ? 5 : 4)

                    if popIndex >= 0 && popIndex < vcs.count {
                        nav.popToViewController(vcs[popIndex], animated: true)
                    } else {
                        nav.popViewController(animated: true)
                    }

                    // 🔹 If LMRootViewController exists, go there
                    if let rootVC = vcs.first(where: { $0 is LMRootViewController }) {
                        nav.popToViewController(rootVC, animated: true)
                    }

                } else {

                    // 🔹 PRESENT FLOW → close all modals
                    dismiss(animated: true)
                }

            } else {

                // 🔹 ALWAYS close all presented controllers
                if let rootVC = getRootViewController() {

                    rootVC.dismiss(animated: true) {
                        if let nav = rootVC as? UINavigationController {
                            nav.popToRootViewController(animated: true)
                        }
                    }

                } else {
                    dismiss(animated: true)
                }
            }

            
            
//            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
//            vc.popUpType = .CreateGamePopUp
//            ez.topMostVC?.presentVC(vc)
            
            let vc = StoryboardScene.CreateGame.gameCreationSuccessViewController.instantiate()
            ez.topMostVC?.presentVC(vc)
        }
        
    }
    
    func getRootViewController() -> UIViewController? {
        if #available(iOS 13.0, *) {
            return UIApplication.shared
                .connectedScenes
                .compactMap { $0 as? UIWindowScene }
                .flatMap { $0.windows }
                .first { $0.isKeyWindow }?
                .rootViewController
        } else {
            return UIApplication.shared.keyWindow?.rootViewController
        }
    }
    
    @IBAction func actionBack(_ sender: Any) {
        clouserBack?(backInviteUpdate)
        self.popVC()
    }
}

//MARK:-  SJSegmented ViewController Delegate
extension InvitePlayersTOViewController: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        self.moveSegment(btnCollectionSegments[index])
        self.currentSegment = index
        
    }
}

