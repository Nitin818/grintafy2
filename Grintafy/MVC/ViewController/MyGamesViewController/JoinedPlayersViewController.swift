//
//  JoinedPlayersViewController.swift
//  Grintafy
//
//  Created by cbl16 on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class JoinedPlayersViewController: BaseViewController {
    
    var arrJoinedPlayers = [JoinedPosition]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        configureTeamStatusResultsTable()
    }
}

/*
extension JoinedPlayersViewController {
    
    
    //MARK:- Configure MyGamesCreated TableView
    func configureTeamStatusResultsTable() {
        
        tableDatasource = TableViewDataSource.init(items: arrJoinedPlayers, tableView: tableView, cellIdentifier: R.reuseIdentifier.joinedPlayerTableViewCell.identifier, configureCellBlock: { (cell, item, indexpath) in
            
           guard let cell = cell as? JoinedPlayerTableViewCell , let item = item as? JoinedPosition else {return}
           cell.item = item
        
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            
            
            
            }, willDisplayCell: { (indexPath,cell,item) in
                
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
    }
}

extension JoinedPlayersViewController : TeamStatusTableDelegate {
    
    func btnAcceptRejectPressed(indexpath: IndexPath?) {
        
    }
    
    func btnDeclinePressed(indexpath: IndexPath?) {
        
    }
    
    
}
*/
