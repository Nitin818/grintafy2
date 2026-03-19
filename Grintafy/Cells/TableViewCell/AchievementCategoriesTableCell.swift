//
//  AchievementCategoriesTableCell.swift
//  Grintafy
//
//  Created by admin on 26/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchievementCategoriesTableCell: UITableViewCell {
    
    var dataSource:TableViewDataSource?
    var item:AchievementCategories?{
        didSet{
            configureTableView()
            self.tableView.reloadData()
        }
    }
    
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblCompleted: UILabel!
    @IBOutlet weak var tableView: UITableView!{
        didSet{
            tableView.register(UINib(nibName: "AchievementsSubCatTableCell", bundle: nil), forCellReuseIdentifier: "AchievementsSubCatTableCell")
        }
    }

    var isMyProfile = false
    var mainData:AchievementsData?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureTableView(){
        
        dataSource = TableViewDataSource(items: item?.subCategory, tableView: tableView, cellIdentifier: CellIdentifiers.AchievementsSubCatTableCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            guard let mCell = cell as? AchievementsSubCatTableCell else { return }
            mCell.item = item as? AchievementSubCategory
            mCell.mainData = self.mainData
            mCell.isMyProfile = self.isMyProfile
            mCell.collectionView.reloadData()
        }, aRowSelectedListener: { (index, cell) in

        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection: nil)
        
        dataSource?.cellHeight = 208
        tableView.delegate = dataSource
        tableView.dataSource = dataSource
    
    }
    
}
