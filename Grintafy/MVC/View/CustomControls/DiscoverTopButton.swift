//
//  DiscoverTopButton.swift
//  Grintafy
//
//  Created by Apple on 17/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class DiscoverTopButton: UIButton {


    override func awakeFromNib() {
        super.awakeFromNib()
        self.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        if L102Language.isRTL {
            self.imageEdgeInsets = UIEdgeInsets(top: 0, left: -8, bottom: 0, right: 0)
            self.titleEdgeInsets = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 0)
        }
    }

}

class DiscoverTopButton2: UIButton {

    @IBInspectable var darkModeImage:UIImage = UIImage(){
        didSet{
            
            if AppMode.isDarkMode{
                
                commonInit()
            }
        }
    }
    
    @IBInspectable var lightModeImage:UIImage = UIImage(){
        didSet{
            
            commonInit()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        if L102Language.isRTL {
            self.imageEdgeInsets = UIEdgeInsets(top: 0, left: -8, bottom: 0, right: 0)
            self.titleEdgeInsets = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 0)
        }
    }
    
   
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.setImage(AppMode.isDarkMode ? darkModeImage : lightModeImage, for: .normal)
        self.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.darkGray, for: .normal)
    }
}
