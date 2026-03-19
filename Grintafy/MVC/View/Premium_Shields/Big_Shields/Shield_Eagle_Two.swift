//
//  Eagle_Two.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Eagle_Two:Big_Shield_Base{
        
    class func instanceFromNib() -> Shield_Eagle_Two {
        let nib = UINib(nibName: "Shield_Eagle_Two", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Eagle_Two
        nib.setLayout()
        return nib
    }
    
}
