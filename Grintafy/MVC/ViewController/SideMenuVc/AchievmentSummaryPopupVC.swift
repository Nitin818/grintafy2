//
//  AchievmentSummaryPopupVC.swift
//  Grintafy
//
//  Created by admin on 03/10/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchievmentSummaryPopupVC: UIViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var lblPageTitle: UILabel!
    @IBOutlet weak var lblTotalPoints: UILabel!
    @IBOutlet weak var popupBG: UIView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var heightTableView: NSLayoutConstraint!
    
    //MARK: - Properties
    var arrSummaryData : [AchievementCategories]?
    var summaryDataSource : TableViewDataSource?
    var xpTotal = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.lblPageTitle.text = "How to gain points".localized // "Achievements Summary".localized
        self.lblTotalPoints.text = "\(xpTotal.withCommas())" + " XP".localized
        
        if ^arrSummaryData?.count < 4 {
            heightTableView.constant = 450
        } else {
            heightTableView.constant = self.view.frame.size.height / 1.3
        }
        
        configureTable()
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)

        let touch = touches.first
        guard let location = touch?.location(in: self.view) else { return }
        if (touch?.view != self.tblView) && (touch?.view != self.popupBG) {
            print("Tapped outside the view")
            self.dismiss(animated: false, completion: nil)
        }
    }
    
    
    //MARK:- Configure MyBooking TableView
    
    func configureTable() {

        tblView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 8, right: 0)

        summaryDataSource = TableViewDataSource.init(items: arrSummaryData , tableView: tblView, cellIdentifier: CellIdentifiers.AchievmentSummaryInfoTblCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in

            let item = item as? AchievementCategories
            let cell = cell as? AchievmentSummaryInfoTblCell
                 
            cell?.lblTitle.text = item?.title
            cell?.lblDesc.text = item?.info
            
//            let xpPoints = (/item?.target >= 1000) ? "\(/item?.target / 1000)" + "k".localized + "XP" : "\(/item?.target)XP"
//            cell.lblPendingXP.text = "+\(xpPoints)"
//            cell.lblXP.text = "+\(xpPoints)"
            
            cell?.lblPoints.text = "\(^item?.xp?.total?.withCommas())" + " XP".localized

            
//            if let img = item?.infoLogo {
//                let imgUrl = URL(string : img)
//                cell?.imgView.loadImageWithUrl(with: imgUrl)
//            }
            

            if L102Language.isRTL {
                cell?.lblTitle.textAlignment = .right
                cell?.lblPoints.textAlignment = .left
                cell?.lblDesc.textAlignment = .right
//                cell?.imgView.transform = CGAffineTransform(scaleX: -1, y: 1)
            }

        }, aRowSelectedListener: {[weak self] (indexPath, Cell) in


        }, willDisplayCell: { (indexPath,cell,item) in

        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })

        tblView.delegate   = summaryDataSource
        tblView.dataSource = summaryDataSource
    }

    //MARK: - Actions

}
