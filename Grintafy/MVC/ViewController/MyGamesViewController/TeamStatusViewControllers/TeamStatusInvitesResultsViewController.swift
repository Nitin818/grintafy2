//
//  MyGamesInvitesResultTableViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class TeamStatusInvitesResultsViewController: BaseViewController , TeamStatusInvitesTableViewCellDelegate, UITableViewDelegate {
    
    //MARK:-Outlets
    @IBOutlet var viewCountHeaderView: UIView!
    @IBOutlet weak var lblJoinedCountOfTableHeader: UILabel!
    @IBOutlet weak var lblCountTitleOfTableHeader: UILabel!
    
    @IBOutlet weak var tblViewTeamStatusInvitesResults: UITableView!
    @IBOutlet weak var buttonInviteMore: UIButton!
    @IBOutlet weak var buttonCancelInvite: UIButton!
    @IBOutlet weak var buttonSelectAll: UIButton!
    
    var isAllSelected = false
    var isPagination = false
    
    //MARK: - Properties
    var inviteTeamModel : (isInvite : Bool? ,inviteTeamModel : [PeopleData]? , gameId : String?)
    
    var teamStatusInvitesDataSource : TableViewDataSource?
    var arrTeamInvitesStatus = [PeopleData]()
    var gameData : GameDetailData?
    var gamePlayerData : GamePlayerDetailData?
    var delegate : TeamStatusResultsDelegate?
    var selectedPeopleToRemove = [String]()
    var selectedIndices = [Int]()
    let disposeBag = DisposeBag()

        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
    //        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    //        segmentControllerHome.backg
            buttonCancelInvite.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , forState: .normal)
            buttonInviteMore.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            buttonSelectAll.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)

            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
    //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
    //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
    //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))

                .disposed(by: self.disposeBag)


            }

    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
//        setUpTheme()

      //  self.view.backgroundColor = UIColor.black
        buttonCancelInvite.isHidden = true
        configureTeamInvitesResultTable()
        buttonSelectAll.setTitle("selectAll".localized, for: .normal)
        tblViewTeamStatusInvitesResults.tableHeaderView = viewCountHeaderView
        tblViewTeamStatusInvitesResults?.delegate = self
        
        if let observer = observerUpdateGame {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerUpdateGame = NotificationCenter.default.addObserver(forName: .notifyGameUpdateNotification, object: nil, queue: .main) { [self] notification in
            self.delegate?.updateTeamStatus()
            self.arrTeamInvitesStatus =  self.inviteTeamModel.inviteTeamModel ?? []
            self.teamStatusInvitesDataSource?.items =  self.inviteTeamModel.inviteTeamModel
          //  self.setTableViewBgView()
            self.tblViewTeamStatusInvitesResults.backgroundView = nil
            self.tblViewTeamStatusInvitesResults.reloadData()
        }
    }
    
    func dataUpdated(){
        
        lblCountTitleOfTableHeader?.text = "Invited".localized
        lblJoinedCountOfTableHeader?.text = "\(gameData?.inviteAccepted ?? 0)" + "/" + "\(gameData?.counts?.invited ?? 0)"//^inviteTeamModel.inviteTeamModel?.count.toString
        arrTeamInvitesStatus = inviteTeamModel.inviteTeamModel ?? []

        if gameData?.nextPage?.invited?.count ?? 0 > 0 {
            
            let footerRefreshView = Utility.GetRefreshFooterView()
            tblViewTeamStatusInvitesResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                if self?.isPagination == false{
                    self?.apiGetInvitePaginationDetail(array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.invited))
                }else{
                    self?.apiGetInvitePaginationDetail(array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                }
                
                //         self?.tblViewTeamStatusInvitesResults.switchRefreshFooter(to: .noMoreData)
              
            }
        }
    }
    
    
    //getGameJoinedDetails
    
    
    //MARK: - APi's Get player Detail Of A Game
    func apiGetInvitePaginationDetail(array:Any?) {
        APIManager.shared.request(with: GameEndPoint.getGameJoinedDetails(gameId: gameData?._id,type: "invited",ids: array) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameJoinedlistDetailModel else {return}
                self?.isPagination = false
              //  self?.gameDetailModel = response
                if let list = response.data?.list{
                    if let arr = self?.inviteTeamModel.inviteTeamModel{
                        self?.inviteTeamModel.inviteTeamModel = arr + list
                        
                        self?.teamStatusInvitesDataSource?.items = self?.inviteTeamModel.inviteTeamModel
                        
                        UIView.performWithoutAnimation {
                            self?.tblViewTeamStatusInvitesResults.reloadData()
                        }
                        
                    }
                }
                
                if let list = response.data?.nextPage{
                    if list.isEmpty{
                        self?.tblViewTeamStatusInvitesResults.switchRefreshFooter(to: .noMoreData)
                    }else{
                        self?.isPagination = true
                        self?.gamePlayerData = response.data
                        self?.tblViewTeamStatusInvitesResults.switchRefreshFooter(to: .normal)
                        
                    }
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }
    
    //MARK: Configure MyGamesCreated TableView
    func configureTeamInvitesResultTable() {
        
        teamStatusInvitesDataSource = TableViewDataSource.init(items: arrTeamInvitesStatus, tableView: tblViewTeamStatusInvitesResults, cellIdentifier: CellIdentifiers.TeamStatusInvitesTableViewCell.rawValue, configureCellBlock: {[weak self] (cell, item, indexpath) in
            guard let indexPath = indexpath , let item  = item as? PeopleData else {return}
            let cell = cell as? TeamStatusInvitesTableViewCell
            cell?.delegate = self
            cell?.indexPath = indexPath
            cell?.item = item
            /*
            cell?.selectedButton = {[weak self] (indexPath) in
                guard let self = self else { return }
                if self.selectedPeopleToRemove.contains(item.playerId!._id!){
                    cell?.btnSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                    let nArray = self.selectedPeopleToRemove as NSArray
                    let nIndex = nArray.index(of:
                        item.playerId?._id)
                    self.selectedPeopleToRemove.remove(at: nIndex)
                    
                }else{
                    cell?.btnSelection.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                    self.selectedPeopleToRemove.append(item.playerId?._id ?? "")
                }
                if self.selectedPeopleToRemove.count > 0{
                    
                    UIView.animate(withDuration: 0.2, animations: {
                        self.buttonCancelInvite.isHidden = false
                        self.view.layoutIfNeeded()
                    })
                }else{
                    UIView.animate(withDuration: 0.2, animations: {
                        self.buttonCancelInvite.isHidden = true
                        self.view.layoutIfNeeded()
                    })
                }
                
                if self.selectedPeopleToRemove.count == ^self.teamStatusInvitesDataSource?.items?.count{
                    
                    self.isAllSelected = true
                    self.buttonSelectAll.setTitle("clearAll".localized, for: .normal)
                }else{
                    self.isAllSelected = false
                    self.buttonSelectAll.setTitle("selectAll".localized, for: .normal)
                }
            }
            
            */
                //self?.inviteTeamModel.inviteTeamModel?[indexPath.row]
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            vc.otherUserId = ^self?.inviteTeamModel.inviteTeamModel?[indexPath.row].playerId?._id
            self?.pushVC(vc)
            
        }, willDisplayCell: {[weak self] (indexPath,cell,item) in
            guard let self = self else { return}
            let cell = cell as? TeamStatusInvitesTableViewCell
            cell?.delegate = self
            cell?.indexPath = indexPath
            /*
            if self.selectedPeopleToRemove.contains(((item as? PeopleData)?.playerId!._id)!){
                 cell?.btnSelection.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
            }else{
                cell?.btnSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
            }
            
            if self.selectedPeopleToRemove.count == ^self.teamStatusInvitesDataSource?.items?.count{
                
                self.isAllSelected = true
                self.buttonSelectAll.setTitle("clearAll".localized, for: .normal)
            }else{
                self.isAllSelected = false
                self.buttonSelectAll.setTitle("selectAll".localized, for: .normal)
            }
            */
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tblViewTeamStatusInvitesResults.delegate = teamStatusInvitesDataSource
        tblViewTeamStatusInvitesResults.dataSource = teamStatusInvitesDataSource
      
    }
    
    //MARK: - Setup Empty header
    
    func setTableViewBgView () {
        
        if (self.teamStatusInvitesDataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            self.tblViewTeamStatusInvitesResults.backgroundView = emptyLabel
            self.teamStatusInvitesDataSource?.items = []
            self.tblViewTeamStatusInvitesResults.reloadData()
        } else {
            self.tblViewTeamStatusInvitesResults.backgroundView = nil
        }
    }
    
    @IBAction func actionInvitePeople(_ sender: Any) {
        
        let vc = StoryboardScene.PickupGame.invitePlayerViewController.instantiate()
        vc.inviteData = (title : self.gameData?.title , date :self.gameData?.date , time : self.gameData?.time)
        vc.gameData = (gameId : ^self.inviteTeamModel.gameId, thumbnailURL : nil)
        self.pushVC(vc)
        
    }
    
    
    @IBAction func actionCancelInvite(_ sender: Any) {
        Alerts.shared.showAlertWithActionBlock(title: "MultipleUninviteRequest".localized + " \(selectedPeopleToRemove.count) " + "MultipleUninviteExtended".localized , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
            self?.apiCancelSelectedInvites()
        }
    }
    
    @IBAction func buttonActionSelectAll(_ sender: Any) {
        isAllSelected = !isAllSelected
      
        if isAllSelected{
            buttonSelectAll.setTitle("clearAll".localized, for: .normal)
            let pendingList =  inviteTeamModel.inviteTeamModel?.filter({$0.playerId?.status == "Pending"}) ?? []
            for list in pendingList{
                self.selectedPeopleToRemove.append(list.playerId!._id!)
            }
        }else{
            buttonSelectAll.setTitle("selectAll".localized, for: .normal)
            self.selectedPeopleToRemove.removeAll()
        }
        self.tblViewTeamStatusInvitesResults.reloadData()
        if self.selectedPeopleToRemove.count > 0{
            UIView.animate(withDuration: 0.2, animations: {
                self.buttonCancelInvite.isHidden = false
                self.view.layoutIfNeeded()
            })
        }else{
            UIView.animate(withDuration: 0.2, animations: {
                self.buttonCancelInvite.isHidden = true
                self.view.layoutIfNeeded()
            })
        }
    }
    
    //MARK: -------------TeamStatusInvitesTableViewCellDelegate----------
    func actionOpenChatVC(userId: String?, name: String?, profilePic: String?) {
        self.initiateChat(^userId, ^name, profilePic)
    }
    
    //MARK: -------------TeamStatusInvitesTableViewCellDelegate----------
    func deleteInvite(indexPath: IndexPath?,item:PeopleData) {
        guard let indexPath = indexPath else {return}
        apiRemovePlayerInvite(indexPath,item:item)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if  scrollView == tblViewTeamStatusInvitesResults {
            print("scrollview content y",scrollView.contentOffset.y)
         //   print("topButtonView content y",self.topButtonView.frame.origin.y)
         //   print("bannerView content y",self.bannerView.frame.origin.y)
            
 
            if scrollView.contentOffset.y < 0{
              //  collectionViewPost.isScrollEnabled = false
               // clouserScroll?()
            }else{
              //  collectionViewPost.isScrollEnabled = true
            }

            
            
        }
        
    }
}

extension TeamStatusInvitesResultsViewController {
    
    func apiRemovePlayerInvite(_ indexPath : IndexPath,item:PeopleData ) {
        self.callPostRequestAPI(GameEndPoint.removePlayer(gameId: ^self.gameData?._id, playerId: ^(self.inviteTeamModel.inviteTeamModel?[indexPath.row].playerId?._id)), isLoader: true) { [weak self] (response) in
            
            if (indexPath.row > ^self?.inviteTeamModel.inviteTeamModel?.count - 1){
                return
            }
            
            self?.inviteTeamModel.inviteTeamModel?.remove(at: indexPath.row)
            
            if (self?.selectedPeopleToRemove.contains(item.playerId!._id!))!{
                let mArray = self?.selectedPeopleToRemove as! NSArray
                let index = mArray.index(of: item.playerId?._id)
                self?.selectedPeopleToRemove.remove(at: index)
            }
            
            self?.delegate?.updateTeamStatus()
            self?.arrTeamInvitesStatus =  self?.inviteTeamModel.inviteTeamModel ?? []
            self?.teamStatusInvitesDataSource?.items =  self?.inviteTeamModel.inviteTeamModel
            
            if (self?.teamStatusInvitesDataSource?.items?.count ?? 0) > 0 {
                self?.buttonSelectAll.isHidden = false
            }else{
                self?.buttonSelectAll.isHidden = true
            }
            
            self?.tblViewTeamStatusInvitesResults.reloadData()
           
            if (self?.selectedPeopleToRemove.count)! > 0{
                
                UIView.animate(withDuration: 0.2, animations: {
                    self?.buttonCancelInvite.isHidden = false
                    self?.view.layoutIfNeeded()
                })
            }else{
                UIView.animate(withDuration: 0.2, animations: {
                    self?.buttonCancelInvite.isHidden = true
                    self?.view.layoutIfNeeded()
                })
            }
        }
    }
    
    func apiCancelSelectedInvites(){
        self.callPostRequestAPI(GameEndPoint.unInviteAll(gameId: ^self.gameData?._id, playerId:  ^convertArrayIntoJson(array: self.selectedPeopleToRemove)), isLoader: true) { [weak self](response) in
            
            for people in self!.selectedPeopleToRemove{
                self?.inviteTeamModel.inviteTeamModel?.removeAll(where: {$0.playerId?._id == people})
            }
            self?.delegate?.updateTeamStatus()
            self?.arrTeamInvitesStatus = self?.inviteTeamModel.inviteTeamModel ?? []
           
            self?.teamStatusInvitesDataSource?.items = self?.inviteTeamModel.inviteTeamModel
            if (self?.teamStatusInvitesDataSource?.items?.count ?? 0) > 0 {
                self?.buttonSelectAll.isHidden = false
            }else{
                self?.buttonSelectAll.isHidden = true
            }
            self?.selectedPeopleToRemove.removeAll()
            self?.tblViewTeamStatusInvitesResults.reloadData()
            
          
            UIView.animate(withDuration: 0.2, animations: {
                self?.buttonCancelInvite.isHidden = true
                self?.view.layoutIfNeeded()
            })
            Alerts.shared.show(alert: Alert.success.getLocalised(), message: "msg_all_players_uninvited".localized, type: .info)
        }
    }
}
