//
//  MarketPlaceCollectionTableViewCell.swift
//  Grintafy
//
//  Created by admin on 29/08/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class MarketPlaceCollectionTableViewCell: UITableViewCell {

    @IBOutlet var collectionView:UICollectionView!
    var collectionViewDataSource:CollectionViewDataSource?

    var cellData:TableCellLayoutModel? = nil{
        didSet{
            
            guard let data = (cellData?.cellData as? MarketPlaceSummerCampList),let camps = data.camps else {
                return
            }
            
            configureChallengeCollectionView(items: camps)
        }
    }
    
    var myCampCellData:TableCellLayoutModel? = nil{
        didSet{
            
            guard let data = (myCampCellData?.cellData as? MarketPlaceMyCampList),let camps = data.data else {
                return
            }
            
            self.currentSelectedSegment = ENUM_MARKET_PLACE_SEGMENT_TYPE(rawValue: ^data.type) ?? .upcoming
            
            configureChallengeCollectionView(items: camps)
            
        }
    }
    
    var currentSelectedSegment:ENUM_MARKET_PLACE_SEGMENT_TYPE = .open

    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureChallengeCollectionView(items:[Any]){
 
        let identifier = SummerCampCollectionViewCell.className
        
        collectionView.registerNibCollectionCell(nibName: identifier)
        

        collectionViewDataSource = CollectionViewDataSource(items: items, collectionView: collectionView, cellIdentifier: identifier, cellHeight:216, cellWidth: Screen.WIDTH - 80, configureCellBlock: { cell, item, indexpath in
            
            let c = cell as? SummerCampCollectionViewCell
            
            c?.configureCell(data: item)
            
            if (self.currentSelectedSegment == .past || self.currentSelectedSegment == .completed) {
                
                c?.imageViewCover.alpha = AppMode.isDarkMode ? 0.2 : 0.5
                
            }else{
                
                c?.imageViewCover.alpha = 1.0
                
            }
           
        })

        collectionViewDataSource?.aRowSelectedListener = { (indexpath,item) in
            
            let vc = StoryboardScene.MarketPlace.summerCampParentDetailViewController.instantiate()
            vc.campId = (items[indexpath.row] as? CampData)?._id
            ez.topMostVC?.pushVC(vc)
            
        }
        
        collectionView.delegate  = collectionViewDataSource
        collectionView.dataSource  = collectionViewDataSource
        collectionView.reloadData()
    }

}
