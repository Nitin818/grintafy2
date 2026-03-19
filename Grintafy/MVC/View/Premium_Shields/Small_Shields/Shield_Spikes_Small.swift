//
//  Eagle_Two_Small.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/04/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Shield_Spikes_Small:Shield_Base{
    
    class func instanceFromNib() -> Shield_Spikes_Small {
        return UINib(nibName: "Shield_Spikes_Small", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Spikes_Small
    }
    
}
