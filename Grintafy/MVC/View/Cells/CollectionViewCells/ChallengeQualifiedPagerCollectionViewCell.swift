//
//  ChallengeQualifiedPagerCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 04/01/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ChallengeQualifiedPagerCollectionViewCell: FSPagerViewCell {

    @IBOutlet weak var imageViewFrame: UIImageView!
    @IBOutlet weak var imageViewProfilePic: UIImageViewWithMask!
    
    var model:VoteFeed?
    
    override func awakeFromNib() {
        super.awakeFromNib()

        if (L102Language.isRTL){
            
            imageViewProfilePic.transform = CGAffineTransform(scaleX: -1, y: 1)
            imageViewFrame.transform = CGAffineTransform(scaleX: -1, y: 1)
            
        }
        
        imageViewProfilePic?.addTapGesture { [weak self] (gesture) in
            
            self?.model?.openProfile()
            
        }
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewProfilePic.image = nil
    }
    
    func configureCell(model:VoteFeed){
        
        self.model = model
        
        imageViewProfilePic.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        
        imageViewProfilePic.updateProfileImage(^model.profilePic?.original)
        
    }


}
