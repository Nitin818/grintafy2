//
//  Shield_Green_Tiger_Small.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 20/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//
//["male","female","gold","lion","tiger","eagle","archer","shark"]
import Foundation
class Shield_Green_Tiger_Small:Shield_Base{
    
    
    class func instanceFromNib() -> Shield_Green_Tiger_Small {
        return UINib(nibName: "Shield_Green_Tiger_Small", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Shield_Green_Tiger_Small
    }
    
}
