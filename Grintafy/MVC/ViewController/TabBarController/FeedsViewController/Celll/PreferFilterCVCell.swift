//
//  PreferFilterCVCell.swift
//  Grintafy
//
//  Created by admin on 01/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PreferFilterCVCell: UICollectionViewCell {
    
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var imgViewPreferIcon: UIImageView!
    @IBOutlet weak var lblPrefer: UILabel!
    @IBOutlet weak var preferIconWidthConstraint: NSLayoutConstraint! //29
    
    var preferArr :String?{
        didSet{
            lblPrefer?.text = preferArr
           
           /* if let label = lblPrefer, let text = preferArr as String? {
                label.text = text
                
                // Measure expected width
                let expectedWidth = (text as NSString).size(withAttributes: [.font: label.font ?? UIFont.systemFont(ofSize: 14)]).width
                
                if expectedWidth > label.frame.width {
                    label.font = UIFont(name: "CircularStd-Book", size: 10) // Shrink if text too long
                } else {
                    label.font = UIFont(name: "CircularStd-Book", size: 12) // Default size
                }
            }*/
            
            guard let text = preferArr, let font = UIFont(name: "CircularStd-Book", size: 12) else { return }

            let expectedWidth = (text as NSString).size(withAttributes: [.font: font]).width
            let availableWidth = self.frame.width - 20

            if expectedWidth > availableWidth {
                lblPrefer.font = UIFont(name: "CircularStd-Book", size: 10)
            } else {
                lblPrefer.font = font
            }
            
            
        }
    }
    
    var preferImgArr:String?{
        didSet{
            if let img = preferImgArr {
                let imgUrl = URL(string : img)
                imgViewPreferIcon.sd_setImage(with: imgUrl)
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setSelectedStyle() {
        viewMain?.backgroundColor = UIColor(hexString: "42C55A")
        lblPrefer?.textColor = UIColor.white
       // imgViewPreferIcon.tintColor = .white
    }

    func setDefaultStyle() {
        viewMain?.backgroundColor = UIColor.clear
        lblPrefer?.textColor = UIColor(hexString: "42C55A")
      //  imgViewPreferIcon.tintColor = UIColor(hexString: "42C55A")
    }
    
    
    func configure(with category: CategoryAndCountries, isSelected: Bool) {
        let imageUrl = isSelected ? category.icons?.selected : category.icons?.unSelected

        if let urlString = imageUrl, let url = URL(string: urlString) {
            imgViewPreferIcon.sd_setImage(with: url)
        }

      //  lblPrefer.text = category.en
//        contentView.backgroundColor = isSelected ? UIColor.systemGreen : UIColor.clear
    }
    
}
