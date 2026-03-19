//
//  UIColorExtension.swift
//  Pods
//
//  Created by Shohei Yokoyama on 2016/10/11.
//
//

import UIKit

extension UIColor {
    
    convenience init(hex: Int, alpha: CGFloat = 1.0) {
        
        let red   = CGFloat((hex & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((hex & 0xFF00) >> 8) / 255.0
        let blue  = CGFloat((hex & 0xFF)) / 255.0
        
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
    
    struct KoyomiColor {
        
        // Using [iOS 7 colors] as reference.
        // http://ios7colors.com/
        
        static let lightBlack: UIColor  = .init(hex: 0x4A4A4A)
        static let black: UIColor       = .init(hex: 0x2B2B2B)
        static let darkBlack: UIColor   = .init(hex: 0x1F1F21)
        static let lightGray: UIColor   = .init(hex: 0xDBDDDE)
        static let darkGray: UIColor    = .init(hex: 0x8E8E93)
        static let lightYellow: UIColor = .init(hex: 0xFFDB4C)
        static let lightPurple: UIColor = .init(hex: 0xC86EDF)
        static let lightGreen: UIColor  = .init(hex: 0xA4E786)
        static let lightPink: UIColor   = .init(hex: 0xFFD3E0)
        
        // Using [iOS Human Interface Guidelines] as reference.
        // https://developer.apple.com/ios/human-interface-guidelines/visual-design/color/
        
        static let red: UIColor      = .init(hex: 0xff3b30)
        static let orange: UIColor   = .init(hex: 0xff9500)
        static let green: UIColor    = .init(hex: 0x4cd964)
        static let blue: UIColor     = .init(hex: 0x007aff)
        static let purple: UIColor   = .init(hex: 0x5856d6)
        static let yellow: UIColor   = .init(hex: 0xffcc00)
        static let tealBlue: UIColor = .init(hex: 0x5ac8fa)
        static let pink: UIColor     = .init(hex: 0xff2d55)
        static let AppColor : UIColor = .init(hex:0x4D6836)
        static let TopBarColor : UIColor = .init(hex : 0x202020)
        
        
        static let profileHeaderSelectedTextColor : UIColor = .init(hex : 0x4D6633)
        
        static let appDefaultBgColor : UIColor = .init(hex: 0xEEEEEE)
        static let selectedTitleColor : UIColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.80)
        static let unSelectedTitleColor : UIColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.40)
        static let segmentBarBgColor : UIColor = .init(hex: 0xE2E2E2)
        
        static let btnLightGreen : UIColor = .init(hex : 0x43C959)
        static let btnBackGoundGray : UIColor = .init(hex : 0xCCCCCC)
        static let textGray : UIColor = .init(hex : 0x8C8C8C)
    
    }
}

class ImageViewGrintaLiveColor:UIImageView{
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        self.image = GLiveConstants.isGliveEnabled ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small")
    }
    
}

class CircleCountLabel:UILabel{
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#292929") : UIColor.white
        
        self.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }
    
}
