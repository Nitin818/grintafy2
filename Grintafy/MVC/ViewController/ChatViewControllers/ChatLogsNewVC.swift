//
//  ChatLogsNewVC.swift
//  Grintafy
//
//  Created by admin on 03/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import PullToRefreshKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SideMenu
import FirebaseAnalytics
import IBAnimatable

class ChatLogsNewVC: UIViewController {
    
    @IBOutlet weak var lblSearchTxt: UILabel!
    @IBOutlet weak var tblViewChat: UITableView!
    @IBOutlet weak var lblNotificationMsg: UILabel!
    @IBOutlet weak var lblNotificationTime: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblGrintafyNotificationTxt: UILabel!
    @IBOutlet weak var arrowChatNeww: UIImageView!
    @IBOutlet weak var lblNotDescHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    @IBOutlet weak var lblNotDescTextTrailingConstraint: NSLayoutConstraint! //70
    @IBOutlet weak var lblNotificationCount: AnimatableLabel!
    @IBOutlet weak var viewCountt: UIView!
    @IBOutlet weak var lblTimeTrailingConstraint: NSLayoutConstraint! //50//10
    
    @IBOutlet weak var btnBckk: UIButton!
    
    @IBOutlet weak var imgViewBckGreen: UIImageView!
    var limit = 20
    var arrChatLogs = [RoomData](){
        didSet{
          //  lblNoDataFound?.isHidden = arrChatLogs.count != 0
        }
    }
    var isGame =  false
    
    var arrNotificationLogs : NotificationNewData?
    
    var pageNo: Int = 1
    var pagination = false
    var totalCount: Int = 0
    var pullControl = UIRefreshControl()
    
    var tableDatasource : TableViewDataSource? {
        didSet{
            tblViewChat.dataSource = tableDatasource
            tblViewChat.delegate = tableDatasource
            tblViewChat.reloadData()
        }
    }
    
    var shouldShowLoader = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
     //   SideMenuManager.default.leftMenuNavigationController?.leftSide = false
      //  SideMenuManager.default.rightMenuNavigationController?.right = true
        // Do any additional setup after loading the view.
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        configureChatTableView()
      //  setTabBarIcon()
        apiGetChatLogs(unRead: false)
        lblGrintafyNotificationTxt?.text = "Grintafy Notifications".localized
        lblNoDataTxt?.text = "No Results Found".localized
        lblSearchTxt?.text = "Search in messages".localized
        if L102Language.isRTL{
            btnBckk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            imgViewBckGreen?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        arrowChatNeww?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
        pullControl.tintColor = .white
        pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
        viewCountt?.cornerRadiusCustom  = ^viewCountt?.frame.width / 2
        tblViewChat?.addSubview(pullControl) // not required when using UITableViewController
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarItem.title = ""//"Chat".localized
        Analytics.logEvent("open_chats_page", parameters: nil)
        
        
        // redDotNotification?.isHidden = UserSingleton.shared.unreadNotificationCount == 0
        
        
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "FEED_SWIPE_GESTURE"), object: nil, userInfo: ["value":false])
        
        //        (self.tabBarController as? HomeTabBarViewController)?.stack?.isHidden = true
        
        // setupDotHandler()
        
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController)?.enableSwipeToDismissGesture = false
        
        let InviteGroupPopVc = UserDefaults.standard.value(forKey: "InviteGroupPopVc") as? Bool
        
        if InviteGroupPopVc == true{
            UserDefaults.standard.removeObject(forKey: "InviteGroupPopVc")
            UserDefaults.standard.synchronize()
            arrChatLogs.removeAll()
            apiGetChatLogs(unRead: false)
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.tabBarItem.title = ""
        UserDefaults.standard.removeObject(forKey: "checkGameGroup")
        UserDefaults.standard.synchronize()
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()

     //   setTabBarIcon()

    }
    
    @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {
        pageNo = 1
        self.pagination = false
        self.totalCount = 0
        self.arrChatLogs.removeAll()
        self.apiGetChatLogs(unRead: false)
    }
    
    func setTabBarIcon(){
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        
        let normalImageName = "chatNewIconUnSelectTab".localized
        let darkImageName = "chatNewIconSelectTab".localized
        let lightImageName = "chatNewIconSelectTab".localized
        
        debugPrint("***normal image name****",normalImageName)
        self.tabBarItem.image = UIImage(named: normalImageName)
        
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""
        
    }
    
    //MARK: Chat Table Configure
    func configureChatTableView() {
        tblViewChat.register(UINib.init(nibName: "ChatListNewTVCell", bundle: nil), forCellReuseIdentifier: ChatListNewTVCell.className)
        tableDatasource = TableViewDataSource.init(items: arrChatLogs , tableView: tblViewChat , cellIdentifier: ChatListNewTVCell.className , configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            guard let cell1 = cell as? ChatListNewTVCell else {return}
            if self?.arrChatLogs.count ?? 0 > 0 {
                let roomData = self?.arrChatLogs[indexpath!.item]
                
                cell1.imgChatSender.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.6549019608, green: 0.6549019608, blue: 0.6549019608, alpha: 1)
                
                if roomData?.roomType == "one"{
                    cell1.chatType =  .individual
                }else if roomData?.roomType == "group"{
                    cell1.chatType = .customGroup
                }
                else{
                    cell1.chatType = .gameGroup
                }
                cell1.delegate = self
                cell1.indexPath = indexpath
                cell1.item = roomData
                
            }
            }, aRowSelectedListener: { [weak self] (indexPath, cell) in
                
//                self?.currentContentOffset = self?.tableView.contentOffset
                if self?.arrChatLogs.count ?? 0 > 0 {
                    guard let item = self?.arrChatLogs[indexPath.row] else {return }
                    
                    if item.roomType == "one"{
                        self?.initiateChat(^item.senderId?._id , ^item.senderId?.fullName, item.senderId?.profilePicURL?.original , self , indexPath)
                    }
                    else if item.roomType == "group"{
                        self?.initiateGrpChat(^item.chatId?._id, name: ^item.chatId?.groupName, img: ^item.chatId?.groupImage?.original , nil, chatType: .customGroup)
                    } else{
                        self?.initiateGrpChat1(^item.gameId?.id, name: ^item.gameId?.title, img: ^item.gameId?.coverPic?.thumbnail , nil, chatType: .gameGroup)
                    }
                }
//                item.roomType == "one" ? self?.initiateGrpChat(^item.gameId?.id, name: ^item.gameId?.title, img: ^item.gameId?.coverPic?.thumbnail , nil, chatType: .gameGroup) : self?.initiateChat(^item.senderId?._id , ^item.senderId?.fullName, item.senderId?.profilePicURL?.original , self , indexPath)
                
            }, willDisplayCell: { (indexPath,cell,item) in
                
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableDatasource?.cellHeight = 80
        
    }
    
    
    func initiateGrpChat1(_ gameId : String? , name : String? , img : String? , _ model : GameDetailData? , _ isFromDetails : Bool? = false, chatType: ChatType) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.chatType = chatType
        vc.isGameDetailOpen = ^isFromDetails
        vc.recieverData = (id : gameId , name : name, profilePicURL : img)
        vc.clouserBack = {
            self.pageNo = 1
            self.pagination = false
            self.totalCount = 0
            self.arrChatLogs.removeAll()
            self.apiGetChatLogs(unRead: false)
        }
        ez.topMostVC?.pushVC(vc)
    }
    
    //MARK:  TO Start Grop Chat with Player in A game
    func initiateGrpChat(_ groupId : String? , name : String? , img : String? , _ model : GameDetailData? , _ isFromDetails : Bool? = false, chatType: ChatType) {
        
        self.getGroupDetails(groupId: groupId, chatType: chatType)
        
    }
    
    func getGroupDetails(groupId:String?,chatType: ChatType) {
        guard let groupId = groupId else { return }
        
        APIManager.shared.request(with: HomeEndPoint.getGroupDetails(groupId: groupId), completion: {[weak self] (response) in
            
            self?.handleGroupDetailsApi(response: response,groupId: groupId,chatType: chatType)
            
        }, loader: true)
    }
    
    func handleGroupDetailsApi(response: Response,groupId:String?,chatType: ChatType) {
        switch response {
            
        case .success(let responseValue):
            guard let groupDetails = responseValue as? ChatGroupDetails else { return }
            
            let isMemeberOfThisGroup = ^groupDetails.members?.contains(where: {$0._id == ^UserSingleton.shared.loggedInUser?.data?._id}) || ^groupDetails.creator?._id == ^UserSingleton.shared.loggedInUser?.data?._id
            
            if (^isMemeberOfThisGroup){
                
                DispatchQueue.main.async {
                    
                    guard let vc = R.storyboard.chat.chatViewController() else {return}
                    
                    vc.chatType = chatType
                    vc.isGameDetailOpen = false
                    vc.recieverData = (id : groupId , name : nil, profilePicURL : nil)
                    vc.clouserBack = {
                        self.pageNo = 1
                        self.pagination = false
                        self.totalCount = 0
                        self.arrChatLogs.removeAll()
                        self.apiGetChatLogs(unRead: false)
                    }
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    navigationController.viewControllers = [vc]
                    navigationController.modalPresentationStyle = .fullScreen
                    ez.topMostVC?.presentVC(navigationController)
                    
                }
                
            }else{
                
                APIManager.shared.request(with: HomeEndPoint.addGroupMember(groupId: ^groupId, members: nil,deepLink: true), completion: {[weak self] (response) in
                    
                    DispatchQueue.main.async {
                        
                        guard let vc = R.storyboard.chat.chatViewController() else {return}
                        
                        vc.chatType = chatType
                        vc.isGameDetailOpen = false
                        vc.recieverData = (id : groupId , name : nil, profilePicURL : nil)
                        vc.clouserBack = {
                            self?.pageNo = 1
                            self?.pagination = false
                            self?.totalCount = 0
                            self?.arrChatLogs.removeAll()
                            self?.apiGetChatLogs(unRead: false)
                        }
                        let navigationController = UINavigationController.init()
                        navigationController.isNavigationBarHidden = true
                        navigationController.viewControllers = [vc]
                        navigationController.modalPresentationStyle = .fullScreen
                        ez.topMostVC?.presentVC(navigationController)
                        
                    }
                    
                }, loader: true)
                
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You are not the member of this group".localized, type: .info)
                
            }
            
        case.failure(let str, let _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
        }
    }
    
    //MARK:  TO Start Chat with other user
    func initiateChat(_ userId : String ,_  name : String ,_ profilePicURL : String? , _ delegate : DelegateMsgRead? = nil , _ indexPath :  IndexPath? = nil) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.delegate = delegate
        vc.indexPath = indexPath
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        vc.clouserBack = {
            self.pageNo = 1
            self.pagination = false
            self.totalCount = 0
            self.arrChatLogs.removeAll()
            self.apiGetChatLogs(unRead: false)
        }
        ez.topMostVC?.pushVC(vc)
    }
    
    //MARK: All IBActions
    @IBAction func didTapSearch(_ sender: UIButton) {
        EventsManager.logEvent(withNameString: "SearchClicked", infoDictionary: nil)
        guard let vc = R.storyboard.chat.chatSearchViewController() else {return}
        ez.topMostVC?.pushVC(vc)
    }
    
    
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnCreateGroupChatClick(_ sender: UIButton) {
//        if let createGroupVC = R.storyboard.chat.createGroupViewController() {
//            ez.topMostVC?.pushVC(createGroupVC)
//        }
        
    /*    let arrayShowOptions = ["Create new group".localized,"New Chat".localized]
        UtilityFunctions.showActionSheetWithStringButtons(tintColor:true,buttons: arrayShowOptions) {[weak self] (str) in
           // self?.redirectToGallery(str: str)
            if str == "Create new group".localized{
                if let createGroupVC = R.storyboard.chat.createGroupViewController() {
                    ez.topMostVC?.pushVC(createGroupVC)
                }
            }else{
                EventsManager.logEvent(withNameString: "SearchClicked", infoDictionary: nil)
                guard let vc = R.storyboard.chat.chatSearchViewController() else {return}
                ez.topMostVC?.pushVC(vc)
            }
           
        }*/
        
        let vc = StoryboardScene.Chat.chatLogsPlusViewController.instantiate()
        vc.clouserCreateApi = { [self] value in
           
            if value == "Group"{
                if let createGroupVC = R.storyboard.chat.createGroupViewController() {
                    ez.topMostVC?.pushVC(createGroupVC)
                }
            }else{
                EventsManager.logEvent(withNameString: "SearchClicked", infoDictionary: nil)
                guard let vc = R.storyboard.chat.chatSearchViewController() else {return}
                ez.topMostVC?.pushVC(vc)
            }
        }
        
        vc.modalPresentationStyle = .overCurrentContext
        self.presentVC(vc)
    }
    
    @IBAction func notoficationClick(_ sender: UIButton) {
        viewCountt?.isHidden = true
        lblTimeTrailingConstraint.constant = 10
        lblNotDescTextTrailingConstraint.constant = 20
        
        let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
        vc.isNeedBackButton = true
        self.pushVC(vc)
    }
    
    @IBAction func btnMoreClicked(_ sender: UIButton) {
        
        let vc = StoryboardScene.Chat.ChatMoreNewViewController.instantiate()
        vc.clouserChatApi = { [self] value in
            pageNo = 1
            self.pagination = false
            self.totalCount = 0
            self.arrChatLogs.removeAll()
            if value == "All"{
                self.shouldShowLoader = true
                self.apiGetChatLogs(unRead: false)
            }else{
                self.shouldShowLoader = true
                self.apiGetChatLogs(unRead: true)
            }
        }
        
        vc.modalPresentationStyle = .overCurrentContext
        self.presentVC(vc)
        
    }
    
}

//MARK:- API Function
extension ChatLogsNewVC {
    
    func apiGetChatLogs(unRead:Bool) {
           APIManager.shared.request(with: DiscoverPlayerEndPoint.chatRooms(pageNo: pageNo,unRead: unRead), completion: { [weak self] (response) in
               DispatchQueue.main.async { [weak self] in
                   self?.chatRoomResponse(response: response, unRead: unRead)
                   self?.shouldShowLoader = false
                   //self?.isFetching = false
               }
               
           }, loader: shouldShowLoader)
           
       }
        
        func chatRoomResponse(response: Response,unRead:Bool) {
            switch response {
            case .success(let data):
                guard let chatRoomData = data as? ChatNewRoomModel, let list = chatRoomData.data?.rooms?.data else {
                    if pageNo > 1 {
                        pageNo -= 1
                    }
                    return
                }
                self.pagination = false
                
                if chatRoomData.data?.notification?.count ?? 0 > 0{
                    self.lblNotificationMsg?.isHidden = false
                    self.lblNotDescHeightConstraint?.constant = 32
                    self.lblNotificationTime?.isHidden = false
                }else{
                    self.lblNotificationMsg?.isHidden = true
                    self.lblNotDescHeightConstraint?.constant = 16
                    self.lblNotificationTime?.isHidden = true
                }
                
                
                if pageNo == 1 {
                    totalCount = list.count
                    let notificationData = chatRoomData.data?.notification?.data
                    lblNotificationCount?.text = chatRoomData.data?.notification?.count?.roundedWithAbbreviations
                    
                    if chatRoomData.data?.notification?.count == 0{
                        viewCountt?.isHidden = true
                        lblTimeTrailingConstraint.constant = 10
                        lblNotDescTextTrailingConstraint.constant = 20
                    }
                    
                    arrNotificationLogs = notificationData
                    lblNotificationMsg.text = L102Language.isRTL ? arrNotificationLogs?.message?.ar : arrNotificationLogs?.message?.en
                   // lblNotificationTime.text = arrNotificationLogs?.timeStamp
//                    
//                    let isToday =  ^arrNotificationLogs?.timeStamp?.miliSecondToDateString(format: DateFormat.yyyy_MM_dd3.get()).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
//                    
//                    let sentAt = arrNotificationLogs?.timeStamp?.miliSecondToDateString(format: !(^isToday) ? DateFormat.chatDate.get()  : DateFormat.hh_mm_a.get())
                    
                    let date = ^arrNotificationLogs?.timeStamp?.stringToFullDateFormat()
                    let dateInSecond = date.millisecondsSince1970 // second
                    let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
                    
                    
                    let now  = Date().millisecondsSince1970
                    
//if let date2 = dateInSecond {
                        
                        let offSet = Int(now - dateInSecond - offset) / 1000
                        offsetTimeCalculation (offset : offSet, type : .second)
                    
                    
                    
                    
                    arrChatLogs = list
                    tableDatasource?.items = arrChatLogs
                    tblViewChat.reloadData()
                    pullControl.endRefreshing()
                }else{
                    totalCount = totalCount + list.count
                    arrChatLogs = arrChatLogs + list
                    tableDatasource?.items = arrChatLogs
                    tblViewChat.reloadData()
                    pullControl.endRefreshing()
                }
                
                
                if arrChatLogs.count == 0{
                    self.viewNoData.isHidden = false
                }else{
                   self.viewNoData.isHidden = true
                }
                if list.isEmpty{
                    tblViewChat.switchRefreshFooter(to: .noMoreData)
                }else{
                    tblViewChat.switchRefreshFooter(to: .normal)
                }
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    tblViewChat.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                        self?.pageNo += 1
                        self?.pagination = true
                        self?.apiGetChatLogs(unRead: unRead)
                    }
                }
      
            case .failure(let str, _):
                if pageNo > 1 {
                    pageNo -= 1
                }
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }
    
    func prepareReloadData() {
//        let previousContentHeight = tableView.contentSize.height
//        let previousContentOffset = tableView.contentOffset.y
//        tableView.reloadData()
//        let currentContentOffset = previousContentOffset//tableView.contentSize.height - previousContentHeight + previousContentOffset
//        tableView.contentOffset = CGPoint(x: 0, y: currentContentOffset)
    }
    
    func offsetTimeCalculation (offset : Int , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)

            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: offset.toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
//        case .month:
//            self.timeSet(time: offset.toString + " " + "LabelTitle.Month".localized)
//        }
            
        case .month:
            if offset < 12 {
                self.timeSet(time: "\(Int(offset)) " + "LabelTitle.Month".localized)
            } else {
                offsetTimeCalculation(offset: offset / 12, type: .year)
            }
            
        case .year:
            self.timeSet(time: "\(Int(offset)) " + "LabelTitle.year".localized)
        }
        
    }
    
    func timeSet(time : String?) {
        lblNotificationTime?.text = time
    }
}

//MARK:- Delegate func
extension ChatLogsNewVC  : DelegateMsgRead, ChatListCellDelegate{
    func readAllMsg(indexPath: IndexPath?) {
        
        guard let indexPath = indexPath, arrChatLogs.count > indexPath.row  else {return}
        
        self.arrChatLogs[indexPath.row].unreadCount = 0
        self.tableDatasource?.items = self.arrChatLogs
        self.tblViewChat.reloadRows(at: [indexPath], with: .none)
    }
    
    func didPressLong(chatId: String?, indexPath: IndexPath?) {
        guard let chatId = chatId, let indexPath = indexPath else {
            return
        }
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: ["Delete Chat".localized]) { [weak self] (str) in
            if str == "Delete Chat".localized {
                
                let alert = UIAlertController(title: nil, message:"Are you sure you want to delete this chat?".localized, preferredStyle: UIAlertController.Style.alert)
                
                alert.addAction(UIAlertAction(title:"Yes".localized  , style: UIAlertAction.Style.default , handler: {[weak self] action in
                    
                    APIManager.shared.request(with: HomeEndPoint.deleteChat(chatId: chatId), completion: { [weak self] (response) in
                        self?.handleChatDeleteResponse(response: response, indexPath: indexPath)
                        }, loader: true)
                }))
                
                alert.addAction(UIAlertAction(title: "No".localized  , style: UIAlertAction.Style.cancel , handler: nil))
                
                self?.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    func handleChatDeleteResponse(response: Response, indexPath: IndexPath) {
        switch response {
            
        case .success(_):
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            self.arrChatLogs.remove(at: indexPath.row)
            tableDatasource?.items?.remove(at: indexPath.row)
            tblViewChat.reloadData()
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
        }
    }
}
