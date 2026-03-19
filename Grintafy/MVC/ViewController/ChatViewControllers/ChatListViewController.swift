//
//  ChatListViewController.swift
//  Grintafy
//
//  Created by OSX on 03/08/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import PullToRefreshKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SideMenu

class CustomUITableView:UITableView{
    
  
}

class ChatListViewController: BaseViewController {
    
    //MARK:- Outlets
    @IBOutlet weak var lblNoDataFound: UILabel!
    @IBOutlet weak var btnChatWithPlayers: UIButton?
    @IBOutlet weak var bootomConstraint: NSLayoutConstraint!
    
    //MARK:-
    //MARK:- Properties
    var isGame =  false
    var limit = 20
    var arrChatLogs = [ChatMessages](){
        didSet{
            lblNoDataFound?.isHidden = arrChatLogs.count != 0
        }
    }
    var shouldShowLoader = true
    let disposeBag = DisposeBag()
    var currentContentOffset:CGPoint?
    var isUnread = false
    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
    }

    //MARK:-
    //MARK:- VIEW LIFE CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        initialSetup()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
//        self.tableView.contentOffset = currentContentOffset ?? .zero
        
        initializeChatListners()
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
//        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "FEED_SWIPE_GESTURE"), object: nil, userInfo: ["value":false])
    }    
}

//MARK:-
//MARK:- CUSTOM METHODS
extension ChatListViewController {
    
    //MARK:- INITIAL SETUP
    func initialSetup() {
    
        let  bottomMargin =  UIApplication.shared.keyWindow?.safeAreaInsets.bottom
        if let margin = bottomMargin{
            bootomConstraint?.constant = bootomConstraint.constant + margin
        }
        btnChatWithPlayers?.isHidden = /isGame
        configureChatTableView()
        
        tableViewHeaderRefresh(self.tableView)
        tableViewFooterRefresh(self.tableView)
        
        apiGetChatLogs(nil, limit, self.isGame)
        NotificationCenter.default.addObserver(self, selector:  #selector(apiChatSummary(_:)), name: NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(internetResumed), name: NSNotification.Name(rawValue:NotificationNames.internetonnected.get()), object: nil)
        
    }
    
    func reloadList(){
        
        apiGetChatLogs(nil, limit, self.isGame)
        
    }
}

//MARK:-
//MARK:- Table View Configure Function
extension ChatListViewController {
    
    func configureChatTableView() {
        tableView.register(UINib.init(nibName: "ChatListCell", bundle: nil), forCellReuseIdentifier: R.reuseIdentifier.chatListCell.identifier)
        tableDatasource = TableViewDataSource.init(items: arrChatLogs , tableView: tableView , cellIdentifier: R.reuseIdentifier.chatListCell.identifier , configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            guard let cell = cell as? ChatListCell , let item = item as? ChatMessages else {return}
            
            cell.imgChatSender.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.6549019608, green: 0.6549019608, blue: 0.6549019608, alpha: 1)
            cell.chatType =  /self?.isGame ? .gameGroup : .individual
            cell.delegate = self
            cell.indexPath = indexpath
            cell.item = item
            
//            cell.imgChatSenderRound.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.6549019608, green: 0.6549019608, blue: 0.6549019608, alpha: 1)

            themeService.rx
                .bind({ $0.cellLabelTitleColor }, to: ((cell.lblSenderName?.rx.textColor)!))
                .disposed(by: self!.disposeBag)

            }, aRowSelectedListener: { [weak self] (indexPath, cell) in
                
//                self?.currentContentOffset = self?.tableView.contentOffset
                
                guard let item = self?.arrChatLogs[indexPath.row] else {return }
                ^self?.isGame ? self?.initiateGrpChat(^item.gameId?.id, name: ^item.gameId?.title, img: ^item.gameId?.coverPic?.thumbnail , nil, chatType: .gameGroup) : self?.initiateChat(^item.senderId?._id , ^item.senderId?.fullName, item.senderId?.profilePicURL?.original , self , indexPath)
                
            }, willDisplayCell: { (indexPath,cell,item) in
                
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableDatasource?.cellHeight = 64
        
    }

    
    //Header Refresh for Table View for post request
    func tableViewHeaderRefresh(_ table: UITableView?) {
        
        let header = table?.setUpHeaderRefresh { [weak self] in
            self?.tableView.resetFooterToDefault()
            self?.apiGetChatLogs(nil , ^self?.limit, ^self?.isGame)
            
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
            
            if(/self?.arrChatLogs.count != 0) {
                let date = /((self?.tableDatasource?.items?.last as? ChatMessages)?.date)
                
                let dateStr = "\(date)"
                /dateStr == "" ? print("") : self?.apiGetChatLogs(dateStr, self?.limit, self?.isGame)
            }
            
//            ez.dispatchDelay(0.8, closure: {
//                self?.tableView?.endFooterRefreshing()})
            
            }.SetUp { (footer) in
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
                   footer.setText("".localized, mode: .noMoreData)
                
        }
        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer?.refreshMode = .scroll
    }
}

//MARK:- API Function
extension ChatListViewController {
    
    func apiGetChatLogs( _ date : String? , _ limit : Int? ,_ isGame : Bool?  ) {
        
        let isGame = /isGame ? "true" : "false"
        APIManager.shared.request(with: HomeEndPoint.chatSummary(date: date, limit: limit?.toString, isGame: isGame,unRead: isUnread), completion: { [weak self] (response) in
            self?.shouldShowLoader = false
            
            switch response {
            case .success(let responseValue):
                
                self?.tableView.endHeaderRefreshing()
//                self?.tableView.endFooterRefreshing()
                self?.tableView?.endFooterRefreshing()
                
                guard let model = responseValue as? GetIndividualChatModel, let chatModel = model.data else {
                    self?.tableView.setFooterNoMoreData()
                    return
                }
                
                if chatModel.count == 0{
                    return
                }
                
                if(/date == ""){
                    self?.arrChatLogs = chatModel
                    
                    self?.tableView.scrollToTop()
                    
                } else {
                    let arrChat =  chatModel.map{$0}
                    self?.arrChatLogs = (self?.arrChatLogs ?? []) +  arrChat
                }

                self?.tableDatasource?.items = self?.arrChatLogs
                
                self?.tableView.reloadData()

                self?.setTableViewBgView(_title: "alert.noDataAvailable".localized, table: self?.tableView, dataSource: self?.tableDatasource)
                
                
            case.failure(let str, let msg):
                self?.tableView?.endFooterRefreshing()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
            }
        }, loader: shouldShowLoader)
    }
    
    func prepareReloadData() {
//        let previousContentHeight = tableView.contentSize.height
        let previousContentOffset = tableView.contentOffset.y
        tableView.reloadData()
        let currentContentOffset = previousContentOffset//tableView.contentSize.height - previousContentHeight + previousContentOffset
        tableView.contentOffset = CGPoint(x: 0, y: currentContentOffset)
    }
}

//MARK:- Button Action
extension ChatListViewController {
    
    @IBAction func btnChatPlayer(_ sender: UIButton) {
        guard let vc = R.storyboard.chat.chatSearchViewController() else {return}
        ez.topMostVC?.pushVC(vc)
    }
}

//MARK:- Delegate func
extension ChatListViewController  : DelegateMsgRead, ChatListCellDelegate{
    func readAllMsg(indexPath: IndexPath?) {
        
        guard let indexPath = indexPath, arrChatLogs.count > indexPath.row  else {return}
        
        self.arrChatLogs[indexPath.row].unreadCount = 0
        self.tableDatasource?.items = self.arrChatLogs
        self.tableView.reloadRows(at: [indexPath], with: .none)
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
            tableView.reloadData()
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
        }
    }
}

//MARK:- Notification func
extension ChatListViewController {
    
    @objc func apiChatSummary(_ notification: NSNotification) {
        let chatType = (notification.object as? [String : Any])?["chatType"] as? ChatType
        if chatType == .individual {
            self.apiGetChatLogs(nil , self.limit, false)
        }
    }
    
    //MARK: internet resumed
    @objc func internetResumed() {
        self.apiGetChatLogs(nil , self.limit, false)
    }
}

extension UITableView {
    public func reloadDataAndKeepOffset() {
        // stop scrolling
        setContentOffset(contentOffset, animated: false)
            
        // calculate the offset and reloadData
        let beforeContentSize = contentSize
        reloadData()
        layoutIfNeeded()
        let afterContentSize = contentSize
            
        // reset the contentOffset after data is updated
        let newOffset = CGPoint(
            x: contentOffset.x + (afterContentSize.width - beforeContentSize.width),
            y: contentOffset.y + (afterContentSize.height - beforeContentSize.height))
        setContentOffset(newOffset, animated: false)
    }
}
