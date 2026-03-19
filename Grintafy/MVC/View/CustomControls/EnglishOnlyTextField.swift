//
//  EnglishOnlyTextField.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/29/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class EnglishOnlyTextField: ACFloatingTextfield {
    
    override func awakeFromNib() {
        super.awakeFromNib()
        if #available(iOS 10.0, *) {
            self.keyboardType = .asciiCapableNumberPad
        } else {
            self.keyboardType = .asciiCapable
        }
    }
    
    private func getKeyboardLanguage() -> String? {
        return "en" // here you can choose keyboard any way you need
    }
    
    override var textInputMode: UITextInputMode? {
        if let language = getKeyboardLanguage() {
            for tim in UITextInputMode.activeInputModes {
                if tim.primaryLanguage!.lowercased().contains(language) {
                    return tim
                }
            }
        }
        return super.textInputMode
    }
}

class EnglishOnlyTextFieldForPhone : EnglishOnlyTextField {
    // in pods added placeholderAlignment
    
    override func awakeFromNib() {
        self.textAlignment = L102Language.isRTL ? .right : .left
        super.awakeFromNib()
    }
}

class FloatingTextfield : ACFloatingTextfield {
    // in pods added placeholderAlignment
    
    override func awakeFromNib() {
        self.textAlignment = L102Language.isRTL ? .right : .left
        super.awakeFromNib()
    }
}
