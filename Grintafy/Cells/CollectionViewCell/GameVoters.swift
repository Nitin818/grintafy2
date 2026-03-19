//
//  GameVoters.swift
//  Grintafy
//
//  Created by Apple on 09/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class GameVoters: UICollectionViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView?
    @IBOutlet weak var topSpaceCollection: NSLayoutConstraint!
    @IBOutlet weak var bottomSpaceCollection: NSLayoutConstraint!
    
    var playersData: GameForVoters? {
        didSet {
            configureDataSource()
        }
    }
    
    var widthCollection:CGFloat = 0.0
    
    var customDataSource: CollectionViewDataSource? {
        didSet {
            collectionView?.dataSource = customDataSource
            collectionView?.delegate = customDataSource
        }
    }
    
    
    //    func configureDataSource() {
    //        let width = CGFloat(ez.screenWidth - (32 + 24 + 16)) // ((leading/trailing of view) + (leading/trailing of collection) + spaces between 3 cells, 8 each)
    //        let height = CGFloat(8 + 80 + 60 + 32)  // Top & Bottom Space + image height + (name Label + rating height) + sum of spacing among the elements (Stack)
    //        let players = playersData?.players ?? []
    //        let size = CGSize(width: width, height: 160.0)
    //
    //        collectionView?.registerNibs(nibNames: [.ManOfMatchCollectionViewCell])
    //        collectionView?.registerHeaderReusableNibs(nibNames: [.VoteForGameHeaderView])
    //        customDataSource = CollectionViewDataSource.init(items: players, collectionView: collectionView, cellIdentifier: CellIdentifiers.ManOfMatchCollectionViewCell.rawValue, cellHeight: height, cellWidth: width/3, configureCellBlock: { (cell, item, indexPath) in
    //
    //        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
    //
    //                         self?.actionOnTouch(players[indexPath.row].playerId)
    //
    //                    }
    //        )
    //    }
    
    
    func configureDataSource() {
        
        
//        if ez.screenWidth < 380.0{
//            topSpaceCollection.constant = 120.0
//            bottomSpaceCollection.constant = 120.0
//        }
//        else{
//            topSpaceCollection.constant = 30.0
//            bottomSpaceCollection.constant = 30.0
//        }
        
//        collectionView?.frame = self.contentView.frame
        
        
        let width = CGFloat(collectionView?.frame.size.width ?? 0.0)
        
        let height = CGFloat(24 + 50 + 60 + 32)  // Top & Bottom Space + image height + (name Label + rating height) + sum of spacing among the elements (Stack)
        let players = playersData?.players ?? []
        let size = CGSize(width: width, height: 256)
        
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 5
        layout.minimumLineSpacing = 0
        
        layout.headerReferenceSize = CGSize(width: 0, height: 44)
        layout.sectionInset = UIEdgeInsets(top: 8, left: 0, bottom: 92, right: 0)
        collectionView?.collectionViewLayout = layout
        
        collectionView?.registerNibs(nibNames: [.ManOfMatchCollectionViewCell])
        collectionView?.registerHeaderReusableNibs(nibNames: [.VoteForGameHeaderView])
        customDataSource = CollectionViewDataSource(items: players,
                                                    collectionView: collectionView,
                                                    cellIdentifier: CellIdentifiers.ManOfMatchCollectionViewCell.rawValue,
                                                    headerIdentifier: CellIdentifiers.VoteForGameHeaderView.rawValue,
                                                    cellHeight: height + 16, cellWidth: width/3 - 20  , configureCellBlock: { (cell, item, indexPath) in
                                                        
                                                        guard let index = indexPath else { return }
                                                        (cell as? ManOfMatchCollectionViewCell)?.playerData = players[index.row].playerId
//                                                        (cell as? ManOfMatchCollectionViewCell)?.viewSelectionIndicator?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                                                        
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            self?.actionOnTouch(players[indexPath.row].playerId)
            
            }, willDisplayCell: nil, scrollViewDelegate: nil, footerIdentifier: nil, headerSize: size, footerSize: .zero)
        
        customDataSource?.reusableHeaderView = {(_, headerView) in
            
            (headerView as? VoteForGameHeaderView)?.playersData = self.playersData
            
        }
        
        customDataSource?.headerSize = CGSize(width: ^self.collectionView?.frame.size.width, height: 172)
        
        
    }
    
    func actionOnTouch(_ model: ManOfMatchListingData?) {
        
        
        if model?._id?.isMe == true { return } //=> You can't vote yourself

        if let indexPath = playersData?.players?.firstIndex(where: {$0.playerId?.isSelect == true}){
            
            playersData?.players?.forEach({$0.playerId?.isSelect = false})

            (collectionView?.cellForItem(at: IndexPath.init(item: indexPath, section: 0)) as? ManOfMatchCollectionViewCell)?.playerData = playersData?.players?[indexPath].playerId
            
            collectionView?.reloadItems(at: [IndexPath.init(item: indexPath, section: 0)])

        }
        

        if let indexPath = playersData?.players?.firstIndex(where: {$0.playerId?._id == model?._id}){
            model?.isSelect = true;
            (collectionView?.cellForItem(at: IndexPath.init(item: indexPath, section: 0)) as? ManOfMatchCollectionViewCell)?.playerData = model
            collectionView?.reloadItems(at: [IndexPath.init(item: indexPath, section: 0)])
        }
        
//        playersData?.players?.forEach({$0.playerId?.isSelect = false})
//        model?.isSelect = true
//        collectionView?.reloadData()
    }
}

