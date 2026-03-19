//
//  CustomUISlider.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/10/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class CustomUISlider : UISlider {
    
    let sliderOffset: CGFloat = 10.0
    
    override func trackRect(forBounds bounds: CGRect) -> CGRect {
        
        var newBounds = bounds
        newBounds.origin.x += sliderOffset
        newBounds.size.width -= (sliderOffset*2)
        newBounds.size.height = 4.0
        
        let trackRect = super.trackRect(forBounds: newBounds)
        
        return CGRect(origin: trackRect.origin, size: CGSize(width: trackRect.size.width, height: 4.0))
    }
    
    override func thumbRect(forBounds bounds: CGRect, trackRect rect: CGRect, value: Float) -> CGRect {
        var newRect = rect
        newRect.origin.x -= sliderOffset
        newRect.size.width += (sliderOffset*2)
        
        return super.thumbRect(forBounds: bounds, trackRect: newRect, value: value)
    }
}


