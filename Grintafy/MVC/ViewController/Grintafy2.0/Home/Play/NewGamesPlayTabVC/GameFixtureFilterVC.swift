//
//  GameFixtureFilterVC.swift
//  Grintafy
//
//  Created by admin on 05/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class GameFixtureFilterVC: UIViewController {

    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var viewFilterBg: UIView!
    @IBOutlet weak var fixtureFilterTV: UITableView!
    @IBOutlet weak var viewHeightConstraint: NSLayoutConstraint!
    
    var categoryTxt = ""
    var dataSource:TableViewDataSource?
    var gamesArr = ["All","Games","Tryouts"]/*,"Camps","Bookings"]*/
    var gamesDataArr = ["All","Games","TryoutsFilter"]/*,"Camps","Bookings"]*/
    var upcomingArr = ["All","Upcoming","Played"]
    var upcomingDataArr = ["All","Upcoming","Played"]
    var gamesApiArr = ["All","game","tryout"]/*,"camp","booking"]*/
    var upcomingApiArr = ["All","upcoming","past"]
    
    var clouserBack:((String)->())?
    var clouserHideGamesFilter:((String)->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        fixtureFilterTV.registerCell(GameFixtureFilterTVCell.className)
        lblCategory?.text = categoryTxt.localized
        viewBg.addTapGesture { (_) in
            self.dismiss(animated: false)
        }
//        viewFilterBg.addTapGesture { (_) in
//            self.dismiss(animated: false)
//        }
        self.viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        self.view?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        
        if categoryTxt == "Select category".localized{
            configureTableViewCategory(list: gamesArr as NSArray)
            viewHeightConstraint?.constant = 300//440
        }else{
            viewHeightConstraint?.constant = 300
            configureTableViewCategory(list: upcomingArr as NSArray)
        }
        
    }
    
    func configureTableViewCategory(list: NSArray?){
        
        fixtureFilterTV.separatorStyle = .none
        dataSource = TableViewDataSource(items: list as? Array<Any>, tableView: fixtureFilterTV, cellIdentifier:GameFixtureFilterTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
            
            let cell = cell as? GameFixtureFilterTVCell
            if categoryTxt == "Select category".localized{
                cell?.lblListText.text = gamesDataArr[indexpath?.item ?? 0].localized
            }else{
                cell?.lblListText.text = upcomingDataArr[indexpath?.item ?? 0].localized
            }
            
        }, aRowSelectedListener: { [self] (index, cell) in
            if categoryTxt == "Select category".localized{
                let type = gamesApiArr[index.item]
                let type1 = gamesArr[index.item]
                let gameType = UserDefaults.standard.value(forKey: "FixtureGameType") as? String
                let gameType1 = UserDefaults.standard.value(forKey: "FixtureGameType1") as? String
                if type == "All"{
                    if gameType1 == type{
                        self.dismiss(animated: true)
                        return
                    }
                }else{
                    if gameType == type{
                        self.dismiss(animated: true)
                        return
                    }
                }
                if type != "All"{
                    UserDefaults.standard.setValue("", forKey: "FixtureGameType1")
                    UserDefaults.standard.setValue(type, forKey: "FixtureGameType")
                    UserDefaults.standard.synchronize()
                }else{
                    UserDefaults.standard.setValue("", forKey: "FixtureGameType")
                    UserDefaults.standard.setValue(type, forKey: "FixtureGameType1")
                    UserDefaults.standard.synchronize()
                }
                clouserBack?(type1)
                clouserHideGamesFilter?(type1)
            }else{
                let type = upcomingApiArr[index.item]
                let type1 = upcomingArr[index.item]
                let upcomingType = UserDefaults.standard.value(forKey: "FixtureUpcomingType") as? String
                let upcomingType1 = UserDefaults.standard.value(forKey: "FixtureUpcomingType1") as? String
                
                if type == "All"{
                    if upcomingType1 == type{
                        self.dismiss(animated: true)
                        return
                    }
                }else{
                    if upcomingType == type{
                        self.dismiss(animated: true)
                        return
                    }
                }
                
              
                if type != "All"{
                    UserDefaults.standard.setValue("", forKey: "FixtureUpcomingType1")
                    UserDefaults.standard.setValue(type, forKey: "FixtureUpcomingType")
                    UserDefaults.standard.synchronize()
                }else{
                    UserDefaults.standard.setValue("", forKey: "FixtureUpcomingType")
                    UserDefaults.standard.setValue(type, forKey: "FixtureUpcomingType1")
                    UserDefaults.standard.synchronize()
                }
                clouserBack?(type1)
            }
           
            self.dismiss(animated: true)

         
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection:  { [self] (int) -> UIView? in
            
            return nil
        })
        dataSource?.cellHeight = 60
        fixtureFilterTV.delegate = dataSource
        fixtureFilterTV.dataSource = dataSource
        fixtureFilterTV.reloadData()
    }
    
    @IBAction func closeClick(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
}
