//
//  ChallengeTableDataSource.swift
//  Grintafy
//
//  Created by admin on 23/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import Foundation


class ChallengeTableDataSource:TableViewDataSource{
    
    var blockHeightForHeaderInSection:HightForHeaderInSection?
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return ((self.items)?[section] as? WeekChallengeData)?.categories?.count ?? 0
        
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
        
        if let block = self.configureCellBlock , let item: Any = (items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row]{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        guard let block = willDisplayCell else { return }
        return block(indexPath, cell, (items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row])
        
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 204
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if let block = blockHeightForHeaderInSection{
            return block(section)
        }
        return 104
    }
}

class ChallengeWinnersTableDataSource:TableViewDataSource{
    
    var blockHeightForHeaderInSection:HightForHeaderInSection?
    var isSections:Bool = false
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return isSections ? ((self.items)?[section] as? WeekWinnerRoot)?.categories?.count ?? 0 : ^self.items?.count
        
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        
        return isSections ? self.items?.count ?? 0 : 1
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        if isSections{
            
            if let block = self.configureCellBlock , let item: Any = (items?[indexPath.section] as? WeekWinnerRoot)?.categories?[indexPath.row]{
                block(cell , item , indexPath as IndexPath?)
            }
            return cell
            
        }else{
            
            if let block = self.configureCellBlock , let item: Any = (items?[indexPath.row]){
                block(cell , item , indexPath as IndexPath?)
            }
            return cell
            
        }
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        
        guard let block = willDisplayCell else { return }
        
        if (isSections){
            
            return block(indexPath, cell, (items?[indexPath.section] as? WeekWinnerRoot)?.categories?[indexPath.row])
            
        }else{
            
            return block(indexPath, cell, (items?[indexPath.row]))
            
        }
        
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 418
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if let block = blockHeightForHeaderInSection{
            return block(section)
        }
        return 104
    }
}

class ChallengeV2TableDataSource:TableViewDataSource{
    
    var blockHeightForHeaderInSection:HightForHeaderInSection?
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return ((self.items)?[section] as? WeekChallengeData)?.categories?.count ?? 0
        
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
        
        if let block = self.configureCellBlock , let item: Any = (items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row]{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        guard let block = willDisplayCell else { return }
        return block(indexPath, cell, (items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row])
        
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 204
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if let block = blockHeightForHeaderInSection{
            return block(section)
        }
        return 104
    }
}
