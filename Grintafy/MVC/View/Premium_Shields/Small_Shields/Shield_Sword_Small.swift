//
//  Eagle_Two_Small.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Sword_Small:Shield_Base{
    
    class func instanceFromNib() -> Shield_Sword_Small {
        return UINib(nibName: "Shield_Sword_Small", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Sword_Small
    }
    
}
