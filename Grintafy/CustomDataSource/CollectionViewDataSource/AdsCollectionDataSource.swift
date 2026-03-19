//
//  AdsCollectionDataSource.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 25/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation
typealias NewDidEndDisplay = (_ cell : Any , _ indexPath : IndexPath?) -> ()

class AdsCollectionDataSource: NSObject  {
    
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
    var willDisplay          : NewWillDisplay?
    var didDisplay :NewDidEndDisplay?
    var scrollViewBeginDraggingListener   : ScrollViewScrolled?
    var scrollViewEndDraggingListener   : ScrollViewEndDragging?
    var scrollViewEndDeceleratingListener   : ScrollViewScrolled?
    var reusableHeaderView: CollectionReusableHeaderView?
    var reusableFooterView: CollectionReusableFooterView?
    
    
    init (items : Array<Any>?  , collectionView : UICollectionView? ,
          cellIdentifier : String? , headerIdentifier : String? = nil,
          cellHeight : CGFloat , cellWidth : CGFloat ,
          configureCellBlock : ListCellConfigureBlock? ,
          aRowSelectedListener :   DidSelectedRow? = nil,
          willDisplayCell : NewWillDisplay? = nil,didDisplay:NewDidEndDisplay? = nil,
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

extension AdsCollectionDataSource : UICollectionViewDelegate , UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.cellWidth, height: self.cellHeight)
//        let yourWidth = collectionView.bounds.width
//        let yourHeight = collectionView.bounds.height

//        return CGSize(width: yourWidth, height: yourHeight)

    }
    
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
        if let block = self.willDisplay , let item: Any = self.items?[indexPath.item]{
                block(indexPath,cell,item)
            }
    }
    
    func collectionView(_ collectionView: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if let block = didDisplay{
            block(cell,indexPath)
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
        
        var visibleRect = CGRect()

        visibleRect.origin = collectionView?.contentOffset ?? .zero
        visibleRect.size = collectionView?.bounds.size ?? .zero

        let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)

        guard let indexPath = collectionView?.indexPathForItem(at: visiblePoint) else { return }

        print(indexPath)
        
        if let block = self.scrollViewEndDeceleratingListener {
            block(scrollView)
        }
        
    }
}
