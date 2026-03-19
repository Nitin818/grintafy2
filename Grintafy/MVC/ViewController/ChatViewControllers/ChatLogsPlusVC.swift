//
//  ChatLogsPlusVC.swift
//  Grintafy
//
//  Created by admin on 06/08/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ChatLogsPlusVC: UIViewController {
    
    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var chatPlusTV: UITableView!
    
    var categoryTxt = ""
    var dataSource:TableViewDataSource?
    var plusArr = ["Create new group","New Chat","cancel"]
    var arrayShowOptions = ["feed.createnewpost".localized,"feed.createnewchallenge".localized,"cancel".localized]
    var clouserCreateApi:((String)->())?
    var comeFrom = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        chatPlusTV.registerCell(GameFixtureFilterTVCell.className)
        
       
        if comeFrom == "feeds"{
            lblCategory?.text = "Add new activity".localized
            configureTableViewCategory(list: arrayShowOptions as NSArray)
        }else{
            lblCategory?.text = "Start conversation".localized
            configureTableViewCategory(list: plusArr as NSArray)
        }
        viewBg.addTapGesture { (_) in
            self.dismiss(animated: false)
        }
        
        self.viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        self.view?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
    }

    func configureTableViewCategory(list: NSArray?){
        
        chatPlusTV.separatorStyle = .none
        dataSource = TableViewDataSource(items: list as? Array<Any>, tableView: chatPlusTV, cellIdentifier:GameFixtureFilterTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
            let cell = cell as? GameFixtureFilterTVCell

//            if indexpath?.item == 1{
//                if disableView == true{
//                    cell?.viewMain.alpha = 0.5
//                }else{
//                    cell?.viewMain.alpha = 1
//                }
//            }else{
//                cell?.viewMain.alpha = 1
//            }
            if comeFrom == "feeds"{
                cell?.lblListText.text = arrayShowOptions[indexpath?.item ?? 0]
            }else{
                cell?.lblListText.text = plusArr[indexpath?.item ?? 0].localized
            }
        }, aRowSelectedListener: { [self] (index, cell) in
            if comeFrom == "feeds"{
                if index.item == 0{
                    self.dismiss(animated: true) { [self] in
                        clouserCreateApi?("feed.createnewpost".localized)
                    }
                }else if index.item == 1{
                    self.dismiss(animated: true) { [self] in
                        clouserCreateApi?("feed.createnewchallenge")
                    }
                }else{
                    self.dismiss(animated: true) { [self] in
                    }
                }
                
            }else{
                if index.item == 0{
                    self.dismiss(animated: true) { [self] in
                        clouserCreateApi?("Group")
                    }
                }else if index.item == 1{
                    self.dismiss(animated: true) { [self] in
                        clouserCreateApi?("Chat")
                    }
                }else{
                    self.dismiss(animated: true) { [self] in
                    }
                }
            }
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection:  { [self] (int) -> UIView? in
            
            return nil
        })
        dataSource?.cellHeight = 60
        chatPlusTV.delegate = dataSource
        chatPlusTV.dataSource = dataSource
        chatPlusTV.reloadData()
    }

    @IBAction func closeClick(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    
}
