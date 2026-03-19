//
//  Shield_Shark.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 23/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Shark:Big_Shield_Base{
    
    @IBOutlet weak var centerAlignX: NSLayoutConstraint!
    
    class func instanceFromNib() -> Shield_Shark {
        let nib = UINib(nibName: "Shield_Shark", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Shark
//        nib.centerAlignX.constant = L102Language.isRTL ? 16 : -16
        nib.setLayout()
        return nib
    }
    
}
