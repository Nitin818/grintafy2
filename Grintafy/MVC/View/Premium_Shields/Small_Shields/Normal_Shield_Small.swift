//
//  Normal_Shield.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 22/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
class Normal_Shield_Small:Shield_Base{
    
    @IBOutlet weak var imageViewBoundry: UIImageView!
    func normalShieldColor(type:ENUM_SHIELDS_NEW){
        
        switch type {
            
        case .owner:
            imageViewBoundry.tintColor = UIColor.colorRed
        case .male:
            imageViewBoundry.tintColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            break
        case .join_player:
            imageViewBoundry.tintColor = UIColor.white
        case .female:
            imageViewBoundry.tintColor = UIColor(hexString: "#D04373")
            break
        case .gold:
            imageViewBoundry.tintColor = UIColor.colorGrintafyPlusYellow

            break
        default:
            break
        }
        
    }
    

    
    class func instanceFromNib() -> Normal_Shield_Small {
        return UINib(nibName: "Normal_Shield_Small", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! Normal_Shield_Small
    }
    
}
