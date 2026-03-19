//
//  PentagonalProgressBar.swift
//  Grintafy
//
//  Created by admin on 26/08/21.
//  Copyright © 2021 com.example. All rights reserved.
// Sonu

import UIKit

class PentagonalProgressBar: UIView {
    @IBInspectable var color: UIColor? = .colorRed {
        didSet { setNeedsDisplay() }
    }
//    @IBInspectable var ringWidth: CGFloat = 4

    var progress: CGFloat = 0 {
        didSet { setNeedsDisplay() }
    }

    private var progressShadowLayer = CAShapeLayer()
    
    private var progressLayer = CAShapeLayer()
    private var backgroundMask = CAShapeLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayers()

    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupLayers()
    }

    private func setupLayers() {
        backgroundColor = nil
        backgroundMask.lineWidth = 2 // ringWidth
        backgroundMask.fillColor = nil
        backgroundMask.strokeColor = #colorLiteral(red: 0.2745098039, green: 0.2745098039, blue: 0.2745098039, alpha: 1)
        layer.mask = backgroundMask
        
 
//        progressShadowLayer.lineWidth = 3 // ringWidth
//        progressShadowLayer.fillColor = UIColor.clear.cgColor
//        layer.addSublayer(progressShadowLayer)
        
        
        progressLayer.lineWidth = 2 // ringWidth
        progressLayer.fillColor = #colorLiteral(red: 0.2745098039, green: 0.2745098039, blue: 0.2745098039, alpha: 1)
                
        layer.addSublayer(progressLayer)
        
    }

    override func draw(_ rect: CGRect) {
      
        let width = frame.size.width
        let height = frame.size.height
        
        let widthCenter = width/2
        let bottomEdgeY = height * 0.8
        let bootomCurvePoint = height * 0.9
        let curveEdgeX = width / 60
        let topEdgeY = height * 0.2
        let curveEdgeY = height / 60
        
        let path = UIBezierPath()
        path.move(to: CGPoint(x: widthCenter, y: height))
        path.addCurve(to: CGPoint(x: 0, y: bottomEdgeY),
                      controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
        path.addLine(to: CGPoint(x: 0, y: topEdgeY))
        path.addCurve(to: CGPoint(x: width, y: topEdgeY),
                      controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
                      controlPoint2: CGPoint(x: widthCenter, y: 0))
        path.addLine(to: CGPoint(x: width, y: bottomEdgeY))
        path.addCurve(to: CGPoint(x: widthCenter, y: height),
                      controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
        
            
//            path.move(to: CGPoint(x: 0, y: topEdgeY))
//            path.addLine(to: CGPoint(x: 0, y: bottomEdgeY))
//
//            path.addCurve(to: CGPoint(x: widthCenter, y: height),
//                                  controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
//                                  controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
//
//
//            path.addCurve(to: CGPoint(x: width, y: bottomEdgeY),
//                                  controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
//                                  controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
//
//
//            path.addLine(to: CGPoint(x: width, y: topEdgeY))
//
//            path.addCurve(to: CGPoint(x: 0, y: topEdgeY),
//                                  controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
//                                  controlPoint2: CGPoint(x: widthCenter, y: 0))
        


        
        backgroundMask.path = path.cgPath

        self.color == .colorRed ? (progressLayer.lineWidth = 1.1) : (progressLayer.lineWidth = 3)
        progressLayer.path = path.cgPath
        progressLayer.lineCap = .round
        progressLayer.strokeStart = 0.005
        progressLayer.strokeEnd = progress
        progressLayer.strokeColor = color?.cgColor
        
//        progressShadowLayer.path = path.cgPath
//        progressShadowLayer.lineCap = .round
//        progressShadowLayer.strokeStart = 0
//        progressShadowLayer.strokeEnd = progress
//        progressShadowLayer.strokeColor = color?.withAlphaComponent(0.6).cgColor
                
    }
    
}

