//
//  TeamStatusJoinedResultsViewController.swift
//  Grintafy
//
//  Created by Interns on 24/09/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions


class STCPayJoinedSectionHeaderView:UIView{
 
    lazy var label = UILabel()
    
    override func awakeFromNib() {
   
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        self.addSubview(label)
//        label.text = "label"
        label.font = UIFont(name: HelperNames.fontBoldName.get(), size: 14.0)
//        label.textColor = UIColor.white
        label.textAlignment = .justified
        label.translatesAutoresizingMaskIntoConstraints = false
        
        let horizontalConstraint = NSLayoutConstraint(item: label, attribute: .leading, relatedBy: .equal, toItem: self, attribute: .leading, multiplier: 1, constant: 16)
        let verticalConstraint = NSLayoutConstraint(item: label, attribute: .centerY, relatedBy: .equal, toItem: self, attribute: .centerY, multiplier: 1, constant: 8)
        
        NSLayoutConstraint.activate([horizontalConstraint,verticalConstraint])
    }
    
}


class TeamStatusJoinedResultsViewController: TeamStatusResultsViewController {
    
    @IBOutlet var lblsPaymentInfo: [UILabel]!
    @IBOutlet weak var viewPaymentInfo: UIView!
    @IBOutlet weak var lblTotalPayment: UILabel!
    @IBOutlet weak var lblRemainingPayment: UILabel!
    @IBOutlet weak var lblReceivedPayment: UILabel!
    @IBOutlet var headerView: UIView!
    @IBOutlet weak var viewFillWidthConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var lblTotalPaymentText: UILabel!
    @IBOutlet weak var lblRecievedText: UILabel!
    @IBOutlet weak var lblRemainingText: UILabel!
    @IBOutlet weak var viewRedProgressBar: UIView!
    
    @IBOutlet weak var viewCaptainJoin: UIView!
    @IBOutlet weak var lblSelectCapTxtt: UILabel!
    @IBOutlet weak var lblPlayerNewJoined: UILabel!
    @IBOutlet weak var lblPlayerNewJoinedCount: UILabel!
        
    var tableDataSource:TeamStatusJoinedTableDataSource?
    var joinedSTCTeamModel : (isJoined :  Bool? , joinedTeamModel : [[PeopleData]]?,model:GameDetailData?,pendingPaymentJoined:[PeopleData]?)

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.backgroundColor = UIColor.black
        viewPaymentInfo?.isHidden = true
        // Do any additional setup after loading the view.
        tblViewteamStatusResults?.tableHeaderView = headerView
        lblTotalPaymentText?.text = "Total Payment".localized
        lblRecievedText?.text = "Received".localized
        lblRemainingText?.text = "Remaining".localized
        
//        lblsPaymentInfo.forEach { (lbl) in
//            lbl.textColor = AppMode.isDarkMode ? UIColor(hexString: "FFFFFF") : UIColor(hexString: "292929")
//        }
//        lblTotalPayment.textColor = AppMode.isDarkMode ? UIColor(hexString: "FFFFFF") : UIColor(hexString: "292929")
//        lblReceivedPayment.textColor = AppMode.isDarkMode ? UIColor(hexString: "FFFFFF") : UIColor(hexString: "292929")
//        viewPaymentInfo.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "292929") : UIColor(hexString: "E6F0DD")
//        buttonSelectAll.isHidden = true
    }
    
   override func dataUpdated(){
        
       lblCountTitleOfTableHeader?.text = "JoinedTitleForList".localized
       lblJoinedCountOfTableHeader?.text = ^joinedSTCTeamModel.model?.counts?.joined?.toString//^joinedSTCTeamModel.joinedTeamModel?.count.toString
       
       lblPlayerNewJoined?.text = "JoinedTitleForList".localized
       
       if gameData?.captainVsCaptain == false{
           if gameData?.tryOut == true{
               viewCaptainJoin?.isHidden = true
           }else{
               viewCaptainJoin?.isHidden = false
           }
       }else{
           viewCaptainJoin?.isHidden = true
       }
       
       lblSelectCapTxtt?.text = "Select Captains".localized
       
     //  lblPlayerNewJoinedCount?.text = ^joinedSTCTeamModel.joinedTeamModel?.count.toString + "/" + "\(gameData?.playersNeeded ?? 0)"
       
   /*    if ^joinedTeamModel.joinedTeamModel?.count.toString == ""{
           lblPlayerNewJoinedCount?.text = "0" + "/" + "\(gameData?.playersNeeded ?? 0)"
       }else{
           
           lblPlayerNewJoinedCount?.text = ^joinedTeamModel.joinedTeamModel?.count.toString + "/" + "\(gameData?.playersNeeded ?? 0)"
       } */
       
       lblPlayerNewJoinedCount?.text = "\(gameData?.counts?.joined ?? 0)" + "/" + "\(gameData?.playersNeeded ?? 0)" //"\(gameData?.joinedCount ?? 0)" + "/" + "\(gameData?.playersNeeded ?? 0)"
       
       
       
       if gameData?.nextPage?.joined?.count ?? 0 > 0 {
           
           let footerRefreshView = Utility.GetRefreshFooterView()
           tblViewteamStatusResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
               if self?.isPagination == false{
                   self?.apiGetJoinedPaginationDetail(array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.joined))
               }else{
                   self?.apiGetJoinedPaginationDetail(array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
               }
           }
       }
    }
    
    //MARK: - APi's Get player Detail Of A Game
    func apiGetJoinedPaginationDetail(array:Any?) {
        APIManager.shared.request(with: GameEndPoint.getGameJoinedDetails(gameId: gameData?._id,type: "joined",ids: array) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameJoinedlistDetailModel else {return}
                self?.isPagination = false
              //  self?.gameDetailModel = response
                if let list = response.data?.list{
                    if let arr = self?.joinedSTCTeamModel.joinedTeamModel{
                        self?.joinedSTCTeamModel.joinedTeamModel = arr + [list]
                        
                        self?.tableDataSource?.items =  self?.joinedSTCTeamModel.joinedTeamModel
                        
                        UIView.performWithoutAnimation {
                            self?.tblViewteamStatusResults?.reloadData()
                        }
                        
                       // self?.tblViewteamStatusResults.setContentOffset(.zero, animated: true)
//                        if self?.joinedTeamModel.joinedTeamModel?.count ?? 0 > 11{
//                            self?.tblViewteamStatusResults.scrollToRow(at: IndexPath(row: 11, section: 0), at: .middle, animated: false)
//                        }
                        
                        
                      //  self?.tblViewteamStatusResults.reloadData()
                        
                    }
                }
                
                if let list = response.data?.nextPage{
                    if list.isEmpty{
                        self?.tblViewteamStatusResults?.switchRefreshFooter(to: .noMoreData)
                    }else{
                        self?.isPagination = true
                        self?.gamePlayerData = response.data
                        self?.tblViewteamStatusResults?.switchRefreshFooter(to: .normal)
                        
                    }
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }
    
  override func btnDeclineElitePressed(indexpath : IndexPath?) {
        let msg = L102Language.isRTL ? "هل انت متأكد من إلغاء مشاركة هذا اللاعب المنضم؟" : "Are you sure you want to remove the player?".localized
        UtilityFunctions.show(alert: Alert.alert.getLocalised(),message: msg , buttonText: "alertTitle.ok".localized) { [weak self] in
        
//            GameEndPoint.withdrawGame(gameId: /self?.joinedSTCTeamModel.joinedTeamModel?[/indexpath?.section][/indexpath?.row]._id, playerId: /self?.joinedSTCTeamModel.joinedTeamModel?[/indexpath?.section][/indexpath?.row].playerId?._id, remark: nil)
            self?.apiAcceptRejectInvitation(router: GameEndPoint.stcPayWithdrawGame(gameId: ^self?.joinedSTCTeamModel.joinedTeamModel?[^indexpath?.section][^indexpath?.row]._id, playerId: ^self?.joinedSTCTeamModel.joinedTeamModel?[^indexpath?.section][^indexpath?.row].playerId?._id, remark: nil, status: nil))
        }
    }
    
    
    override func configureTamStatusResultsTable(arr: [PeopleData]?) {
                
        tableDataSource = TeamStatusJoinedTableDataSource.init(items: arr, tableView: tblViewteamStatusResults, cellIdentifier: CellIdentifiers.TeamStatusTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            let cell = cell as? TeamStatusTableViewCell
            guard let indexPath = indexpath else {return}
            cell?.indexpath = indexPath
            cell?.delegate = self
            
            
            if (self.joinedSTCTeamModel.isJoined == true) {
                self.currentPage = "JOINED"
                
                self.joinedSTCTeamModel.joinedTeamModel?.count == 0 ? self.setTableViewBgView() : (self.tblViewteamStatusResults.backgroundView = nil)
                
                cell?.isFromSTCJoinedList = true
                cell?.isJoined = false
                cell?.tryOutValue = self.joinedTeamModel.model?.tryOut ?? false
                cell?.item =  self.joinedSTCTeamModel.joinedTeamModel?[indexPath.section][indexPath.row]
                let position = self.joinedSTCTeamModel.joinedTeamModel?[indexPath.section][indexPath.row].playerId?.position?.primary
                
                cell?.lblTeamPlayerPosition?.text = L102Language.isRTL ? position?.codeAr : position?.codeEn //positon
                
                
//                cell?.selectedButton = {[weak self] (indexPath) in
//                    guard let self = self else { return }
//                    if self.selectedJoinedPlayers.contains((cell?.item?.playerId!._id!)!){
//                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
//                        let nArray = self.selectedJoinedPlayers as NSArray
//                        let nIndex = nArray.index(of:
//                            cell?.item?.playerId?._id)
//                        self.selectedJoinedPlayers.remove(at: nIndex)
//
//                    }else{
//                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
//                        self.selectedJoinedPlayers.append(cell?.item?.playerId?._id ?? "")
//                    }
//                    if self.selectedJoinedPlayers.count > 0{
//
//                        UIView.animate(withDuration: 0.2, animations: {
//                            // self.buttonCancelInvite.isHidden = false
//                            self.constraintStackHeight.constant = 56
//                            self.view.layoutIfNeeded()
//                        })
//                    }else{
//                        UIView.animate(withDuration: 0.2, animations: {
//                            self.constraintStackHeight.constant = 0
//                            //self.buttonCancelInvite.isHidden = true
//                            self.view.layoutIfNeeded()
//                        })
//                    }
//
//                    if self.selectedJoinedPlayers.count == ^(self.tableDataSource?.items?[^indexpath?.section] as? [PeopleData])?.count{
//                        self.buttonRemovePlayers.setTitle("RemoveAllPlayers".localized, for: .normal)
//                        self.isJoinedAllSelected = true
//                        self.buttonSelectAll.setTitle("clearAll".localized, for: .normal)
//                    }else{
//                        self.buttonRemovePlayers.setTitle("RemovePlayers".localized, for: .normal)
//                        self.isJoinedAllSelected = false
//                        self.buttonSelectAll.setTitle("selectAll".localized, for: .normal)
//                    }
//                }
                
                
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            
            let isJoined = self?.joinedSTCTeamModel.isJoined
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            
            vc.otherUserId = isJoined == true ? self?.joinedSTCTeamModel.joinedTeamModel?[indexPath.section][indexPath.row].playerId?._id : self?.requestsTeamModel.requestTeamModel?[indexPath.row].playerId?._id
            self?.pushVC(vc)
            
            }, willDisplayCell: { (indexPath,cell,item) in
                
                let cell = cell as? TeamStatusTableViewCell
                cell?.indexpath = indexPath
                cell?.delegate = self
                
//                if self.joinedSTCTeamModel.isJoined == true{
//                    if self.selectedJoinedPlayers.contains(((item as? PeopleData)?.playerId!._id)!){
//                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
//                    }else{
//                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
//                    }
//
//                    if self.selectedJoinedPlayers.count > 0{
//
//                        UIView.animate(withDuration: 0.2, animations: {
//                            // self.buttonCancelInvite.isHidden = false
//                            self.constraintStackHeight.constant = 56
//                            self.view.layoutIfNeeded()
//                        })
//                    }else{
//                        UIView.animate(withDuration: 0.2, animations: {
//                            self.constraintStackHeight.constant = 0
//                            //self.buttonCancelInvite.isHidden = true
//                            self.view.layoutIfNeeded()
//                        })
//                    }
//
//                    if self.selectedJoinedPlayers.count == ^(self.tableDataSource?.items?[^indexPath.section] as? [PeopleData])?.count{
//
//                        self.buttonRemovePlayers.setTitle("RemoveAllPlayers".localized, for: .normal)
//                        self.isJoinedAllSelected = true
//                        self.buttonSelectAll.setTitle("clearAll".localized, for: .normal)
//
//                    }else{
//
//                        self.buttonRemovePlayers.setTitle("RemovePlayers".localized, for: .normal)
//                        self.isJoinedAllSelected = false
//                        self.buttonSelectAll.setTitle("selectAll".localized, for: .normal)
//
//                    }
//
//                }
                
        }, viewforHeaderInSection: { [weak self] (section) -> UIView? in
            
//            let sectionHeaderView = STCPayJoinedSectionHeaderView(frame: CGRect(x: 0, y: 0, w: UIScreen.main.bounds.width, h: 48.0))
//            sectionHeaderView.label.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//            if section == 0{
//                sectionHeaderView.label.text = "\("Joined".localized) · \(^self?.joinedSTCTeamModel.joinedTeamModel?[section].count)"
//            }else if section == 1{
//                sectionHeaderView.label.text = "\("Pending for payment".localized) · \(^self?.joinedSTCTeamModel.joinedTeamModel?[section].count)"
//            }
            
            return nil
        })
        
        tableDataSource?.blockHeightForHeaderInSection = { [weak self]  (section)->CGFloat in
            
            return 0.0//^self?.joinedSTCTeamModel.joinedTeamModel?[section].count > 0 ? 32.0 : 0.0
        }
        
        tblViewteamStatusResults?.delegate = tableDataSource
        tblViewteamStatusResults?.dataSource = tableDataSource
        
    }
    
    // TableView Handling
    override func setTableViewBgView () {
        
        if (^self.tableDataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            self.tblViewteamStatusResults?.backgroundView = emptyLabel
            self.tableDataSource?.items = []
            self.tblViewteamStatusResults?.reloadData()
        }
        else {
            self.tblViewteamStatusResults?.backgroundView?.removeFromSuperview()
            self.tblViewteamStatusResults?.backgroundView = nil
        }
    }
    
    override func btnAcceptRejectPressed(indexpath: IndexPath?) {
        
        let msg = L102Language.isRTL ? "هل انت متأكد من إلغاء مشاركة هذا اللاعب المنضم؟" : "Are you sure you want to remove the player?".localized
        UtilityFunctions.show(alert: Alert.alert.getLocalised(),message: msg , buttonText: "alertTitle.ok".localized) { [weak self] in
        
//            GameEndPoint.withdrawGame(gameId: /self?.joinedSTCTeamModel.joinedTeamModel?[/indexpath?.section][/indexpath?.row]._id, playerId: /self?.joinedSTCTeamModel.joinedTeamModel?[/indexpath?.section][/indexpath?.row].playerId?._id, remark: nil)
            self?.apiAcceptRejectInvitation(router: GameEndPoint.stcPayWithdrawGame(gameId: ^self?.joinedSTCTeamModel.joinedTeamModel?[^indexpath?.section][^indexpath?.row]._id, playerId: ^self?.joinedSTCTeamModel.joinedTeamModel?[^indexpath?.section][^indexpath?.row].playerId?._id, remark: nil, status: nil))
        }
        
    }
    
    override func btnActionSelectAll(_ sender: Any) {
        
    }
    
    
    @IBAction func captainSelectJoinClick(_ sender: UIButton) {
        let vc = StoryboardScene.MyGames.selectCaptainViewController.instantiate()
        vc.gameId = ^self.gameData?._id
        vc.clouserUpdateSelectCaptainBtn = {[self] in
           // viewCaptainSelect.backgroundColor = UIColor.black.withAlphaComponent(0.5)
            self.delegate?.updateTeamStatus()
            //viewDidLoad()
        }
        var dataPlayer = [PlayerIdData]()
        var playerCreated = PlayerIdData()
                
        for list in gameData?.joinedPositionNew ?? []{
            if let data = list.playerId{
                dataPlayer.append(data)
            }
        }
        
        if let gamedataa = gameData{
            if let created = gamedataa.createdBy{
                playerCreated?._id = created._id
                playerCreated?.profilePicURL = created.profilePicURL
                playerCreated?.userName = created.userName
                playerCreated?.fullName = created.userName
                playerCreated?.position = created.position
                playerCreated?.avgRating = created.avgRating
                playerCreated?.gender = created.gender
                playerCreated?.shield = created.shield
                playerCreated?.isSeeMoreDetailOn = created.isDetailRatingOpened
                playerCreated?.frame = created.frame
                playerCreated?.label = created.label
            }
        }
        
        
        if let play = playerCreated{
            dataPlayer.append(play)
        }
        vc.arrDataSource = dataPlayer
        ez.topMostVC?.pushVC(vc)
    }
    
    
    
    //MARK: - api's Common
    override func apiCommon(router : Router , indexPath : IndexPath) {
        
        APIManager.shared.request(with: router , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                
                var newArray = (self?.tableDataSource?.items?[indexPath.section] as! [Any])
                newArray = newArray.remove(at: indexPath.row) as! [Any]
                self?.tableDataSource?.items = newArray
                self?.tblViewteamStatusResults?.deleteRows(at: [indexPath], with: .automatic)
                self?.delegate?.updateTeamStatus()
                self?.setTableViewBgView()
                self?.tblViewteamStatusResults?.reloadData()
                
                
            case.failure(let str, let msg): Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
            }, loader: true)
    }
    
    override func apiRemoveSelectedPlayers(){
        self.callPostRequestAPI(GameEndPoint.removeJoinedPlayers(gameId: ^self.gameData?._id, playerId:  ^convertArrayIntoJson(array: self.selectedJoinedPlayers)), isLoader: true) { [weak self](response) in
            for people in self!.selectedJoinedPlayers{
                
//                self?.joinedSTCTeamModel.joinedTeamModel?.forEach({ (peoples) in
//                    
//                    peoples.forEach { (people) in
//                        
//                       self?.joinedSTCTeamModel.joinedTeamModel?.removeAll(where: {$0.playerId?._id == people})
//
//                    }
//                    
//                })
                
//                self?.joinedSTCTeamModel.joinedTeamModel?.removeAll(where: {$0.playerId?._id == people})
            }
            self?.delegate?.updateTeamStatus()
//            self?.arrTeamStatus = self?.joinedSTCTeamModel.joinedTeamModel ?? []
            
            self?.tableDataSource?.items = [self?.joinedSTCTeamModel.joinedTeamModel ?? [],self?.joinedSTCTeamModel.joinedTeamModel ?? []]
            if (self?.tableDataSource?.items?.count ?? 0) > 0 {
                self?.buttonSelectAll?.isHidden = false
            }else{
                self?.buttonSelectAll?.isHidden = true
            }
            self?.selectedJoinedPlayers.removeAll()
            self?.tblViewteamStatusResults?.reloadData()
            
            
            UIView.animate(withDuration: 0.2, animations: {
                self?.constraintStackHeight?.constant = 0
                //self?.buttonCancelInvite.isHidden = true
                self?.view.layoutIfNeeded()
            })
            Alerts.shared.show(alert: Alert.success.getLocalised(), message: "msg_allPlayer_removed".localized, type: .info)
        }
    }
}
 
