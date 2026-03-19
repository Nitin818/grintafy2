//
//  Shield_Eagle_Sidemenu.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 24/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//
import Foundation
class Shield_Eagle_Sidemenu:Sidemenu_Shield_Base{
    
    class func instanceFromNib() -> Shield_Eagle_Sidemenu {
        let nib = UINib(nibName: "Shield_Eagle_Sidemenu", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Eagle_Sidemenu
        nib.setLayout()
        return nib
    }
    
}
