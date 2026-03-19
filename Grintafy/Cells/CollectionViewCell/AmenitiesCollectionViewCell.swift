//
//  AmenitiesCollectionViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 03/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class AmenitiesCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imgamenities: UIImageView?
    
    var amenitiesName :String?
    
    var item : String? {
        
        didSet {
            
            imgamenities?.loadImageWithUrl(with: URL(string: ^item))
        }
    }
    
    override func prepareForReuse() {
        
        super.prepareForReuse()
        
        imgamenities?.image = nil
        
    }
}
