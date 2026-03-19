//
//  AchievmentJourneyInfoPopupVC.swift
//  Grintafy
//
//  Created by admin on 28/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchievmentJourneyInfoPopupVC: UIViewController {

    //MARK: - Outlets
    @IBOutlet weak var lblPageTitle: UILabel!
    @IBOutlet weak var popupBG: UIView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var heightTableView: NSLayoutConstraint!
    
    //MARK: - Properties
    var arrJourneyData : [AchievementJourney]?
    var journeyDataSource : TableViewDataSource?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.lblPageTitle.text = "Achievements Journey Info.".localized
        
        if ^arrJourneyData?.count > 6 {
            heightTableView.constant = 45 * 6
        } else {
            heightTableView.constant = CGFloat(^arrJourneyData?.count * 45)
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

        journeyDataSource = TableViewDataSource.init(items: arrJourneyData , tableView: tblView, cellIdentifier: CellIdentifiers.AchievmentJourneyInfoTblCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in

            let item = item as? AchievementJourney
            let cell = cell as? AchievmentJourneyInfoTblCell
                 
            cell?.lblTitle.text = item?.title
            
//            let xpPoints = (/item?.target >= 1000) ? "\(/item?.target / 1000)" + "k".localized + "XP" : "\(/item?.target)XP"
//            cell.lblPendingXP.text = "+\(xpPoints)"
//            cell.lblXP.text = "+\(xpPoints)"
            
            cell?.lblPoints.text = "\(^item?.target?.withCommas())" + " XP".localized

            
            if let img = item?.infoLogo {
                let imgUrl = URL(string : img)
                cell?.imgView.loadImageWithUrl(with: imgUrl)
            }
            

            if L102Language.isRTL {
                cell?.lblTitle.textAlignment = .right
                cell?.lblPoints.textAlignment = .left
                cell?.imgView.transform = CGAffineTransform(scaleX: -1, y: 1)
            }

        }, aRowSelectedListener: {[weak self] (indexPath, Cell) in


        }, willDisplayCell: { (indexPath,cell,item) in

        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })

        tblView.delegate   = journeyDataSource
        tblView.dataSource = journeyDataSource
    }

    //MARK: - Actions

}

extension Int {
    func withCommas() -> String {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        numberFormatter.locale = Locale(identifier: "EN")
        return numberFormatter.string(from: NSNumber(value:self))!
    }
    
        private static var numberFormatter: NumberFormatter = {
            let numberFormatter = NumberFormatter()
           // numberFormatter.locale = Locale(identifier: "en_IN")
            numberFormatter.locale = Locale(identifier: "EN")
            numberFormatter.numberStyle = .decimal

            return numberFormatter
        }()

        var delimiter: String {
            return Int.numberFormatter.string(from: NSNumber(value: self)) ?? ""
        }
}
