//
//  TableViewDataSource.swift
//  SafeCity
//
//  Created by Aseem 13 on 29/09/15.
//  Copyright (c) 2015 Taran. All rights reserved.
//


import UIKit

typealias  ListCellConfigureBlock = (_ cell : Any , _ item : Any? , _ indexpath: IndexPath?) -> ()
typealias  DidSelectedRow = (_ indexPath : IndexPath , _ cell : Any) -> ()
typealias  ViewForHeaderInSection = (_ section : Int) -> UIView?
typealias  WillDisplayCell = (_ indexPath : IndexPath, _ cell : Any , _ item : Any?) -> ()
typealias DidEndDisplayingCell = (_ indexPath:IndexPath, _ cell:Any, _ item:Any?) -> ()
typealias ScrollViewDidScroll = (_ scrollView:UIScrollView) -> ()
class TableViewDataSource: NSObject  {
    
    var items : Array<Any>?
    var cellIdentifier : String?
    var tableView  : UITableView?
    
    var configureCellBlock : ListCellConfigureBlock?
    var aRowSelectedListener : DidSelectedRow?
    var viewforHeaderInSection : ViewForHeaderInSection?
    var willDisplayCell : WillDisplayCell?
    var headerHeight : CGFloat?
    var footerHeight : CGFloat?
    var cellHeight: CGFloat = UITableView.automaticDimension
    var scrollViewDidScroll:ScrollViewDidScroll?

    init (items : Array<Any>? , tableView : UITableView? , cellIdentifier : String? , configureCellBlock : ListCellConfigureBlock? , aRowSelectedListener :   DidSelectedRow?,willDisplayCell : WillDisplayCell? , viewforHeaderInSection : ViewForHeaderInSection?) {
        
        self.tableView = tableView
        self.items = items
        self.cellIdentifier = cellIdentifier
        self.configureCellBlock = configureCellBlock
        self.aRowSelectedListener = aRowSelectedListener
        self.willDisplayCell = willDisplayCell
        self.viewforHeaderInSection = viewforHeaderInSection
        
        
       // tableView?.register(UINib(nibName: "AdsNewTVCell", bundle: nil), forCellReuseIdentifier: "AdsNewTVCell")
//        tableView?.register(UINib.init(nibName: "TeamOfTheWeekMonthCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.teamOfTheMonthWeek.rawValue)
        
    }
    
    override init() {
        super.init()
    }
}

extension TableViewDataSource : UITableViewDelegate , UITableViewDataSource, UIScrollViewDelegate{
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row]{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if let block = self.aRowSelectedListener, case let cell as Any = tableView.cellForRow(at: indexPath){
            block(indexPath , cell)
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.items?.count ?? 0
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 300
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return cellHeight
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let block = viewforHeaderInSection else { return nil }
        return block(section)
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        guard let block = willDisplayCell, indexPath.row < ^items?.count else { return }
        return block(indexPath, cell, items?[indexPath.row])
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return headerHeight ?? 0.0
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        guard let block = viewforHeaderInSection else { return nil }
        return block(section)
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return footerHeight ?? 0.0
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        scrollViewDidScroll?(scrollView)
        
    }
}

class TableViewDataSourceDiscover: TableViewDataSource {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row]{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
}

class TableViewDataSourceDiscoverPlayer: FeedsTableDataSource {
    
    var shouldShowTopPlayers = false
    
    override init(items: Array<Any>?, tableView: UITableView?, cellIdentifier: String?, configureCellBlock: ListCellConfigureBlock?, aRowSelectedListener: DidSelectedRow?, willDisplayCell: WillDisplayCell?,didEndDisplayCell:DidEndDisplayingCell? , viewforHeaderInSection : ViewForHeaderInSection?) {
        
        super.init(items: items, tableView: tableView, cellIdentifier: cellIdentifier, configureCellBlock: configureCellBlock, aRowSelectedListener: aRowSelectedListener, willDisplayCell: willDisplayCell,didEndDisplayCell: didEndDisplayCell , viewforHeaderInSection : viewforHeaderInSection)
        
        
        tableView?.register(UINib.init(nibName: CellIdentifiers.FieldsAdsCell.rawValue, bundle: nil), forCellReuseIdentifier: CellIdentifiers.FieldsAdsCell.rawValue)
        
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.row != 0 {
            if self.items?.count ?? 0 > indexPath.row - 1{
                if let model :PlayerData  = self.items?[indexPath.row - 1] as? PlayerData{
                    if model.advertisement != nil{
                        cellIdentifier = CellIdentifiers.FieldsAdsCell.rawValue
                    }else{
                        cellIdentifier = CellIdentifiers.PlayerListTableViewCell.rawValue
                    }
                }else{
                    cellIdentifier = CellIdentifiers.PlayerListTableViewCell.rawValue
                }
            }
            
            
        }
        var identifier = ^cellIdentifier
        
        identifier = (indexPath.row == 0 && shouldShowTopPlayers) ? CellIdentifiers.TopPlayersCell.rawValue : identifier
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        var index = shouldShowTopPlayers ? (indexPath.row - 1) : indexPath.row
        index = (index < 0) ? 0 : index
        
        var item: Any?
        if ^self.items?.count > index {
            item = self.items?[index]
        }
        print((item as? PlayerData)?.advertisement?._id)
        if let block = self.configureCellBlock  {
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
           return 300
       }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return shouldShowTopPlayers ? (^self.items?.count + 1) : ^self.items?.count
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.row != 0{
            if items?.count ?? 0 > indexPath.row - 1{
                if let block = self.willDisplayCell, let item: Any = self.items?[indexPath.row - 1] {
                    block(indexPath, cell, item)
                }
            }
            
        }
        
    }
    
    override func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.row != 0{
            if items?.count ?? 0 > indexPath.row - 1 {
                if let block = self.didEndDisplayCell,let item:Any = self.items?[indexPath.row - 1]{
                              block(indexPath,cell,item)
                          }
            }
          
        }
        
    }
}

class TableViewDataSourceComment: TableViewDataSource {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard var identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        let item: CommentList? = self.items?[indexPath.row] as? CommentList
        
        identifier = (item?.replies?.isEmpty ?? true) ? CellIdentifiers.CommentsTableViewCell.rawValue : identifier
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        if let block = self.configureCellBlock , let item = item {
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        let item: CommentList? = self.items?[indexPath.row] as? CommentList
        
        return (item?.replies?.isEmpty ?? true) ? 90 : 300
    }
}

class TableViewDataSourceCommentReply: TableViewDataSource {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard var identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        identifier = (indexPath.row == 0) ? CellIdentifiers.CommentsTableViewCell.rawValue : identifier
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row]{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
}

class TableViewDataSourceRating: TableViewDataSource {
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 56.0
    }
    
    
}
