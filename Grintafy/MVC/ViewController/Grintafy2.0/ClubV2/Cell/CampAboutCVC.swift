//
//  CampAboutCVC.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class CampAboutCVC: UICollectionViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var imageViewBg: UIImageView!
    
    // MARK: - Properties
    var playVideo: (()->Void)?
    var campDetailData: CampDetailData? {
        didSet {
            imageViewBg.setImage(^campDetailData?.images?.sample?.image,placeHolderImage: nil)
        }
    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
}
// MARK: - Custom Methods
extension CampAboutCVC {
  
}

// MARK: - Action
extension CampAboutCVC {
    @IBAction func actionPlay(_ sender: UIButton) {
        playVideo?()
    }
}

