//
//  ChallengeQualifiedCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 03/01/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ChallengeQualifiedCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewFrame: UIImageView!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var lblRating: LabelRadioTitle!
    @IBOutlet weak var lblName: LabelRadioTitle!
    @IBOutlet weak var imageViewProfilePic: UIImageViewWithMask!
    
    var model:VoteFeed?

    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if (L102Language.isRTL){
            
            imageViewProfilePic.semanticContentAttribute = .forceLeftToRight
            imageViewFrame.semanticContentAttribute = .forceLeftToRight
            
        }
        
        imageViewProfilePic?.addTapGesture { [weak self] (gesture) in
            
            self?.model?.openProfile()
            
        }
        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewProfilePic.image = nil
    }
    
    func configureCell(model:VoteFeed?){
        
        self.model = model
        
        imageViewProfilePic.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        
        imageViewProfilePic.updateProfileImage(^model?.profilePic?.original)
        lblName.text = ^model?.fullName
        lblRating.text = ^model?.avgRating
        lblPosition.text = L102Language.isRTL ? ^model?.position?.primary?.codeAr : ^model?.position?.primary?.codeEn
        
        
    }

}
