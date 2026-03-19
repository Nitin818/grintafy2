//
//  SubsciptionFeatureCollectionViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 16/02/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class SubsciptionFeatureCollectionViewCell: FSPagerViewCell {
    
    @IBOutlet weak var lblSubtitle: LabelSubTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var imageViewFeature: UIImageView!
    @IBOutlet weak var imageViewBackground: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
