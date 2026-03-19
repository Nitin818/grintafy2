//
//  GamesTableDataSource.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 08/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
import UIKit

class GamesTableDataSource: FeedsTableDataSource {
    
    
    override init(items: Array<Any>?, tableView: UITableView?, cellIdentifier: String?, configureCellBlock: ListCellConfigureBlock?, aRowSelectedListener: DidSelectedRow?, willDisplayCell: WillDisplayCell?,didEndDisplayCell:DidEndDisplayingCell? , viewforHeaderInSection : ViewForHeaderInSection?) {
        
        super.init(items: items, tableView: tableView, cellIdentifier: cellIdentifier, configureCellBlock: configureCellBlock, aRowSelectedListener: aRowSelectedListener, willDisplayCell: willDisplayCell,didEndDisplayCell: didEndDisplayCell, viewforHeaderInSection : viewforHeaderInSection)
        
        
        tableView?.register(UINib.init(nibName: AdsNewTVCell.className, bundle: nil), forCellReuseIdentifier: AdsNewTVCell.className)
        
    }
    
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        
        
        let checkFieldScreen0 = UserDefaults.standard.value(forKey: "checkFieldScreen0") as? String
        if checkFieldScreen0 == "field"{
            
            if let model :DescriptionData  = self.items?[indexPath.row] as? DescriptionData  {
                
                var cell = UITableViewCell()
                
                if model.advertisement != nil{
                    
                                      
                    cell = tableView.dequeueReusableCell(withIdentifier: AdsNewTVCell.className, for: indexPath)
                                  
                }else{
                    let checkFieldScreen0 = UserDefaults.standard.value(forKey: "checkFieldScreen0") as? String
                    if checkFieldScreen0 == "field"{
                        cell = tableView.dequeueReusableCell(withIdentifier: FieldTVCell.className, for: indexPath) as UITableViewCell
                    }else{
                        cell = tableView.dequeueReusableCell(withIdentifier: TryoutTVCell.className, for: indexPath) as UITableViewCell
                    }
                }
                
                  
                    
                if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row] {
                    block(cell , item , indexPath as IndexPath?)
                }
                return cell
            }
            
        }else{
            if let model :GameDetailData  = self.items?[indexPath.row] as? GameDetailData  {
                
                var cell = UITableViewCell()
                if model.advertisement != nil{
                    cell = tableView.dequeueReusableCell(withIdentifier: AdsNewTVCell.className, for: indexPath)
                }else{
                    let checkFieldScreen0 = UserDefaults.standard.value(forKey: "checkFieldScreen0") as? String
                    if checkFieldScreen0 == "field"{
                        cell = tableView.dequeueReusableCell(withIdentifier: FieldTVCell.className, for: indexPath) as UITableViewCell
                    }else{
                        cell = tableView.dequeueReusableCell(withIdentifier: TryoutTVCell.className, for: indexPath) as UITableViewCell
                    }
                }
                    
                if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row] {
                    block(cell , item , indexPath as IndexPath?)
                }
                return cell
            }
        }
        return UITableViewCell()
    }
    
//    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        
//        return UITableView.automaticDimension
//    }
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 300;
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let checkFieldScreen0 = UserDefaults.standard.value(forKey: "checkFieldScreen0") as? String
        if checkFieldScreen0 == "field"{
            if let model :DescriptionData  = self.items?[indexPath.row] as? DescriptionData  {
                
                
                if model.advertisement != nil{
                    
                    if model.advertisement?.url == "" || model.advertisement?.url == nil {
                        
                        if let ratio = model.advertisement?.media?.first?.ratio{
                            if let tableWidth = self.tableView?.bounds.width{
                                let heighte = ratio * tableWidth
                                return heighte//103
                            }
                        }
                        
                        
                        //                        let heightAdvertisement = ((model.advertisement?.media?.first?.ratio ?? 0.32) * self.tableView?.bounds.width) + 113
                        //                         return heightAdvertisement
                        //                     }else{
                        //                         let heightAdvertisement = ((model.advertisement?.media?.first?.ratio ?? 0.32) * self.tableView.bounds.width) + 133 + 20
                        //                         return heightAdvertisement
                        //                     }
                        
                    }else{
                        
                        if let ratio = model.advertisement?.media?.first?.ratio{
                            if let tableWidth = self.tableView?.bounds.width{
                                let heighte = ratio * tableWidth
                                return heighte + 153
                            }
                        }
                        
                        //                    let checkFieldScreen0 = UserDefaults.standard.value(forKey: "checkFieldScreen0") as? String
                        //                    if checkFieldScreen0 == "field"{
                        //
                        //                    }else{
                        //
                        //                    }
                    }
                }else{
                    return 187 + 50
                }
                
            }
        }else{
            
            if let model :GameDetailData  = self.items?[indexPath.row] as? GameDetailData  {
                
                if model.advertisement != nil{
                    
                    if model.advertisement?.url == "" || model.advertisement?.url == nil {
                        
                        if let ratio = model.advertisement?.media?.first?.ratio{
                            if let tableWidth = self.tableView?.bounds.width{
                                let heighte = ratio * tableWidth
                                return heighte//103
                            }
                        }
                        
                        
                        //                        let heightAdvertisement = ((model.advertisement?.media?.first?.ratio ?? 0.32) * self.tableView?.bounds.width) + 113
                        //                         return heightAdvertisement
                        //                     }else{
                        //                         let heightAdvertisement = ((model.advertisement?.media?.first?.ratio ?? 0.32) * self.tableView.bounds.width) + 133 + 20
                        //                         return heightAdvertisement
                        //                     }
                        
                    }else{
                        
                        if let ratio = model.advertisement?.media?.first?.ratio{
                            if let tableWidth = self.tableView?.bounds.width{
                                let heighte = ratio * tableWidth
                                return heighte + 153
                            }
                        }
                        
                        //                    let checkFieldScreen0 = UserDefaults.standard.value(forKey: "checkFieldScreen0") as? String
                        //                    if checkFieldScreen0 == "field"{
                        //
                        //                    }else{
                        //
                        //                    }
                    }
                }else{
                    return 187 + 40
                }
                
            }
        }
        
        return 187 + 40
    }
    
    override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let block = viewforHeaderInSection else { return nil }
        return block(section)
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if let block = self.willDisplayCell, let item: Any = self.items?[indexPath.row] {
            block(indexPath, cell, item)
        }
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return headerHeight ?? 0.0
    }
    
    override func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//        if let block = self.didEndDisplayCell, let item: Any = self.items?[indexPath.row] {
//            block(indexPath, cell, item)
//        }
    }
}


