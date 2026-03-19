//
//  RoundButton.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/16/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class RoundButton: UIButton {

    override func layoutSubviews() {
        super.layoutSubviews()
        self.layer.cornerRadius = self.frame.size.height/2
    }
}
