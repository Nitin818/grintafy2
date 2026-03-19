
//
//  NotificationsViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import PullToRefreshKit
import GooglePlaces
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import FirebaseAnalytics
import SideMenu

class NotificationsViewController: BaseTabViewController , NotifcationRequestTableCellDelegate, InvitationRejectPopupDelegate {
    
    //MARK: - Outlets
    
    @IBOutlet weak var tableViewNotification: UITableView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewContainerNotificationMenuView: UIView!
    
    @IBOutlet weak var btnBackWidthConstraint: NSLayoutConstraint! //40 // 0
    @IBOutlet weak var imgViewNotiLeadingConstraint: NSLayoutConstraint! //13.5 //50
    
    //Mark: - Properties
    var tableDataSourceNoti : NotificationTableDataSource?
    var pageNumber : Int = 1
    
    var isAlreadyLoaded = false
    var isShowLoader = true
    
    var arrDataSource = [NotificationListModel]()
    
    var cellIdentifier : String? = ""
    var configTableCellBlock: ListCellConfigureBlock?
    var isRequest = false
    var idOfMultipleGameAround:String?
    var idOfMultipleBirthday:String?
    var isNeedBackButton = false
    var checkFirstMenuBellTab = true
    var childVCNotification = StoryboardScene.Play.newtabMiddleViewController.instantiate()
    var clouserNotificationDotDisable :(()->())?
    var observerNotifyUpdate: NSObjectProtocol?

    //MARK: - ViewController LifeCycle Function
    
    override func setUpTheme() {

        lblTitle?.text = "Grintafy Notifications".localized
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        themeService.rx
//            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
//            .bind({ $0.tableBackgroundColor }, to: (tableViewNotification.rx.backgroundColor))
//            .bind({ $0.notificationTableSeparatorColor }, to: (tableViewNotification.rx.separatorColor))
//            
//            .disposed(by: self.disposeBag)

    }
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        Analytics.logEvent("open_notifications_page", parameters: nil)

        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationBellIdentifier"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedBellNotification(notification:)), name: Notification.Name("NotificationBellIdentifier"), object: nil)
        
        if let observer = observerNotifyUpdate {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerNotifyUpdate = NotificationCenter.default.addObserver(forName: .notifyScreenUpdateNotification, object: nil, queue: .main) { [weak self] notification in
            self?.pageNumber = 1
            self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1,notificationId: nil))
        }
        
        
        if L102Language.isRTL{
            lblTitle?.textAlignment = .right
        }
//
//        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
//        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        setUpTheme()
        
        
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
              keyWindow?.backgroundColor = UIColor(hexString: "222222")
          
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = UIColor(hexString: "222222")
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = UIColor(hexString: "222222")
                keyWindow?.addSubview(statusBarView)
                
            }
            
        }else{
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = UIColor(hexString: "222222")
        }
        
        self.ConfigureTableData()
        
        self.headerRefresh()
        self.footerRefresh()
        if !Utility.shared.guestLogin(){
            pageNumber = 1
            self.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1,notificationId: nil))
        } else {
            self.setTableViewBgView()
        }
        
        self.tableViewHeaderRefresh(tableViewNotification)
        
        setTabBarIcon()

    }
    
    func selectedPreviousIndex(index:Int){
        self.tabBarController?.selectedIndex = index
    }
    
    @objc func methodOfReceivedBellNotification(notification: Notification) {
        
    }
    
//    override func awakeFromNib() {
//        super.awakeFromNib()
//        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 0, left: 0, bottom: -8, right: 0) : .init(top: 0, left: 0, bottom: -8, right: 0)
//    }
    
    override func awakeFromNib() {
        super.awakeFromNib()

        setTabBarIcon()

    }
    

    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarItem.title = "Notification".localized
        tableViewNotification.reloadData()
        
        if !Utility.shared.guestLogin() && arrDataSource.count == 0{
            pageNumber = 1
            self.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
        } else {
            self.setTableViewBgView()
        }
        self.apiUpdateBadge(router: NotificationEndPoint.updateBadge)
        
//        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "FEED_SWIPE_GESTURE"), object: nil, userInfo: ["value":false])
        
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        
        btnBack?.isHidden = isNeedBackButton == false
        
        if isNeedBackButton == true{
            btnBackWidthConstraint?.constant = 40
            imgViewNotiLeadingConstraint?.constant = 50
        }else{
            btnBackWidthConstraint?.constant = 0
            imgViewNotiLeadingConstraint?.constant = 13.5
        }
        UserSingleton.shared.isShowChatDot = false
        NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: false)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.tabBarItem.title = ""
    }
    
     //Header Refresh for Table View for post request
    func tableViewHeaderRefresh(_ table: UITableView?) {
        
        let header = table?.setUpHeaderRefresh { [weak self] in
            table?.resetFooterToDefault()
            
            self?.pageNumber = 1
            self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
            
        }
        
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }
    
    func setTabBarIcon(){
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        
        let normalImageName = "ic_bell_bottom_icon".localized
        let darkImageName = "ic_bell_bottom_iconSelected".localized
        let lightImageName = "ic_bell_bottom_iconSelected".localized
        
        debugPrint("***normal image name****",normalImageName)
        self.tabBarItem.image = UIImage(named: normalImageName)
        
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""
        
        
      }
    
    //MARK: - Method's
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (arrDataSource.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = "NoNotificationFound".localized
            emptyLabel.textAlignment = .center
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            self.tableViewNotification?.backgroundView = emptyLabel
            self.tableDataSourceNoti?.items = []
            
        }else {
            
            self.tableViewNotification?.backgroundView = nil
        }
    }
    
    @objc func didTapSendBirthdayNotification(sender:UIButton){
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if let cell = sender.superview?.superview as? BirthdayNotificationTableViewCell{
            let indexPath = tableViewNotification.indexPath(for: cell)
            // Now delete the table cell
            var text = cell.textViewMessage.text
            
            text = ^text?.trimmed() == "" ? "Happy Birthday !".localized : text
            
            let _Id = self.arrDataSource[^indexPath?.row]._id
            let receiverId = self.arrDataSource[^indexPath?.row].senderId?._id
            
            sendChatSupportFirstMessage(text: text, receiverId: receiverId, notificationId: _Id)
            
            
            self.arrDataSource.remove(at: ^indexPath?.row)
            self.tableDataSourceNoti?.items?.remove(at: ^indexPath?.row)
            self.tableViewNotification?.beginUpdates()
            self.tableViewNotification?.deleteRows(at: [IndexPath.init(row: ^indexPath?.row, section: 0)], with: .fade)
            self.tableViewNotification?.endUpdates()
        }

    }
    
    @objc func didTapSendFollowNotification(sender:UIButton){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if let cell = sender.superview?.superview?.superview as? FollowNotificationTableViewCell{
            let indexPath = tableViewNotification.indexPath(for: cell)
           
            self.apiFollowUnfollow(action: "1", playerId: self.arrDataSource[^indexPath?.row].senderId?._id, notificationId: ^self.arrDataSource[^indexPath?.row]._id) { [weak self] in
                
                ez.runThisInMainThread {
                    
                    self?.arrDataSource.remove(at: ^indexPath?.row)
                    self?.tableDataSourceNoti?.items?.remove(at: ^indexPath?.row)
                    self?.tableViewNotification?.beginUpdates()
                    self?.tableViewNotification?.deleteRows(at: [IndexPath.init(row: ^indexPath?.row, section: 0)], with: .fade)
                    self?.tableViewNotification?.endUpdates()
                    
                }
            }
            
        }

    }
    
    
    func apiFollowUnfollow(action : String? , playerId : String?,notificationId:String?,completion:(()->())?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: action, playerId: playerId, notificationId: notificationId), completion:{ [weak self] (response) in
            
            switch response {
            
            case .success(_):
                
                completion?()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    @objc func didTapNotYetFollowNotification(sender:UIButton){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if let cell = sender.superview?.superview?.superview as? FollowNotificationTableViewCell{
            let indexPath = tableViewNotification.indexPath(for: cell)
          
            
            self.apiFollowUnfollow(action: "2", playerId: self.arrDataSource[^indexPath?.row].senderId?._id, notificationId: ^self.arrDataSource[^indexPath?.row]._id) { [weak self] in
                
                ez.runThisInMainThread {
                    
                    self?.arrDataSource.remove(at: ^indexPath?.row)
                    self?.tableDataSourceNoti?.items?.remove(at: ^indexPath?.row)
                    self?.tableViewNotification?.beginUpdates()
                    self?.tableViewNotification?.deleteRows(at: [IndexPath.init(row: ^indexPath?.row, section: 0)], with: .fade)
                    self?.tableViewNotification?.endUpdates()
                    
                }
            }
        }

    }
    
    func sendChatSupportFirstMessage(text:String?,receiverId:String?,notificationId:String?){

        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let sendMsgTime = String(format: "%.0f" ,(Date().millisecondsSince1970) )
        
        var sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : ^UserSingleton.shared.loggedInUser?.data?._id,
            SocketKeys.type.rawValue : MessageType.text.rawValue,
            SocketKeys.message.rawValue : text,
            SocketKeys.date.rawValue : ^sendMsgTime
        ]
        sendMessageParam[SocketKeys.receiverId.rawValue] = receiverId
        sendMessageParam[SocketKeys.bdayNotificatoinId.rawValue] = notificationId
        SocketIOManager.sharedInstance.sendMessage(chatType: .individual, data: sendMessageParam ) {_ , _,_  in }
        
    }
    
//    @objc func valueChangeMessageText(sender:UITextField){
//        
//        
//    }
    //MARK: - Configure TableView
    
    func ConfigureTableData() {
    //    tableViewNotification.registerCell(NotificationGameNewTVCell.className)
        tableViewNotification?.registerCell(CellIdentifiers.BirthdayNotificationTableViewCell.rawValue)
        tableViewNotification?.registerCell(CellIdentifiers.FollowNotificationTableViewCell.rawValue)

        
        tableViewNotification?.tableFooterView = UIView()
        
        configTableCellBlock  = {(_ cell, _ item, _ indexPath) -> Void in
            
            guard let item = item , let indexPath = indexPath else {return}
            
            if let item = item as? NotificationListModel  {
                
                switch item.type {
                   
                case "PROFILE_VISITS":
                    
                    (cell as! NotificationSubscribeTableViewCell).imgUser?.isHidden = false
                    (cell as! NotificationSubscribeTableViewCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationSubscribeTableViewCell).imgUser?.loadImageWithUrl(with: URL(string:  APIConstants.adminPushIcon), completed: nil)
//                    (cell as! NotificationFollowingTableCell).imgUser.shield = 1
//                    (cell as! NotificationFollowingTableCell).imgUser.isFemale = false
                    (cell as! NotificationSubscribeTableViewCell).imgUser?.isUserInteractionEnabled = false
                    (cell as! NotificationSubscribeTableViewCell).constraintTitleHeight?.constant = 20
                    (cell as! NotificationSubscribeTableViewCell).constraintNotifHeight?.isActive = false
                    
                    (cell as! NotificationSubscribeTableViewCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationSubscribeTableViewCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationSubscribeTableViewCell).lblTime.rx.textColor))
////                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationSubscribeTableViewCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)
                
                case "CONTACT_REGISTERED"?:
                    
                    (cell as! FollowNotificationTableViewCell).imgUser?.isHidden = false
                    (cell as! FollowNotificationTableViewCell).configureColl(model: item, indexpath: indexPath)
                    (cell as! FollowNotificationTableViewCell).imgUser?.isUserInteractionEnabled = true
                    (cell as! FollowNotificationTableViewCell).btnNotYet?.addTarget(self, action: #selector(self.didTapNotYetFollowNotification(sender:)), for: .touchUpInside)
                    (cell as! FollowNotificationTableViewCell).btnFollow?.addTarget(self, action: #selector(self.didTapSendFollowNotification(sender:)), for: .touchUpInside)
                    
//                    (cell as! BirthdayNotificationTableViewCell).textFieldMessage.addTarget(self, action: #selector(self.valueChangeMessageText(sender:)), for: .editingChanged)

                    (cell as! FollowNotificationTableViewCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! FollowNotificationTableViewCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! FollowNotificationTableViewCell).lblTime.rx.textColor))
//                        .disposed(by: self.disposeBag)
                    
                    break
                
                case "WISH_FOR_BDAY"?:
                    
                    (cell as! BirthdayNotificationTableViewCell).imgUser?.isHidden = false
                    (cell as! BirthdayNotificationTableViewCell).configureColl(model: item, indexpath: indexPath)
                    (cell as! BirthdayNotificationTableViewCell).imgUser?.isUserInteractionEnabled = true
                    (cell as! BirthdayNotificationTableViewCell).btnSend?.tag = indexPath.row
                    (cell as! BirthdayNotificationTableViewCell).btnSend?.addTarget(self, action: #selector(self.didTapSendBirthdayNotification(sender:)), for: .touchUpInside)
                    
//                    (cell as! BirthdayNotificationTableViewCell).textFieldMessage.addTarget(self, action: #selector(self.valueChangeMessageText(sender:)), for: .editingChanged)

                    (cell as! BirthdayNotificationTableViewCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! BirthdayNotificationTableViewCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! BirthdayNotificationTableViewCell).lblTime.rx.textColor))
//                        .disposed(by: self.disposeBag)
//                    
                    break
                    
                case "FOLLOWING"? , "PEOPLE_IN_GAME"? , "RATE_PLAYER"?  , "WITHDRAW_GAME"?, "REMOVED_GAME"?:
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = false
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = true
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)

                case "VERIFIED_ORGANIZER":
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = false
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationFollowingTableCell).imgUser?.loadImageWithUrl(with: URL(string:  APIConstants.adminPushIcon), completed: nil)
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = false
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)

                case  "GROUND_ADDED"? , "RATE_FIELD"?: //New to show field img and detail
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = true
                    (cell as! NotificationFollowingTableCell).delegate = self
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = true
                    (cell as! NotificationFollowingTableCell).imgUser?.loadImageWithUrl(with: URL(string: ^item.groundId?.mainImage?.thumbnail ), completed: nil)
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)


                    
                case "PROMO_ADDED"? , "CASH"? :
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = false
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = true
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)

                case  "BOOKING_REJECTED"?, "BOOKING_ACCEPTED"?, "BOOKING_CANCELLED"?: //New to show field img and detail
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationFollowingTableCell).delegate = self
                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = true
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = true
                    (cell as! NotificationFollowingTableCell).imgUser?.loadImageWithUrl(with: URL(string: ^item.groundId?.mainImage?.thumbnail ), placeholderImage:UIImage(named:"grintaLogo"), completed: nil)
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)

                    
                case "ADMIN_GRINTAFY"?:
                    
                    switch (item.localGetAdminType){
                        
                    case "ADMIN_POST":
                        
                        (cell as! NotificationLikeTableCell).configureColl(model: item, indexpath: indexPath)
                        (cell as! NotificationLikeTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                        themeService.rx
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblSubNoti.rx.textColor))
//                            .disposed(by: self.disposeBag)
                        
                    case "ADMIN_IMAGE":
                        
                        (cell as! NotificationLikeTableCell).configureCollForAdminImageNotification(model: item, indexpath: indexPath)
                        (cell as! NotificationLikeTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                        themeService.rx
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblSubNoti.rx.textColor))
//                            .disposed(by: self.disposeBag)
                        
                    case "ADMIN_GAME":
                        
                     /*   (cell as! AdminGameNotificationTableViewCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : true, type: ^item.type)
                        (cell as! AdminGameNotificationTableViewCell).imgUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)*/
                        
                        (cell as! NotifcationRequestTableCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : true, type: ^item.type)
                        (cell as! NotifcationRequestTableCell).delegate = self
                        (cell as! NotifcationRequestTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                        (cell as! NotifcationRequestTableCell).btnAccept?.setTitle("Accept".localized, for: .normal)
                        

//                        themeService.rx
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
//                            .disposed(by: self.disposeBag)
                        
//                        (cell as! NotificationFollowingTableCell).imgUser.isHidden = false
//                        (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
//                        (cell as! NotificationFollowingTableCell).imgUser.loadImageWithUrl(with: URL(string:  APIConstants.adminPushIcon), completed: nil)
//    //                    (cell as! NotificationFollowingTableCell).imgUser.shield = 1
//    //                    (cell as! NotificationFollowingTableCell).imgUser.isFemale = false
//                        (cell as! NotificationFollowingTableCell).imgUser.isUserInteractionEnabled = false
//                        (cell as! NotificationFollowingTableCell).constraintTitleHeight.constant = 20
//                        (cell as! NotificationFollowingTableCell).constraintNotifHeight.isActive = false
//
//                        (cell as! NotificationFollowingTableCell).imgUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                        themeService.rx
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                            .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                            .disposed(by: self.disposeBag)
                        
                        break
                        
                    case "ADMIN_NORMAL_TEXT":
                        
                        (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                        (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                        (cell as! NotificationFollowingTableCell).imgUser?.loadImageWithUrl(with: URL(string:  APIConstants.adminPushIcon), completed: nil)
    //                    (cell as! NotificationFollowingTableCell).imgUser.shield = 1
    //                    (cell as! NotificationFollowingTableCell).imgUser.isFemale = false
                        (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = false
                        (cell as! NotificationFollowingTableCell).constraintTitleHeight?.constant = 20
                        (cell as! NotificationFollowingTableCell).constraintNotifHeight?.isActive = false
                        
                        (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                        themeService.rx
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                            .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                            .disposed(by: self.disposeBag)
                        
                        break
                        
                    default:
                        break
                    }
                    
                case "GAME_MODIFIED"? , "GAME_START"?,"CASH_PAID"?:
                    
                    (cell as! NotifcationRequestTableCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : true, type: ^item.type)
                    (cell as! NotifcationRequestTableCell).delegate = self
                    (cell as! NotifcationRequestTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    (cell as! NotifcationRequestTableCell).btnAccept?.setTitle("Accept".localized, for: .normal)
//                    (cell as! NotifcationRequestTableCell).btnAccept.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
//                    (cell as! NotifcationRequestTableCell).btnAccept.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    
                    
                    
//                    (cell as! NotifcationRequestTableCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : true, type: ^item.type)
//                    (cell as! NotifcationRequestTableCell).delegate = self
//                    (cell as! NotifcationRequestTableCell).imgUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    (cell as! NotifcationRequestTableCell).btnAccept.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
//                    (cell as! NotifcationRequestTableCell).btnAccept.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
////                        .bind({ $0.headerProfilePicBorderColor }, to: ((cell as! NotifcationRequestTableCell).btnAccept.rx.borderColor))
//                        .disposed(by: self.disposeBag)

                case "REQUEST_ACTION"? ,"JOIN_REQUEST"? ,"JOIN_INVITE"?  , "PLAYERS_FULL"? , "STANDBY_JOIN"? , "STANDBY_ASK"? ,"GAME_AROUND"?,"STANDBY_MOVED"?,"GAME_CANCELLED"?,"GAME_START_SOON"?,"PAY_STC_TO_JOIN"?,"NEW_TRYOUT"?:
                    
                    if (^(item).gameId?.isStcPay) && ^item.type == "JOIN_INVITE" || /((item).gameId?.isStcPay) && ^item.type == "PAY_STC_TO_JOIN"{
                        
//                        (cell as! STCNotificationRequestTableViewCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : item.type == "REQUEST_ACTION" ? true : item.type == "PLAYERS_FULL" ? true : (item.type == "GAME_AROUND" || item.type == "NEW_TRYOUT") ?  true : item.type == "STANDBY_MOVED" ? true : item.type == "GAME_CANCELLED" ? true : item.type == "GAME_START_SOON" ? true :  false, type: ^item.type )
//                        (cell as! STCNotificationRequestTableViewCell).delegate = self
                        //                        (cell as! STCNotificationRequestTableViewCell).imgUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                        //                        (cell as! STCNotificationRequestTableViewCell).btnAccept.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
                        //                        (cell as! STCNotificationRequestTableViewCell).btnAccept.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                        //                        (cell as! STCNotificationRequestTableViewCell).configureStcDesign()
                        
                        
                        
                        
                        (cell as! NotifcationRequestTableCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : item.type == "REQUEST_ACTION" ? true : item.type == "PLAYERS_FULL" ? true : (item.type == "GAME_AROUND" || item.type == "NEW_TRYOUT") ?  true : item.type == "STANDBY_MOVED" ? true : item.type == "GAME_CANCELLED" ? true : item.type == "GAME_START_SOON" ? true :  false, type: ^item.type )
                        (cell as! NotifcationRequestTableCell).delegate = self
                        (cell as! NotifcationRequestTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                      //  (cell as! STCNotificationRequestTableViewCell).btnAccept.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
                        //(cell as! STCNotificationRequestTableViewCell).btnAccept.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                        (cell as! NotifcationRequestTableCell).configureStcDesign()
                        
                        
                        
                        //                        themeService.rx
                        //                            .bind({ $0.notificationCellTextColor }, to: ((cell as! STCNotificationRequestTableViewCell).lblNoti.rx.textColor))
                        //                            .bind({ $0.notificationCellTextColor }, to: ((cell as! STCNotificationRequestTableViewCell).lblNoti.rx.textColor))
                        //                            //                        .bind({ $0.headerProfilePicBorderColor }, to: ((cell as! NotifcationRequestTableCell).btnAccept.rx.borderColor))
                        //                            .disposed(by: self.disposeBag)
                    }else{
                        
                        (cell as! NotifcationRequestTableCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : item.type == "REQUEST_ACTION" ? true : item.type == "PLAYERS_FULL" ? true : item.type == "GAME_AROUND" ?  true : item.type == "STANDBY_MOVED" ? true : item.type == "GAME_CANCELLED" ? true : item.type == "GAME_START_SOON" ? true : item.type == "NEW_TRYOUT" ? true : false, type: ^item.type )
                        (cell as! NotifcationRequestTableCell).delegate = self
                        (cell as! NotifcationRequestTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                        (cell as! NotifcationRequestTableCell).btnAccept?.setTitle("Accept".localized, for: .normal)
                        (cell as! NotifcationRequestTableCell).btnReject?.setTitle("Reject".localized, for: .normal)
//                        (cell as! NotifcationRequestTableCell).btnAccept.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
//                        (cell as! NotifcationRequestTableCell).btnAccept.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
////                        themeService.rx
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
//                            .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
//                            //                        .bind({ $0.headerProfilePicBorderColor }, to: ((cell as! NotifcationRequestTableCell).btnAccept.rx.borderColor))
//                            .disposed(by: self.disposeBag)
                    }

                case "GAME_BROADCAST"? , "MAN_OF_MATCH"?, "NO_SHOW_GAME"?, "CHECK_REQUESTS"?:
                    (cell as! NotifcationRequestTableCell).configureColl(model: item, indexpath: indexPath,  isRequestAction : true, type: ^item.type )
                    (cell as! NotifcationRequestTableCell).delegate = self
                    (cell as! NotifcationRequestTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    (cell as! NotifcationRequestTableCell).btnAccept?.setTitle("Accept".localized, for: .normal)
//                    (cell as! NotifcationRequestTableCell).btnAccept.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
//                    (cell as! NotifcationRequestTableCell).btnAccept.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotifcationRequestTableCell).lblNoti.rx.textColor))
////                        .bind({ $0.headerProfilePicBorderColor }, to: ((cell as! NotifcationRequestTableCell).btnAccept.rx.borderColor))
//                        .disposed(by: self.disposeBag)

                case "POST_LIKE"? ,"POST_COMMENT"? , "TAGS"?, "ADMIN_DELETE_POST"? :
                    (cell as! NotificationLikeTableCell).configureColl(model: item, indexpath: indexPath)
                    (cell as! NotificationLikeTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationLikeTableCell).lblSubNoti.rx.textColor))
//                        .disposed(by: self.disposeBag)

                case "GLIVE_RATINGS"?, "CHECK_GAMES"?:
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = false
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = false
                    (cell as! NotificationFollowingTableCell).imgUser?.loadImageWithUrl(with: URL(string:  APIConstants.adminPushIcon), completed: nil)
                    
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)
                    
                case "MULTI_WISH_FOR_BDAY":
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    
                    let message = (L102Language.isRTL ? ^item.message?.ar : ^item.message?.en)
                    
//                    let underlineMessage = "Send a good wishes"
//                    let underlineArMessage = " تمنى لهم عيد ميلاد سعيد "
                    
                    
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )

                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = false
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = true
                    (cell as! NotificationFollowingTableCell).lblNoti?.text = message //+ underlineMessage.localized
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)
                    
                case "MULTI_GAME_AROUND":
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    
                    let message = (L102Language.isRTL ? ^item.message?.ar : ^item.message?.en)
                    
                    let underlineMessage = "Click for more details and request to join".localized
                    
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )

                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = false
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = true
                    (cell as! NotificationFollowingTableCell).lblNoti?.text = message + underlineMessage.localized
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)

                    //                case "BOOKING_REJECTED"? , "BOOKING_ACCEPTED"?   :  // accept & rejected same
                    //                    (cell as! NotiUpcomingBookingTableCell).configureColl(model: item, indexpath: indexPath )
                //It is having -
                case "INVITE_CHALLENGE":
                    let challengeCell =  (cell as? NotificationChallengeTVC)
                    challengeCell?.object = item
                    challengeCell?.acceptChallengeCallback = { [weak self] in
                        guard let weakSelf = self else {return}
                        
                        self?.postDetailVC(model: item)
                        
                       /* let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
                        vc.blockPostCreated = { (isVideoUploaded) in
                            weakSelf.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
                        }
                        vc.notificationId = item._id
                        vc.isFromCreatePost = true
                        vc.comeFrom = .acceptChallenge
                        vc.feed = item.postId
                        ez.topMostVC?.pushVC(vc)*/
                    }
                    
                    challengeCell?.declineChallengeCallback = { [weak self] in
                        guard let weakSelf = self else {return}
                        weakSelf.challengeDeclineApi(model: item)
                    }
                    
                    
                default:
                    (cell as! NotificationFollowingTableCell).imgUser?.isHidden = false
                    (cell as! NotificationFollowingTableCell).configureColl(model: item, indexpath: indexPath )
                    (cell as! NotificationFollowingTableCell).isShowFieldDetail = false
                    (cell as! NotificationFollowingTableCell).imgUser?.isUserInteractionEnabled = true
                    
                    (cell as! NotificationFollowingTableCell).imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                    themeService.rx
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblNoti.rx.textColor))
//                        .bind({ $0.notificationCellTextColor }, to: ((cell as! NotificationFollowingTableCell).lblTime.rx.textColor))
//                        .bind({ $0.editProfileButtonTitleColor }, to: ((cell as! NotificationFollowingTableCell).lblTitle.rx.textColor))
//                        .disposed(by: self.disposeBag)
                    
                }
            }
        }
        
        tableDataSourceNoti = NotificationTableDataSource(items: arrDataSource, tableView: tableViewNotification, cellIdentifier: cellIdentifier, configureCellBlock: configTableCellBlock, aRowSelectedListener: { [weak self] (indexPath , cell) in
            
            if let item = self?.tableDataSourceNoti?.items?[indexPath.row]  as? NotificationListModel {
                
                if let type = item.type  {
                    
                    switch type {
                        
                    case "PROFILE_VISITS":
                        
                        let vc = StoryboardScene.PremiumAccount.profileVisitListViewController.instantiate()
                        vc.date = item.timeStamp
                        ez.topMostVC?.pushVC(vc)
                        
                        break
                        
                    case "ORG_RATE":
                        
                        self?.openOrgRatingDetail(ratingId: ^item.ratingId)
                        
                        
                    case "FOLLOWING", "VERIFIED_ORGANIZER":
                        self?.openOtherUserProfile(userId : ^item.requestId)
                      
                    case "PROFILE_VIEW":
                        
//                        self?.openOtherUserProfile(userId : ^item.senderId?._id)
                        break
                        
                    case "ADMIN_GRINTAFY":
                        
                        switch (item.localGetAdminType){
                            
                        case "ADMIN_GAME":
                            
                            if (item.gameId?._id != nil){
                                
                                self?.getGameStatus(gameId: ^item.gameId?._id, completion: { completion in
                                    
                                    if (completion){
                                        self?.apiGetGameDetailsAutoCheckOfRedirectionPage(gameId: ^item.gameId?._id)
                                    }
                                    
                                })
                            }
                            
                        case "ADMIN_POST":
                            
                            if (item.PostData?._id != nil){
                                
                                self?.postDetailVC(model: item)
                            }
                            
                        default:
                            break
                        }

                    case "PLAYERS_FULL" ,  "GAME_MODIFIED" , "GAME_START" , "CASH_PAID":
                        self?.openGameDetail(model : item, isPlayed: false, isCreaterCheck: true, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
                        
                    case "GAME_BROADCAST" :
                        self?.openGameDetail(model : item, isPlayed: false , isCreaterCheck: true , isOpenBroadcast : true, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
                        
                    case "REQUEST_ACTION" :
                        self?.openGameDetail(model : item, isPlayed: false, isCreaterCheck: true, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
                        
                    case "RATING_REMINDER":
                        self?.openGameDetail(model : item, isPlayed: true, isCreaterCheck: true, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
                        
                    case "MAN_OF_MATCH", "NO_SHOW_GAME":
                        self?.openGameDetail(model : item, isPlayed: true, isCreaterCheck: false, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
                        
                    case "POST_LIKE" ,"POST_COMMENT" , "TAGS", "ADMIN_DELETE_POST" :
                        self?.postDetailVC(model : item)
                        
                    case "RATE_PLAYER":
                        self?.apiGetRatingByIndividual(ratingId : ^item.ratingId)
                        
                    case "BOOKING_REJECTED": break
                        
                    case "TEAM_FINAL", "PREPARE_TEAM":
                        self?.openGameDetail(model : item, isPlayed: false, isCreaterCheck: false, shouldOpenTeamSorting: true, shouldOpenTeamFormation: false)
                        
                    case "TEAM_FORMATION":
                        self?.openGameDetail(model : item, isPlayed: false, isCreaterCheck: false, shouldOpenTeamSorting: true, shouldOpenTeamFormation: true)
                        
                    case "GLIVE_RATINGS":
                        self?.openRatingsSection()
                        
                    case "CHECK_GAMES":
                        self?.tabBarController?.selectedIndex = 2
                        
                    case "CHECK_REQUESTS":
                      //  self?.openGameDetailForRedirectionToRequested(model: item)
                        self?.openGameDetail(model : item, isPlayed: false, isCreaterCheck: true, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
                        
                    case "JOIN_INVITE","PAY_STC_TO_JOIN","JOIN_REQUEST":
                        self?.isRequest = true
                        self?.openGameModelFromRequest(model : item, isPlayed: false, isCreaterCheck: false, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
           
                    case "GAME_AROUND","NEW_TRYOUT":
                        self?.openGameModelFromRequest(model : item, isPlayed: false, isCreaterCheck: false, shouldOpenTeamSorting: false, shouldOpenTeamFormation: false)
                        
                    case "STANDBY_MOVED":
                        self?.openJoinedRequests(model: item, isPlayed: false, isCreaterCheck: true)
                        
                        
                    case "MULTI_GAME_AROUND":
                        
                        let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
                        vc.isNeedBackButton = true
                        vc.idOfMultipleGameAround = item._id
                        ez.topMostVC?.pushVC(vc)
                        
                    case "MULTI_WISH_FOR_BDAY":
                        
                        let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
                        vc.isNeedBackButton = true
                        vc.idOfMultipleBirthday = item._id
                        ez.topMostVC?.pushVC(vc)
                        
                        break
                    case "CHALLENGE_ACCEPT","VOTING_STARTED","VOTING_ENDED","WINNER_RELEASED","WINNER_RELEASEd2","LOSER_RELEASEd2":
                        self?.postDetailVC(model : item)
                        
                    case "INVITE_CHALLENGE":
                        break
                    default:
                        break
                    }
                }
            }
            
            self?.tableDataSourceNoti?.cellHeight = UITableView.automaticDimension
            
            }, willDisplayCell: nil, viewforHeaderInSection: nil)
        
        tableViewNotification.dataSource = tableDataSourceNoti
        tableViewNotification.delegate   = tableDataSourceNoti
        
    }
    
    func openOrgRatingDetail(ratingId:String){
        let vc = StoryboardScene.SideMenu.organiserRatingDetailViewControler.instantiate()
        vc.ratingId = ratingId
        ez.topMostVC?.pushVC(vc)
        
    }
    
    
    //MARK: - openGameDetail
    func openRatingsSection() {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.ratingByPeopleViewController.instantiate()
        vc.loadListType = .gLive
        pushVC(vc)
    }
    
    func openGliveStreaming(_ userInfo : [String : Any]) {
        /*
        debugPrint(userInfo)
        guard let vc = R.storyboard.gLive.liveGameStreamingViewController() else {return}
        vc.gameId = userInfo["gameId"] as? String
        pushVC(vc)
      */
    }
    
    
    func openGameDetailForRedirectionToRequested(model : NotificationListModel) {
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let router = GameEndPoint.getGameDetails(gameId: model.gameId?._id,
                                                 timeZone: String(format:"%i", dateOffset))
        APIManager.shared.request(with: router, completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                let index = 1 // index of request (Calculated in Game detail screen)
                guard let response = responseValue  as? GameDetailModel else {return}
                let vc = StoryboardScene.MyGames.teamStatusViewController.instantiate()
                vc.gameData = (gameId : response.data?._id , setSelectedIndexAt : (L102Language.isRTL ? (^response.data?.isStcPay ? 2 - index : 3 - index) : index))
                vc.gameDetails = response.data
                ez.topMostVC?.pushVC(vc)
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func challengeDeclineApi(model : NotificationListModel) {
   
        let router = HomeEndPoint.postAcceptChallenge(textFeed:nil, score: nil, activityImage:nil, location: nil, tagList: nil,  lat: nil  , lng: nil,tags: nil,categoryId:nil ,premium: nil, challengeType: model.postId?.challengeType ?? "", feedsId:  model.postId?._id ?? "",accepted: false,notificationId: model._id ?? "")
        APIManager.shared.request(with: router, completion: { (response) in
            switch response {
                
            case .success(_):
                self.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    
    
    //MARK: - APIs Get Detail Of A Game
    func openGameModelFromRequest(model : NotificationListModel , isPlayed : Bool , isCreaterCheck : Bool , isOpenBroadcast : Bool = false, shouldOpenTeamSorting : Bool, shouldOpenTeamFormation:Bool ) {
        
        let isGameOwner = model.gameId?.createdBy == UserSingleton.shared.loggedInUser?.data?._id
        
        if isGameOwner == false && model.isDeclined == true {
            
        } else {
            
            let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
            
            APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: model.gameId?._id, timeZone: String(format:"%i", dateOffset)) , completion: {[weak self] (response) in
                
                switch response {
                case .success(let responseValue):
                    guard let response = responseValue  as? GameDetailModel else {return}
                    
                    if isPlayed {
//                        let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                      //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                      //  vc.gameDetailModel = response
                        vc.gameId = response.data?._id
//                        vc.gameSectionType = isPlayed ? GameSectionType.Played :  isGameOwner ?   GameSectionType.Created : GameSectionType.Upcoming
                     //   vc.isCreator = isGameOwner
                        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
                        
                        self?.pushVC(vc)
                        
                        if isOpenBroadcast == true {
                            vc.openAnnouncementVC()
                        }
                        
                    } else {
                        
                        //let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                      //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                       // vc.gameId = response.data?._id
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                     //   vc.gameDetailModel = response
                        vc.gameId = response.data?._id
                       // vc.gameSectionType = self?.getGameType(keyType: ^model.gameId?.keyType)
//                        self?.getSectionType(keyType:/model.gameId?.keyType)
                  //      vc.isCreator = isGameOwner
                        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
                        vc.declineDelegate = self
                        vc.shouldShowTeamFormation = shouldOpenTeamFormation
                        vc.isRequest = self?.isRequest ?? false
                        self?.isRequest = false
                        vc.clouserUpdateNotification = {
                            self?.pageNumber = 1
                            self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
                        }
                        self?.pushVC(vc)
                        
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
    
    func getSectionType(keyType:Int) -> GameSectionType{
        if keyType == 6{
            return GameSectionType(rawValue:5)!
        }else{
            return GameSectionType(rawValue: keyType)!
        }
        
    }
    
    func openGameDetail(model : NotificationListModel , isPlayed : Bool , isCreaterCheck : Bool , isOpenBroadcast : Bool = false, shouldOpenTeamSorting : Bool, shouldOpenTeamFormation:Bool ) {
        
        let isGameOwner = model.gameId?.createdBy == UserSingleton.shared.loggedInUser?.data?._id
        
        if isGameOwner == false && model.isDeclined == true {
            
        } else {
            
            let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
            
            APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: model.gameId?._id, timeZone: String(format:"%i", dateOffset)) , completion: {[weak self] (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    guard let response = responseValue  as? GameDetailModel else {return}
                    
                    if isPlayed {
//                        let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                       // let vc = R.storyboard.play.gameDetailPlayerViewController()!
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                      //  vc.gameDetailModel = response
                        vc.gameId = response.data?._id
                     //   vc.gameSectionType = isPlayed ? GameSectionType.Played :  isGameOwner ?   GameSectionType.Created : GameSectionType.Upcoming
                   //     vc.isCreator = isGameOwner
                        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
                        self?.pushVC(vc)
                        
                        if isOpenBroadcast == true {
                            vc.openAnnouncementVC()
                        }
                        
                    } else {
                      //  let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                      //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                     //   vc.gameId = response.data?._id
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                     //   vc.gameDetailModel = response
                        vc.gameId = response.data?._id
                   //     vc.gameSectionType = isPlayed ? GameSectionType.Played :  isGameOwner ?   GameSectionType.Created : nil
                   //     vc.isCreator = isGameOwner
                        vc.shouldOpenTeamSorting = shouldOpenTeamSorting
                        vc.shouldShowTeamFormation = shouldOpenTeamFormation
                        vc.clouserUpdateNotification = {
                            self?.pageNumber = 1
                            self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
                        }
                        self?.pushVC(vc)
                        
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
    
    func openJoinedRequests(model : NotificationListModel , isPlayed : Bool , isCreaterCheck : Bool , isOpenBroadcast : Bool = false) {
        
        let isGameOwner = model.gameId?.createdBy == UserSingleton.shared.loggedInUser?.data?._id
        
        if isGameOwner == false && model.isDeclined == true {
            
        } else {
            
            let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
            
            APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: model.gameId?._id, timeZone: String(format:"%i", dateOffset)) , completion: {[weak self] (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    guard let response = responseValue  as? GameDetailModel else {return}
                    
                    if isPlayed {
//                        let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                      //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                     //   vc.gameDetailModel = response
                        vc.gameId = response.data?._id
                    //    vc.gameSectionType = isPlayed ? GameSectionType.Played :  isGameOwner ?   GameSectionType.Created : GameSectionType.Upcoming
                   //     vc.isCreator = isGameOwner
                        
                        self?.pushVC(vc)
                        
                        if isOpenBroadcast == true {
                            vc.openAnnouncementVC()
                        }
                        
                    } else {
                      //  let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                     //   let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                      //  vc.gameId = response.data?._id
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                      //  vc.gameDetailModel = response
                        vc.gameId = response.data?._id
                    //    vc.gameSectionType = isPlayed ? GameSectionType.Played :  isGameOwner ?   GameSectionType.Created : GameSectionType.Upcoming
                     //   vc.isCreator = isGameOwner
                        vc.isFromNotification = true
                        vc.clouserUpdateNotification = {
                            self?.pageNumber = 1
                            self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
                        }
                        self?.pushVC(vc)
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
    
    
    //MARK: - PostDetail
    func postDetailVC (model : NotificationListModel) {
        
        APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: model.PostData?._id) , completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PostDetailModel else {return}
                guard let data = responses.data else {return}
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: { [weak self] in
                    
                    
                    let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                    vc.arrDataSource = [data]
                    vc.selectedIndex = 0
//                        vc.isComingFromVC = IsComingFrom.successStories
                    ez.topMostVC?.pushVC(vc)
                    
//                    let vc = StoryboardScene.Feed2.feedViewController.instantiate()
//                    vc.feed = data
//                    vc.pageType = .items
//                    vc.shouldBackBtnHide = false
//                    vc.isFromNotification = true
//                    self?.pushVC(vc)
                    
                })
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
        
        //        let vc = StoryboardScene.Home.postDetailViewController.instantiate()
        //        vc.postId = model.PostData?._id
        //        pushVC(vc)
    }
    
    
    // View Other Profile
    func openOtherUserProfile(userId : String) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        
        self.pushVC(vc)
    }
    
    //MARK: - Api's Notification
    func apiUpdateBadge (router : Router) {
        
        APIManager.shared.request(with: router , completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(_):
                break
                
            case.failure(_, _):
                break
                // Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
            }
            }, loader:false)
        
    }
    
    func apiGetSingleNotificationData (router : Router,completion:@escaping (NotificationListModel?)->()) {
        
        APIManager.shared.request(with: router , completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? NotificationModel else {return}
                guard let arr = responses.data else { return }
                if (^arr.first?.gameId?.isDeleted){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game has beed cancelled".localized, type: .info)
                }else{
                    completion(arr.first)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
        
    }
    
    
    
    func apiGetNotification (router : Router) {
        
        if Utility.shared.guestLogin() {
            return
        }
        
        var newRouter = router
        
        if (idOfMultipleGameAround != nil){
            
            self.pageNumber = 1
            newRouter = NotificationEndPoint.gameAroundList(_id: idOfMultipleGameAround)
            
        }else if (idOfMultipleBirthday != nil){
            
            self.pageNumber = 1
            newRouter = NotificationEndPoint.bdayWishList(_id: idOfMultipleBirthday)
            
        }
        
        APIManager.shared.request(with: newRouter , completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? NotificationModel else {return}
                guard let arr = responses.data else { return }
                
                self?.tableViewNotification?.endHeaderRefreshing()
                
                self?.isShowLoader = false
               
                UIApplication.shared.applicationIconBadgeNumber = 0
                UserSingleton.shared.unreadNotificationCount = 0
                //UserSingleton.shared.unreadChatCountStringValue?.toInt()
                let homeTabBar = self?.tabBarController as? HomeTabBarViewController
                redDotNotif?.isHidden = true
                
                //for to hide top notification red dot when its enabled at top side
                homeTabBar?.viewControllers?.forEach({ vc in
                    (vc as? BaseTabViewController)?.redDotNotification?.isHidden = true
                })
                
                if self?.pageNumber == 1 {
                    self?.arrDataSource.removeAll()
                    self?.tableDataSourceNoti?.items?.removeAll()
                    self?.arrDataSource = []
                }
                
                if arr.count > 0 {
                    for item in arr {
                        self?.arrDataSource.append(item)
                    }
                }
                
                
                self?.setTableViewBgView()
                self?.tableDataSourceNoti?.items = self?.arrDataSource
                if arr.count == 0{
                    self?.tableViewNotification.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.tableViewNotification.endFooterRefreshing()
                }
                self?.tableViewNotification?.reloadData()
                self?.isAlreadyLoaded = true
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: self.isShowLoader)
        
    }
    
    //MARK:-  Header Refresh
    
    func headerRefresh () {
        
        let header = ElasticRefreshHeader()
        
        _ = self.tableViewNotification.setUpHeaderRefresh(header) { [weak self] in
            
            self?.pageNumber = 1
            self?.isShowLoader = false
            self?.arrDataSource = [NotificationListModel]()
            self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: self?.pageNumber, notificationId: nil))
        }
    }
    
    @IBAction func btnActionShowChat(_ sender: Any) {
        showChatVC()
    }
    
    
    @IBAction func bkClicked(_ sender: UIButton) {
        clouserNotificationDotDisable?()
        self.popVC()
    }
    
    //MARK: - API's 
    
    func apiCommon(router : Router , indexPath : IndexPath,isPayment:Bool = false,paymentSuccessMsg:String = "",stcPayNo:String = "",gameData:GameDetailData? = nil,transaction:TransactionData? = nil) {
        
        APIManager.shared.request(with: router , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                
                if (^self?.arrDataSource.count > indexPath.row){
                    
                    self?.arrDataSource.remove(at: indexPath.row)
                    self?.tableDataSourceNoti?.items?.remove(at: indexPath.row)
                    self?.tableViewNotification.reloadData()
                    
                }
                
                if router.route == APIConstants.joinAsStandBy || router.route ==  APIConstants.joinGameFromStandBy{
                    if let dict = responses as? Dictionary<AnyHashable, Any> {
                        
                        UtilityFunctions.showWithOk(alert: Alert.success.getLocalised(), message: dict["data"] as! String, buttonTitle: Alert.ok.getLocalised(), buttonOk: {() in })
                        //                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                    }
                }
                
                if isPayment{
                    
                    let data = UserSingleton.shared.loggedInUser
                    data?.data?.stcPayNo = stcPayNo
                    UserSingleton.shared.loggedInUser = data
                    guard let route = router as? GameEndPoint else {return}

                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        
                        let vc = StoryboardScene.Games.recieptViewController.instantiate()
                        vc.gameData = gameData
                        vc.comeFrom = "NotificationScreen"
                        if let dict = responses as? Dictionary<AnyHashable, Any> {
                            vc.notificationRecieptUrl = dict["data"] as! String
                        }
//                        var promo = PromoData2()
//
//                        switch route {
//
//                        case .acceptRejectInvitation(let gameId, let playerId, let isAccepted, let remark, let amountPaid, let totalAmountPaid, let transactionId, let stcPayNo, let paymentMethod, let tryOut, let promoId, let discount):
//
//                            promo.discount = discount
//
//                        default:
//
//                            break
//                        }
//
                        vc.promo = transaction?.promoData
                        vc.isFromGameBooking = true
                        vc.modalPresentationStyle = .overCurrentContext
                        ez.topMostVC?.present(vc, animated: true, completion: nil)
                        GIFLoader.shared.hideGIFLoaderXib()
                        
//                        Alerts.shared.popUp(with: "Payment Successfull".localized, message: "Your payment was successful, you are now part of the game.".localized, btnTitle: "Continue",isFromSTCPay: true)
                        
//                        UtilityFunctions.showWithOk(alert: Alert.success.getLocalised(), message: paymentSuccessMsg, buttonTitle: Alert.ok.getLocalised(), buttonOk: {() in })
//
                    }
                    
                }
                
            case.failure(let str, let msg):
                
                if msg == "402" {
                    self?.showStandByAlert(gameId : router.parameters?["gameId"] as? String ,indexPath : indexPath)
                    
                } else {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
            }
            }, loader: true)
    }
    
    
    //MARK: - Refresh Footer
    func footerRefresh() {
        
        let footer = tableViewNotification.setUpFooterRefresh { [weak self] in
            
            //MARK:- Change title pullToRefresh
            self?.pageNumber += 1
            self?.isShowLoader = false
            
            if let index = self?.pageNumber  {
                
                self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: index, notificationId: nil))
            }
            
        }.SetUp { (footer) in
            footer.setText("", mode: .pullToRefresh)
            footer.setText("string.loading".localized, mode: .refreshing)
        }
        
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    func showOTPPopupForEmail(email:String?){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.emailScreen = true
        vc.email = ""
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
    }
    
    //MARK: -  delegate
    func actionAcceptReject(model : NotificationListModel? , indexPath : IndexPath? , isAccepted : Bool) {
        let loggedInUser = UserSingleton.shared.loggedInUser
        if model?.gameDetail?.paymentType == "stcPay" && gamePlayData?.emailRequiredForOnlineGame == true{
            if loggedInUser?.data?.email == nil || loggedInUser?.data?.email == ""{
                self.showOTPPopupForEmail(email: "")
                return
            }
        }
        
        if isAccepted{
            if model?.gameDetail?.paymentType == "cash" && model?.gameDetail?.tryOut == false{
                if !(^UserSingleton.shared.isGrintafyPlus) && UserSingleton.shared.menuModal?.gPlusForCashGame == true{
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.joinSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
            }
        }
        
        if !(^UserSingleton.shared.menuModal?.dataEnter){
            
            let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//            vc.modalPresentationStyle = .fullScreen
            vc.block = { [weak self] in
                self?.actionAcceptReject(model: model, indexPath: indexPath, isAccepted: isAccepted)
            }
            self.present(vc, animated: false)
            
         return
        }
        
        guard let indexpath = indexPath else {return}
        
        if model?.type == "STANDBY_JOIN" {
            
            if isAccepted {
                
               /* if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^model?.gameId?.tryOut){
                    
                    showPhonePopup()
                    
                    return
                }*/
                
                if let eliteRequired = gamePlayData?.mobileRequiredForElite{
                    if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && eliteRequired && model?.gameDetail?.elite == true{
                        showPhonePopup()
                        return
                    }
                }
                
                self.apiCommon(router: GameEndPoint.joinGameFromStandBy(gameId: model?.gameId?._id, isJoin: "true", remark: nil), indexPath: indexpath)
                
            } else {
                //self.apiCommon(router: GameEndPoint.joinGameFromStandBy(gameId: model?.gameId?._id, isJoin: "false"), indexPath: indexpath)
                
                
                showRejectPopup(gameId: model?.gameId?._id, indexPath: indexPath, type: model?.type, senderId: nil,tryout: model?.gameId?.tryOut)
            }
            
        }  else if model?.type == "STANDBY_ASK" {
            
            if isAccepted {
              /*  if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^model?.gameId?.tryOut){
                    showPhonePopup()
                    return
                }*/
                if let eliteRequired = gamePlayData?.mobileRequiredForElite{
                    if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && eliteRequired && model?.gameDetail?.elite == true{
                        showPhonePopup()
                        return
                    }
                }
                self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId: model?.gameId?._id, isJoin: "true", remark: nil), indexPath: indexpath)
                
            } else {
                //self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId:  model?.gameId?._id, isJoin: "false"), indexPath: indexpath)
                showRejectPopup(gameId: model?.gameId?._id, indexPath: indexPath, type: model?.type, senderId: nil,tryout: model?.gameId?.tryOut)
            }
            
        } else if model?.type == "ADMIN_GRINTAFY" {
            return
            
        }else if model?.type == "JOIN_REQUEST" {
            
            if isAccepted{
                
                apiGetSingleNotificationData(router: NotificationEndPoint.getNotification(pageNo: nil, notificationId: ^model?._id)) { [weak self] (updatedModel) in
                    
                    if ^model?.gameId?.isFull && ^updatedModel?.gameId?.standByEnable == false{
                        
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game is full.".localized, type: .info)
                        
                        return
                    }
                    
                    
                 /*   if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^model?.gameId?.tryOut){
                        self?.showPhonePopup()
                        return
                    }*/
                    
                    if let eliteRequired = gamePlayData?.mobileRequiredForElite{
                        if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && eliteRequired && model?.gameDetail?.elite == true{
                            self?.showPhonePopup()
                            return
                        }
                    }
                   
                    if ^model?.gameId?.isStcPay{
                        
                        self?.apiCommon(router: GameEndPoint.stcPayAcceptRequest(gameId: model?.gameId?._id, playerId: model?.senderId?._id), indexPath: indexpath)
                        
                    }else {
                        
                        self?.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: model?.gameId?._id, playerId: model?.type == "JOIN_REQUEST" ? model?.senderId?._id : nil, isAccepted: "true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: model?.gameId?.tryOut,promoId: nil,discount: nil, team: ""), indexPath: indexpath)
                        
                    }
                    
                    
                    
                }
//                apiGetSingleNotificationData(router: NotificationEndPoint.getNotification(pageNo: nil, notificationId: model?._id))
                
              
            }else{
                
//                self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: model?.gameId?._id, playerId: model?.type == "JOIN_REQUEST" ? model?.senderId?._id : nil, isAccepted: "false", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: model?.gameId?.tryOut,promoId: nil,discount: nil, team: ""), indexPath: indexpath)
                
                showRejectPopup1(gameId: model?.gameId?._id, indexPath: indexPath, type: model?.type, senderId: model?.senderId?._id,tryout: model?.gameId?.tryOut)
                
            }
            
        } else {
            
            if isAccepted {
                
                if model?.gameDetail?.subType == "normal"{
                    let vc = StoryboardScene.Chat.ChatMoreNewViewController.instantiate()
                    vc.joinGame = true
                    if model?.gameDetail?.teamB?.count == 0{
                        vc.disableView = true
                    }else{
                        vc.disableView = false
                    }
                    
                    vc.clouserGameJoinApi = { [self] value in
                       
                        apiGetSingleNotificationData(router: NotificationEndPoint.getNotification(pageNo: nil, notificationId: ^model?._id)) { [weak self] (updatedModel) in
                            
                            if (^model?.gameId?.isFull) && ^model?.gameId?.isStcPay {
                                
                                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^model?.gameId?.tryOut ? "Tryout is full , please try another tryouts".localized : "Game is full , please try another game".localized, type: .info)
                                
                                return
                            }
                            
                            
        //                    if (self?.validateTryoutOut(gameData: model?.gameId)) == false{
        //                        return
        //                    }
                            
                            self?.validateGame(gameData:model?.gameId,promoId:model?.gameId?.promoId, gameId: model?.gameId?._id, isTryout: ^model?.gameId?.tryOut, team: value, completion: { [weak self] (isValidated) in
                                
                                if (isValidated) {
                                    
                                    self?.joinGame(updatedModel: updatedModel, model: model, indexpath: indexpath, team: value)
                                    
                                }
                                
                            })
                            
                            
                        }
                        
                        
                        
                        
                    }
                    
                    vc.modalPresentationStyle = .overCurrentContext
                    self.presentVC(vc)
                    
                }else  if model?.gameDetail?.subType == "captain"{
                    apiGetSingleNotificationData(router: NotificationEndPoint.getNotification(pageNo: nil, notificationId: ^model?._id)) { [weak self] (updatedModel) in
                        
                        if (^model?.gameId?.isFull) && ^model?.gameId?.isStcPay{
                            
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^model?.gameId?.tryOut ? "Tryout is full , please try another tryouts".localized : "Game is full , please try another game".localized, type: .info)
                            
                            return
                        }
                        
                        
    //                    if (self?.validateTryoutOut(gameData: model?.gameId)) == false{
    //                        return
    //                    }
                        
                        self?.validateGame(gameData:model?.gameId,promoId:model?.gameId?.promoId, gameId: model?.gameId?._id, isTryout: ^model?.gameId?.tryOut, team: "B", completion: { [weak self] (isValidated) in
                            
                            if (isValidated) {
                                
                                self?.joinGame(updatedModel: updatedModel, model: model, indexpath: indexpath, team: "B")
                                
                            }
                            
                        })
                        
                        
                    }
                } else{
                    apiGetSingleNotificationData(router: NotificationEndPoint.getNotification(pageNo: nil, notificationId: ^model?._id)) { [weak self] (updatedModel) in
                        
                        if (^model?.gameId?.isFull) && ^model?.gameId?.isStcPay && model?.gameId?.tryOut == true /*^model?.gameId?.elite == false*/{
                            
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^model?.gameId?.tryOut ? "Tryout is full , please try another tryouts".localized : "Game is full , please try another game".localized, type: .info)
                            
                            return
                        }
                        
                        
    //                    if (self?.validateTryoutOut(gameData: model?.gameId)) == false{
    //                        return
    //                    }
                        
                        self?.validateGame(gameData:model?.gameId,promoId:model?.gameId?.promoId, gameId: model?.gameId?._id, isTryout: ^model?.gameId?.tryOut, team: "", completion: { [weak self] (isValidated) in
                            
                            if (isValidated) {
                                
                                self?.joinGame(updatedModel: updatedModel, model: model, indexpath: indexpath, team: "")
                                
                            }
                            
                        })
                        
                        
                    }
                }
                
                
                
                
             /*   apiGetSingleNotificationData(router: NotificationEndPoint.getNotification(pageNo: nil, notificationId: ^model?._id)) { [weak self] (updatedModel) in
                    
                    if (^model?.gameId?.isFull) && ^model?.gameId?.isStcPay{
                        
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^model?.gameId?.tryOut ? "Tryout is full , please try another tryouts".localized : "Game is full , please try another game".localized, type: .info)
                        
                        return
                    }
                    
                    
//                    if (self?.validateTryoutOut(gameData: model?.gameId)) == false{
//                        return
//                    }
                    
                    self?.validateGame(gameData:model?.gameId,promoId:model?.gameId?.promoId, gameId: model?.gameId?._id, isTryout: ^model?.gameId?.tryOut, completion: { [weak self] (isValidated) in
                        
                        if (isValidated) {
                            
                            self?.joinGame(updatedModel: updatedModel, model: model, indexpath: indexpath, team: "")
                            
                        }
                        
                    })
                    
                    
                }*/
                
            } else {
                
                if ^model?.type == "PAY_STC_TO_JOIN"{ //withdraw
                    
//                    if model?.gameDetail?.paymentType == "stcPay" && model?.gameDetail?.elite == true{
                    if model?.gameDetail?.paymentType == "stcPay" && model?.gameDetail?.tryOut == false{
                        withdrawEliteStatusApi(model: model, indexPath: indexPath)
                        return
                    }
                    
                    showRejectPopup(gameId: model?.gameId?._id, indexPath: indexPath, type: model?.type, senderId: model?.senderId?._id, tryout: model?.gameId?.tryOut)
                    
//                    self.apiCommon(router: GameEndPoint.stcPayWithdrawGame(gameId: model?.gameId?._id, playerId: nil, remark: nil, status: "notPaid"), indexPath: indexpath)
                    
                }else{
                    
                    showRejectPopup(gameId: model?.gameId?._id, indexPath: indexPath, type: model?.type, senderId: model?.senderId?._id, tryout: model?.gameId?.tryOut)
                }
            }
        }
    }
    
    
    func withdrawEliteStatusApi(model : NotificationListModel?,indexPath : IndexPath?){
        APIManager.shared.request(with: GameEndPoint.getWithdrawStatus(gameId: model?.gameId?._id) , completion: { [self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                let noShow = response.data?.noShowPopup
                print(noShow)
                if noShow == true{
                    let vc = GameWithdrawBefore1HourPopUp()
                    vc.modalPresentationStyle = .overFullScreen
                    vc.withdrawClouser = {
//                        self.rejectInvitation1(gameId: model?.gameId?._id, indexPath: indexPath, type: "PAY_STC_TO_JOIN", remark: nil, senderId: UserSingleton.shared.loggedInUser?.data?._id)
                        
                        let vc = WithdrawReasonPopUpVC()
                        vc.modalPresentationStyle = .overFullScreen
                        vc.isForWithdraw = false
                        vc.clouserWithdraw = { [self] remark in
                            self.rejectInvitation1(gameId: model?.gameId?._id, indexPath: indexPath, type: "PAY_STC_TO_JOIN", remark: remark, senderId: UserSingleton.shared.loggedInUser?.data?._id)
                        }
                        ez.topMostVC?.present(vc, animated: false)
                        
                    }
                    self.presentVC(vc)
                }else{
                    showRejectPopup(gameId: model?.gameId?._id, indexPath: indexPath, type: model?.type, senderId: model?.senderId?._id, tryout: model?.gameId?.tryOut)
                }
            case.failure(let str, let msg):
                break
            }
        }, loader: true)
    }
    
    func rejectInvitation1(gameId: String?, indexPath: IndexPath?, type: String?, remark: String?, senderId: String?) {
        guard let indexpath = indexPath else {return}
        
        if type == "STANDBY_JOIN" {
            self.apiCommon(router: GameEndPoint.joinGameFromStandBy(gameId: gameId, isJoin: "false", remark: remark), indexPath: indexpath)
            
        } else if type == "STANDBY_ASK" {
            self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId: gameId, isJoin: "false", remark: remark), indexPath: indexpath)
            
        } else if type == "PAY_STC_TO_JOIN"{
            
            self.apiCommon(router: GameEndPoint.stcPayWithdrawGame(gameId: gameId, playerId: nil, remark: remark, status: "notPaid"), indexPath: indexpath)
            
        }else{
            
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: gameId, playerId: type == "JOIN_REQUEST" ? senderId : nil, isAccepted: "false", remark: remark, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: nil,promoId: nil,discount: nil, team: ""), indexPath: indexpath)
        }
    }
    
    
    func joinGame(updatedModel:NotificationListModel?,model:NotificationListModel?,indexpath:IndexPath,team:String){
        
        
        if (^self.isJoinConditionRequired(gameData: updatedModel?.gameId) && ^updatedModel?.gameId?.tryOut && !(^updatedModel?.gameId?.tryOutNoRequirementsToJoin)){
            
            self.showVideosRequiredPopup(model: model!)
            return
        }
        
     /*   if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && (UserSingleton.shared.isPhoneRequiredPopup || ^model?.gameId?.tryOut){
            self.showPhonePopup()
            return
        }*/
        
        if let eliteRequired = gamePlayData?.mobileRequiredForElite{
            if (UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true) && eliteRequired && model?.gameDetail?.elite == true{
                self.showPhonePopup()
                return
            }
        }
        
        let source = LocationManager.shared.currentLoc
        let destination = CLLocation(latitude: ^model?.gameId?.lat, longitude: ^model?.gameId?.lng)
        let distance = Double(^source?.distance(from: destination)  / 1000)
        
        
        if distance > 100 {
            
            let thisMessage = ^updatedModel?.gameId?.tryOut ? "This Tryout is".localized : "thisGameIs".localized
            
            let completeString = [thisMessage,
                                  distance.oneDecimalPlace,
                                  "fromLocation".localized].joined(separator: " ")
            
            completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                
                if response == "Yes".localized {
                    
                    if ^model?.gameId?.isStcPay{
                        
//                        if ^model?.gameId?.elite && ^model?.type == "JOIN_INVITE"{
                        if ^model?.gameId?.tryOut == false && ^model?.type == "JOIN_INVITE"{
                            self?.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: model?.gameId?._id, playerId: model?.type == "JOIN_REQUEST" ? model?.senderId?._id : nil, isAccepted: "true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: model?.gameId?.tryOut,promoId: nil,discount: nil, team: team), indexPath: indexpath)
                        }else{
                            
                            //---------------------------------------------------------------
                            self?.showSTCPayPopup(data: model?.gameId,completion:nil,notificationModel:model,indexPath:indexpath)
                            
                            //---------------------------------------------------------------
                        }
                        
                    }else{
                        
                        self?.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: model?.gameId?._id, playerId: model?.type == "JOIN_REQUEST" ? model?.senderId?._id : nil, isAccepted: "true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: model?.gameId?.tryOut,promoId: nil,discount: nil, team: team), indexPath: indexpath)
                    }
                    
                    
                }
                
            }
        }
        else {
            
            if ^model?.gameId?.isStcPay{
//                if ^model?.gameId?.elite && ^model?.type == "JOIN_INVITE"{
                if ^model?.gameId?.tryOut == false && ^model?.type == "JOIN_INVITE"{
                    self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: model?.gameId?._id, playerId: model?.type == "JOIN_REQUEST" ? model?.senderId?._id : nil, isAccepted: "true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: model?.gameId?.tryOut,promoId: nil,discount: nil, team: team), indexPath: indexpath)
                }else{
                    //---------------------------------------------------------------
                    self.showSTCPayPopup(data: model?.gameId,completion:nil,notificationModel:model,indexPath:indexpath)
                    //---------------------------------------------------------------
                }
                //                            self?.
                //---------------------------------------------------------------
               // self.showSTCPayPopup(data: model?.gameId, completion: nil,notificationModel:model,indexPath:indexpath)
                //---------------------------------------------------------------
                
                //
            }else{
                
                self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: model?.gameId?._id, playerId: model?.type == "JOIN_REQUEST" ? model?.senderId?._id : nil, isAccepted: "true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: model?.gameId?.tryOut,promoId: nil,discount: nil, team: ""), indexPath: indexpath)
                
            }
        }
        
    }
    
    func validateGame(gameData:GameData?, promoId:String?,gameId:String?,isTryout:Bool,team:String,completion:@escaping ((Bool)->())){

        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.checkGameCriteria(gameId: ^gameId, tryout: isTryout,promoId: promoId, team: team), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                if let response = responseValue as? GameCriteriaData{
                    
                    gameData?.promoData = response.promoData
                    gameData?.promoData?.error = response.error
                    completion(true)
                    
                }else{
                    
                    completion(true)
                    
                }
                
            case.failure(let str, let msg):
                
                completion(false)
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        

    }
    
    func validateTryoutOut(gameData:GameData?)-> Bool{
        
        let minAge = ^gameData?.minAge
        let maxAge = ^gameData?.maxAge
         
        let dob = UserSingleton.shared.loggedInUser?.data?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        
        
        
        
        if (^gameData?.settings?.ageType == "yob"){
            
            if ^gameData?.tryOut && !(^gameData?.settings?.yob?.contains(myDOB.year)){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don’t meet age restriction".localized, type: .info)
                
                return false
            }
            
        }
        
        if (^gameData?.settings?.ageType == "range"){
            
            if ^dob?.yearDifference < minAge || ^dob?.yearDifference > maxAge{
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don’t meet age restriction".localized, type: .info)
                
                return false
                
            }
            
        }
        
        if (^gameData?.settings?.ageType == "dob"){
            
            let requiredDOB = gameData?.settings?.dob?.stringToFullDateFormat()
            
            if ^gameData?.tryOut && (^requiredDOB?.year != myDOB.year || ^requiredDOB?.month != myDOB.month || ^requiredDOB?.day != myDOB.day){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don’t meet age restriction".localized, type: .info)
                
                return false
            }
            
        }
        if (gameData?.settings?.gender != UserSingleton.shared.loggedInUser?.data?.gender && gameData?.settings?.gender != "mixed"){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don’t meet gender restriction".localized, type: .info)
            
            return false
            
        }
        if (gameData?.settings?.nationality != UserSingleton.shared.loggedInUser?.data?.nationalityCC && ^gameData?.tryOut && gameData?.settings?.nationality != "all"){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don’t meet nationality restriction".localized, type: .info)
            
            return false
            
        }
         if !(gameData?.settings?.joinStartDate?.stringToFullDateFormatForChat() ?? Date() < Date() && gameData?.settings?.joinEndDate?.stringToFullDateFormatForChat() ?? Date() > Date()) && ^gameData?.tryOut{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Tryout is closed,You cannot join tryout.".localized, type: .info)
            
            return false
        }
        
        return true
    }
    
    func isJoinConditionRequired(gameData:GameData?)->Bool{
        
        let userData = UserSingleton.shared.loggedInUser?.data
        let height = ^userData?.height
        let weight = ^userData?.weight
        let idCard = ^userData?.tryOut?.idNo
        let playerImage = ^userData?.profilePicURL?.original
        let playedFor = userData?.teams ?? []
        
        let isWeightRequired = ^gameData?.settings?.weight
        let isHeightRequired = ^gameData?.settings?.height
        let isIdCardRequired = ^gameData?.settings?.idCard
        let isPlayerImageRequired = ^gameData?.settings?.profilePic
        let isPlayedForRequired = ^gameData?.settings?.playedFor
        
//        let isVideoUploaded = /gameData?.data?.videoFeed >= 3
        
        if (height == 0 && isHeightRequired || weight == 0 && isWeightRequired || idCard == "" && isIdCardRequired || playerImage == "" && isPlayerImageRequired || playedFor.isEmpty && isPlayedForRequired){
            
            return true
            
        }else{
            
            return false
            
        }
        
        
    }
    
    func showVideosRequiredPopup(model:NotificationListModel){
        
        let vc = StoryboardScene.LoginAndSignup.videoCheckPopup.instantiate()
        let navigationVC = UINavigationController(rootViewController: vc)
        
        //        vc.modalPresentationStyle = .overFullScreen
//        vc.totalVideoPosted = /model.videoFeed
//        vc.blockReloadData = { [weak self] in
//
//
//            navigationVC.dismiss(animated: true, completion: nil)
//            //            let vc = StoryboardScene.Home.createPostViewController.instantiate()
//            //
//            //            vc.blockPostCreated = { [weak self] (isVideoUploaded) in
//            //
//            //                self?.refreshGameDetails()
//            //
//            //            }
//            //
//            //            ez.topMostVC?.pushVC(vc)
//
//        }
        
        vc.blockJoinTryout = { [weak self] in
            
            
        }
        
        navigationVC.navigationBar.isTranslucent = false
        navigationVC.navigationBar.isHidden = true
        navigationVC.modalPresentationStyle = .overCurrentContext
        //        vc.delegate = self
        self.present(navigationVC, animated: false, completion: nil)
        
        
    }
    
    func showSTCPayPopup(data:Any?,completion: ((Any?)->())?,notificationModel:NotificationListModel?,indexPath:IndexPath?){
        
        if !(^UserSingleton.shared.menuModal?.dataEnter){
            
            let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//            vc.modalPresentationStyle = .fullScreen
            vc.block = { [weak self] in
                self?.showSTCPayPopup(data: data, completion: completion, notificationModel: notificationModel, indexPath: indexPath)
            }
            self.present(vc, animated: false)
         return
        }
        
        
        if ez.topMostVC is STCPayPopupViewController {
            return
        }
        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.popUpType = PopType.stc_payment_detail
        vc.delegate = self
        vc.popupData = data
        vc.blockDataUpdate = completion
        vc.blockProceedToPayment = { (blockData) in
            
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
            vc.delegate = self
            if let gameData = (data as? GameData)?.tryOut{
                if gameData == true {
                    vc.checkoutType = ^(data as? GameData)?.settings?.autoJoin ? .autoJoin : .game
                }else{
                    vc.checkoutType = ^(data as? GameData)?.settings?.autoJoin ? .autoJoin : .game
                }
            }else{
                vc.checkoutType = ^(data as? GameData)?.settings?.autoJoin ? .autoJoin : .game
            }
            vc.notificationModel = notificationModel
            vc.notificationListIndexPath = indexPath
            vc.apiWithCoinsCallBack = { [weak self] in
                self?.pageNumber = 1
                self?.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1,notificationId: nil))
                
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
//        let rejectionPopupVC = StoryboardScene.Feed.inviteRejectPopupViewController.instantiate() 
//        rejectionPopupVC.modalPresentationStyle = .overCurrentContext
        let rejectionPopupVC = RejectGameWithdrawNewPopUpVC()
        rejectionPopupVC.modalPresentationStyle = .overFullScreen
        rejectionPopupVC.delegate = self
        rejectionPopupVC.gameId = gameId
        rejectionPopupVC.indexPath = indexPath
        rejectionPopupVC.type = type
        rejectionPopupVC.senderId = senderId
        rejectionPopupVC.tryout = tryout
        if type == Constants.popupTypeWithdraw || type == "PAY_STC_TO_JOIN"{
            rejectionPopupVC.isForWithdraw = true
        }
        self.present(rejectionPopupVC, animated: false, completion: nil)
    }
    
    func showRejectPopup1(gameId: String?, indexPath: IndexPath?, type: String?, senderId: String?,tryout:Bool?) {
        let rejectionPopupVC = StoryboardScene.Feed.inviteRejectPopupViewController.instantiate()
        rejectionPopupVC.modalPresentationStyle = .overCurrentContext
//        let rejectionPopupVC = RejectGameWithdrawNewPopUpVC()
//        rejectionPopupVC.modalPresentationStyle = .overFullScreen
        rejectionPopupVC.delegate = self
        rejectionPopupVC.gameId = gameId
        rejectionPopupVC.indexPath = indexPath
        rejectionPopupVC.type = type
        rejectionPopupVC.senderId = senderId
        rejectionPopupVC.tryout = tryout
        if type == Constants.popupTypeWithdraw || type == "PAY_STC_TO_JOIN"{
            rejectionPopupVC.isForWithdraw = true
        }
        self.present(rejectionPopupVC, animated: false, completion: nil)
    }
    
    func rejectInvitation(gameId: String?, indexPath: IndexPath?, type: String?, remark: String?, senderId: String?) {
        guard let indexpath = indexPath else {return}
        
        if type == "STANDBY_JOIN" {
            self.apiCommon(router: GameEndPoint.joinGameFromStandBy(gameId: gameId, isJoin: "false", remark: remark), indexPath: indexpath)
            
        } else if type == "STANDBY_ASK" {
            self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId: gameId, isJoin: "false", remark: remark), indexPath: indexpath)
            
        } else if type == "PAY_STC_TO_JOIN"{
            
            self.apiCommon(router: GameEndPoint.stcPayWithdrawGame(gameId: gameId, playerId: nil, remark: remark, status: "notPaid"), indexPath: indexpath)
            
        }else{
            
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: gameId, playerId: type == "JOIN_REQUEST" ? senderId : nil, isAccepted: "false", remark: remark, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: nil,promoId: nil,discount: nil, team: ""), indexPath: indexpath)
        }
    }
    
    //MARK: - JOIN AS STAND  BY
    func showStandByAlert(gameId : String? ,indexPath : IndexPath ) {
        
        let msg = L102Language.isRTL ? "قائمة التمرين اكتملت، حابب تسجل قي قائمة الانتظار؟" : "Game player position are full , Do you want to join as stand-by player?".localized
        
        UtilityFunctions.showWithCancelAction(alert: Alert.confirm.getLocalised(), message: msg , buttonText: L102Language.isRTL ? "انضم" : "Join".localized ) { (value) in
            
            if value {
                self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId: gameId, isJoin: "true", remark: nil), indexPath: indexPath)
                
            } else {
                self.apiCommon(router: GameEndPoint.joinAsStandBy(gameId: gameId, isJoin: "false", remark: nil), indexPath: indexPath)
            }
        }
    }
    
    func showPhonePopup(){
        let vc = StoryboardScene.LoginAndSignup.phoneVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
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


extension NotificationsViewController:CustomPopUpViewControllerDelegate{
    
    func stcPopUpDidClickProceedToPayment() {
        
        
    }
    
}

extension NotificationsViewController:PhoneVerificationPopupDelegate, OTPVerificationPopupDelegate{
    
    func otpVerifiedForEmail(email: String) {
    }
    
    func otpSent(countryCode: String, phoneNum: String, isSaudi: Bool, isSTC: Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    func otpVerified(countryCode:String,phoneNum:String){
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
        
    }
    
}

extension NotificationsViewController : DelegateGetFieldDetails,GameDeclinedProtocol {
    
    func getFieldDetails(_ fieldId : String?) {
        AppDelegate().getFieldDetail(fieldId: ^fieldId , true)
    }
    
    func gameDeclined() {
        self.apiGetNotification(router : NotificationEndPoint.getNotification(pageNo: 1, notificationId: nil))
    }
    
}

extension NotificationsViewController:OnlinePaymentViewControllerDelegate{
    
    func didCompleteOnlinePayment(data: Any?, notificationModel: NotificationListModel?, notificationListIndexPath: IndexPath?, tranaction: TransactionData?, paymentType: ENUM_ONLINE_PAYMENT_TYPE?) {
        
        guard let transaction = data as? TransactionData else {return}
        
        let (valid,msg) = Validation.sharedInstance.validateSTCPayment(resultCode: ^transaction.resultCode)
        
        switch valid{
            
        case .success:
            
            notificationModel?.gameDetail?.receiptId = transaction.receiptId
            notificationModel?.gameDetail?.creatorName = notificationModel?.senderId?.fullName
            
            let promoId = ^transaction.promoData?._id
            
            var totalAmountPaidToGatewayWithoutPromo = (^notificationModel?.gameId?.price + ^notificationModel?.gameId?.stcFee + ^notificationModel?.gameId?.vat)
            
            var totalAmountPaidToGatewayWithPromo = ((^notificationModel?.gameId?.price + ^transaction.promoData?.stcFee + ^transaction.promoData?.vat) - (^transaction.promoData?.discount))
            
            var isAppliedPromo = ^transaction.promoData?.code != ""
            
            self.apiCommon(router: GameEndPoint.acceptRejectInvitation(gameId: notificationModel?.gameId?._id, playerId: notificationModel?.type == "JOIN_REQUEST" ? notificationModel?.senderId?._id : nil, isAccepted: "true", remark: nil, amountPaid: notificationModel?.gameId?.price, totalAmountPaid: isAppliedPromo ? totalAmountPaidToGatewayWithPromo : totalAmountPaidToGatewayWithoutPromo,transactionId: ^transaction.transactionId, stcPayNo: transaction.stcPayNo, paymentMethod: ^transaction.paymentMethod, tryOut: notificationModel?.gameId?.tryOut,promoId: promoId == "" ? nil : promoId,discount: ^transaction.promoData?.discount, team: ""), indexPath: notificationListIndexPath!,isPayment: true,paymentSuccessMsg: msg,stcPayNo:^transaction.stcPayNo,gameData: notificationModel?.gameDetail,transaction:tranaction)
            
            
        case .failure(_):
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                
                Utils.showResult(presenter: self, success: false, message: msg)
            }
        }
        
    }
    
}




