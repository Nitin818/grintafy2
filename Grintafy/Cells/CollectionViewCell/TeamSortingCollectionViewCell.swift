//
//  TeamSortingCollectionViewCell.swift
//  Grintafy
//
//  Created by Apple on 21/10/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class TeamSortingCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imgJersey: UIImageView!
    
    @IBOutlet weak var lblName: UILabel!
    
    @IBOutlet weak var lblRating: UILabel!
    
    @IBOutlet weak var imgGlive: UIImageView!
    
    @IBOutlet weak var lblPositionName: UILabel!
    
    @IBOutlet weak var imgPLayerSHield: GrintafyPlayerCardImageView2!
    @IBOutlet weak var widthShield: NSLayoutConstraint!
    
    @IBOutlet weak var gestureView: UIView!
    
    var isTeamA : Bool?{
        didSet{
            if ^isTeamA{
                imgPLayerSHield.borderLayerColor =  teamColors.teamA.colorObj()
                imgPLayerSHield.setUp()
            }
            else{
                imgPLayerSHield.borderLayerColor =  teamColors.teamB.colorObj()
                imgPLayerSHield.setUp()

            }
        }
    }
    
    var playerData : JoinedPeople? {
        
        didSet{
            lblName.text = ^playerData?.fullName
            
           // let avgRating = /playerData?.avgRating?.toFloat()
           // lblRating.text = "\(String(format: "%.0f", (/(avgRating) * 20)))"
            
            if let playerRating = playerData?.avgRating?.toDouble(), let gliveRating = playerData?.liveRating?.toDouble(), GLiveConstants.isGliveEnabled  {
                if gliveRating == 0 {
                   imgGlive?.image =  #imageLiteral(resourceName: "ic_star_small")
                    let average = ^playerData?.avgRating?.toFloat()
                    lblRating.text = String(format: "%.0f", (^(average) * 20))
                } else {
                    imgGlive?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
                    let average = ((playerRating + gliveRating) / 2)
                    lblRating.text = String(format: "%.0f", (^(average) * 20))
                }
                
            }
            else {
                imgGlive?.image = #imageLiteral(resourceName: "ic_star_small")
                let average = ^playerData?.avgRating?.toFloat()
                lblRating.text = String(format: "%.0f", (^(average) * 20))
            }
            
            
            
            let text  = L102Language.isRTL ? ^playerData?.position?.primary?.codeAr  : ^playerData?.position?.primary?.codeEn
            lblPositionName.text = text
            
        }
    }
    
    var isShieldView : Bool?{
        
        didSet{
            func hideShow() {
                if ^isShieldView{
                    
                    imgPLayerSHield.sd_setImage(with: URL.init(string: ^playerData?.profilePicURL?.thumbnail), placeholderImage: ^playerData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), options: .highPriority, completed: nil)
//                    imgPLayerSHield.setImage(/playerData?.profilePicURL?.thumbnail)
                    // widthShield.constant = 32.0
                    imgPLayerSHield.isHidden = false
                    imgJersey.isHidden = true
//                    imgPLayerSHield?.shield = /playerData?.shield
//                    imgPLayerSHield?.isFemale = /playerData?.isFemale

                }
                else{
                    imgPLayerSHield.isHidden = true
                    imgJersey.isHidden = false
                    // widthShield.constant = 0.0
                }
            }
            hideShow()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                hideShow()
            }

        }
    }
    
    var setImageColor : TeamColor? {
        didSet{
            imgJersey.image =  setImageColor?.imageObjTeamFormation()
        }
    }
    
    
    override func awakeFromNib() {
        
        super.awakeFromNib()
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgPLayerSHield.image = nil
        imgPLayerSHield.imageData = nil
        
    }
    
    
}
