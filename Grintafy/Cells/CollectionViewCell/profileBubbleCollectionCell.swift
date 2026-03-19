//
//  profileBubbleCollectionCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class profileBubbleCollectionCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewPlayerPic: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblCount: UILabel!

    var imgUrl: String?
    
    override func awakeFromNib() {
                
        super.awakeFromNib()
        
                
        imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_place_holder")
        imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imageViewPlayerPic.imageData = nil
    }
    
    override func prepareForReuse() {
        imageViewPlayerPic.image = nil
        self.imageViewPlayerPic.imageData = nil

    }
    
    func configureBubbleCell (imageUrl : String?) {
        imgUrl = imageUrl
//        imageViewPlayerPic.data = imageUrl
        imageViewPlayerPic.image = nil
        guard let imageUrl = imageUrl else {return}
        imageViewPlayerPic.updateProfileImage(imageUrl)
        imageViewPlayerPic.loadImageWithUrl(with: URL(string: imageUrl), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority) { [weak self] (img, error, cacheType, url) in
            if ^url?.absoluteString != ^self?.imgUrl {
                self?.imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_place_holder")
            }
        }
        
    }
    
    func addOpaqueLayer() {
        let layer = UIView()
        layer.frame = imageViewPlayerPic.bounds
        layer.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.5968860035)
        imageViewPlayerPic.addSubview(layer)
    }
    
}
