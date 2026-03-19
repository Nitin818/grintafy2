//
//  Shield_WalkAlone.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 14/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_WalkAlone:Big_Shield_Base{
        
    class func instanceFromNib() -> Shield_WalkAlone {
        let nib = UINib(nibName: "Shield_WalkAlone", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_WalkAlone
        nib.setLayout()
        return nib
    }
    
}
