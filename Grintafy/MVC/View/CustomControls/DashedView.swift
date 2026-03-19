//
//  DashedView.swift
//  Yeto
//
//  Created by OSX on 23/07/18.
//

import UIKit

@IBDesignable class DashedView: UIView {
    
    @IBInspectable var dotColor: UIColor = .lightGray
    @IBInspectable var lowerHalfOnly: Bool = false
    
    override func draw(_ rect: CGRect) {
        
        let fullHeight = bounds.size.height
        let totalCount = fullHeight/5
        let width = bounds.size.width
        let itemLength = fullHeight / CGFloat(totalCount)
        
        let path = UIBezierPath()
        
        let top = CGPoint(x: 0, y: 0)
        let bottom = CGPoint(x: width, y: 0)
        
        path.move(to: top)
        path.addLine(to: bottom)
        
        path.lineWidth = 4
    
        let dashes: [CGFloat] = [itemLength, itemLength]
        path.setLineDash(dashes, count: dashes.count, phase: 0)
        
        // for ROUNDED dots, simply change to....
        //let dashes: [CGFloat] = [0.0, itemLength * 2.0]
        //path.lineCapStyle = CGLineCap.round
        
        dotColor.setStroke()
        path.stroke()
    }
}
