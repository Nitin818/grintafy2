//
//  Shield_FCB.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 14/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_FCB:Big_Shield_Base{
        
    class func instanceFromNib() -> Shield_FCB {
        let nib = UINib(nibName: "Shield_FCB", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_FCB
        nib.setLayout()
        return nib
    }
    
}
