//
//  ClubAndBrandTableViewCell.swift
//  Grintafy
//
//  Created by Apple on 10/09/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class ClubAndBrandTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imgVIew: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    
    var clubObject:Clubs?{
        didSet{
            if L102Language.isRTL {
                lblName.text = ^clubObject?.nameAr
            }
            else{
                lblName.text = ^clubObject?.nameEn
            }
            
            let imgUrl = URL(string : ^clubObject?.image)
              imgVIew.loadImageWithUrl(with: imgUrl)
            
            lblName.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        }
    }
    
    var brandObject:Brands? {
        didSet{
            
            if L102Language.isRTL {
                lblName.text = ^brandObject?.nameAr
            }
            else{
                lblName.text = ^brandObject?.nameEn
            }
            
            let imgUrl = URL(string : ^brandObject?.image)
            imgVIew.loadImageWithUrl(with: imgUrl)
            lblName.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.backgroundColor = .clear
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
