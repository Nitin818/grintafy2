//
//  NoShowViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/18/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class NoShowViewController: BaseViewController {

    @IBOutlet var tableViewPlayers: UITableView!
    @IBOutlet weak var vwHeader: UIView!

    //MAKR: - Property
    var playerListDataSource : TableViewDataSource?
    var gameId: String?
    let disposeBag = DisposeBag()

    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        

        themeService.rx
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))

            .disposed(by: self.disposeBag)

    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        configureTableVieDataSource()
        getNoShowPlayers()
    }
    
    
    //MARK:- Table View Configure Function
    func configureTableVieDataSource() {
        
        playerListDataSource = TableViewDataSource.init(items: nil, tableView: tableViewPlayers, cellIdentifier: CellIdentifiers.noShowMarkerCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            guard let noShowCell: NoShowMarkerCell = cell as? NoShowMarkerCell else { return }
            noShowCell.delegate = self
            noShowCell.indexPath = indexpath
            noShowCell.player = item as? PlayerNoShowInfo
            }, aRowSelectedListener: { [weak self] (indexPath, cell) in
                
                let cell = self?.tableViewPlayers.cellForRow(at: indexPath) as? NoShowMarkerCell
                cell?.player?.openOtherUserProfile()
                
            }, willDisplayCell: nil, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewPlayers?.delegate   = playerListDataSource
        tableViewPlayers?.dataSource = playerListDataSource
    }
    
    func openProfile(_ index: Int) {
        let obj = playerListDataSource?.items?[index] as? PlayerNoShowInfo
        obj?.openOtherUserProfile()
    }
}


extension NoShowViewController: NoShowCellDelegate {
    func getNoShowPlayers() {
        guard let gameId = gameId else { return }
        
        APIManager.shared.request(with: GameEndPoint.getNoShowList(gameId: gameId), completion: { [weak self] (response) in
            self?.handleNoShowDataResponse(response: response)
        }, loader: true)
    }
    
    func handleNoShowDataResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let list = data as? [PlayerNoShowInfo] else {
                setTableViewBgView()
                return
            }
            
            playerListDataSource?.items = list
            tableViewPlayers.reloadData()
            setTableViewBgView()
            
        case .failure(let errorMsg, _):
            setTableViewBgView()
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func markNoShow(playerId: String, status: Bool, indexPath: IndexPath, sender: UIButton) {
        
        guard let gameId = gameId else {
            sender.isUserInteractionEnabled = true
            return
        }
       
        APIManager.shared.request(with: GameEndPoint.markAsNoShow(gameId: gameId, playerIds: playerId), completion: { [weak self] (response) in
            sender.isUserInteractionEnabled = true
            self?.handleNoShowMarkResponse(response: response, playerId: playerId, status: status, indexPath: indexPath, sender: sender)
        }, loader: true)
    }
    
    func handleNoShowMarkResponse(response: Response, playerId: String, status: Bool, indexPath: IndexPath, sender: UIButton) {
        
        switch response {
        case .success(_):
            
            (playerListDataSource?.items as? [PlayerNoShowInfo])?[indexPath.row].noShow = status
            tableViewPlayers.reloadRows(at: [indexPath], with: .none)
            break
            
        case .failure(let errorMsg, _):
//            (playerListDataSource?.items as? [PlayerNoShowInfo])?[indexPath.row].noShow = status
//            tableViewPlayers.reloadRows(at: [indexPath], with: .none)
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (^playerListDataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = L102Language.isRTL ? "لم يتم العثور على أي لاعب" : "No player found".localized
            //"noplayerfound".localized
            emptyLabel.textAlignment = .center
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            self.tableViewPlayers.backgroundView = emptyLabel
            
            self.playerListDataSource?.items = []
            self.tableViewPlayers.reloadData()
            
        }else {
            self.tableViewPlayers.backgroundView = nil
        }
    }
}
