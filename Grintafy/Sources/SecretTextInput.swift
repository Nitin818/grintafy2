//
//  SecretTextInput.swift
//  Grintafy
//
//  Created by Sierra 4 on 23/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation

import UIKit

//MARK:- CLASS
class SecretTextInput: UIButton {
    
    // Images
    @IBInspectable var secretTextInputImage: UIImage?
    @IBInspectable var normalTextInput: UIImage?
    @IBInspectable var textfieldPassword: ACFloatingTextfield?
    @IBInspectable var password: String?
        {
        didSet {
            password = self.textfieldPassword?.text
        }
    }
    
    // Bool property
    @IBInspectable var isSecretModeOn: Bool = false {
        didSet{
            if  isSecretModeOn == true {
                self.setImage(secretTextInputImage, for: .normal)
                self.textfieldPassword?.isSecureTextEntry = true
            }
            else {
                self.setImage(normalTextInput, for: .normal)
                self.textfieldPassword?.isSecureTextEntry = false
            }
        }
    }
    
    override func awakeFromNib() {
        self.addTarget(self, action: #selector(secretInputMode), for: UIControl.Event.touchUpInside)
        self.isSecretModeOn = false
    }
    
    @objc func secretInputMode(sender: UIButton) throws {
        switch sender == self {
        case true:
            isSecretModeOn = !isSecretModeOn
        default: break
        }
    }
}
