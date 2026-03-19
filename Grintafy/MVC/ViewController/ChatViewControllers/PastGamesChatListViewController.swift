//
//  PastGamesChatListViewController.swift
//  Grintafy
//
//  Created by sandeep on 27/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class PastGamesChatListViewController: BaseViewController, UITableViewDelegate, UITableViewDataSource {

    var limit = 20
    var gameGroups : [ChatMessages] = []
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
                 
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
//            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
            .disposed(by: self.disposeBag)

    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        tableView.register(UINib.init(nibName: "ChatListCell", bundle: nil), forCellReuseIdentifier: R.reuseIdentifier.chatListCell.identifier)
        tableViewFooterRefresh()
        apiGetGameChatList(date: nil)
    }
    
    //Header Refresh for Table View for footer
    func tableViewFooterRefresh() {
        
        let footer = tableView?.setUpFooterRefresh { [weak self] in
            
            if !(self?.gameGroups.isEmpty ?? true), let date = self?.gameGroups.last?.date {
                self?.apiGetGameChatList(date: "\(date)")
            }
            
            ez.dispatchDelay(0.8, closure: {
                self?.tableView?.endFooterRefreshing()})
            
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
    
    //MARK:- TableView datasource and delegate methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gameGroups.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: R.reuseIdentifier.chatListCell.identifier) as? ChatListCell
        cell?.chatType = .gameGroup
        cell?.item = gameGroups[indexPath.row]
        themeService.rx
            .bind({ $0.cellLabelTitleColor }, to: ((cell?.lblSenderName?.rx.textColor)!))
            .disposed(by: self.disposeBag)

        return cell!
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let group = gameGroups[indexPath.row]
        group.unreadCount = 0
        tableView.reloadData()
        self.initiateGrpChat(^group.gameId?.id, name: ^group.gameId?.title, img: ^group.gameId?.coverPic?.thumbnail , nil, chatType: .gameGroup)
    }
    
    //MARK:- APIs
    func apiGetGameChatList(date: String?) {
        APIManager.shared.request(with: HomeEndPoint.getGameChatHistory(date : date, limit: limit), completion: {[weak self] (response) in
            self?.handleHistoryChats(response: response, date: date)
            
        }, loader: (date == nil))
    }
    
    func handleHistoryChats(response: Response, date: String?) {
        switch response {
        case .success(let responseValue):
            guard let responseObj = responseValue as? HistoryChatsResponse else {
                tableView.setFooterNoMoreData()
                return
            }
            
            if responseObj.games?.count == 0{return}
            
            if(^date == "") {
                gameGroups = responseObj.games ?? []
                
            } else {
                gameGroups = (gameGroups + (responseObj.games ?? []))
            }
            tableView.reloadData()
            tableView.endFooterRefreshing()
            self.setTableViewBgView(_title: "alert.noDataAvailable".localized)
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func setTableViewBgView (_title : String?) {
        
        if (gameGroups.isEmpty) {
            let emptyLabel = UILabel.init(frame: tableView.frame)
            emptyLabel.font = UIFont.systemFont(ofSize: 14)
            emptyLabel.textColor = .darkGray
            emptyLabel.text = _title ?? "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            gameGroups.removeAll()
            self.tableView.reloadData()
            tableView.backgroundView = emptyLabel
            
        } else {
            tableView.backgroundView = nil
        }
    }
}
