//
//  DiscoverBattleCVCell.swift
//  Grintafy
//
//  Created by admin on 31/01/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class DiscoverBattleCVCell: UICollectionViewCell {

    @IBOutlet weak var imgViewBattle: UIImageView!
    @IBOutlet weak var viewBg: UIView!
    
    @IBOutlet weak var viewBattleStatus: UIView!
    @IBOutlet weak var lblBattleStatus: UILabel!
    @IBOutlet weak var imgViewVS: UIImageView!
    
    @IBOutlet weak var battleImg1: GrintafyPlayerCardImageView!
    @IBOutlet weak var battleImg2: GrintafyPlayerCardImageView!
    
    var data:Feeds?{
        didSet{
            guard let model = data?.activityImage?.first else {return}
            if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
                imgViewBattle?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : thumb))
            }
            imgViewBattle?.cornerRadius = 8
            
            if let item = data {
                
                var original = ""
                if let mOriginal = item.createdByimage?.original{
                    original = mOriginal
                }
                
                var acceptOriginal = ""
                if let mOriginal = item.acceptedByImage?.original {
                    acceptOriginal = mOriginal
                }
                
                battleImg1?.data = item
                battleImg2?.isChallengeAccept = true
                battleImg2?.data = item
                
                if !(original.contains(".mp4")) {
                    if let ownerImage = item.createdByimage?.thumbnail {
                        battleImg1?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg1?.image = item.isFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg1?.shield = ^item.shield
                    battleImg1?.isFemale = ^item.isFemale
                    
                }else {
                    
                    if let ownerImage = item.createdByimage?.original {
                        battleImg1?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg1?.image = item.isFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg1?.shield = ^item.shield
                    battleImg1?.isFemale = ^item.isFemale
                    
                }
                
                
                if !(acceptOriginal.contains(".mp4")) {
                    if let ownerImage = item.acceptedByImage?.thumbnail {
                        battleImg2?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg2?.image = item.isChallengerFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg2?.shield = ^item.shield
                    battleImg2?.isFemale = ^item.isChallengerFemale
                    
                }else {
                    
                    if let ownerImage = item.acceptedByImage?.original {
                        battleImg2?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg2?.image = item.isChallengerFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg2?.shield = ^item.shield
                    battleImg2?.isFemale = ^item.isChallengerFemale
                    
                }
                
                if (item.feedType == "Challenge" ||  item.feedType == "challenge") {
                    viewBattleStatus?.backgroundColor = UIColor.white.withAlphaComponent(0.2)
                    
                    imgViewVS?.isHidden = false
                    lblBattleStatus?.textColor = UIColor(hexString: "42C55A")
                    if item.challengeType == "allPlayer"{
                        lblBattleStatus?.text = "Join battle".localized
                    }else{
                        lblBattleStatus?.text = "Accept Challenge".localized
                    }
                }else if (item.feedType == "AcceptChallenge" ||  item.feedType == "acceptChallenge") {
                    viewBattleStatus?.backgroundColor = UIColor(hexString: "42C55A")
                    lblBattleStatus?.text = "Vote Now".localized
                     lblBattleStatus?.textColor = .white
                    imgViewVS?.isHidden = true
                }else if item.feedType == "Result"{
//                    viewBattleStatus?.backgroundColor = UIColor.white
//                    lblBattleStatus?.textColor = UIColor(hexString: "42C55A")
                    lblBattleStatus?.textColor = .white
                    viewBattleStatus?.backgroundColor = UIColor(hexString: "42C55A")
                    lblBattleStatus?.text = "Check Results".localized
                    imgViewVS?.isHidden = true
                }
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()

        
    }
}
