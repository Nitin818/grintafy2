//
//  AchivementSubCatCVCell.swift
//  Grintafy
//
//  Created by admin on 26/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchivementSubCatCVCell: UICollectionViewCell {

    
    @IBOutlet weak var progressView: PentagonalProgressBar!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var lblXP: UILabel!
    @IBOutlet weak var lblPendingXP: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var lblLevel: UILabel!
    @IBOutlet weak var viewXP: UIView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        progressView.progress = 0.0
    }

}
