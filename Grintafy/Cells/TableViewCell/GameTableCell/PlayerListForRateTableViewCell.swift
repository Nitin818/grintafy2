//
//  PlayerListForRateTableViewCell.swift
//  Grintafy
//
//  Created by NAVEEN on 09/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class PlayerListForRateTableViewCell: UITableViewCell {

    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var lblPlayerName: UILabel!
    @IBOutlet weak var imageViewPlayerPic: GrintafyPlayerCardImageView!
    
    @IBOutlet weak var lblPlayerPosition: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_place_holder")

    }

    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewPlayerPic.image = nil
        self.imageViewPlayerPic?.imageData = nil
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    //MARK: - Configure Player List For Rating Cell
    
    func configurePlayerListCell (model : RatePlayerData , indexPath : IndexPath) {
        
        grintafyPlusIcon?.isHidden = ^model.grintafyPlus == false
        lblPlayerName.text = model.fullName
        lblPlayerPosition.text = L102Language.isRTL ? model.position?.primary?.codeAr : model.position?.primary?.codeEn //model.position?.primary?.getPlayerPositionCode()
    
        imageViewPlayerPic.data = model
        if let imageUrl = model.profilePicURL?.thumbnail {
            imageViewPlayerPic.loadImageWithUrl(with: URL(string: imageUrl), completed: nil)
            
        } else {
            imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_place_holder")
        }
        
        self.imageViewPlayerPic?.shield = ^model.shield
        self.imageViewPlayerPic?.isFemale = ^model.isFemale

    }

}
