//
//  AchivementJourneyCVCell.swift
//  Grintafy
//
//  Created by admin on 25/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchivementJourneyCVCell: UICollectionViewCell {

    @IBOutlet weak var leadingConstraintStartProgressBar: NSLayoutConstraint!
    @IBOutlet weak var leadingConstraintEndProgressBar: NSLayoutConstraint!
    @IBOutlet weak var widthConstraintEndProgressBar: NSLayoutConstraint!
    @IBOutlet weak var widthConstraintStartProgressBar: NSLayoutConstraint!
    @IBOutlet weak var imageViewStartProgressBar: UIImageView!
    @IBOutlet weak var imageViewEndProgressBar: UIImageView!
    @IBOutlet weak var lblPendingPoints: UILabel!
    @IBOutlet weak var lblPointName: UILabel!
    @IBOutlet weak var lblPoints: UILabel!
    @IBOutlet weak var imageViewStart: UIImageView!
    @IBOutlet weak var imageViewEnd: UIImageView!
    @IBOutlet weak var imageViewPoint: UIImageView!
    @IBOutlet weak var viewPoints: PentagonalProgressBar!
    @IBOutlet weak var viewPointsAchieved: UIView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        if (L102Language.isRTL){
        
        imageViewPoint.transform = CGAffineTransform(scaleX: -1, y: 1)
        leadingConstraintStartProgressBar.isActive = false
        leadingConstraintEndProgressBar.isActive = false
        
        imageViewStartProgressBar.superview?.addConstraint(NSLayoutConstraint(item: imageViewStartProgressBar, attribute: .trailing, relatedBy: .equal, toItem: imageViewStartProgressBar.superview, attribute: .trailing, multiplier: 1, constant: 0))
        
        imageViewEndProgressBar.superview?.addConstraint(NSLayoutConstraint(item: imageViewEndProgressBar, attribute: .trailing, relatedBy: .equal, toItem: imageViewEndProgressBar.superview, attribute: .trailing, multiplier: 1, constant: 0))
            
        }
        
    }

}
