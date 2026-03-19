//
//  Shield_Tower_Small.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 14/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Tower_Small:Shield_Base{
    
    class func instanceFromNib() -> Shield_Tower_Small {
        return UINib(nibName: "Shield_Tower_Small", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Tower_Small
    }
    
}
