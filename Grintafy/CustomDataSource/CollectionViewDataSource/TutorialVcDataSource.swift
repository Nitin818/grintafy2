//
//  TutorialVcDataSource.swift
//  Grintafy
//
//  Created by Aseem 14 on 23/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class TutorialVcDataSource: CollectionViewDataSource {
    
     init(items: Array<Any>?, collectionView: UICollectionView?, cellIdentifier: String?, headerIdentifier: String?, cellHeight: CGFloat, cellWidth: CGFloat, configureCellBlock: ListCellConfigureBlock? , scrollViewDelegate: ScrollViewScrolled?) {
        
        super.init(items: items, collectionView: collectionView, cellIdentifier: cellIdentifier, headerIdentifier: headerIdentifier, cellHeight: cellHeight, cellWidth: cellWidth, configureCellBlock: configureCellBlock, aRowSelectedListener: nil, willDisplayCell: nil, scrollViewDelegate: scrollViewDelegate)
    }
}


