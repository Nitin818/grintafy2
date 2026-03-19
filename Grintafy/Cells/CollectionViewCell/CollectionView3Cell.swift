//
//  CollectionView3Cell.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 04/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class CollectionView3Cell: UICollectionViewCell {
    
//    @IBOutlet weak var vwScoreAlignCenterConstraint: NSLayoutConstraint!
//    @IBOutlet weak var vwScore: UIView!
    @IBOutlet weak var imgVw: UIImageView!
    var imgThumbUrl: String?
    var imgOrigUrl: String?

    func configureCell (model : ActivityImage) {
        
        if let imageUrlOrg = model.original , let imageThumb = model.thumbnail {
            self.imgThumbUrl = imageThumb
            self.imgOrigUrl = imageUrlOrg

        imgVw.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFill

        imgVw?.loadImageWithUrl(with: URL(string: imageUrlOrg))
    }
    }
    
    var gradient:CAGradientLayer?
     
     
     override func awakeFromNib() {
         super.awakeFromNib()
         
         
         addGradient()

     }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        gradient?.frame = UIScreen.main.bounds
        
    }
    
    func addGradient(){
        
        gradient = CAGradientLayer()
        imgVw?.frame = imgVw.bounds
        gradient?.colors = [UIColor.clear.cgColor, UIColor.black.cgColor, UIColor.black.cgColor, UIColor.clear.cgColor]
        gradient?.locations = [0, 0.2, 0.6, 1]
        imgVw.layer.mask = gradient
       
    }

}
