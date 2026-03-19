//
//  ImageViewWhite.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/5/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class ImageViewWhite: UIImageView {
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.layer.borderWidth = 1
        self.layer.borderColor = UIColor.white.cgColor
    }
}
