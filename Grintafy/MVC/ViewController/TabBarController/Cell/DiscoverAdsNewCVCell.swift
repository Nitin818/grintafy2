//
//  DiscoverAdsNewCVCell.swift
//  Grintafy
//
//  Created by admin on 27/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class DiscoverAdsNewCVCell: UICollectionViewCell {
    
    @IBOutlet weak var discoverAdsImgView: UIImageView!
    
    var modelAds : Advertisement?{
        didSet{
            discoverAdsImgView?.loadImageWithUrl(with: URL(string: ^modelAds?.media?.first?.original))
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
