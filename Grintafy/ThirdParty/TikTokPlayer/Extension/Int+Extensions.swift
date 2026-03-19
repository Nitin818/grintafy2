//
//  Int+Extensions.swift
//  GSPlayer
//
//  Created by Gesen on 2019/4/21.
//  Copyright © 2019 Gesen. All rights reserved.
//

import Foundation

extension Int {
    
    var double: Double {
        return Double(self)
    }
    
}
extension Int {
    var roundedWithAbbreviations: String {
        let number = Double(self)
        let thousand = number / 1000
        let million = number / 1000000
        if million >= 1.0 {
            let roundedValue = (round(million*10)/10).removeZerosFromEnd()
            return "\(roundedValue)M"
        }
        else if thousand >= 1.0 {
            
            let roundedValue = (round(thousand*10)/10).removeZerosFromEnd()
            return "\(roundedValue)" + " " + "K".localized
            
        }
        else {
            return "\(self)"
        }
    }
}
