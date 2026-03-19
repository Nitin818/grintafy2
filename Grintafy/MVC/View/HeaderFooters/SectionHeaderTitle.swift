//
//  SectionHeaderTitle.swift
//  Grintafy
//
//  Created by Manpreet Sains on 16/06/22.
//  Copyright © 2022 com.example. All rights reserved.
//


import Foundation
import UIKit
import IBAnimatable

class SectionHeaderTitle: UIView,UITextViewDelegate {
    
    @IBOutlet weak var btnViewAll: UIbuttonImageView!
    @IBOutlet weak var lblTitle: UILabel!

    
    override func awakeFromNib () {
       
    }
    
    func configure(myCampTitle:MarketPlaceMyCampList){
        
        btnViewAll.isHidden = false
        btnViewAll.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)

        lblTitle.text = ^myCampTitle.title
        
    }
   
    class func instanceFromNib() -> SectionHeaderTitle {
        return UINib(nibName: "SectionHeaderTitle", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! SectionHeaderTitle
    }
    
    
}


