//
//  TeamStatusJoinedTableDataSource.swift
//  Grintafy
//
//  Created by Interns on 24/09/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation

typealias HightForHeaderInSection = (Int)->(CGFloat)

class TeamStatusJoinedTableDataSource:TableViewDataSource{
    
    var blockHeightForHeaderInSection:HightForHeaderInSection?
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return ((self.items)?[section] as? [AnyObject])?.count ?? 0
        
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        
        return self.items?.count ?? 0
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        if let block = self.configureCellBlock , let item: Any = (items?[indexPath.section] as? [Any])?[indexPath.row]{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        guard let block = willDisplayCell else { return }
        return block(indexPath, cell, (items?[indexPath.section] as? [Any])?[indexPath.row])
        
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if let block = blockHeightForHeaderInSection{
            return block(section)
        }
        return 32.0
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}
