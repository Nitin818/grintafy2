//
//  LeaderBoardMatchTVCell.swift
//  Grintafy
//
//  Created by admin on 26/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class LeaderBoardMatchTVCell: UITableViewCell {
    
    
    @IBOutlet weak var lblRowCount: UILabel!
    @IBOutlet weak var imgViewLeader: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblLeaderName: UILabel!
    @IBOutlet weak var lblleaderRank: UILabel!
    @IBOutlet weak var lblCoins: UILabel!
    @IBOutlet weak var imgViewClubImage: UIImageView!
    @IBOutlet weak var imgViewClubWidthConstraint: NSLayoutConstraint! //26
    @IBOutlet weak var imgViewClubLeadingConstraint: NSLayoutConstraint! //6
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblRowCount?.font = UIFont(name: "CircularStd-BoldItalic", size: 16)
        lblLeaderName?.font = UIFont(name: "CircularStd-BoldItalic", size: 16)
        lblleaderRank?.font = UIFont(name: "CircularStd-BookItalic", size: 10)
        lblCoins?.font = UIFont(name: "CircularStd-BoldItalic", size: 16)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(with item: RankItem) {
        lblLeaderName.text = item.player?.fullName
        lblCoins.text = "\(item.coins ?? 0)"// + "Coins".localized
        imgViewLeader?.data = item.player
        
        if let img = item.player?.profilePicURL?.thumbnail {
            imgViewLeader?.updateProfileImage(img)
        } else {
            imgViewLeader?.image = item.player?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        imgViewLeader?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        imgViewLeader?.shield = item.player?.shield
        imgViewLeader?.isFemale = item.player?.isFemale ?? false
        
        imgViewClubImage?.loadImageWithUrl(with: URL(string: item.team?.image ?? ""))
        lblleaderRank?.text = "LV".localized + "\(item.level ?? 0) " + (item.levelName ?? "")
    }
    
}
