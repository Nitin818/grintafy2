//
//  PhotoLibraryFooter.swift
//  Grintafy
//
//  Created by Apple on 19/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class PhotoLibraryFooter: UICollectionReusableView {

    @IBOutlet weak var btnSelectCameraOrLibrary: UIButton!

    override func awakeFromNib() {
        super.awakeFromNib()
        btnSelectCameraOrLibrary.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1), forState: .normal)
        btnSelectCameraOrLibrary.borderColor =  AppMode.isDarkMode ? .clear : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)

        
    }

    var callbackOnChoseGallery:(() -> ())?
    
    @IBAction func btnOpenGallery() {
        callbackOnChoseGallery?()
    }
}
