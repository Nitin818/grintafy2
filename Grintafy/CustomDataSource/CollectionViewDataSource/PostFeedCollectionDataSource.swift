//
//  PostFeedCollectionDataSource.swift
//  Grintafy
//
//  Created by Aseem 14 on 29/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class PostFeedCollectionDataSource : NSObject {
    
    var items : Array<Any>?
    
    var cellHeight : CGFloat = 0.0
    var cellWidth  : CGFloat = 0.0
    
    var cellIdentifier   : String?
    var headerIdentifier : String?
    var collectionView   : UICollectionView?
    
    var scrollViewListener   : ScrollViewScrolled?
    var configureCellBlock   : ListCellConfigureBlock?
    var aRowSelectedListener : DidSelectedRow?
    var willDisplay          : WillDisplay?
    
    init (items : Array<Any>?  , collectionView : UICollectionView? , cellIdentifier : String? , headerIdentifier : String? , cellHeight : CGFloat , cellWidth : CGFloat , configureCellBlock : ListCellConfigureBlock? , aRowSelectedListener :   DidSelectedRow? , willDisplayCell : WillDisplay? , scrollViewDelegate : ScrollViewScrolled?)  {
        
        self.collectionView = collectionView
        self.items = items
        self.cellIdentifier = cellIdentifier
        self.headerIdentifier = headerIdentifier
        self.cellWidth  = cellWidth
        self.cellHeight = cellHeight
        
        self.configureCellBlock     = configureCellBlock
        self.aRowSelectedListener   = aRowSelectedListener
        self.willDisplay            = willDisplayCell
        self.scrollViewListener     = scrollViewDelegate
    }
    
    override init() {
        super.init()
    }
    
}


extension PostFeedCollectionDataSource : UICollectionViewDelegate , UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let identifier = cellIdentifier else{
            fatalError("Cell identifier not provided")
        }
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier ,
                                                      for: indexPath) as UICollectionViewCell
        if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row]{
            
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
        
        if let block = willDisplay {
            block(indexPath)
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        if let block = self.scrollViewListener {
            block(scrollView)
        }
    }
    
}

extension PostFeedCollectionDataSource : CollectionViewWaterfallLayoutDelegate {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAtIndexPath indexPath: IndexPath) -> CGSize {
        
//        switch indexPath.row {
//            
//        case 0:
//            if self.items?.count == 1 {
        
        let height = (Screen.WIDTH - 10 ) / 3
        
        return CGSize(width: cellWidth , height: cellHeight)

//                return CGSize(width: (Screen.WIDTH )/2  , height: (Screen.WIDTH - 16 ) / 1.6)
        
//            } else {
//            
//                return CGSize(width: collectionView.frame.width / 2 , height: collectionView.frame.width / 1.5 )
//            }
//        
//        case 1:
//            return CGSize(width: collectionView.frame.width / 2 , height: collectionView.frame.width / 2 )
//            
//        case 2:
//            
//            if self.items?.count == 3 {
//                
//                return CGSize(width: collectionView.frame.width  , height: collectionView.frame.height)
//                
//            } else {
//                
//                return CGSize(width: collectionView.frame.width / 2 , height: collectionView.frame.width / 2 )
//            }
//            
//            
//        case 3:
//            return CGSize(width: collectionView.frame.width / 2 , height: collectionView.frame.width / 2 )
//
//        default:
//            break
//        }
        
//        return CGSize(width: collectionView.frame.width / 2 , height: collectionView.frame.width / 2 )

    }
}


