//
//  BottomButtonConstraint.swift
//  Grintafy
//
//  Created by Apple on 16/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import Foundation
import UIKit


class BottomButtonConstraint: NSLayoutConstraint {
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.constant = UIScreen.main.bounds.height >= 812 ? (self.constant + 15) : self.constant
    }
}

class IPhoneXButtons: NSLayoutConstraint {
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.constant = UIScreen.main.bounds.height >= 812 ? (self.constant + 16) : self.constant
    }
}

class IphoneXUIButtons: UIButton {
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if UIScreen.main.bounds.height >= 812{
            self.titleEdgeInsets = UIEdgeInsets(top: -16, left: 0.0, bottom: 0.0, right: 0.0)
        }
        
    }
}

class Iphone5sButtonConstraint: NSLayoutConstraint{
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.constant = UIScreen.main.bounds.height >= 1136 ? (self.constant) : self.constant - 10
    }
}
