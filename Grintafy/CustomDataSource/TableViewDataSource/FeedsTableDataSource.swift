//
//  FeedsTableDataSource.swift
//  Grintafy
//
//  Created by Aseem 14 on 21/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class FeedsTableDataSource:NSObject, UITableViewDelegate,UITableViewDataSource {
    var items : Array<Any>?
    var cellIdentifier : String?
    var tableView  : UITableView?
    
    var configureCellBlock : ListCellConfigureBlock?
    var aRowSelectedListener : DidSelectedRow?
    var viewforHeaderInSection : ViewForHeaderInSection?
    var willDisplayCell : WillDisplayCell?
    var didEndDisplayCell:DidEndDisplayingCell?
    var headerHeight : CGFloat?
    var footerHeight : CGFloat?
    var cellHeight: CGFloat = UITableView.automaticDimension
    
    
    init(items: Array<Any>?, tableView: UITableView?, cellIdentifier: String?, configureCellBlock: ListCellConfigureBlock?, aRowSelectedListener: DidSelectedRow?, willDisplayCell: WillDisplayCell?,didEndDisplayCell:DidEndDisplayingCell? , viewforHeaderInSection : ViewForHeaderInSection?) {
            self.tableView = tableView
             self.items = items
             self.cellIdentifier = cellIdentifier
             self.configureCellBlock = configureCellBlock
             self.aRowSelectedListener = aRowSelectedListener
             self.willDisplayCell = willDisplayCell
             self.viewforHeaderInSection = viewforHeaderInSection
            self.didEndDisplayCell = didEndDisplayCell
        
 //       super.init(items: items, tableView: tableView, cellIdentifier: cellIdentifier, configureCellBlock: configureCellBlock, aRowSelectedListener: aRowSelectedListener, willDisplayCell: willDisplayCell , viewforHeaderInSection : viewforHeaderInSection)
        
        tableView?.register(UINib(nibName: "FeedTableViewCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.FeedTableViewCell.rawValue)
        tableView?.register(UINib.init(nibName: "TeamOfTheWeekMonthCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.teamOfTheMonthWeek.rawValue)
        //New Feeds Advertisement Cell
        tableView?.register(UINib(nibName: "NewFeedAdsCell", bundle: nil),forCellReuseIdentifier: CellIdentifiers.NewFeedAdvertisementCell.rawValue)
        tableView?.register(UINib(nibName:"FeaturedVideoCell" , bundle: nil),forCellReuseIdentifier: "FeaturedVideoCell")
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
    
        if let model : Feeds = self.items?[indexPath.row] as? Feeds  {
            
            var cell = UITableViewCell()
            
            if model.advertisementData == nil{
                
                if model.featuredVideos != nil{
                    cell = tableView.dequeueReusableCell(withIdentifier: "FeaturedVideoCell",for: indexPath)
                }
                 
                
                
                else if (model.feedType == "suggestion") {
                                  if (model.suggestionlist?.count == 0){
                                      return UITableViewCell()
                                  }else {
                                      cell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
                                  }
                                  
                              } else if model.feedType == "Ads" {
                                  
                                  cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.FeedAdsTableViewCell.rawValue , for: indexPath) as UITableViewCell
                                  
                              } else if (model.feedType == "TOTM" || model.feedType == "TOTW") {
                                  cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.teamOfTheMonthWeek.rawValue, for: indexPath)
                                  
                              } else {
                                  
                                  cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.FeedTableViewCell.rawValue, for: indexPath)
                              }
            } else{
                cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.NewFeedAdvertisementCell.rawValue, for: indexPath) as UITableViewCell
            }
            
              
                
            if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row] {
                block(cell , item , indexPath as IndexPath?)
            }
            return cell
        }
        return UITableViewCell()
    }
    
     func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if let model : Feeds = self.items?[indexPath.row] as? Feeds  {
            if (model.feedType == "suggestion") {
                if (model.suggestionlist?.count == 0){
                    return 0
                }
            }
            
        }
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        
     
        return 300;
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if let block = self.willDisplayCell, let item: Any = self.items?[indexPath.row] {
            block(indexPath, cell, item)
        }
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if let block = self.didEndDisplayCell,let item:Any = self.items?[indexPath.row]{
            block(indexPath,cell,item)
        }
    }
    
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
          return headerHeight ?? 0.0
      }
    
    
      func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
          
          if let block = self.aRowSelectedListener, case let cell as Any = tableView.cellForRow(at: indexPath){
              block(indexPath , cell)
          }
      }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
           guard let block = viewforHeaderInSection else { return nil }
           return block(section)
       }
       
       func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
           return footerHeight ?? 0.0
       }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
           return self.items?.count ?? 0
       }
       
       func numberOfSections(in tableView: UITableView) -> Int {
           return 1
       }
}


