//
//  LMRootViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import Alamofire

class LMRootViewController: LMSideBarController , LMSideBarControllerDelegate ,UIGestureRecognizerDelegate {
    
    var istwitterAnimationEnable  = false
    weak var leftVc : LeftMenuViewController?//
    let reachabilityManager = Alamofire.NetworkReachabilityManager(host: "www.google.com")

    override func viewDidLoad() {
        
        self.panGestureEnabled = false
        super.viewDidLoad()

        self.intialSetup()

        startNetworkReachabilityObserver()
    }

  /*  func startNetworkReachabilityObserver() {
        
        reachabilityManager?.listener = { status in
            switch status {
                
            case .notReachable:
                NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.internetDisconnected.get()), object: nil)
                print("The network is not reachable")
                
            case .unknown :
                print("It is unknown whether the network is reachable")
                
            case .reachable(.ethernetOrWiFi), .reachable(.wwan):
                DispatchQueue.main.async {
                    SocketIOManager.sharedInstance.internetResumed()
                    NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.internetonnected.get()), object: nil)
                }
            }
        }
        
        // start listening
        reachabilityManager?.startListening()
    }*/
    
    func startNetworkReachabilityObserver() {
        reachabilityManager?.startListening { status in
            switch status {
            case .notReachable:
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: NotificationNames.internetDisconnected.get()), object: nil)
                print("The network is not reachable")
                
            case .unknown:
                print("It is unknown whether the network is reachable")
                
            case .reachable(.ethernetOrWiFi), .reachable(.cellular):
                DispatchQueue.main.async {
                    SocketIOManager.sharedInstance.internetResumed()
                    NotificationCenter.default.post(name: NSNotification.Name(rawValue: NotificationNames.internetonnected.get()), object: nil)
                }
            }
        }
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    deinit {
        debugPrint("Deinit",self.className)
        NotificationCenter.default.removeObserver(self)
        reachabilityManager?.stopListening()
    }
    
    //MARK: - Custom Method
 
    func intialSetup() {
    
        leftVc = StoryboardScene.Home2.leftMenuViewController.instantiate()
        
        // Do any additional setup after loading the view.
        
        // Init side bar styles
        let sideBarDepthStyle : LMSideBarDepthStyle =  LMSideBarDepthStyle()
        let width = UIScreen.main.bounds.size.width * 0.711
        sideBarDepthStyle.menuWidth = width//(width > 256) ? width : 256
        
        // Init view controllers
        
        // Setup side bar controller
        self.delegate =  self
        
        
        self.setMenuView(leftVc, for: L102Language.currentAppleLanguage() == "en" || L102Language.currentAppleLanguage().lowercased().contains("es") ? .left : .right)

        self.setSideBarStyle(sideBarDepthStyle, for: L102Language.currentAppleLanguage() == "en" || L102Language.currentAppleLanguage().lowercased().contains("es") ? .left : .right)
        
         
        //Set Content View Controller
        self.leftVc?.homeTabVC?.isTwitterAnimationEnable = self.istwitterAnimationEnable
        self.contentViewController = leftVc?.homeTabVC
        
         if Utility.shared.guestLogin() {
            return
         }
  
        SocketIOManager.sharedInstance.updateIsOnlineLastSeenStatus(LastSeenStatus(isOnline: true).toJSON())
        
        // Add observer to on Push Notification
        NotificationCenter.default.addObserver(self, selector: #selector(pushActive), name: .handleActivePushNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(pushInActive), name: .handleInActivePushNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(getLatestUnreadChatCount), name: NSNotification.Name(rawValue:NotificationNames.getLatestChatCount.get()), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(checkUnreadNotificationCount), name: .checkUnreadNotificationCount, object: nil)
        
        self.apiNotificationCount()
        
        guard let userInfo = UserDefaults.standard.object(forKey: "NotiKillState")  else {return}
        
       
        Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] (timer) in
            
            if (UserSingleton.shared.loggedInUser?.data?._id == nil){
                timer.invalidate()
            }
            
            if UserSingleton.shared.isAppEnteredToHomePage {
                timer.invalidate()
                self?.handleNotification(userInfo: userInfo as! [String : Any], isActive: true)
                UserDefaults.standard.removeObject(forKey: "NotiKillState")
            }
        }
       
    }
    
    //MARK: - SIDE BAR DELEGATE
    
    func sideBarController(_ sideBarController: LMSideBarController!, willShowMenuViewController menuViewController: UIViewController!) {
    }
    
    func sideBarController(_ sideBarController: LMSideBarController!, didShowMenuViewController menuViewController: UIViewController!) {
    }
    
    func sideBarController(_ sideBarController: LMSideBarController!, willHideMenuViewController menuViewController: UIViewController!) {
    }
    
    func sideBarController(_ sideBarController: LMSideBarController!, didHideMenuViewController menuViewController: UIViewController!) {
    }
    
    
    //MARK: - Handle Push Notification
    
    @objc func pushActive (_ notification: Notification) {
        
        self.handleNotification(userInfo: notification.userInfo as! [String : Any], isActive: true)
        UserDefaults.standard.setValue(true, forKey: "StopVideoplayy")
        UserDefaults.standard.synchronize()
    }
    
    @objc func pushInActive (_ notification: Notification) {
        
        self.handleNotification(userInfo: notification.userInfo as! [String : Any], isActive: false)

    }
    
    func handleNotification(userInfo: [String : Any] , isActive : Bool) {
        
        print(userInfo)
        UserDefaults.standard.setValue(true, forKey: "StopVideoplayy")
        UserDefaults.standard.synchronize()
        if let type = userInfo["type"]  as? String {
            
            switch type {
                
            case "SPL":
                guard let splValue = userInfo["spl"] as? String else {return}
                let leagueValueID = userInfo["leagueId"] as? String
                    
                
                if splValue == "true"{
                    self.leftVc?.homeTabVC?.selectedIndex = 2
                    
                    //NotificationCenter.default.post(name: .pushPredictionNotification, object: nil)
                    NotificationCenter.default.post(
                        name: .pushPredictionNotification,
                        object: nil,
                        userInfo: ["leagueId": leagueValueID ?? ""]
                    )

                }
            case "CONTACT_REGISTERED":
                
                
                debugPrint(userInfo["senderId"])
                
                guard let reqId = userInfo["senderId"] as? String else {return}
                UserSingleton.shared.isCameFromNotification = true
                self.openOtherUserProfile(userId : reqId)

                
            case "FOLLOWING":
                guard let reqId = userInfo["requestId"] as? String else {return}
                self.openOtherUserProfile(userId : reqId)
                UserSingleton.shared.isCameFromNotification = true

                
            case "PROFILE_VIEW":
                
                UserSingleton.shared.isCameFromNotification = true
                ez.runThisAfterDelay(seconds: 1) {
                    self.leftVc?.homeTabVC?.selectedIndex = 4
                }
                
            case "CHECK_GAMES":
                
                UserSingleton.shared.isCameFromNotification = true
                ez.runThisAfterDelay(seconds: 1) {
                    self.leftVc?.homeTabVC?.selectedIndex = 2
                }
                
            case "PLAYERS_FULL" ,"GAME_MODIFIED" , "GAME_START" , "CASH_PAID"  :
                
                UserSingleton.shared.isCameFromNotification = true
                guard let gameId = userInfo["requestId"] as? String else {return}
                guard let createdBy = userInfo["createdBy"] as? String else {return}
                UserSingleton.shared.isCameFromNotification = true
                self.openGameDetail(gameId: gameId, isPlayed: false , isOwner : createdBy == UserSingleton.shared.loggedInUser?.data?._id , isDeclind : nil, gameType: nil)
                
            case "FOLLOW_GAME":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                self.openGameDetail(gameId: gameId, isPlayed: false , isOwner : false, isDeclind : nil, gameType: .SendRequest)
                
            case "PAY_STC_TO_JOIN","GAME_CANCELLED":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                let createdBy = ^(userInfo["createdBy"] as? String)
                self.openGameDetail(gameId: gameId, isPlayed: false , isOwner : createdBy == UserSingleton.shared.loggedInUser?.data?._id, isDeclind : nil, gameType: nil)
                
            case "TEAM_FINAL", "PREPARE_TEAM"  :
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                guard let createdBy = userInfo["createdBy"] as? String else {return}
                
//                
//                self.openGameDetail(gameId: gameId, isPlayed: false , isOwner : createdBy == UserSingleton.shared.loggedInUser?.data?._id , isDeclind : nil, shouldOpenTeamSorting : true, gameType: nil)
                
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                vc.gameId = gameId
                vc.shouldOpenTeamSorting = true
                self.pushVC(vc)
            case "TEAM_FORMATION" :
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                guard let createdBy = userInfo["createdBy"] as? String else {return}
                
                self.openGameDetail(gameId: gameId, isPlayed: false, isOwner: createdBy == UserSingleton.shared.loggedInUser?.data?._id, isDeclind: nil, isOpenBroadcast: false, isOpenVoting: false, shouldOpenTeamSorting: true, gameType: nil, shouldOpenTeamFormation: true)
                
            case  "GAME_BROADCAST":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                guard let createdBy = userInfo["createdBy"] as? String else {return}
                self.openGameDetail(gameId: gameId, isPlayed: false , isOwner : createdBy == UserSingleton.shared.loggedInUser?.data?._id , isDeclind : nil , isOpenBroadcast: true, gameType: nil)
                
            case "REQUEST_ACTION":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                guard let createdBy = userInfo["createdBy"] as? String else {return}
                let isDeclined = userInfo["isDeclined"]
                self.openGameDetail(gameId: gameId, isPlayed: false , isOwner : createdBy == UserSingleton.shared.loggedInUser?.data?._id , isDeclind : isDeclined as? Bool, gameType: nil)
               
            case "MAN_OF_MATCH":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                self.openGameDetail(gameId: gameId, isPlayed: true , isOwner : true, isDeclind : nil, gameType: nil)
                
            case "RATING_REMINDER" , "NO_SHOW_GAME" :
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                guard let createdBy = userInfo["senderId"] as? String else {return}
                self.openGameDetail(gameId: gameId, isPlayed: true , isOwner : createdBy == UserSingleton.shared.loggedInUser?.data?._id, isDeclind : nil, gameType: nil)
                
            case "MAN_OF_MATCH_REMINDER":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                guard let createdBy = userInfo["senderId"] as? String else {return}
                self.openGameDetail(gameId: gameId, isPlayed: true , isOwner : createdBy == UserSingleton.shared.loggedInUser?.data?._id , isDeclind : nil , isOpenBroadcast: false , isOpenVoting: true, gameType: nil)
                
            case "PROFILE_VISITS":
                openNotificationsPage()
                break
                
            case "NEARBY_INVITE":
                
                openNotificationsPage()
                break
            case  "JOIN_REQUEST" , "JOIN_INVITE" , "PEOPLE_IN_GAME" , "PLAYER_FULL" , "BOOKING_ACCEPTED" , "BOOKING_REJECTED"  , "RATE_FIELD" , "BOOKING_CANCELLED" , "PROMO_ADDED" , "STANDBY_ASK", "ADMIN_GRINTAFY" , "CASH" , "WITHDRAW_GAME","REMOVED_GAME", "VERIFIED_ORGANIZER","GAME_AROUND","NEW_TRYOUT" :
                
                UserSingleton.shared.isCameFromNotification = true

                
                
                if (type == "ADMIN_GRINTAFY"){
                    
                    if let broadcastId = (userInfo["broadcastId"] as? String){
                        apiClickBroadCast(broadcastId:broadcastId)
                    }
                    
                    if let gameId = (userInfo["gameId"] as? String){
                        
                        self.getGameStatus(gameId: gameId, completion: { completion in
                            
                            if (completion){
                                
                                EventsManager.logEvent(withNameString: "ADMIN_GRINTAFY_GAME_PUSH", infoDictionary: [:])
                                
                                self.apiGetGameDetailsAutoCheckOfRedirectionPage(gameId: gameId)
                                
                            }
                        })
                                           
                        return
                    }
                    
                    if let postId = (userInfo["postId"] as? String){
                        EventsManager.logEvent(withNameString: "ADMIN_GRINTAFY_POST_PUSH", infoDictionary: [:])

                        self.postDetailVC(postId: postId)
                        return
                    }
                    
                    openNotificationsPage()
                    
                    
                    
                }else{
                    
                    openNotificationsPage()
                    
                }
                
                break
//                self.popVC(to: LMRootViewController.self)
//                let tabBarVc =  self.leftVc?.homeTabVC
//
//                if  let vc  =  self.contentViewController as? HomeTabBarViewController {
//                    vc.selectedIndex = 4
//
//                }else {
//
//                    self.leftVc?.sideBarController.showMenuViewController(in: L102Language.isRTL ? .right : .left)
//                    self.contentViewController = self.leftVc?.mainPageViewController
////                    self.contentViewController = self.leftVc?.homeTabVC
//                    self.leftVc?.homeTabVC?.selectedIndex = 4
//
//                    ez.runThisAfterDelay(seconds: 0.5, after: {
//
//                        self.leftVc?.sideBarController.hideMenuViewController(true)
//
//                    })
//                }
//
//                if tabBarVc?.selectedIndex == 4 {
//
//                    if let vc1  = tabBarVc?.viewControllers?[4] as? NotificationsViewController{
//                        vc1.pageNumber = 1
//                        vc1.apiGetNotification(router: NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
//                    }
//                }
                
            case "STANDBY_MOVED":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
              //  guard let createdBy = userInfo["createdBy"] as? String else {return}
                self.openJoinedList(gameId : gameId , isPlayed : false , isOwner : true , isDeclind : nil ,gameType: nil)

            case  "POST_LIKE" , "POST_COMMENT" , "TAGS" :
                
                UserSingleton.shared.isCameFromNotification = true

                NotificationCenter.default.post(name: NSNotification.Name(rawValue: NotificationNames.postFeedCreated.get()), object: nil, userInfo: ["isPostCreated" : true])
                guard let postId = userInfo["postId"] as? String else {return}
                self.postDetailVC(postId : postId)
                
            case "RATE_PLAYER":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let reqId = userInfo["ratingId"] as? String else {return}
                self.apiGetRatingByIndividual(ratingId: reqId)
                
            case "NEW_FEED":
                
                UserSingleton.shared.isCameFromNotification = true

                redDotFeeds?.isHidden = false
                guard let postId = userInfo["requestId"] as? String else {return}
                self.postDetailVC(postId : postId)
                
            case "TOTM":
                
                UserSingleton.shared.isCameFromNotification = true

                redDotFeeds?.isHidden = false
                guard let postId = userInfo["requestId"] as? String else {return}
                self.openTopRanking(postId: postId, isForMonth: true)
                
            case "TOTW":
                
                UserSingleton.shared.isCameFromNotification = true

                redDotFeeds?.isHidden = false
                guard let postId = userInfo["requestId"] as? String else {return}
                self.openTopRanking(postId: postId, isForMonth: false)
                
            case "GROUPMSG" :
                
                UserSingleton.shared.isCameFromNotification = true

                newGroupMessageRecieved(userInfo)
                NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.gameGroup])
                
            case "NEW_GROUP_MSG", "NEW_GROUP":
                
                UserSingleton.shared.isCameFromNotification = true

                newCustomGroupMessageRecieved(userInfo)
                NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.customGroup])
                
            case "GLIVE_RATINGS":
                
                UserSingleton.shared.isCameFromNotification = true

                openGliveRatingsSection()
                
            case "GLIVE_STARTED":
                
                UserSingleton.shared.isCameFromNotification = true

                let gameId = userInfo["gameId"] as? String
                openGliveStreaming(gameId)
                
            case "MESSAGE" :
                UserSingleton.shared.isCameFromNotification = true

                newMessageRecieved(userInfo , false)
                
            case "CHECK_REQUESTS":
                
                UserSingleton.shared.isCameFromNotification = true

                guard let gameId = userInfo["requestId"] as? String else {return}
                openGameDetailForRedirectionToRequested(gameId: gameId)
                
            case "ORG_RATE":
                
                UserSingleton.shared.isCameFromNotification = true

                print("fewf")
                
                                let chatID =  userInfo["requestId"] as? String
                                let rateID =  userInfo["ratingId"] as? String
                
                                self.openOrgRatingDetail(ratingId: ^rateID)
                
            case "MULTI_GAME_AROUND":
                
                UserSingleton.shared.isCameFromNotification = true

                let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
                vc.idOfMultipleGameAround = userInfo["_id"] as? String
                vc.isNeedBackButton = true
                ez.topMostVC?.pushVC(vc)
                
                break
                
                
            case "MULTI_WISH_FOR_BDAY","WISH_FOR_BDAY":
                
                UserSingleton.shared.isCameFromNotification = true

                let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
                vc.idOfMultipleBirthday = userInfo["_id"] as? String
                vc.isNeedBackButton = true
                ez.topMostVC?.pushVC(vc)
          
                
            default:
                break
                
            }
        }
    }
    
    func openNotificationsPage(){
        
        let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
        vc.isNeedBackButton = true
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    
    func openOrgRatingDetail(ratingId:String){
        
        let vc = StoryboardScene.SideMenu.organiserRatingDetailViewControler.instantiate()
        vc.ratingId = ratingId
        ez.topMostVC?.pushVC(vc)
        
    }
    
    func apiClickBroadCast(broadcastId:String?) {
        
        APIManager.shared.request(with: HomeEndPoint.clickBroadcast(broadcastId: broadcastId) , completion: { (response) in
            
            switch response {
            case .success(_): break

                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
        
    }
    
    //Handle New Msg
    func newMessageRecieved(_ userInfo : [String : Any] , _ isGropChat : Bool? ) {
        self.getLatestUnreadChatCount()
        guard let userId = userInfo["requestId"] as? String , let name = userInfo["fullName"] as? String  else {return}
        if let topVC = ez.topMostVC as? ChatViewController  {
            
            if(^topVC.recieverData?.id == userId){
                
            }else {
                topVC.popVC()
                initiateChat(userId, name,  userInfo["profilePicURL"] as? String)
            }
        }else {
            initiateChat(userId, name,  userInfo["profilePicURL"] as? String)
        }
    }
    
    func newGroupMessageRecieved(_ userInfo : [String : Any]) {
        self.getLatestUnreadChatCount()
        guard let userId = userInfo["requestId"] as? String , let name = userInfo["gameName"] as? String  else {return}
        if let topVC = ez.topMostVC as? ChatViewController  {
            
            if(^topVC.recieverData?.id == userId){
            }else {
                topVC.popVC()
                initiateGrpChat(userId, name: name, img: "", nil, chatType: .gameGroup)
            }
        } else {
            initiateGrpChat(userId, name: name,  img: "", nil, chatType: .gameGroup)
        }
    }
    
    func postDetailVC (postId:String?) {
        
        APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: postId) , completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PostDetailModel else {return}
                guard let data = responses.data else {return}
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: { [weak self] in
                    
//                    let vc = StoryboardScene.Feed2.feedViewController.instantiate()
//                    vc.feed = data
//                    vc.pageType = .items
//                    vc.shouldBackBtnHide = false
//                    vc.isFromNotification = true
//                    self?.pushVC(vc)
                    
                    let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                    vc.arrDataSource = [data]
                    vc.selectedIndex = 0
//                        vc.isComingFromVC = IsComingFrom.successStories
                    ez.topMostVC?.pushVC(vc)
                    
                })
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
        
        //        let vc = StoryboardScene.Home.postDetailViewController.instantiate()
        //        vc.postId = model.PostData?._id
        //        pushVC(vc)
    }
    
    func newCustomGroupMessageRecieved(_ userInfo : [String : Any]) {
        self.getLatestUnreadChatCount()
        guard let groupId = userInfo["requestId"] as? String else {return}
        let groupName = userInfo["groupName"] as? String
        let groupImage = userInfo["groupImage"] as? String
        
        if let topVC = ez.topMostVC as? ChatViewController  {
            
            if(^topVC.recieverData?.id == groupId){
            } else {
                topVC.popVC()
                initiateGrpChat(groupId, name: ^groupName, img: ^groupImage, nil, chatType: .customGroup)
            }
        } else {
            initiateGrpChat(groupId, name: ^groupName,  img: ^groupImage, nil, chatType: .customGroup)
        }
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetailsAutoCheckOfRedirectionPage(gameId: String?) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: nil, isCreator: nil, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):

                guard let response = responseValue  as? GameDetailModel else {return}
                
                if (^response.data?.completed){
                    
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                //    let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                   // vc.gameDetailModel = response
                    vc.gameId = response.data?._id
                    self.pushVC(vc)
                    
                }else{
                   // let vc =  R.storyboard.play.gameDetailPlayerViewController()!

                 //   let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                   // vc.gameDetailModel = response
                    vc.gameId = response.data?._id
                    self.pushVC(vc)
                }
           
                
            case.failure(let str, let _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func openGliveRatingsSection() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.ratingByPeopleViewController.instantiate()
        vc.loadListType = .gLive
        pushVC(vc)
    }
    
    func openGliveStreaming(_ id: String?) {
        /*
        guard let vc = R.storyboard.gLive.liveGameStreamingViewController() else {return}
        vc.gameId = id
        pushVC(vc)
         */
    }
    
    
    ///MARK:- TO Start Chat with other user
    func initiateChat(_ userId : String ,_  name : String ,_ profilePicURL : String? , _ delegate : DelegateMsgRead? = nil , _ indexPath :  IndexPath? = nil) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.delegate = delegate
        vc.indexPath = indexPath
        vc.txtViewWriteText?.resignFirstResponder()
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        ez.topMostVC?.pushVC(vc)
    }
    
    ///MARK:- TO Start Grop Chat with Player in A game
    func initiateGrpChat(_ gameId : String? , name : String? , img : String? , _ model : GameDetailData?, chatType: ChatType) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.chatType = chatType
        vc.txtViewWriteText?.resignFirstResponder()
        vc.recieverData = (id : gameId , name : name, profilePicURL : img)
        ez.topMostVC?.pushVC(vc)
    }
    
    @objc func checkUnreadNotificationCount  (_ notification: Notification) {
        
        self.apiNotificationCount()
    }
    
    
    //MARK: - apiNotificationCount 
    
    func apiNotificationCount () {
    
      /*  APIManager.shared.request(with:  NotificationEndPoint.unreadNotificationCount , completion: {
            [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                print(response)
                guard let model = responseValue  as? UnReadNotificationModel else {return}
                guard let notiData = model.data else { return}
                
                NotificationCenter.default.post(name: .RefreshMyBookingScreen , object: nil , userInfo: nil)
                NotificationCenter.default.post(name: .RefreshMyGameScreen , object: nil , userInfo: nil)
                
                UserSingleton.shared.unreadNotificationCount = ^notiData.unReadCount
                
                if notiData.unReadCount != 0 {
                    
                    self?.leftVc?.homeTabVC?.viewControllers?.forEach({ vc in
                        (vc as? BaseTabViewController)?.redDotNotification?.isHidden = false
                    })
                    
                    redDotNotif?.isHidden = false
              
                }else {
                    
                    self?.leftVc?.homeTabVC?.viewControllers?.forEach({ vc in
                        (vc as? BaseTabViewController)?.redDotNotification?.isHidden = true
                    })
                    
                    redDotNotif?.isHidden = true

                    
                }
                
             case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: false)*/
    }
    
    
    //MARK: - Detail ViewController when clicked ON Push
    
    
    // View Other Profile
    func openOtherUserProfile(userId : String) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        ez.topMostVC?.pushVC(vc)
    }
    
    
    // postDetail
    func postDetailVC (postId : String) {
//        let vc = StoryboardScene.Home.postDetailViewController.instantiate()
//        vc.postId = postId
//        ez.topMostVC?.pushVC(vc)
  
      
            APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: postId) , completion:  { [weak self] (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    guard let responses = responseValue  as? PostDetailModel else {return}
                    guard let data = responses.data else {return}
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: { [weak self] in

//                        let vc = StoryboardScene.Feed2.feedViewController.instantiate()
//                        vc.feed = data
//                        vc.pageType = .items
//                        vc.shouldBackBtnHide = false
//                        vc.isFromNotification = true
//                        self?.pushVC(vc)
                        
                        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                        vc.arrDataSource = [data]
                        vc.selectedIndex = 0
//                        vc.isComingFromVC = IsComingFrom.successStories
                        ez.topMostVC?.pushVC(vc)

                    })

                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
                
            }, loader: true)

            
    //        let vc = StoryboardScene.Home.postDetailViewController.instantiate()
    //        vc.postId = model.PostData?._id
    //        pushVC(vc)
    }
    
    //top ranking
    func openTopRanking(postId: String, isForMonth: Bool) {
        if let teamVC = R.storyboard.sideMenu.teamOfTheMonthViewController() {
            teamVC.isForMonth = isForMonth
            teamVC.postId = postId
            ez.topMostVC?.pushVC(teamVC)
        }
    }
    
    //MARK: - Api's Get Rating Of Individual Player
    func apiGetRatingByIndividual (ratingId : String?) {
        
        APIManager.shared.request(with: GameEndPoint.ratingByIndividual(ratingId: ratingId), completion:  { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let model = responseValue  as? RatingByIndividualModel else {return}
                guard let ratingByIndividualData = model.data else {return}
                
                self?.openRaintgPlayerVC(model : ratingByIndividualData)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    //Open RatingPLayerVC
    func openRaintgPlayerVC(model : RatingByIndividualData) {
        
        DispatchQueue.main.async { [weak self] in
            
            let vc = StoryboardScene.MyGames.playerRatingViewController.instantiate()
            
            vc.playerPreFillData = model
            vc.isFromRatePlayer = true
            
            self?.pushVC(vc)
            
        }
        
    }
    
    //MARK: - openGameDetail
    func openGameDetail(gameId : String , isPlayed : Bool , isOwner : Bool , isDeclind : Bool? , isOpenBroadcast : Bool? = false , isOpenVoting : Bool = false, shouldOpenTeamSorting : Bool = false, gameType: GameSectionType?, shouldOpenTeamFormation : Bool = false ) {
        
        if isOwner == false && isDeclind == true {
            
        } else {
            let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
            
//            APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId , gameType: isPlayed ?  GameSectionType.Played.rawValue.toString : isOwner ?  GameSectionType.Created.rawValue.toString : (gameType == .SendRequest ? GameSectionType.SendRequest.rawValue.toString : GameSectionType.Upcoming.rawValue.toString) , isCreator: nil, timeZone: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId , timeZone: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
                switch response {
                    
                case .success(let responseValue):
                    
                    guard let self = self else {return}
                    guard let response = responseValue  as? GameDetailModel else {return}
                    
                    if (shouldOpenTeamSorting){
                        
                        self.openTeamSorting(gameDetails: response, type: nil, shouldShowTeamFormation: false)
                        
                    }else if (shouldOpenTeamFormation){
                        
                        self.openTeamSorting(gameDetails: response, type: nil, shouldShowTeamFormation: true)
                        
                    }else if isPlayed {
//                        let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                       // let vc = R.storyboard.play.gameDetailPlayerViewController()!
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                      //  vc.gameDetailModel = response
                     //   vc.gameSectionType = isPlayed ? GameSectionType.Played :  isOwner ?   GameSectionType.Created : (gameType == .SendRequest ? .SendRequest : GameSectionType.Upcoming)
                        vc.gameId = response.data?._id
                        vc.isCreator = isOwner
                        vc.isOpenVoting = isOpenVoting
                        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
//                        vc.shouldShowTeamFormation = shouldOpenTeamFormation
                        self.pushVC(vc)
                        
                        if isOpenBroadcast == true {
                            vc.openAnnouncementVC()
                        }
                        
                    } else {
                      //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                      //  vc.gameId = response.data?._id

                    //    let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                        vc.gameDetailModel = response
//                        vc.gameSectionType = gameType == nil ? nil : (isPlayed ? GameSectionType.Played :  isOwner ?   GameSectionType.Created : (gameType == .SendRequest ? .SendRequest : GameSectionType.Upcoming))
                        vc.gameId = response.data?._id
                        vc.isCreator = isOwner
                        vc.isOpenVoting = isOpenVoting
                        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
                        vc.shouldShowTeamFormation = shouldOpenTeamFormation
                        self.pushVC(vc)
                        
                        if isOpenBroadcast == true {
                            ez.runThisAfterDelay(seconds: 0.5) {
                                vc.openAnnouncementVC()
                            }
                            
                        }
                    }
                    
                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
            }, loader: true)
        }
    }
    
    func openTeamSorting(gameDetails:GameDetailModel?,type:GameSectionType?,shouldShowTeamFormation:Bool = false) {
        guard let gameDetails = gameDetails else {
            return
        }
        if UserSingleton.shared.isGrintafyPlus /*&& UserSingleton.shared.menuModal?.packageEnum != .dreamer*/{
            var shouldHitAutoShuffle = false
            
            if ^gameDetails.data?.counts?.joined == 0{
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
                teamSortingVC.gameSectionType = self.getGameType(keyType:^gameDetails.data?.keyType)
                teamSortingVC.gameStarted = gameDetails.data?.started ?? false
                if shouldShowTeamFormation{
                    teamSortingVC.shouldShowTeamFormation = shouldShowTeamFormation
                }
                
                teamSortingVC.shouldAutoShuffle = shouldHitAutoShuffle
                shouldHitAutoShuffle = false
                
                self.pushVC(teamSortingVC)
            }
            
            
            if shouldHitAutoShuffle {
                UtilityFunctions.showWithOk(alert: "alertTitle.alert".localized, message: "sorting.memberChanged".localized, buttonTitle: "buttonTitle.ok".localized, buttonOk: {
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
    
    
    //MARK: - openGameDetail
    func openJoinedList(gameId : String , isPlayed : Bool , isOwner : Bool , isDeclind : Bool? , isOpenBroadcast : Bool? = false , isOpenVoting : Bool = false, shouldOpenTeamSorting : Bool = false, gameType: GameSectionType?, shouldOpenTeamFormation : Bool = false ) {
        
        if isOwner == false && isDeclind == true {
            
        } else {
            let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
            
//            APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId , gameType: isPlayed ?  GameSectionType.Played.rawValue.toString : isOwner ?  GameSectionType.Created.rawValue.toString : (gameType == .SendRequest ? GameSectionType.SendRequest.rawValue.toString : GameSectionType.Upcoming.rawValue.toString) , isCreator: nil, timeZone: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId , timeZone: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
                switch response {
                    
                case .success(let responseValue):
                    
                    guard let self = self else { return }
                    guard let response = responseValue  as? GameDetailModel else {return}
                    
                    if isPlayed {
//                        let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                      //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                        vc.gameDetailModel = response
//                        vc.gameSectionType = isPlayed ? GameSectionType.Played :  isOwner ?   GameSectionType.Created : (gameType == .SendRequest ? .SendRequest : GameSectionType.Upcoming)
                        vc.gameId = response.data?._id
                        vc.isCreator = isOwner
                        vc.isOpenVoting = isOpenVoting
                        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
                        //                        vc.shouldShowTeamFormation = shouldOpenTeamFormation
                        self.pushVC(vc)
                        
                        if isOpenBroadcast == true {
                            vc.openAnnouncementVC()
                        }
                        
                    } else {
                        //let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                     //   let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                       // vc.gameId = response.data?._id
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                        vc.gameDetailModel = response
//                        vc.gameSectionType = isPlayed ? GameSectionType.Played :  isOwner ?   GameSectionType.Created : (gameType == .SendRequest ? .SendRequest : GameSectionType.Upcoming)
                        vc.gameId = response.data?._id
                        vc.isCreator = isOwner
                        vc.isFromNotification = true
                        self.pushVC(vc)
                        
                        if isOpenBroadcast == true {
                            vc.openAnnouncementVC()
                        }
                    }
                    
                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
            }, loader: true)
        }
    }
    
    
    
    func openGameDetailForRedirectionToRequested(gameId : String) {
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let router = GameEndPoint.getGameDetails(gameId: gameId,
                                                 timeZone: String(format:"%i", dateOffset))
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let self = self else { return }
                let index = 1 // index of request (Calculated in Game detail screen)
                guard let response = responseValue  as? GameDetailModel else {return}
                let vc = StoryboardScene.MyGames.teamStatusViewController.instantiate()
                vc.gameData = (gameId : response.data?._id , setSelectedIndexAt : L102Language.isRTL ? (^response.data?.isStcPay ? 2 - index : 3 - index)  : index)
                vc.gameDetails = response.data
                ez.topMostVC?.pushVC(vc)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }

    //MARK: - Unread chat count
    @objc func getLatestUnreadChatCount() {
//        APIManager.shared.request(with: HomeEndPoint.unreadChatCount, completion: { [weak self] (response) in
//            self?.handleChatCountResponse(response: response)
//            }, loader: false)
        
        APIManager.shared.request(with: HomeEndPoint.chatDot, completion: { [weak self] (response) in
            self?.handleChatCountResponse(response: response)
            }, loader: false)
    }
    
    func handleChatCountResponse(response: Response) {
        switch response {
        case .success(let data):
//            guard let unreadCountData = data as? ChatCountData else { return }
//            UserSingleton.shared.unreadChatCount = unreadCountData.count
            guard let unreadCountData = data as? DotStatus else { return }
            UserSingleton.shared.isShowChatDot = unreadCountData.dot
            NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: unreadCountData.dot)
            
        case .failure(let errorMsg, _):
            if errorMsg != "cancelled" { //not if cancelled
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            }
        }
    }
}
