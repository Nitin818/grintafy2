//
//  VotingListViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/24/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class VotingListViewController: BaseViewController {
    @IBOutlet var tableViewVoters: UITableView?
    @IBOutlet var navView: UIView?
    
    //MAKR: - Property
    var voterListDataSource : TableViewDataSource?
    var isForLeft = false
    var isNavViewHides: Bool = true
    var voters:[Voter]?
    
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .disposed(by: self.disposeBag)

        }


    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        navView?.isHidden = isNavViewHides
        configureTableVieDataSource()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if voterListDataSource?.items?.isEmpty ?? true {
            if voterListDataSource == nil {
                configureTableVieDataSource()
            }
            voterListDataSource?.items = voters
            tableViewVoters?.reloadData()
        }
    }
    
    //MARK:- Table View Configure Function
    func configureTableVieDataSource() {
        
        voterListDataSource = TableViewDataSource.init(items: nil, tableView: tableViewVoters, cellIdentifier: CellIdentifiers.VoterInfoCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            (cell as? VoterInfoCell)?.voter = item as? Voter
            
            }, aRowSelectedListener: {[weak self] (indexPath, cell) in
                self?.voters?[indexPath.row].openOtherUserProfile()
                
            }, willDisplayCell: { (indexPath,cell,item) in
                
            }, viewforHeaderInSection: { (int) -> UIView? in
                return nil
        })
        
        tableViewVoters?.delegate   = voterListDataSource
        tableViewVoters?.dataSource = voterListDataSource
    }
    
    func reload(voters: [Voter]?) {
        if voterListDataSource == nil {
            configureTableVieDataSource()
        }
        self.voters = voters
        voterListDataSource?.items = voters
        tableViewVoters?.reloadData()
    }
}
