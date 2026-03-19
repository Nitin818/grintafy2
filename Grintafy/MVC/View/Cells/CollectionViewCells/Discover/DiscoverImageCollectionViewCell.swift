//
//  DiscoverImageCollectionViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 10/05/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverImageCollectionViewCell: FSPagerViewCell {

    @IBOutlet weak var imageViewCard: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }

    func configureCell(url:String){
        
        self.imageViewCard.clipsToBounds = true

        ez.runThisAfterDelay(seconds: 0.1) {
            
            if let url = URL(string: url){
                self.imageViewCard.loadImageWithUrl(with: url)
            }
            
        }
        
    }
    
}

