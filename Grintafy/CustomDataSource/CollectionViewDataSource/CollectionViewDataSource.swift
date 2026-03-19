//
//  CollectionViewDataSource.swift
//  SafeCity
//
//  Created by Aseem 13 on 29/10/15.
//  Copyright © 2015 Taran. All rights reserved.
//


import UIKit

typealias ScrollViewScrolled = (UIScrollView) -> ()
typealias ScrollViewEndDragging = (UIScrollView, Bool) -> ()
typealias WillDisplay = (_ indexPath : IndexPath) -> ()
typealias NewWillDisplay = (_ indexPath : IndexPath, _ cell : Any , _ item : Any?) -> ()
typealias DidDisplay = (_ indexPath: IndexPath) -> ()
typealias CollectionReusableHeaderView = (_ section: Int, _ header: UICollectionReusableView) -> ()
typealias CollectionReusableFooterView = (_ section: Int, _ header: UICollectionReusableView) -> ()
typealias SizeForItem = (_ indexPath:IndexPath)->(CGSize)

class CollectionViewDataSource: NSObject  {
    
    var items : Array<Any>?
    
    var cellHeight : CGFloat = 0.0
    var cellWidth  : CGFloat = 0.0
    
    var cellIdentifier   : String?
    var headerIdentifier : String?
    var footerIdentifier : String?
    var collectionView   : UICollectionView?
    var headerSize: CGSize!
    var footerSize: CGSize!

    var scrollViewListener   : ScrollViewScrolled?
    var configureCellBlock   : ListCellConfigureBlock?
    var aRowSelectedListener : DidSelectedRow?
    var willDisplay          : WillDisplay?
    var didDisplay :DidDisplay?
    var scrollViewBeginDraggingListener   : ScrollViewScrolled?
    var scrollViewEndDraggingListener   : ScrollViewEndDragging?
    var scrollViewEndDeceleratingListener   : ScrollViewScrolled?
    var reusableHeaderView: CollectionReusableHeaderView?
    var reusableFooterView: CollectionReusableFooterView?
    var sizeForItemAt:SizeForItem?
    
    init (items : Array<Any>?  , collectionView : UICollectionView? ,
          cellIdentifier : String? , headerIdentifier : String? = nil,
          cellHeight : CGFloat , cellWidth : CGFloat ,
          configureCellBlock : ListCellConfigureBlock? ,
          aRowSelectedListener :   DidSelectedRow? = nil,
          willDisplayCell : WillDisplay? = nil,didDisplay:DidDisplay? = nil,
          scrollViewDelegate : ScrollViewScrolled? = nil,
          footerIdentifier: String? = nil, headerSize: CGSize = .zero,
          footerSize: CGSize = .zero)  {
        
        self.collectionView = collectionView
        self.items = items
        self.cellIdentifier = cellIdentifier
        self.headerIdentifier = headerIdentifier
        self.footerIdentifier = footerIdentifier
        self.cellWidth  = cellWidth
        self.cellHeight = cellHeight
        self.headerSize = headerSize
        self.footerSize = footerSize
        
        self.configureCellBlock     = configureCellBlock
        self.aRowSelectedListener   = aRowSelectedListener
        self.willDisplay            = willDisplayCell
        self.scrollViewListener     = scrollViewDelegate
        self.didDisplay = didDisplay
        
    }
    
    override init() {
        super.init()
    }
    
}

extension CollectionViewDataSource : UICollectionViewDelegate , UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let identifier = cellIdentifier else{
            fatalError("Cell identifier not provided")
        }
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier ,
                                                                         for: indexPath) as UICollectionViewCell
        if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.item]{
            
            block(cell , item , indexPath)
        }
        return cell
    }
   
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.items?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if let block = self.aRowSelectedListener, let item: Any = self.items?[(indexPath).row]{
            block(indexPath ,item)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
//        if let block = self.willDisplay , let item: Any = self.items?[indexPath.item]{
//                   block(indexPath,cell,item)
//               }
        if let block = self.willDisplay{
            block(indexPath)
        }

    }
    
    func collectionView(_ collectionView: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if let block = didDisplay{
            block(indexPath)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        if let id = headerIdentifier, kind == UICollectionView.elementKindSectionHeader {
            let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: id, for: indexPath)
            if let header = reusableHeaderView {
                header(indexPath.section, headerView)
            }
            return headerView
        }
        else if let id = footerIdentifier, kind == UICollectionView.elementKindSectionFooter {
            let footerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: id, for: indexPath)
            if let header = reusableFooterView {
                header(indexPath.section, footerView)
            }
            return footerView
        }
        return UICollectionReusableView()
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        if let block = self.scrollViewListener {
            block(scrollView)
        }
        
//        debugPrint(scrollView.contentOffset.x)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        if let block = self.scrollViewBeginDraggingListener {
            block(scrollView)
        }
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if let block = self.scrollViewEndDraggingListener {
            block(scrollView, decelerate)
        }
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if let block = self.scrollViewEndDeceleratingListener {
            block(scrollView)
        }
    }
}

extension CollectionViewDataSource : UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {

        if let block = sizeForItemAt{
            return block(indexPath)
        }
        
        return CGSize(width: cellWidth, height: cellHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForFooterInSection section: Int) -> CGSize {
        return footerSize
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return headerSize
    }
}

class CollectionViewDataSourceDiscover: CollectionViewDataSource {
    
    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let item: Any = self.items?[indexPath.item] else {
            fatalError("item not found")
        }
        
        guard var identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        if item is DiscoverPlaceholderItem {
            identifier = CellIdentifiers.discoverPlaceholderCell.rawValue
        }
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier ,
                                                      for: indexPath) as UICollectionViewCell
        if let block = self.configureCellBlock {
            
            block(cell , item , indexPath)
        }
        
        return cell
    }
}

class CollectionViewDataSourceDiscoverActiveGames: CollectionViewDataSource {
    
    var showFullList = false
    
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return (self.items?.count ?? 1)-1
        return showFullList ? ^self.items?.count : (self.items?.count ?? 1)-1
    }

}

class CollectionViewDataSourceProfileVideoTab: CollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets.zero
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }

    override func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let yourWidth = collectionView.bounds.width/3.0
        let yourHeight = yourWidth

        return CGSize(width: yourWidth, height: yourHeight)
    }

}

class CollectionViewDataSourceLiveGames:CollectionViewDataSource{
    
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ^items?.count
    }
    
    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let item: Any = self.items?[indexPath.item] else {
            fatalError("item not found")
        }
        
        guard var identifier = cellIdentifier else {
            fatalError("Cell identifier not provided")
        }
        
        if ^(item as? String) == "Explore" {
            identifier = "FeedExploreFooterView"
        }
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier ,
                                                      for: indexPath) as UICollectionViewCell
        if let block = self.configureCellBlock {
            
            block(cell , item , indexPath)
        }
        
        return cell
    }
    
}
