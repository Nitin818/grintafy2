//
//  Eagle_Two.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Spikes:Big_Shield_Base{
        
    class func instanceFromNib() -> Shield_Spikes {
        let nib = UINib(nibName: "Shield_Spikes", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Spikes
        nib.setLayout()
        return nib
    }
    
}
