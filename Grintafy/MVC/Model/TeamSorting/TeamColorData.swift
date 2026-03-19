//
//  TeamColorData.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class TeamColorData: NSObject {
    var colorCode: TeamColor = .white
    var isSelected = false
    
    init(colorCode: TeamColor) {
        self.colorCode = colorCode
    }
}
