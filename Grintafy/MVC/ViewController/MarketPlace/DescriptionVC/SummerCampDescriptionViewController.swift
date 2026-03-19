//
//  SummerCampDescriptionViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class SummerCampDescriptionViewController: BaseViewController {


    @IBOutlet weak var tableViewDescription: UITableView!
    
    var dataSource:DesciptionDataSource?
    var campDetailData:CampDetailData?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        configureTableView()
    }
    
    func configureTableView(){

        tableViewDescription.sectionHeaderHeight = UITableView.automaticDimension
        tableViewDescription.estimatedSectionHeaderHeight = 56
        tableViewDescription.estimatedRowHeight = 400
        
        dataSource = DesciptionDataSource(items: campDetailData?.description ?? [], tableView: tableViewDescription, cellIdentifier:DescriptionTableViewCell.className , configureCellBlock: { (cell, item, indexpath) in

            let cell = cell as? DescriptionTableViewCell

            cell?.lblText.font = R.font.circularStdBook(size: 14)
            cell?.lblText.text = ^self.campDetailData?.description?[^indexpath?.row].detail
            

        }, aRowSelectedListener: { (index, cell) in

        }, willDisplayCell: { (index, cell, item) in

        }, viewforHeaderInSection: { [weak self] (section) -> UIView? in
            
            let nib = SectionHeaderTitle.instanceFromNib()
            nib.backgroundColor = UIColor.clear
            nib.lblTitle.text = self?.campDetailData?.description?[section].title
            nib.lblTitle.font = R.font.circularStdBold(size: 18)
            return nib
        })

        
        tableViewDescription.delegate = dataSource
        tableViewDescription.dataSource = dataSource
        tableViewDescription.reloadData()
    }
 
}

//observe offset change according to collection view
extension SummerCampDescriptionViewController:SJSegmentedViewControllerViewSource {
    
    func viewForSegmentControllerToObserveContentOffsetChange() -> UIView {
        return self.tableViewDescription
    }
    
}
