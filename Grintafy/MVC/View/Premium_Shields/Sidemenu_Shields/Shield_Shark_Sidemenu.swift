//
//  Shield_Shark_Sidemenu.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 24/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Shark_Sidemenu:Sidemenu_Shield_Base{
    
    class func instanceFromNib() -> Shield_Shark_Sidemenu {
        let nib = UINib(nibName: "Shield_Shark_Sidemenu", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Shark_Sidemenu
        nib.setLayout()
        return nib
    }
    
}
