//
//  Shield_Tiger.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 23/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Tiger:Big_Shield_Base{
    
    
    class func instanceFromNib() -> Shield_Tiger {
        let nib = UINib(nibName: "Shield_Tiger", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Tiger
        nib.setLayout()
        return nib

    }
    
}
