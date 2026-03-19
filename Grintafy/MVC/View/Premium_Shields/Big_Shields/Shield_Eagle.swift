//
//  Shield_Eagle.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 23/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Eagle:Big_Shield_Base{
    
    
    class func instanceFromNib() -> Shield_Eagle {
        let nib = UINib(nibName: "Shield_Eagle", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Eagle
        nib.setLayout()
        return nib
    }
    
}
