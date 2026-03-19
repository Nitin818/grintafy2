//
//  Shield_Grey_Lion.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 17/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Grey_Lion:Big_Shield_Base{
        
    class func instanceFromNib() -> Shield_Grey_Lion {
        let nib = UINib(nibName: "Shield_Grey_Lion", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Grey_Lion
        nib.setLayout()
        return nib
    }
    
}
