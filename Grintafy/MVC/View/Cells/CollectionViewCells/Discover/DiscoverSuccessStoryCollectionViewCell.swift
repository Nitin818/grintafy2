//
//  DiscoverSuccessStoryCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 25/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class DiscoverSuccessStoryCollectionViewCell: PopularVideosCell {

    @IBOutlet weak var lblTitle: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if L102Language.isRTL{
            lblTitle?.textAlignment = .right
        }else{
            lblTitle?.textAlignment = .left
        }
        // Initialization code
    }

}
