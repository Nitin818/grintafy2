//
//  PopularVideosCell.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 11/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class PopularVideosCell: UICollectionViewCell {
    @IBOutlet weak var lblSuccessStoryTitle: UILabel!
    
    @IBOutlet weak var imageViewPlayerPic: GrintafyPlayerCardImageView!
    @IBOutlet weak var imageViewBgPic: UIImageView!

    var feed:Feeds?
    override func prepareForReuse() {
        super.prepareForReuse()
        
        if L102Language.isRTL{
            lblSuccessStoryTitle?.textAlignment = .right
        }else{
            lblSuccessStoryTitle?.textAlignment = .left
        }
        self.imageViewPlayerPic?.image = nil
        self.imageViewPlayerPic?.imageData = nil

        //imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_placeholder_B")
    }

    //MARK: - CONFIGURE DISCOVER PLAYER CELL
    func configureCell (model : Feeds , indexPath : IndexPath) {
        
        feed = model
        imageViewPlayerPic.data = model
        imageViewPlayerPic.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        imageViewBgPic.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        imageViewPlayerPic.loadImageWithUrl(with: URL.init(string: ^model.createdByimage?.thumbnail)  , placeholderImage:#imageLiteral(resourceName: "ic_place_holder")  , options: []) { (image, error, type, url) in
        }
        
        imageViewBgPic.sd_setImage(with: URL.init(string: ^model.activityImage?[0].thumbnail), placeholderImage: UIImage(color: #colorLiteral(red: 25/255, green: 25/255, blue: 25/255, alpha: 1)), options: .highPriority, completed: nil)
        
        self.imageViewPlayerPic?.shield = ^model.shield
        self.imageViewPlayerPic?.isFemale = ^model.isFemale

        
    }
}
