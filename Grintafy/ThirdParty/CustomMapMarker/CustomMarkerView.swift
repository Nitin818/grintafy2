//
//  DemoView.swift
//  Grintafy
//
//  Created by Sierra 4 on 28/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class CustomMarkerView: UIView {
    
    var path: UIBezierPath!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        
    }
    
    override func draw(_ rect: CGRect) {
        
        self.createCustomMarker()
    }
    
    //MARK:
    func createCustomMarker() {
        // Initialize the path.
        path = UIBezierPath()
        
        // Specify the point that the path should start get drawn.
        
        path.move(to: CGPoint(x: 0.0, y: 0.0))

        path.addLine(to: CGPoint(x: 0.0, y: 32.0))
        
//        path.addCurve(to: CGPoint(x: 0.0, y: 32.0), controlPoint1: CGPoint(x: 2.0, y: 32.0),controlPoint2: CGPoint(x: 4.0, y: 32.0))
        // Create the bottom line (bottom-left to bottom-right).
        
        path.addLine(to: CGPoint(x: 8.0, y: 32.0))
        
        // Create a line between the starting point and the bottom-left side of the view.
        
        path.addLine(to: CGPoint(x: 16.0  , y: 40.0 ))
        path.addLine(to: CGPoint(x: 24.0  , y: 32.0 ))
        path.addLine(to: CGPoint(x: 70.0 , y: 32.0 ))
        
      //path.addCurve(to: CGPoint(x: 70.0, y: 30.0), controlPoint1: CGPoint(x: 2.0, y: 30.0),controlPoint2: CGPoint(x: 4.0, y: 30.0))

        // Create the vertical line from the bottom-right to the top-right side.
        
        path.addLine(to: CGPoint(x: 70.0 , y: 0.0 ))
        
      //  path.addCurve(to: CGPoint(x: 70.0, y: 2.0), controlPoint1: CGPoint(x: 2.0, y: 2.0),controlPoint2: CGPoint(x: 4.0, y: 2.0))

        path.close()
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = path.cgPath
        shapeLayer.cornerRadius = 2.0
        
        self.backgroundColor = UIColor.orange
        self.layer.mask = shapeLayer
        
    }
    
    
}
