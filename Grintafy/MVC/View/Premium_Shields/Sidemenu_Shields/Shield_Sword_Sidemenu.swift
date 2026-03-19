
//
//  Eagle_Two_Sidemenu.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Sword_Sidemenu:Sidemenu_Shield_Base{
    
    class func instanceFromNib() -> Shield_Sword_Sidemenu {
        let nib = UINib(nibName: "Shield_Sword_Sidemenu", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Sword_Sidemenu
        nib.setLayout()
        return nib
    }
    
}
