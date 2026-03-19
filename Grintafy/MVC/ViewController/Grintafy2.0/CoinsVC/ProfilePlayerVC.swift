//
//  CoinWalletVC.swift
//  Grintafy
//
//  Created by Admin on 07/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import IBAnimatable


class ProfilePlayerVC: UIViewController {
    
   
    @IBOutlet weak var tableView: UITableView!{
        didSet{
            tableView.register(UINib(nibName: "PlayerStatsTVC", bundle: nil), forCellReuseIdentifier: "PlayerStatsTVC")
        }
    }
    var tableDataSource : TableViewDataSource?
    var currentSegment = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTableVieDataSource()
       
    }

}
extension ProfilePlayerVC{
  
    //MARK :- Table View Configure Function
    func configureTableVieDataSource() {
       
        tableDataSource = TableViewDataSource.init(items: DummyModel.getArray(), tableView: tableView, cellIdentifier: "PlayerStatsTVC", configureCellBlock: { (cell, item, indexpath) in
            let cell =  (cell as? PlayerStatsTVC)
          //(cell as? SpendCoinTVC)?.voter = item as? Voter
            
            }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            }, willDisplayCell: { (indexPath,cell,item) in
                
            }, viewforHeaderInSection: { (int) -> UIView? in
                return nil
        })
        
        tableView?.delegate   = tableDataSource
        tableView?.dataSource = tableDataSource
    }
 
 
}
