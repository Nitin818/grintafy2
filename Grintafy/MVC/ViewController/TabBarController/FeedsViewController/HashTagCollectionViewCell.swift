//
//  HashTagCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/04/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class HashTagCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var btnTitle: UIButton!
    
    @IBOutlet weak var lblTitle: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnTitle?.setTitleColor(UIColor.colorLightGreen, for: .normal )
    }
}
