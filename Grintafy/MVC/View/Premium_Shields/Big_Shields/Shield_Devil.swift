//
//  Shield_Devil.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 14/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Devil:Big_Shield_Base{
        
    class func instanceFromNib() -> Shield_Devil {
        let nib = UINib(nibName: "Shield_Devil", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Devil
        nib.setLayout()
        return nib
    }
    
}
