//
//  PostCreateCollectionReusableView.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 05/07/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class PostCreateCollectionReusableView: UICollectionReusableView {
        
    @IBOutlet weak var btnSelectCameraOrLibrary: UIButton!

    override func awakeFromNib() {
        super.awakeFromNib()
        btnSelectCameraOrLibrary.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1), forState: .normal)
        btnSelectCameraOrLibrary.borderColor =  AppMode.isDarkMode ? .clear : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)

        
    }

}
