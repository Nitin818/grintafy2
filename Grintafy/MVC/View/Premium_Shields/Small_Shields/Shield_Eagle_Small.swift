//
//  Shield_Eagle_Small.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 22/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
import Foundation
class Shield_Eagle_Small:Shield_Base{
    
    class func instanceFromNib() -> Shield_Eagle_Small {
        return UINib(nibName: "Shield_Eagle_Small", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Eagle_Small
    }
    
}
