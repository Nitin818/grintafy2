//
//  UpcomingGameDetailsCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/20/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class UpcomingGameDetailsCell: DiscoverGameMapCollectionViewCell {
    
    @IBOutlet weak var imageViewFirstJoined: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgExpiredLabel: UIImageView!
    @IBOutlet weak var viewPastLabel: UIView!
    @IBOutlet weak var viewLabel: UIView!
    
    @IBOutlet weak var lblExpired: UILabel!
    @IBOutlet weak var constraintWidthViewPastLabel: NSLayoutConstraint!
    @IBOutlet weak var btnShare: UIButton!
    weak var delegateUpcoming : DelegateShareGame?

    override func shareBtnAction(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        self.delegateUpcoming?.shareGame(IndexPath(), type: DeeplinkType.gameShared, id: item?._id, gameDate: item?.date, time: item?.time, title: item?.title)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewFirstJoined?.superview?.isHidden = true
        imgOrganisor?.superview?.isHidden = true
        
        imageViewFirstJoined?.isHidden = true
        imgOrganisor.isHidden = true
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        grintafyPlusIcon?.addTapGesture { _ in
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.premium_game
            ez.topMostVC?.present(vc, animated: false)
            
        }
        
        lblExpired?.text = "Expired".localized
        imgExpiredLabel?.image = UIImage(named: "ic_ended_tryout")
      
        if L102Language.isRTL {
            lblDate.textAlignment = .right
            lblPrice.textAlignment = .left
            imgExpiredLabel?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            constraintWidthViewPastLabel?.constant = 62
        } else {
            lblDate.textAlignment = .left
            lblPrice.textAlignment = .right
            imgExpiredLabel?.transform = CGAffineTransform.init(scaleX: 1, y: 1)
            constraintWidthViewPastLabel?.constant = 72
        }
        
    }
    
    override func setUpTheme() {
        
    }
    
    override func configureCollectionView() {
        
        JoinedCollectionView.registerNibCollectionCell(nibName: CellIdentifiers.profileBubbleCollectionCell.rawValue)
        super.configureCollectionView()
    }
    
    override func configureMapViewGameCell(model: DiscoverGameData?, indexPath: IndexPath) {
        
        grintafyPlusIcon?.isHidden = ^model?.premium == false
        if (^item?.tryOut){
            
            super.configureMapViewGameCell(model: model, indexPath: indexPath)
            imgOrganisor.isHidden = /arrProfileBubble?.count == 0
            imgOrganisor.isHiddenDefault = arrProfileBubble?.count == 0 ? true : false
            if (/item?.isCreator){ //not showing organizer image in joined
                imgOrganisor.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                imgOrganisor.shield = /self.arrProfileBubble?.first?.shield
                imgOrganisor.isFemale = /self.arrProfileBubble?.first?.isFemale
            }else{ //showing joined
                imgOrganisor.borderLayerColor = UIColor.colorRed
                imgOrganisor.border.strokeColor = UIColor.colorRed.cgColor
            }
            
        }else{
            
            if ^model?.joinedPeople?.count > 6 {
                
                if let arr = model?.joinedPeople?.prefix(6) {
                    arrProfileBubble = Array(arr)
                }
                
                let count = (model?.joinedPeople?.count)! - 6
                lblJoinedCount.isHidden = true
                lblJoinedCount.text = "+" + count.toString + " " + (L102Language.isRTL ? "مزيد" : "more".localized)
                
            } else {
                lblJoinedCount.isHidden = true
                arrProfileBubble = model?.joinedPeople
            }
            
            self.imgOrganisor.image = nil

            
            if (^item?.isCreator){ //not showing organizer image in joined
                
                imageViewFirstJoined.data = self.arrProfileBubble?.first
                imageViewFirstJoined.superview?.isHidden = ^arrProfileBubble?.count == 0
                imgOrganisor.superview?.isHidden = true
                
                //premium shield color red pending
                imageViewFirstJoined?.isHidden = ^arrProfileBubble?.count == 0
                imageViewFirstJoined?.isHiddenDefault = arrProfileBubble?.count == 0 ? true : false
                
                imgOrganisor.isHidden = true
                imgOrganisor.isHiddenDefault = true
                
                imgOrganisor.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                imgOrganisor.shield = ^self.arrProfileBubble?.first?.shield
                imgOrganisor.isFemale = ^self.arrProfileBubble?.first?.isFemale
                
                if arrProfileBubble?.count ?? 0 > 0 {
                    if (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail != nil {
                        
                        imageViewFirstJoined?.sd_setImage(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
                        
                        //                imgOrganisor?.loadImageWithUrl(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""))
                    }else{
                        self.imageViewFirstJoined?.image = ^(self.arrProfileBubble?[0])?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                        
                    }
                    self.imageViewFirstJoined?.shield = ^(self.arrProfileBubble?[0])?.shield
                    self.imageViewFirstJoined?.isFemale = ^(self.arrProfileBubble?[0])?.isFemale
                    
                }
                
            }else{ //showing joined
                
                imgOrganisor.isRedShield = true
                imgOrganisor.data = self.arrProfileBubble?.first
                imgOrganisor.superview?.isHidden = ^arrProfileBubble?.count == 0
                imageViewFirstJoined.superview?.isHidden = true
                
                imageViewFirstJoined?.isHidden = true
                imageViewFirstJoined?.isHiddenDefault = true
                
                imgOrganisor.isHidden = ^arrProfileBubble?.count == 0
                imgOrganisor.isHiddenDefault = arrProfileBubble?.count == 0 ? true : false
                imgOrganisor.borderLayerColor = UIColor.colorRed
                imgOrganisor.border.strokeColor = UIColor.colorRed.cgColor
                
                if arrProfileBubble?.count ?? 0 > 0 {
                    if (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail != nil {
                        
                        imgOrganisor.sd_setImage(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
                        
                        //                imgOrganisor?.loadImageWithUrl(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""))
                    }else{
                        self.imgOrganisor.image = ^(self.arrProfileBubble?[0])?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                        
                    }
                    self.imgOrganisor?.shield = ^(self.arrProfileBubble?[0])?.shield
                    self.imgOrganisor?.isFemale = ^(self.arrProfileBubble?[0])?.isFemale
                    
                }
            }
            
        }
        
        
        collectionDataSource?.items = arrProfileBubble
        JoinedCollectionView.reloadData()
        
    }
}
