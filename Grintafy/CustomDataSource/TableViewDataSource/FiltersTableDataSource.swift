//
//  FiltersTableDataSource.swift
//  Grintafy
//
//  Created by Sierra 4 on 26/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation

class FiltersTableDataSource: TableViewDataSource {
    
    
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        guard let items = items  else{return 0}
        return (items[section] as AnyObject).count
        
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return self.items?.count ?? 0
        
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        let myItems = self.items?[indexPath.section] as! [Any]
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        let item : Any = myItems[indexPath.row]
        if let block = self.configureCellBlock {
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        return 56
    }
    
    override func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        
        if section == 0 {
            
            let footerView = UIView()
            let footerChildView = UIView(frame: CGRect(x: 48, y: 0, width: (tableView.frame.width - 96.0), height: 1))
            footerChildView.backgroundColor = #colorLiteral(red: 0.8374180198, green: 0.8374378085, blue: 0.8374271393, alpha: 1)
            footerView.addSubview(footerChildView)
            
            return footerView
            
        } else {
            
            return nil
        }
    }
    
    override  func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 0
    }
    
    
    
}
