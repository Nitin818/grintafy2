//
//  GroupChatListViewController.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import PullToRefreshKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class GroupChatListViewController: BaseViewController, UITableViewDelegate, UITableViewDataSource, ChatListCellDelegate {
    
    @IBOutlet weak var btnGroup: UIButton!
    var limit = 20
    var shouldShowLoader = true
    var customGroups : [ChatGroup] = []
    var gameGroups : [ChatMessages] = []
    var groupsCount: Int = 0
    var timer = Timer()
    var timerIndexArray = [IndexPath]()
    var listFetchedOnce = false
    let disposeBag = DisposeBag()
    var isUnread = false

    
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    
    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        let  bottomMargin =  UIApplication.shared.keyWindow?.safeAreaInsets.bottom
        if let margin = bottomMargin{
            bottomConstraint.constant = bottomConstraint.constant + margin
        }
        
        tableView.register(UINib.init(nibName: "GroupChatListCell", bundle: nil), forCellReuseIdentifier: "GroupChatListCell")
        tableViewHeaderRefresh(self.tableView)
        tableViewFooterRefresh(self.tableView)
//        apiGetGroupList(nil)
        NotificationCenter.default.addObserver(self, selector: #selector(groupCreated), name: NSNotification.Name(rawValue:NotificationNames.groupCreated.get()), object: nil)
        NotificationCenter.default.addObserver(self, selector:  #selector(newMsgReceived(_:)), name: NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(internetResumed), name: NSNotification.Name(rawValue:NotificationNames.internetonnected.get()), object: nil)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        timer.invalidate()
    }
    
    //Header Refresh for Table View for post request
    func tableViewHeaderRefresh(_ table: UITableView?) {
        let header = table?.setUpHeaderRefresh { [weak self] in
            self?.tableView.resetFooterToDefault()
            self?.apiGetGroupList(nil)
            
//            ez.dispatchDelay(0.8, closure: {
//                table?.endHeaderRefreshing()})
        }
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //Header Refresh for Table View for footer
    func tableViewFooterRefresh(_ table: UITableView?) {
        
        let footer = table?.setUpFooterRefresh { [weak self] in
            
            if !(self?.customGroups.isEmpty ?? true), let date = self?.customGroups.last?.date {
                self?.apiGetGroupList("\(date)")
            }
            
//            ez.dispatchDelay(0.8, closure: {
//                self?.tableView?.endFooterRefreshing()})
            
            }.SetUp { (footer) in
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
                footer.setText("".localized, mode: .noMoreData)
        }
        footer?.refreshMode = .scroll
        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer?.refreshMode = .scroll
    }
    
    @objc func groupCreated() {
        
       apiGetGroupList(nil)
    }
    
    func reloadList(){
        
        self.apiGetGroupList(nil)
        
    }
    
    func updatedListOneTime(){
        if !listFetchedOnce{
            apiGetGroupList(nil)
        }
        
    }
    
    //MARK:- TableView datasource and delegate methods
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section == 0 ? gameGroups.count : customGroups.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "GroupChatListCell") as? GroupChatListCell
        cell?.indexPath = indexPath
        cell?.delegate = self
        if indexPath.section == 0 {
            cell?.chatType = .gameGroup
            cell?.item = gameGroups[indexPath.row]
            cell?.imgGroupOrGameImage?.image =  R.image.gameBg()

            cell?.imgGroupOrGameImage?.cornerRadiusCustom = 20
            
            
        } else {
            cell?.customGroup = customGroups[indexPath.row]
            cell?.imgGroupOrGameImage?.cornerRadiusCustom = 4

        }
        cell?.imgGroupOrGameImage?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : .clear
        themeService.rx
            .bind({ $0.cellLabelTitleColor }, to: ((cell?.lblSenderName?.rx.textColor)!))
            .disposed(by: self.disposeBag)

        return cell!
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = tableView.dequeueReusableCell(withIdentifier: R.reuseIdentifier.groupListHeaderCell.identifier)
        let titleLabel = headerView?.viewWithTag(1) as? UILabel
        let subTitleLabel = headerView?.viewWithTag(2) as? UILabel
        let separator = headerView?.viewWithTag(3)
        separator?.isHidden = section == 0
        titleLabel?.text = section == 0 ? "Ongoing game chats".localized : "Group chats".localized
        subTitleLabel?.text = section == 0 ? "*Game chats will automatically disappear after 24 hr".localized : "\("You are part of".localized) \(groupsCount) \("groups".localized)"
        
        if (section == 0 && gameGroups.isEmpty) || (section == 1 && customGroups.isEmpty) {
            return nil
        }
        
        return headerView
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if (section == 0 && gameGroups.isEmpty) || (section == 1 && customGroups.isEmpty) {
            return .leastNonzeroMagnitude
        }
        return 64
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if indexPath.section == 0 {
            let group = gameGroups[indexPath.row]
            self.initiateGrpChat(^group.gameId?.id, name: ^group.gameId?.title, img: ^group.gameId?.coverPic?.thumbnail, nil, chatType: .gameGroup)
            
        } else {
            let group = customGroups[indexPath.row]
            self.initiateGrpChat(^group._id, name: ^group.groupName, img: ^group.groupImage?.original , nil, chatType: .customGroup)
        }
    }
    
    //MARK:- Actions
    @IBAction func btnChatPlayer(_ sender: UIButton) {
        if let createGroupVC = R.storyboard.chat.createGroupViewController() {
            ez.topMostVC?.pushVC(createGroupVC)
        }
    }
    
    //MARK: - APIs
    func apiGetGroupList( _ date : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.getGroupChat(date: date, limit: limit,unRead:     isUnread), completion: {[weak self] (response) in
            self?.shouldShowLoader = false
            self?.handleGroupListApi(response: response, date : date)
            
        }, loader: shouldShowLoader)
    }
    
    func handleGroupListApi(response: Response, date : String?) {
        switch response {
        case .success(let responseValue):
            guard let groupListData = responseValue as? ChatGroupList else {
                tableView.setFooterNoMoreData()
                return
            }
            listFetchedOnce = true
            
            
            if date?.isEmpty ?? true {
                customGroups.removeAll()
                gameGroups.removeAll()
                gameGroups = groupListData.gameGroups ?? []
                checkForTimer()
            }
            groupsCount = groupListData.groupsCount
            customGroups += groupListData.customGroups ?? []
            self.tableView.reloadData()
            self.tableView.endHeaderRefreshing()
            self.tableView.endFooterRefreshing()
            if self.customGroups.count > 0 && !(date?.isEmpty ?? true) {
                self.tableView.scrollToRow(at: IndexPath.init(row: self.customGroups.count - 1, section: 1), at: UITableView.ScrollPosition.middle , animated: false)
            }
            self.setTableViewBgView(_title: "alert.noDataAvailable".localized)
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func setTableViewBgView (_title : String?) {
        
        if (customGroups.isEmpty && gameGroups.isEmpty) {
            
            let emptyLabel = UILabel.init(frame: tableView.frame)
            emptyLabel.font = UIFont.systemFont(ofSize: 14)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = _title ?? "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            customGroups.removeAll()
            gameGroups.removeAll()
            self.tableView.reloadData()
            tableView.backgroundView = emptyLabel
            
        } else {
            tableView.backgroundView = nil
        }
    }
    
    //MARK: new msg notification
    @objc func newMsgReceived(_ notification: NSNotification) {
        let chatType = (notification.object as? [String : Any])?["chatType"] as? ChatType
        if chatType != .individual {
            apiGetGroupList(nil)
        }
    }
    
    //MARK: internet resumed
    @objc func internetResumed() {
        apiGetGroupList(nil)
    }
    
    func didPressLong(chatId: String?, indexPath: IndexPath?) {
        
        guard let chatId = chatId, let indexPath = indexPath else {
            return
        }
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: ["Delete Chat".localized]) { [weak self] (str) in
            if str == "Delete Chat".localized {
                
                let msgStr = indexPath.section == 0 ? "Are you sure you want to delete Game chat?".localized : "Are you sure you want to delete the group?".localized
                
                let alert = UIAlertController(title: nil, message: msgStr, preferredStyle: UIAlertController.Style.alert)
                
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
            if indexPath.section == 0 {
                gameGroups.remove(at: indexPath.row)
                timerIndexArray = timerIndexArray.filter() { $0.row != indexPath.row }
                
            } else {
                customGroups.remove(at: indexPath.row)
                groupsCount -= 1
            }
            tableView.reloadData()
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
}

//Timer logic
extension GroupChatListViewController {
    
    func checkForTimer() {
        timerIndexArray.removeAll()
        
        gameGroups.forEachEnumerated {[weak self] (index, chat) in
            if ^chat.isTimer && !(^chat.isExpired) {
                self?.timerIndexArray.append(IndexPath(row: index, section: 0))
            }
        }
        
        if !timerIndexArray.isEmpty {
            runTimer()
        }
    }
    
    func runTimer() {
        timer.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(GroupChatListViewController.updateTimer)), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        
        for indexPath in timerIndexArray {
            if gameGroups.count > indexPath.row {
                let chat = gameGroups[indexPath.row]
                if chat.timeLeft < 1 {
                    timer.invalidate()
                    apiGetGroupList(nil)
                    
                } else {
                    chat.timeLeft -= 1
                    if let cell =  tableView.cellForRow(at: indexPath) as? ChatListCell {
                        cell.lblTimerValue.text = Utility.shared.timeString(time: TimeInterval(chat.timeLeft)) + " " + "left".localized
                    }
                }
            }
        }
    }
}



