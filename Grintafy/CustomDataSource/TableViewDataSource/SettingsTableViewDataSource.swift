//
//  SettingsTableViewDataSource.swift
//  Grintafy
//
//  Created by Sierra 4 on 12/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation

class SettingsTableViewDataSource: TableViewDataSource {
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        guard let items = items  else{return 0}
        return (items[section] as AnyObject).count
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return self.items?.count ?? 1
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        let myItems = self.items?[indexPath.section] as! [AnyObject]
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        let item: Any = myItems[indexPath.row]
        if let block = self.configureCellBlock{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 0{
            return 0
        }
        return 50
    }
    
    
    
    
}
