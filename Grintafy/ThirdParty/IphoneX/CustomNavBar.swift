//
//  CustomNavBar.swift
//  Connect
//
//  Created by OSX on 22/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//


import UIKit
import Foundation
import IBAnimatable


public class CustomNavBar: AnimatableView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        prepareView()
    }
    
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        prepareView()
    }
    
    func prepareView() {
        
        if let constraint = (self.constraints.filter{$0.firstAttribute == .height}.first) {
            constraint.constant = UIScreen.main.bounds.height >= 812 ? 84.0 : 64.0
        }
        
    }
    
}

class CustomXBtn: AnimatableButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        prepareView()
    }
    
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        prepareView()
    }
    
    func prepareView() {
        
        if let constraint = (self.constraints.filter{$0.firstAttribute == .height}.first) {
            constraint.constant = UIDevice.current.modelName.isEqual("iPhone X") ? constraint.constant + 16.0 : constraint.constant
        }
        
    }
    
}

