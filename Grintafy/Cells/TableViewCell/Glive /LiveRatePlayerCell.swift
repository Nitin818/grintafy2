//
//  LiveRatePlayerCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 3/4/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class LiveRatePlayerCell: UITableViewCell {

    @IBOutlet var imgProfile: GrintafyPlayerCardImageView!
    @IBOutlet var lblPlayerName: UILabel!
    @IBOutlet var lblRatingCount: UILabel!
    @IBOutlet var lblPosition: UILabel!
    @IBOutlet var btnRate: UIButton!
    @IBOutlet var lblRatingView: HCSStarRatingView!
    @IBOutlet var vwBackground: UIView!

    var player: TeamMember? {
        didSet {
            configureCell()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        vwBackground.backgroundColor = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) // //AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.white
        self.contentView.backgroundColor = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgProfile?.image = nil
        imgProfile?.imageData = nil
        
    }
    
    func configureCell() {
        
        lblPlayerName.text = player?.fullName
        
        let avgRating = ^player?.avgRating?.toFloat()
        lblRatingCount.text = String(format: "%.0f", ((avgRating) * 20))
        
        lblPosition.text = L102Language.isRTL ? ^player?.primaryPosition?.codeAr : ^player?.primaryPosition?.codeEn
        lblRatingView.value = CGFloat(avgRating)
        
        imgProfile.data = player
        imgProfile?.image = ^player?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        if let imageUrl = player?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
            imgProfile?.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        }
        self.imgProfile.shield = ^player?.shield
        self.imgProfile.isFemale = ^player?.isFemale

        
        guard let player = player else { return }
        btnRate.isUserInteractionEnabled = !player.isRated
//        btnRate.isEnabled = !player.isRated
        
        
//        btnRate.alpha = player.isRated ? 0.5 : 1.0
    }
}
