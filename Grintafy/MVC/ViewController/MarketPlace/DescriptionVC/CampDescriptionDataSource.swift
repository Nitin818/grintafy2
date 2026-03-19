//
//  CampDescriptionDataSource.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import Foundation

import UIKit

class DesciptionDataSource: TableViewDataSource {
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
    
        if let model :CampDescriptionData  = self.items?[indexPath.section] as? CampDescriptionData {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: DescriptionTableViewCell.className, for: indexPath)
            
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

    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return UITableView.automaticDimension
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        return ^self.items?.count
    }
    
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
}


