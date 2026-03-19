//
//  BlockedUserListViewController.swift
//  Grintafy
//
//  Created by OSX on 02/11/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable


class BlockedUserListViewController: BaseViewController , BlockedUserTableViewCellDelegate {
    
    //MARK: - Outlets

    @IBOutlet weak var tableViewBlockUserList: UITableView!
    @IBOutlet weak var ViewTableViewHeader: UIView!
    @IBOutlet weak var lblTopBarTitle: UILabel!
    @IBOutlet weak var vwHeader: AnimatableView!

    //MARK: - Property
    
    var arrDataSource = [BlockedUserListData]()
    var BlockUserListDataSource : TableViewDataSource?

    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.tableSeparatorColor }, to: (tableViewBlockUserList.rx.separatorColor))
            .disposed(by: self.disposeBag)

    }

    //MARK: - Property
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        // Do any additional setup after loading the view.
        self.configureTableView()
        self.lblTopBarTitle.text = L102Language.isRTL ? "المستخدمين المحظورين" : "Block users".localized
    }
   
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.apiGetBlockUserList()
    }
    
    //MARK: - Configure TableView 
    
    func configureTableView () {
        
        
        BlockUserListDataSource = TableViewDataSource.init(items:  arrDataSource , tableView: tableViewBlockUserList, cellIdentifier: CellIdentifiers.BlockedUserTableViewCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let cell = cell as? BlockedUserTableViewCell
            guard let indexPath = indexpath else {return}
            
            guard let model = item as? BlockedUserListData else {return}
            
            cell?.delegate = self
            cell?.configureBlockUserListCell(indexPath: indexPath, model: model)
            cell?.imageUserProfile.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            cell?.btnUnBlock.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            themeService.rx
                .bind({ $0.editProfileButtonBackgroundColor }, to: ((cell?.btnUnBlock.rx.backgroundColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblFullName.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblUserName.rx.textColor)!))

                .disposed(by: self!.disposeBag)

        }, aRowSelectedListener: { (indexPath, item) in
            
//            guard  let model = self.arrFollowersList[indexPath.row] as? FollowerFollowingData else {return}
//            let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
//            vc.otherUserId = model._id
//            self.pushVC(vc)
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        tableViewBlockUserList.delegate   = BlockUserListDataSource
        tableViewBlockUserList.dataSource = BlockUserListDataSource
    }


    //MARK: Method's
    func setTableCheckBakground() {
    
        if self.BlockUserListDataSource?.items?.count == 0 {
            
            tableViewBlockUserList.tableHeaderView?.frame = ViewTableViewHeader.frame
            tableViewBlockUserList.tableHeaderView = ViewTableViewHeader
            self.view.layoutIfNeeded()
            
        } else {
            tableViewBlockUserList.tableHeaderView = nil
        }
    }
    
    func setTopBarTitle () {
        
        guard let count = self.BlockUserListDataSource?.items?.count else {return}
        
        if L102Language.isRTL {
            self.lblTopBarTitle.text =  " \(count) " + "المستخدمين المحظورين"
 
        } else {
            self.lblTopBarTitle.text =  "\(count) " + "Blocked_User".localized
        }
    }

    func apiGetBlockUserList() {
        
        APIManager.shared.request(with: GameEndPoint.getBlockedPlayers, completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? BlockedUserListModel else {return}
                guard let arr = model.data else {return}
                
                self?.arrDataSource = arr
                self?.BlockUserListDataSource?.items = self?.arrDataSource
                self?.tableViewBlockUserList.reloadData()
                self?.setTableCheckBakground()
                self?.setTopBarTitle()
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)

    }
    
    func apiUnBlockPlayer(userId: String ,  indexPath : IndexPath) {
    
        APIManager.shared.request(with: GameEndPoint.blockPlayer(playerId : userId , isBlock : "false") , completion: {[weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let dictVal = responseValue as? NSDictionary else { return }
                if let dict = dictVal["data"] as? Dictionary<AnyHashable, Any> {
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message: ^(dict["customMessage"] as? String), type: .info)
                }
                
                self?.arrDataSource.remove(at: indexPath.row)
                self?.BlockUserListDataSource?.items = self?.arrDataSource
                self?.tableViewBlockUserList.reloadData()
                self?.setTableCheckBakground()
                self?.setTopBarTitle()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: true)
    }
    
    
    //MARK: - BlockedUserTableViewCellDelegate
    
    func actionUnBlockUser(indexPath : IndexPath , userId : String) {

        self.apiUnBlockPlayer(userId: userId , indexPath : indexPath)
    }

}
