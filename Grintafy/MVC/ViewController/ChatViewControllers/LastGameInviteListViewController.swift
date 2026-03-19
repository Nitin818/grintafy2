//
//  LastGameInviteListViewController.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class LastGameInviteListViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate, PastGameListDelegate {
    
    var pageNo: Int = 1
    var gameList: [PastGame] = []
    weak var delegate: AddPlayerToGroupDelegate?
    var isForEdit = false
    var currentMembers: [GroupMember]?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        tableViewFooterRefresh(self.tableView)
        getGameList()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    //Header Refresh for Table View for footer
    func tableViewFooterRefresh(_ table: UITableView?) {
        
        let footer = table?.setUpFooterRefresh { [weak self] in
            
            self?.pageNo += 1
            self?.getGameList()
            
            ez.dispatchDelay(0.8, closure: {
                self?.tableView?.endFooterRefreshing()})
            
            }.SetUp { (footer) in
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
                footer.setText("".localized, mode: .noMoreData)
        }
         footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer?.refreshMode = .scroll
    }
    
    //MARK:- TableView datasource and delegate methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gameList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell:PastGamePlayerListCell? = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.pastGamePlayerListCell.rawValue) as? PastGamePlayerListCell
        cell?.indexPath = indexPath
        cell?.delegate = self
        cell?.game = gameList[indexPath.row]
        return cell!
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let game = gameList[indexPath.row]
        return game.isOpen ? CGFloat(140 + 70*(^game.joinedPeople?.count) + 16) : (64 + 16) //140 is table header height, 16 is margin around table
    }
    
    //MARK:- APIs
    func getGameList() {
        APIManager.shared.request(with: HomeEndPoint.groupChatAddList(flag: InviteListType.games.rawValue, pageNo: pageNo), completion: {[weak self] (response) in
            self?.handleGameListResponse(response: response)
            }, loader: pageNo == 1)
    }
    
    func handleGameListResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let invitationData = data as? GroupInvitationData, let list = invitationData.games, !list.isEmpty else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            gameList = (pageNo == 1) ? list : (gameList + list)
            gameList.forEach {[weak self] (game) in
                game.joinedPeople?.forEach({[weak self] (player) in
                    player.isAdded = ChatGroupDataController.shared.selectedPlayers.contains(where: ) { $0._id == player._id }
                    let currentMembers = self?.currentMembers
                    player.isCurrentMember = currentMembers?.contains(where: { (member) -> Bool in
                        return member._id == player._id
                    }) ?? false
                })
            }
            tableView.reloadData()
            
        case .failure(let errorMsg, _):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    //MARK: PastGameListDelegate
    func toggleCell(indexPath: IndexPath?) {
        guard let indexPath = indexPath else  { return }
        let game = gameList[indexPath.row]
        game.isOpen = !game.isOpen
        tableView.reloadRows(at: [indexPath], with: .automatic)
    }
    
    func addToGroup(players: [GroupMember]?) {
        delegate?.addPlayerToGroup(players: players)
    }
    
    func newPlayerAdder() {
        gameList.forEach { (game) in
            game.joinedPeople?.forEach({ (player) in
                player.isAdded = ChatGroupDataController.shared.selectedPlayers.contains(where: ) { $0._id == player._id }
            })
        }
        let cells = tableView.visibleCells
        cells.forEach() { ($0 as? PastGamePlayerListCell)?.refreshTable() }
    }
}
