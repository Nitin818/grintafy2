//
//  FieldsTableDataSource.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 09/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation

import UIKit

class FieldsTableDataSource: FeedsTableDataSource {
    
    
    override init(items: Array<Any>?, tableView: UITableView?, cellIdentifier: String?, configureCellBlock: ListCellConfigureBlock?, aRowSelectedListener: DidSelectedRow?, willDisplayCell: WillDisplayCell?,didEndDisplayCell:DidEndDisplayingCell? , viewforHeaderInSection : ViewForHeaderInSection?) {
        
        super.init(items: items, tableView: tableView, cellIdentifier: cellIdentifier, configureCellBlock: configureCellBlock, aRowSelectedListener: aRowSelectedListener, willDisplayCell: willDisplayCell,didEndDisplayCell: didEndDisplayCell , viewforHeaderInSection : viewforHeaderInSection)
        
        
        tableView?.register(UINib.init(nibName: CellIdentifiers.FieldsAdsCell.rawValue, bundle: nil), forCellReuseIdentifier: CellIdentifiers.FieldsAdsCell.rawValue)
        
    }
    
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
    
        if let model :FieldsData  = self.items?[indexPath.row] as? FieldsData  {
            
            var cell = UITableViewCell()
            
            if model.advertisement != nil{
                
                cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.FieldsAdsCell.rawValue, for: indexPath)
                
            }else{
                
                cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.FieldListTableCell.rawValue, for: indexPath) as UITableViewCell
                
            }
            
            if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row] {
                block(cell , item , indexPath as IndexPath?)
            }
            
            return cell
        }
        return UITableViewCell()
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return UITableView.automaticDimension
    }
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 300;
    }
    
    override func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//        if let block = self.didEndDisplayCell,let item:Any = self.items?[indexPath.row]{
//            block(indexPath,cell,item)
//        }
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if let block = self.willDisplayCell, let item: Any = self.items?[indexPath.row] {
            block(indexPath, cell, item)
        }
    }
}


