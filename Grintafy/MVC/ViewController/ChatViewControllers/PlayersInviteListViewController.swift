//
//  PlayersInviteListViewController.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class PlayersInviteListViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate, AddToGroupDelegate {
    
    @IBOutlet weak var subViewHeader: UIView!
    
    var pageNo: Int = 1
    var playerList: [GroupMember] = []
    weak var delegate: AddPlayerToGroupDelegate?
    var isForEdit = false
    var currentMembers: [GroupMember]?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.register(UINib.init(nibName: "InviteToGroupCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.inviteToGroupCell.rawValue)
        tableViewFooterRefresh(self.tableView)
        getPlayerList()
    }
    
    //Header Refresh for Table View for footer
    func tableViewFooterRefresh(_ table: UITableView?) {
        
        let footer = table?.setUpFooterRefresh { [weak self] in
            
            self?.pageNo += 1
            self?.getPlayerList()
            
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
        return playerList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: InviteToGroupCell? = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.inviteToGroupCell.rawValue) as? InviteToGroupCell
        cell?.delegate = self
        cell?.indexPath = indexPath
        cell?.item = playerList[indexPath.row]
        return cell!
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    //MARK:- APIs
    func getPlayerList() {
        APIManager.shared.request(with: HomeEndPoint.groupChatAddList(flag: InviteListType.players.rawValue, pageNo: pageNo), completion: {[weak self] (response) in
            self?.handlePlayerListResponse(response: response)
        }, loader: pageNo == 1)
    }
    
    func handlePlayerListResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let invitationData = data as? GroupInvitationData, let list = invitationData.players, !list.isEmpty else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            
            playerList = (pageNo == 1) ? list : (playerList + list)
            playerList.forEach({[weak self] (player) in
                player.isAdded = ChatGroupDataController.shared.selectedPlayers.contains(where: ) { $0._id == player._id }
                let currentMembers = self?.currentMembers
                player.isCurrentMember = currentMembers?.contains(where: { (member) -> Bool in
                    return member._id == player._id
                }) ?? false
            })
            tableView.reloadData()
            
        case .failure(let errorMsg,_):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    //MARK:- AddToGroupDelegate
    func addToGroup(indexPath: IndexPath?) {
        guard let indexPath = indexPath else { return }
        let player = playerList[indexPath.row]
        delegate?.addPlayerToGroup(players: [player])
    }
    
    func newPlayerAdder(member:GroupMember? = nil) {
        var indexPathsToReload:[IndexPath] = []
        
        var iterateIndex = 0
        playerList.forEach({ (player) in
            player.isAdded = ChatGroupDataController.shared.selectedPlayers.contains(where: ) { $0._id == player._id }
            if (member?._id == player._id){
                indexPathsToReload.append(IndexPath.init(row: iterateIndex, section: 0))
            }
            iterateIndex += 1
        })
//        tableView.reloadData()
        tableView.reloadRows(at: indexPathsToReload, with: .fade)
    }
}
