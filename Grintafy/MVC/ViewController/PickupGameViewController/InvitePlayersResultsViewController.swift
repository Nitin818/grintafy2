//
//  InvitePlayersResultsViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 30/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions
import IBAnimatable

protocol DelegateInvitePeople {
    
    func inviteUser(indexPath: IndexPath?, isForAll: Bool, isRemoveRequest: Bool)
    func unInviteAll()
}

class InvitePlayersResultsViewController: UIViewController , DelegateIsInvited {
    
    
    @IBOutlet weak var invitePlayersResultsTblView: UITableView!
    @IBOutlet weak var viewInvitePlayersHeader: UIView!
    @IBOutlet var lblNoData: UILabel!
    @IBOutlet var subViewInviteAll: UIView!
    @IBOutlet var btnInviteAll: AnimatableButton!
    @IBOutlet var lblInvite: UILabel!
    @IBOutlet var lblSendInvite: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    //MARK: - Properties

    var recommendedListModel : (isRecommededeList :  Bool? , recommendedListModel : [UserList]?)
    var followingListModel : (isfollowingList :  Bool? , followingListModel : [UserList]?)
    var followersListModel : (isfollowersList :  Bool? , followersListModel : [UserList]?)
    var recentListModel : (isrecentList :  Bool? , recentListModel : [UserList]?)
    var lastGameListModel : (isLastGameList :  Bool? , lastGameListModel : [UserList]?)
    var inviteResultstDataSource : TableViewDataSource?
    var arrInviteResults  = [Any]()
    var delegate : DelegateInvitePeople?
    var selectedIndex : IndexPath?
    
    
    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        
        super.viewDidLoad()
     //   btnInviteAll.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblInvite.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        lblSendInvite.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)

        lblSendInvite.textAlignment = L102Language.isRTL ? .right : .left
        
//        btnInviteAll.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) :  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , for: .normal)
        
        btnInviteAll.setTitleColor(.white, for: .normal)
        
        subViewInviteAll.isHidden = true
        lblNoData.isHidden = true
        self.viewInvitePlayersHeader.frame.size.height = 0
        configureInviteResultsTable(arr : arrInviteResults)
    }
    
    func configureInviteAllButton() {
        subViewInviteAll.isHidden = false
        self.viewInvitePlayersHeader.frame.size.height = 72.0
        btnInviteAll.isEnabled = true
        btnInviteAll.alpha = 0.6
        btnInviteAll.setTitle("uninviteAll".localized, for: .normal)
        lblNoDataTxt?.text = "No Data Found".localized
        recommendedListModel.recommendedListModel?.forEach() { [ weak self] in
            if !$0.isRequested && !$0.isInvited  && !$0.isAccepted {
                //self?.btnInviteAll.isEnabled = true
                self?.btnInviteAll.alpha = 1.0
                self?.btnInviteAll.setTitle("inviteAll".localized, for: .normal)
            }
        }
        
        lastGameListModel.lastGameListModel?.forEach() { [ weak self] in
            if !$0.isRequested && !$0.isInvited  && !$0.isAccepted {
                self?.btnInviteAll.isEnabled = true
                self?.btnInviteAll.alpha = 1.0
                self?.btnInviteAll.setTitle("inviteAll".localized, for: .normal)
            }
        }
        
        followingListModel.followingListModel?.forEach() { [ weak self] in
            if !$0.isRequested && !$0.isInvited  && !$0.isAccepted {
                //self?.btnInviteAll.isEnabled = true
                self?.btnInviteAll.alpha = 1.0
                self?.btnInviteAll.setTitle("inviteAll".localized, for: .normal)
            }
        }
        
        followersListModel.followersListModel?.forEach() { [ weak self] in
            if !$0.isRequested && !$0.isInvited  && !$0.isAccepted {
                self?.btnInviteAll.isEnabled = true
                self?.btnInviteAll.alpha = 1.0
                self?.btnInviteAll.setTitle("inviteAll".localized, for: .normal)
            }
        }
        
        recentListModel.recentListModel?.forEach() { [ weak self] in
            if !$0.isRequested && !$0.isInvited  && !$0.isAccepted {
                self?.btnInviteAll.isEnabled = true
                self?.btnInviteAll.alpha = 1.0
                self?.btnInviteAll.setTitle("inviteAll".localized, for: .normal)
            }
        }
    }
    
    // MARK:- Delegate From table Cell
    func btnInvitePressed(indexPath: IndexPath?, isRemoveRequest: Bool) {
        
        guard let indexPath = indexPath else {return}
        
        
        if let model = self.inviteResultstDataSource?.items?[indexPath.row] as? UserList{
           model.isInvited = true
        }
        self.delegate?.inviteUser(indexPath: indexPath, isForAll: false, isRemoveRequest:isRemoveRequest)
    }
    
    //MARK: - Configure Table View
    
    func configureInviteResultsTable(arr : [Any]?) {
                
        inviteResultstDataSource = TableViewDataSource.init(items:  arr , tableView: invitePlayersResultsTblView, cellIdentifier: CellIdentifiers.InviteResultsTableViewCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let cell = cell as? InviteResultsTableViewCell
            
            guard let indexPath = indexpath?.row else {return}
            
            cell?.indexPath = indexpath
            cell?.delegate = self
            cell?.imgUser.image = nil
            
            if (self?.recommendedListModel.isRecommededeList == true) {
                cell?.item = self?.recommendedListModel.recommendedListModel?[indexPath]
                
            }else if (self?.followingListModel.isfollowingList == true) {
                cell?.item = self?.followingListModel.followingListModel?[indexPath]
                
            } else if (self?.followersListModel.isfollowersList == true) {
                 cell?.item = self?.followersListModel.followersListModel?[indexPath]
                
            } else if (self?.recentListModel.isrecentList == true) {
                 cell?.item = self?.recentListModel.recentListModel?[indexPath]
                
            } else if (self?.lastGameListModel.isLastGameList == true) {
                cell?.item = self?.lastGameListModel.lastGameListModel?[indexPath]
            }
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            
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
            
            ez.topMostVC?.pushVC(vc)
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            
            return nil
        })
        invitePlayersResultsTblView.delegate = inviteResultstDataSource
        invitePlayersResultsTblView.dataSource = inviteResultstDataSource
    }
    
    @IBAction func inviteAllAction(_ sender: Any) {
        print(btnInviteAll.alpha)
        if btnInviteAll.alpha != 1.0{
            self.delegate?.unInviteAll()
        }else{
            self.delegate?.inviteUser(indexPath: nil, isForAll: true, isRemoveRequest: false)
        }
        
    }
    
    //MARK: - Setup Empty header
    
    func setupEmptySearchHeader() {
        //jkn lk
//        subViewInviteAll.isHidden = true
        lblNoData.isHidden = true
        subViewInviteAll.isHidden = true
        self.viewInvitePlayersHeader.frame.size.height = 100.0
        self.inviteResultstDataSource?.items = []
        self.invitePlayersResultsTblView.reloadData()
    }

    
}
