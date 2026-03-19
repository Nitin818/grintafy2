//
//  CaptainVSCaptainTeamVC.swift
//  Grintafy
//
//  Created by admin on 15/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class CaptainVSCaptainTeamVC: UIViewController {
    //MARK:-Outlets

    @IBOutlet var viewCountHeaderView: UIView!
    @IBOutlet weak var lblJoinedCountOfTableHeader: UILabel!
    @IBOutlet weak var lblCountTitleOfTableHeader: UILabel!
    @IBOutlet weak var tblViewteamTeamResults: UITableView!
    
    //MARK:-Properties
   // var joinedTeamModel : (isJoined :  Bool? , joinedTeamModel : [PeopleData]?,model:GameDetailData?,pendingPaymentJoined:[PeopleData]?)
//    var requestsTeamModel  : (isRequests : Bool? , requestTeamModel : [PeopleData]?)
  //  var standByModel  : (isStandBy : Bool? , standByModel : [PeopleData]?)
    
    let disposeBag = DisposeBag()
    var teamCaptainDataSource : TableViewDataSource?
    var gameDetails : GameDetailData?
    
    var type : CaptainTeamType = .TeamA // for TeamA, TeamB

    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        //        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //        segmentControllerHome.backg

        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
            //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
            //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }


    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
//        setUpTheme()
       // self.view.backgroundColor = UIColor.black
        tblViewteamTeamResults.registerCell(UserTVCell.className)
        tblViewteamTeamResults.tableHeaderView = viewCountHeaderView
        
        
        if type == .TeamA{
           lblCountTitleOfTableHeader.text = "Team A Players".localized
            let teamASize = (gameDetails?.teamSize ?? 0) + 1
            lblJoinedCountOfTableHeader.text = "\(gameDetails?.teamA?.count ?? 0)/" + "\(teamASize)"
            configureCaptainTeamResultsTable(arr: gameDetails?.teamA)
        }else{
            lblCountTitleOfTableHeader.text = "Team B Players".localized
            lblJoinedCountOfTableHeader.text = "\(gameDetails?.teamB?.count ?? 0)/" + "\(gameDetails?.teamSize ?? 0)"
            configureCaptainTeamResultsTable(arr: gameDetails?.teamB)
        }

       
    }
    
    func dataUpdated(){
        
//        if ^joinedTeamModel.isJoined{
//            
//            lblCountTitleOfTableHeader.text = isPaymentPending ? "Payment Pending" : "Joined"
//            lblJoinedCountOfTableHeader.text = ^joinedTeamModel.joinedTeamModel?.count.toString
//            
//        }else if ^(requestsTeamModel.isRequests){
//            
//            lblCountTitleOfTableHeader.text = "Requests"
//            lblJoinedCountOfTableHeader.text = ^requestsTeamModel.requestTeamModel?.count.toString
//            
//        }else if ^(standByModel.isStandBy){
//            
//            lblCountTitleOfTableHeader.text = "Standby"
//            lblJoinedCountOfTableHeader.text = ^standByModel.standByModel?.count.toString
//            
//        }
//        
//        viewCaptainSelect.isHidden = ^joinedTeamModel.model?.captainVsCaptain == false
//        if gameData?.captainSet == true{
//            // viewCaptainSelect.backgroundColor = UIColor.black.withAlphaComponent(0.45)
//            viewCaptainSelect.isUserInteractionEnabled = false
//            viewDisableCaptainBG.isHidden = false
//            viewDisableCaptainBG.isUserInteractionEnabled = false
//        }
        
    }
    
    
    //MARK: - Configure Table View
    
    func configureCaptainTeamResultsTable(arr : [PeopleData]?) {
        teamCaptainDataSource = TableViewDataSource.init(items:  arr , tableView: tblViewteamTeamResults, cellIdentifier: UserTVCell.className, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let cell = cell as? UserTVCell
            cell?.chatBtn.setImage(UIImage(named: "Social  Buttons"), for: .normal)
            
            guard let indexPath = indexpath?.row else {return}
            
            
            
           let player = arr?[indexPath].playerId
            cell?.item2 = player
            
//            cell?.indexPath = indexpath
//            cell?.delegate = self
//            cell?.imgUser.image = nil
//            
//            if (self?.recommendedListModel.isRecommededeList == true) {
//                cell?.item = self?.recommendedListModel.recommendedListModel?[indexPath]
//                
//            }else if (self?.followingListModel.isfollowingList == true) {
//                cell?.item = self?.followingListModel.followingListModel?[indexPath]
//                
//            } else if (self?.followersListModel.isfollowersList == true) {
//                 cell?.item = self?.followersListModel.followersListModel?[indexPath]
//                
//            } else if (self?.recentListModel.isrecentList == true) {
//                 cell?.item = self?.recentListModel.recentListModel?[indexPath]
//                
//            } else if (self?.lastGameListModel.isLastGameList == true) {
//                cell?.item = self?.lastGameListModel.lastGameListModel?[indexPath]
//            }
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
           /* let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
            
            if (self?.recommendedListModel.isRecommededeList == true) {
                vc.otherUserId = self?.recommendedListModel.recommendedListModel?[indexPath.row]._id
                
            }else if (self?.followingListModel.isfollowingList == true) {
                vc.otherUserId = self?.followingListModel.followingListModel?[indexPath.row]._id
                
            } else if (self?.followersListModel.isfollowersList == true) {
                vc.otherUserId = self?.followersListModel.followersListModel?[indexPath.row]._id
                
            } else if (self?.recentListModel.isrecentList == true) {
                vc.otherUserId = self?.recentListModel.recentListModel?[indexPath.row]._id
                
            }  else if (self?.lastGameListModel.isLastGameList == true) {
                vc.otherUserId = self?.lastGameListModel.lastGameListModel?[indexPath.row]._id
            }
            
            ez.topMostVC?.pushVC(vc) */
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            
            return nil
        })
        
        teamCaptainDataSource?.cellHeight = 70
        
        tblViewteamTeamResults.delegate = teamCaptainDataSource
        tblViewteamTeamResults.dataSource = teamCaptainDataSource
        tblViewteamTeamResults.reloadData()
    }
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (^self.teamCaptainDataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            self.tblViewteamTeamResults.backgroundView = emptyLabel
            self.teamCaptainDataSource?.items = []
            self.tblViewteamTeamResults.reloadData()
        }
        else {
            self.tblViewteamTeamResults.backgroundView?.removeFromSuperview()
            self.tblViewteamTeamResults.backgroundView = nil
        }
    }
}

