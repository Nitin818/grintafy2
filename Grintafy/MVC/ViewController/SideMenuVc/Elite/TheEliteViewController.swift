//
//  TheEliteViewController.swift
//  Grintafy
//
//  Created by Apple on 06/11/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class TheEliteViewController: UIViewController {
   
    //MARK: - Outlets
    @IBOutlet weak var lblNavTitle: UILabel!
    @IBOutlet weak var tfTest: UITextField!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var btnBack: UIButton!
    
    //MARK: - Properties
//
    var tableViewDataSource: TableViewDataSource? {
        didSet {
            tableView?.delegate = tableViewDataSource
            tableView?.dataSource = tableViewDataSource
        }
    }

    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var arrItems = ["eliteTopMan".localized,"eliteTopWeek".localized,"eliteTopMonth".localized, "eliteTopRated".localized, "eliteTopPlayed".localized, "eliteTopOrganiser".localized ]
    var arrItemsIcons = [UIImage(named: ""),UIImage(named: ""),UIImage(named: ""),UIImage(named: ""),UIImage(named: ""),UIImage(named: "")]//[#imageLiteral(resourceName: "ic_manofthematch"),#imageLiteral(resourceName: "ic_team_week"),#imageLiteral(resourceName: "ic_team_month"),#imageLiteral(resourceName: "ic_best_list"),#imageLiteral(resourceName: "ic_played_games"),#imageLiteral(resourceName: "ic_rated_organisers")]
    
    //MARK: - View Life Cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.intialSetUp()
    }
    
    deinit {
        print("Deinit ",self.className)
    }
    
    
    //MARK:- Configure Picker View -  No Of Players Needed
    func configurePickerViewsPlayer(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = array[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            textField?.text = array[index]
        })
    }
    
    //MARK: - View Setup
    func intialSetUp () {
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL {
            if let btn = btnBack {
                btn.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        self.tableDataSourceConfiguration()
    }
    
    private func tableDataSourceConfiguration() {
        
        tableViewDataSource = TableViewDataSource(items: arrItems,
                                                  tableView: tableView,
                                                  cellIdentifier: CellIdentifiers.eliteTableViewCell.rawValue,
                                                  configureCellBlock: { (cell, item, indexPath) in
                                                    
                                                    (cell as? EliteTableViewCell)?.lblName.text = self.arrItems[indexPath?.row ?? 0]
                                                    (cell as? EliteTableViewCell)?.imgView.image  = self.arrItemsIcons[indexPath?.row ?? 0]
                                                   
                                                    
        },  aRowSelectedListener: {[weak self] (indexPath, item) in
            
            let  topVC = StoryboardScene.SideMenu.topViewController.instantiate()
            topVC.titleNav = ^self?.arrItems[indexPath.row]
            
            switch indexPath.row{
            case 0:
                selectedEliteType.type =  EliteType.Motm
            case 1:
                     selectedEliteType.type = EliteType.Totw
            case 2:
                selectedEliteType.type = EliteType.Totm
            case 3:
                selectedEliteType.type = EliteType.Rate
            case 4:
                selectedEliteType.type = EliteType.GamePlayed
            case 5:
                selectedEliteType.type = EliteType.OrgRate
                
            default :  break
                
            }
            
            self?.pushVC(topVC)
           
            }, willDisplayCell: nil, viewforHeaderInSection: nil)
    }
    
    
    
    //MARK: - IBActions
    
    @IBAction func actionBtnBack(_ sender: Any) {
        self.popVC()
    }
    //MARK: - Navigation
    
    //MARK: - Network Manager Calls
}
