//
//  GameListViewController.swift
//  Grintafy
//
//  Created by OSX on 06/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class GameListViewController: BaseViewController {
    
    @IBOutlet weak var viewPlaceholder: ViewMainBackground!
    //MARK: - IBOutlets
    @IBOutlet weak var tblViewMyGamesCreated: UITableView!
    @IBOutlet weak var viewMyGamesHeader: UIView!
    
    //MARK: - property
    var myGamesDataSource : TableViewDataSource?
    var arrMyGames = [GamesListData]()
    var playerId : String?


    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.viewMyGamesHeader.frame.size.height = 0.0
        self.apiGameList()
        configureMyGamesCreatedTable(arr : arrMyGames)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (arrMyGames.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = L102Language.isRTL ? "لا يوجد بيانات" : "No data Available".localized //"LabelTitle.noGames".localized
            emptyLabel.textAlignment = .center
            self.tblViewMyGamesCreated?.backgroundView = emptyLabel
            
            self.myGamesDataSource?.items = []
            self.tblViewMyGamesCreated?.reloadData()
            
        } else {
            self.tblViewMyGamesCreated?.backgroundView = nil
        }
    }
    
    //MARK:- Configure MyGamesCreated TableView
    func configureMyGamesCreatedTable(arr : [Any]?) {
        
        tblViewMyGamesCreated.contentInset = .init(top: 0, left: 0, bottom: 8, right: 0)
        
        myGamesDataSource = TableViewDataSource.init(items: arr, tableView: tblViewMyGamesCreated, cellIdentifier: CellIdentifiers.MyGamesTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            guard let indexPath = indexpath else {return}
            if  let cellObj = cell as? MyGamesTableViewCell , let model = item as? GamesListData {
            
                cellObj.item = model
                cellObj.indexPath = indexPath
                cellObj.btnGameAction?.isHidden = true
                cellObj.subViewUpper?.cornerSides = (model.isInvited || model.isRequested) ? [.topLeft, .topRight] : [ .topLeft, .bottomLeft, .bottomRight , .topRight]
                (cellObj.imgField as? AnimatableImageView)?.cornerSides = (model.isInvited || model.isRequested) ? [.topLeft, .topRight] : [ .topLeft, .bottomLeft, .bottomRight , .topRight]
                cellObj.subViewInviteStatus?.isHidden = !(model.isInvited || model.isRequested)
                (cellObj.subViewInviteStatus as? UIView)?.shadowColor = !(model.isInvited || model.isRequested) ? UIColor.clear : UIColor(red: 0, green: 0, blue: 0, alpha: 0.11)
                cellObj.lblInviteStatus?.text = model.isInvited ? "Already invited to this game".localized : "Already requested for this game".localized
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            
            guard let model = self?.arrMyGames[indexPath.row] else {return}
            guard !model.isInvited, !model.isRequested else {return}
            self?.apiInvitePeople(gameId: model._id  , indexPath: indexPath)
            
        }, willDisplayCell: {(indexPath,cell,item) in
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tblViewMyGamesCreated.delegate   = myGamesDataSource
        tblViewMyGamesCreated.dataSource = myGamesDataSource
    }
    
    //MARK: - APi's
    func apiGameList() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        APIManager.shared.request(with: DiscoverPlayerEndPoint.selectGameToInvite(offset: String(format:"%i", dateOffset) , playerId: playerId), completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                
                guard let model = responseValue  as? GameListModel else {return}
                if let arr = model.data  {
                    
                    if  arr.count == 0 {
                        self?.setTableViewBgView()
                    }
                    
                    self?.arrMyGames = arr
                    self?.myGamesDataSource?.items = arr
                    self?.tblViewMyGamesCreated.reloadData()
                }
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    // API Invite User
    func apiInvitePeople(gameId : String? , indexPath : IndexPath) {
        
        APIManager.shared.request(with: GameEndPoint.invitePlayer(gameId: gameId, playerId: playerId, isForAll: false, captain: false), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                self?.handleApiResponse(indexPath : indexPath)
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func handleApiResponse(indexPath : IndexPath) {

        arrMyGames[indexPath.row].isInvited = true
        (myGamesDataSource?.items as? [GamesListData])?[indexPath.row].isInvited = true
        tblViewMyGamesCreated.reloadRows(at: [indexPath], with: .none)
        
        if  arrMyGames.count == 0 {
            
            self.setTableViewBgView()
//            self.tblViewMyGamesCreated.tableHeaderView = self.viewMyGamesHeader
//            self.viewMyGamesHeader?.frame.size.height = 192.0
        }
    }
}
