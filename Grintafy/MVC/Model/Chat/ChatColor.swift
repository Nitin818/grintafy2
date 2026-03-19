//
//  ChatColor.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 2/13/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class ChatColor: NSObject {
    var userId: String?
    var color: UIColor?
    
    init(userId: String?) {
        self.userId = userId
        self.color = Utility.shared.generateRandomColor()
    }
}
