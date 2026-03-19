//
//  FavBrandCVCell.swift
//  Grintafy
//
//  Created by admin on 17/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class FavBrandCVCell: UICollectionViewCell {
    
    @IBOutlet weak var imgBrnd: UIImageView!
    @IBOutlet weak var lblBrand: UILabel!
    @IBOutlet weak var imgPayRadio: UIImageView!
    
    var clubObject:Clubs?{
        didSet{
            if L102Language.isRTL {
                lblBrand.text = ^clubObject?.nameAr
            }
            else{
                lblBrand.text = ^clubObject?.nameEn
            }
            
            let imgUrl = URL(string : ^clubObject?.image)
            imgBrnd.loadImageWithUrl(with: imgUrl)
            
//            if clubObject?.selectedCell == true{
//                imgPayRadio.image = UIImage(named: "radio_button_select")
//            }else{
//                imgPayRadio.image = UIImage(named: "pay_radio")
//            }
            
           // lblName.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        }
    }
    
    var brandObject:Brands? {
        didSet{
            
            if L102Language.isRTL {
                lblBrand.text = ^brandObject?.nameAr
            }
            else{
                lblBrand.text = ^brandObject?.nameEn
            }
            
            let imgUrl = URL(string : ^brandObject?.image)
            imgBrnd.loadImageWithUrl(with: imgUrl)
           // lblName.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//            if brandObject?.selectedCell == true{
//                imgPayRadio.image = UIImage(named: "radio_button_select")
//            }else{
//                imgPayRadio.image = UIImage(named: "pay_radio")
//            }
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
