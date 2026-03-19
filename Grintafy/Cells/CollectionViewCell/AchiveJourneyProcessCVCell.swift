//
//  AchiveJourneyProcessCVCell.swift
//  Grintafy
//
//  Created by admin on 25/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchiveJourneyProcessCVCell: UICollectionViewCell {
    
    @IBOutlet weak var leadingConstraintProgressBar: NSLayoutConstraint!
    @IBOutlet weak var widthConstraintProgressBar: NSLayoutConstraint!
    @IBOutlet weak var imageViewProgressBar: UIImageView!
    @IBOutlet weak var lblAchived: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        if (L102Language.isRTL){
        
            leadingConstraintProgressBar.isActive = false
            leadingConstraintProgressBar.isActive = false
        
            imageViewProgressBar.superview?.addConstraint(NSLayoutConstraint(item: imageViewProgressBar, attribute: .trailing, relatedBy: .equal, toItem: imageViewProgressBar.superview, attribute: .trailing, multiplier: 1, constant: 0))
            
        }
    }
    
}
