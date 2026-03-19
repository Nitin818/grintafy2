//
//  DisoverSimpleCollectionTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 05/07/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import FirebaseAnalytics

class DisoverSimpleCollectionTableViewCell: UITableViewCell {

    @IBOutlet weak var btnRightArrow: UIButton!
    @IBOutlet weak var btnLeftArrow: UIButton!
    @IBOutlet weak var bottomConstraintCollectionView: NSLayoutConstraint!
    var collectionViewDataSource:CollectionViewDataSource?
    @IBOutlet var collectionView:UICollectionView!
    var isShowArrows = false
    var sectionData:DiscoverSectionData?{
        didSet{
            
            switch (^sectionData?.type){
//
//            case "challenges":
//
//                isShowArrows = ^sectionData?.challenges?.count > 3
//                configureChallengeCollectionView(items: (L102Language.isRTL ? sectionData?.challenges : sectionData?.challenges) ?? [])
                
            case "challengesV2":
                isShowArrows = ^sectionData?.challenges?.count > 3
                configureThreeChallengeCollectionView(items: (L102Language.isRTL ? sectionData?.challenges : sectionData?.challenges) ?? [])
                
                break
                
            default:
                break
                
            }
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnLeftArrow.transform = CGAffineTransform(rotationAngle: L102Language.isRTL ? (-CGFloat.pi / 2) : (CGFloat.pi / 2))
        btnRightArrow.transform = CGAffineTransform(rotationAngle: L102Language.isRTL ? (CGFloat.pi / 2) : (-CGFloat.pi / 2))
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureThreeChallengeCollectionView(items:[Any]){
        
        
        let (grintaDorItem,cellWidth,dynamicHeight) = getHeightOfThreeChallenges(items: items)
             
        if isShowArrows{
            
            self.btnRightArrow.isHidden = false
            self.btnLeftArrow.isHidden = true
            
        }else{
            
            self.btnLeftArrow.isHidden = true
            self.btnRightArrow.isHidden = true
            
        }
        
        //todo before go live
//        var items = [items.first]
        
        let identifier = DiscoverChallengeCollectionViewCell.className
        collectionView.registerNibCollectionCell(nibName: identifier)

        collectionView.clipsToBounds = false
        contentView.clipsToBounds = false

        collectionViewDataSource = CollectionViewDataSource(items: items, collectionView: collectionView, cellIdentifier: identifier, cellHeight: dynamicHeight, cellWidth: cellWidth, configureCellBlock: { cell, item, indexpath in
            
            (cell as? DiscoverChallengeCollectionViewCell)?.isSmallCard = items.count > 2
            (cell as? DiscoverChallengeCollectionViewCell)?.sectionThreeCardData = item as? Challenge
            
            let otherCardsRatio:CGFloat = (^(item as? Challenge)?.backgroundHeight)/(^(item as? Challenge)?.backgroundWidth)  //551/814//552/1656
            let otherCardsDynamicHeight = cellWidth * otherCardsRatio
            
            (cell as? DiscoverChallengeCollectionViewCell)?.heightConstraintView.constant = otherCardsDynamicHeight
        })
        
        collectionViewDataSource?.scrollViewListener = { [weak self] (scrollView) in

            guard let self = self else { return }
                        
            if self.isShowArrows{
                debugPrint("offset =",scrollView.contentOffset.x)
                
                if (L102Language.isRTL){
                    
                    self.btnLeftArrow.isHidden = scrollView.contentOffset.x >= (scrollView.contentSize.width - (scrollView.bounds.width)) - (cellWidth + 16)
                    self.btnRightArrow.isHidden = scrollView.contentOffset.x <= (cellWidth + 16)
                    
                }else{
                    
                    self.btnLeftArrow.isHidden = scrollView.contentOffset.x <= (cellWidth + 16)
                    self.btnRightArrow.isHidden = scrollView.contentOffset.x >= (scrollView.contentSize.width - (scrollView.bounds.width)) - (cellWidth + 16)
                }
                
            }else{
                self.btnLeftArrow.isHidden = true
                self.btnRightArrow.isHidden = true
            }
            
        }
  
        collectionView.delegate  = collectionViewDataSource
        collectionView.dataSource  = collectionViewDataSource
        collectionView.reloadData()
    }
    
    /*
    func configureChallengeCollectionView(items:[Any]){
        
      
        let (grintaDorItem,cellWidth,dynamicHeight) = getHeightOfChallenges(items: items)
             
        if isShowArrows{
            
            self.btnRightArrow.isHidden = false
            self.btnLeftArrow.isHidden = true
            
        }else{
            
            self.btnLeftArrow.isHidden = true
            self.btnRightArrow.isHidden = true
            
        }
        
        //todo before go live
//        var items = [items.first]
        
        let identifier = items.count > 2 ? DiscoverChallengeCollectionViewCell.className : "DiscoverChallengeCollectionViewCell2"
        
        if (items.count > 2){
            
            collectionView.registerNibCollectionCell(nibName: identifier)
            
        }else{
            
            collectionView.registerNibCollectionCell(nibName: identifier)
            
        }
        collectionView.clipsToBounds = false
        contentView.clipsToBounds = false

        collectionViewDataSource = CollectionViewDataSource(items: items, collectionView: collectionView, cellIdentifier: identifier, cellHeight: grintaDorItem == nil ? 96 : dynamicHeight, cellWidth: cellWidth, configureCellBlock: { cell, item, indexpath in
            
            
            (cell as? DiscoverChallengeCollectionViewCell)?.isSmallCard = items.count > 2
            (cell as? DiscoverChallengeCollectionViewCell)?.sectionData = item as? Challenge
            
            let otherCardsRatio:CGFloat = (^(item as? Challenge)?.backgroundHeight)/(^(item as? Challenge)?.backgroundWidth)  //551/814//552/1656
            let otherCardsDynamicHeight = cellWidth * otherCardsRatio
            
            (cell as? DiscoverChallengeCollectionViewCell)?.heightConstraintView.constant = grintaDorItem == nil ? 96 : (^(item as? Challenge)?.type == "grintafy" ? dynamicHeight : otherCardsDynamicHeight)
        })
        
        collectionViewDataSource?.scrollViewListener = { [weak self] (scrollView) in

            guard let self = self else { return }
                        
            if self.isShowArrows{
                debugPrint("offset =",scrollView.contentOffset.x)
                
                if (L102Language.isRTL){
                    
                    self.btnLeftArrow.isHidden = scrollView.contentOffset.x >= (scrollView.contentSize.width - (scrollView.bounds.width)) - (cellWidth + 16)
                    self.btnRightArrow.isHidden = scrollView.contentOffset.x <= (cellWidth + 16)
                    
                }else{
                    
                    self.btnLeftArrow.isHidden = scrollView.contentOffset.x <= (cellWidth + 16)
                    self.btnRightArrow.isHidden = scrollView.contentOffset.x >= (scrollView.contentSize.width - (scrollView.bounds.width)) - (cellWidth + 16)
                }
                
            }else{
                self.btnLeftArrow.isHidden = true
                self.btnRightArrow.isHidden = true
            }
            
        }
  
        collectionView.delegate  = collectionViewDataSource
        collectionView.dataSource  = collectionViewDataSource
        collectionView.reloadData()
    }
    */
    
    @IBAction func didTapRightArrow(_ sender: Any) {
        
        if L102Language.isRTL{
            self.collectionView.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
        }else{
            self.collectionView.setContentOffset(CGPoint(x: (collectionView.contentSize.width - (collectionView.bounds.width)), y: 0), animated: true)
        }
    }
    
    @IBAction func didTapLeftArrow(_ sender: Any) {
        
        if L102Language.isRTL{
            self.collectionView.setContentOffset(CGPoint(x: (collectionView.contentSize.width - (collectionView.bounds.width)), y: 0), animated: true)
        }else{
            self.collectionView.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
        }

    }
}
