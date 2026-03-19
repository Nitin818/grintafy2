//
//  Shield_Grey_Lion_Sidemenu.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 17/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Grey_Lion_Sidemenu:Sidemenu_Shield_Base{
    
    class func instanceFromNib() -> Shield_Grey_Lion_Sidemenu {
        let nib = UINib(nibName: "Shield_Grey_Lion_Sidemenu", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Grey_Lion_Sidemenu
        nib.setLayout()
        return nib
    }
    
}
