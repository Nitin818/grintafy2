//
//  TeamColorCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class TeamColorCell: UICollectionViewCell {
    
    @IBOutlet var coloredView: UIView?
    @IBOutlet var widthColoredView: NSLayoutConstraint?
    
    var colorData: TeamColorData? {
        didSet {
            configureCell()
        }
    }
    
    func configureCell() {
        guard let colorData = colorData else {
            return
        }
        
        coloredView?.backgroundColor = colorData.colorCode.colorObj()
        
        if colorData.isSelected {
            coloredView?.clipsToBounds = false
            coloredView?.layer.borderWidth = 4
            coloredView?.layer.cornerRadius = 31.5
            widthColoredView?.constant = 63
        } else {
            coloredView?.clipsToBounds = true
            coloredView?.layer.borderWidth = 0
            coloredView?.layer.cornerRadius = 18
            widthColoredView?.constant = 36
        }
        self.layoutIfNeeded()
    }
}
