//
//  Shield_FCB_Sidemenu.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 14/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_FCB_Sidemenu:Sidemenu_Shield_Base{
    
    class func instanceFromNib() -> Shield_FCB_Sidemenu {
        let nib = UINib(nibName: "Shield_FCB_Sidemenu", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_FCB_Sidemenu
        nib.setLayout()
        return nib
    }
    
}
