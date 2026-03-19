//
//  CustomPageControl.swift
//  Grintafy
//
//  Created by Manpreet Sains on 29/07/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation


class CustomPageController:UIPageControl{
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        for dot in self.subviews{
            dot.transform = CGAffineTransform.init(scaleX: 0.5, y: 0.5)
        }
        
        
    }
    
}
