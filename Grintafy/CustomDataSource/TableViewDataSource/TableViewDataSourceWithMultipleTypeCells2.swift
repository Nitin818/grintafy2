
//  TableViewDataSourceWithMultipleTypeCells.swift
//  Knowmoto

//  Created by Dhan Guru Nanak on 8/15/19.
//  Copyright © 2019 Codebbewlabs. All rights reserved.

import Foundation
import UIKit

enum ENUM_TABLE_HEADER_NAMES:String{
    case productFor = "Select what do you want to do with your product?"
    case basicDetail = "Mention Category and other basic details"
    case attributes = "Mention attributes of the product"
    case shippingDetail = "About Product & Shipping Details"
    case buyerPremium = "Included in Buyer Premium"
    case biddingDetail = "Set Biidding Details"
    case variantDetail = "Add details for variations"
}

struct TableCellLayoutModel{
    
    var identifier:String? // for all cells same type in one section
    var cellHeight:CGFloat?
    var cellHeaderheight:CGFloat? = 56.0
    var arrayItemLayouts:[TableCellLayoutModel]?
    var arrayItemData:Array<Any>?
    var collectionCellItems:Array<Any>?
    var headerName:ENUM_TABLE_HEADER_NAMES?
    var headerNameString:String?
    var headerIcon:UIImage?
    var headerData:Any?
    var cellData:Any?
    var type:String?
    var headerTitle:String?
    
    init(){
        
    }
    
    
    /// to initialization section modal data
    /// - Parameter arrayItems: array of cells in sections
    /// - Parameter headerName: section header name as ENUM
    init(arrayItems:[TableCellLayoutModel],headerName:ENUM_TABLE_HEADER_NAMES) {
        self.headerName = headerName
        self.arrayItemLayouts = arrayItems
        
    }
   
    /// to initialization section modal data
    /// - Parameter arrayItems: array of cells in sections
    /// - Parameter headerName: section header name as String
    init(arrayItems:[TableCellLayoutModel],headerData:Any?) {
        self.headerData = headerData
        self.arrayItemLayouts = arrayItems
        
    }
    
    /// to initialization section modal data
    /// - Parameter arrayItems: array of cells in sections
    /// - Parameter headerName: section header name as String
    init(arrayItems:[TableCellLayoutModel],headerName:String = "") {
        self.headerNameString = headerName
        self.arrayItemLayouts = arrayItems
        
    }
   
    
    /// to initalization cell modal data
    /// - Parameter identifier: cell identifier
    /// - Parameter cellHeight: cell height
    /// - Parameter arrayItemsData: api data
    init(identifier:String?,cellHeight:CGFloat?,arrayItemsData:Array<Any>) {
        self.identifier = identifier
        self.cellHeight = cellHeight
        self.arrayItemData = arrayItemsData
    }
    
    /// to initalization cell modal data
    /// - Parameter identifier: cell identifier
    /// - Parameter cellHeight: cell height
    /// - Parameter arrayItemsData: api data
    init(identifier:String?,cellHeight:CGFloat?,cellData:Any?) {
        self.identifier = identifier
        self.cellHeight = cellHeight
        self.cellData = cellData
    }
    
    init(identifier:String?,cellHeight:CGFloat?,cellHeaderheight:CGFloat? = 56.0,arrayItems:[TableCellLayoutModel],headerName:ENUM_TABLE_HEADER_NAMES?,collectionCellItems:Array<Any>? = nil,headerIcon:UIImage? = nil) {
        
        self.identifier = identifier
        self.cellHeight = cellHeight
        self.cellHeaderheight = cellHeaderheight
        self.arrayItemLayouts = arrayItems
        self.headerName = headerName
        self.collectionCellItems = collectionCellItems
        self.headerIcon = headerIcon
        
    }
    
}


class TableViewDataSourceWithMultipleTypeCells2:TableViewDataSourceWithHeader{
    
    var dataItems:[TableCellLayoutModel]?
    
    init (arrayItemsLayoutModel:[TableCellLayoutModel]?,tableView: UITableView?,headerHeight:CGFloat?,configureCellBlock: ListCellConfigureBlock?,viewForHeader:ViewForHeaderInSection?,viewForFooter:ViewForHeaderInSection?, aRowSelectedListener: DidSelectedRow?){
        
        self.dataItems = arrayItemsLayoutModel
        
        super.init(items: nil, tableView: tableView, cellIdentifier: nil, cellHeight: nil, headerHeight: headerHeight, configureCellBlock: configureCellBlock, viewForHeader: viewForHeader, viewForFooter: viewForFooter, aRowSelectedListener: aRowSelectedListener, willDisplayCell: nil)
    }
    
    required override init(items: Array<Any>?, tableView: UITableView?, cellIdentifier: String?, cellHeight: CGFloat?, headerHeight: CGFloat?, configureCellBlock: ListCellConfigureBlock?, viewForHeader: ViewForHeaderInSection?, viewForFooter: ViewForHeaderInSection?, aRowSelectedListener: DidSelectedRow?, willDisplayCell: WillDisplayCell?) {
        fatalError("init(items:tableView:cellIdentifier:cellHeight:headerHeight:configureCellBlock:viewForHeader:viewForFooter:aRowSelectedListener:willDisplayCell:) has not been implemented")
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return dataItems?.count ?? 0
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if /dataItems?.isEmpty{
            return 0
        }else{
            
            return (dataItems?[section].arrayItemLayouts)?.count ?? 0
        }
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier = dataItems?[indexPath.section].arrayItemLayouts?[indexPath.row].identifier else {
            fatalError("Cell identifier not provided")
        }
        
        let cell:UITableViewCell = tableView.dequeueReusableCell(withIdentifier:identifier, for: indexPath)
        cell.selectionStyle = .none
        
        if let block = configureCellBlock , let item:Any = (dataItems?[indexPath.section].arrayItemLayouts){
            block(cell, item, indexPath)
        }
        
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if let block = self.aRowSelectedListener, case let cell as Any = tableView.cellForRow(at: indexPath){
            block(indexPath , cell)
        }
        
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return dataItems?[indexPath.section].arrayItemLayouts?[indexPath.row].cellHeight ?? 1.0
        
    }
    
     func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
         if let block = self.didEndDisplayCell{
             block(cell, indexPath)
         }
        
    }
    
    override func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        if let block = self.willDisplayCell{
            block(indexPath, cell, nil)
        }
        
    }
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100.0
    }
  
}
