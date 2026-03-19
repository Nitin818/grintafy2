//
//  AgeGroupFeedFilterCVCell.swift
//  Grintafy
//
//  Created by admin on 01/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class AgeGroupFeedFilterCVCell: UICollectionViewCell {

    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var lblAgeGroup: UILabel!
    @IBOutlet weak var imgViewAge: UIImageView!
    
    var AgeArr : String?{
        didSet{
          //  lblAgeGroup?.text = AgeArr
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
//    func setSelectedStyle() {
//     //   viewMain?.backgroundColor = UIColor(hexString: "42C55A")
//        lblAgeGroup?.textColor = UIColor.white
//        imgViewAge?.image = UIImage(named: "AgeGroupbgSelectedUnion")
//    }
//
//    func setDefaultStyle() {
//       // viewMain?.backgroundColor = UIColor.clear
//        lblAgeGroup?.textColor = UIColor(hexString: "42C55A")
//        imgViewAge?.image = UIImage(named: "AgeGroupbgUnion")
//
//    }
    
    func configure(with age: String, isSelected: Bool) {
        lblAgeGroup.text = age

        if isSelected {
            imgViewAge?.image = UIImage(named: "AgeGroupbgSelectedUnion") // green bg image
            lblAgeGroup.textColor = .white
        } else {
            imgViewAge?.image = UIImage(named: "AgeGroupbgUnion") // border-only bg
            lblAgeGroup.textColor = UIColor(hexString: "42C55A")
        }
    }

}
