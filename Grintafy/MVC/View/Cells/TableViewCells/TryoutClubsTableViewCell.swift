//
//  TryoutClubsTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 03/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class TryoutClubsTableViewCell: UITableViewCell {

    @IBOutlet weak var lblClubName: LabelRadioTitle!
    @IBOutlet weak var imageViewClub: GrintafyPlayerCardImageView2!
    @IBOutlet weak var btnViewAll: UIButton!
    @IBOutlet weak var collectionView: UICollectionView!
    var collectionDataSourcePast: CollectionViewDataSource?

    var isFromFDL = false
    var itemData:TryoutClubs?{
        didSet{
            
            if let img = itemData?.club?.profilePicURL?.original , let thumb =  itemData?.club?.profilePicURL?.thumbnail{
                
                let imgUrl = URL(string : img)
                let thumbUrl = URL(string : thumb)
                
                imageViewClub.sd_setImage(with: thumbUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder") , options: .highPriority, completed: nil)
               
                
            }
            
            lblClubName.text = ^itemData?.club?.clubName
            self.configureCollectionViewForPast(items: itemData?.tryouts ?? [])
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imageViewClub?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile2(userId: self?.itemData?.club?._id)
        }
        
        btnViewAll.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_arrow_upcoming") :  #imageLiteral(resourceName: "ic_next_discover_new")) : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAll.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        
        imageViewClub.image = #imageLiteral(resourceName: "ic_place_holder")
        self.imageViewClub.imageData = nil
        

        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    private func configureCollectionViewForPast(items:[DiscoverGameData]) {
        
        btnViewAll.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_arrow_upcoming") :  #imageLiteral(resourceName: "ic_next_discover_new")) : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)

        
        collectionView?.registerNibs(nibNames: [.upcomingGameCell])
        
        collectionDataSourcePast = CollectionViewDataSource(items: items, collectionView: collectionView, cellIdentifier: CellIdentifiers.upcomingGameCell.rawValue, headerIdentifier: "", cellHeight: 180, cellWidth: 310.0, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? UpcomingGameDetailsCell , let item  = item as? DiscoverGameData else {return}
            
//            cell.contentView.alpha = 0.6
            cell.imgGame.alpha = AppMode.isDarkMode ? 0.2 : 0.5
            cell.indexPath  = indexPath
            cell.item = item
//            cell.delegateUpcoming = self
            (cell).btnGameOption?.isHidden = false
            (cell).btnShare?.isHidden = true
            cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
            let title = L102Language.isRTL ? "قيم" : "Rate".localized
            
            cell.btnGameOption?.setTitle(title, for: .normal)
            
            (cell).btnGameOption?.backgroundColor = .clear
            (cell).btnGameOption?.setTitleColor(UIColor.white, for: .normal)
//            (cell).btnGameOption?.titleLabel?.textColor = .white
            (cell).btnGameOption?.borderColor = .white
            
            (cell).btnGameOption?.isEnabled = false
            cell.imgOrganisor.isHidden = ^item.joinedPeople?.count == 0
            cell.viewLabel.isHidden = true
            cell.viewPastLabel.isHidden = false
            cell.btnGameOption?.isHidden = ^item.isPartOf == false
            

        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            if let model = item as? DiscoverGameData {

                var key: GameSectionType? = self?.getGameType(keyType : model.keyType)
                
                if ^model.isCreator {
                    key = .Created
                }
                
                self?.apiGetGameDetails2(gameId: model._id , gameType: .Played, isCreator: ^model.isCreator ? "true" : "false",isOpenNormalGameDetail: model.isPartOf == false)
            }
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionView?.delegate   = collectionDataSourcePast
        collectionView?.dataSource = collectionDataSourcePast
        collectionView?.reloadData()
    }

    @IBAction func didTapViewAll(_ sender: UIButton) {
        
        let vc  = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        vc.titleVC = ^itemData?.club?.clubName
        vc.isTryout = false
        vc.isFromFDL = self.isFromFDL
        vc.gameSectionType = .PlayedTryoutClubs
        vc.clubId = self.itemData?.club?._id
        vc.isExpiredTryouts = true
        ez.topMostVC?.pushVC(vc)
        
    }
}
