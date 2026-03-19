//
//  ChatMoreNewVC.swift
//  Grintafy
//
//  Created by admin on 14/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ChatMoreNewVC: UIViewController {
    
    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var chatMoreTV: UITableView!
    
    var categoryTxt = ""
    var dataSource:TableViewDataSource?
    var unreadArr = ["All","Unread"]
    var joinTeamArr = ["Join Team A","Join Team B"]
    var joinGame = false
    var clouserChatApi:((String)->())?
    var disableView = false
    var clouserGameJoinApi:((String)->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        chatMoreTV.registerCell(GameFixtureFilterTVCell.className)
        if joinGame == true{
            lblCategory?.text = "Select activity".localized
            configureTableViewCategory(list: joinTeamArr as NSArray)
        }else{
            lblCategory?.text = "Select category".localized
            configureTableViewCategory(list: unreadArr as NSArray)
        }
        viewBg.addTapGesture { (_) in
            self.dismiss(animated: false)
        }

        self.viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        self.view?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        
    }
    
    
    func configureTableViewCategory(list: NSArray?){
        
        chatMoreTV.separatorStyle = .none
        dataSource = TableViewDataSource(items: list as? Array<Any>, tableView: chatMoreTV, cellIdentifier:GameFixtureFilterTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
            let cell = cell as? GameFixtureFilterTVCell

            if indexpath?.item == 1{
                if disableView == true{
                    cell?.viewMain.alpha = 0.5
                }else{
                    cell?.viewMain.alpha = 1
                }
            }else{
                cell?.viewMain.alpha = 1
            }
            
            if joinGame == true{
                cell?.lblListText.text = joinTeamArr[indexpath?.item ?? 0].localized
            }else{
                cell?.lblListText.text = unreadArr[indexpath?.item ?? 0].localized
            }
            
        }, aRowSelectedListener: { [self] (index, cell) in
            if joinGame == true{
                if index.item == 1{
                    if disableView == true{
                        
                    }else{
                        
                        self.dismiss(animated: true) {
                            self.clouserGameJoinApi?("B")
                        }
                        
                       
                       //self.dismiss(animated: true)
                    }
                }else{
                    self.dismiss(animated: true) { [self] in
                        clouserGameJoinApi?("A")
                    }
                   // self.dismiss(animated: true)
                }
            }else{
                if index.item == 0{
                    self.dismiss(animated: true) { [self] in
                        clouserChatApi?("All")
                    }
                }else{
                    self.dismiss(animated: true) { [self] in
                        clouserChatApi?("")
                    }
                }
               // self.dismiss(animated: true)
            }
         
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection:  { [self] (int) -> UIView? in
            
            return nil
        })
        dataSource?.cellHeight = 60
        chatMoreTV.delegate = dataSource
        chatMoreTV.dataSource = dataSource
        chatMoreTV.reloadData()
    }

    @IBAction func closeClick(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    

}
