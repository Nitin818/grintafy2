//
//  CheckBox.swift
//  SaloonVendor
//
//  Created by Pratyush Pratik on 17/05/17.
//  Copyright © 2017 codebrew. All rights reserved.
//

import Foundation
import UIKit

//MARK:- CLASS
class CheckBox: UIButton {
    
    // Images    
    @IBInspectable var checkedImage: UIImage?
    @IBInspectable var uncheckedImage: UIImage?
    
    // Bool property
    @IBInspectable var isChecked: Bool = false {
        didSet{
            isChecked == true ? self.setImage(checkedImage, for: .normal) : self.setImage(uncheckedImage, for: .normal)
        }
    }
    
    override func awakeFromNib() {
        self.addTarget(self, action: #selector(buttonClicked), for: UIControl.Event.touchUpInside)
        self.isChecked = false
    }
    
    @objc func buttonClicked(sender: UIButton) throws {
        switch sender == self {
        case true:
            isChecked = !isChecked
        default: break
        }
    }
}
