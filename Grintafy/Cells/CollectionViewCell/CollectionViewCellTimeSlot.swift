//
//  CollectionViewCellTimeSlot.swift
//  Grintafy
//
//  Created by Aseem 14 on 04/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable


class CollectionViewCellTimeSlot: UICollectionViewCell {
    
    @IBOutlet weak var btnTimeSlot: UIButton!
    
    

    //MARK : - Configure CollectionCell
    func configureCell (item : Any , indexPath : IndexPath , selectedIndexPath : IndexPath , isFromDiscover : Bool) {
        
        if let title = item as? String {
            
            btnTimeSlot.setTitle(title.lowercased(), for: .normal)
        }

//        if (!isFromDiscover){
//
//            selectedIndexPath.row == indexPath.row ? changeBtnProperty(bgColor: UIColor.black, textColor: UIColor.white) : changeBtnProperty(bgColor: UIColor.white, textColor: UIColor.black)
//            btnTimeSlot.borderColor = UIColor.black
//
//
//        } else {

            selectedIndexPath.row == indexPath.row ? changeBtnProperty(bgColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , textColor: UIColor.white) : changeBtnProperty(bgColor: UIColor.clear, textColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
            btnTimeSlot.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

//        }
    }
    
    
    func changeBtnProperty (bgColor : UIColor , textColor : UIColor ) {
    
        btnTimeSlot.setTitleColor(textColor, for: .normal)
        btnTimeSlot.backgroundColor = bgColor
    }

}
