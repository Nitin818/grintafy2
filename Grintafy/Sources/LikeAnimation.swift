//
//  LikeAnimation.swift
//  Grintafy
//
//  Created by Sierra 4 on 19/08/17.
//  Copyright © 2017 com.example. All rights reserved.

import Foundation
import UIKit

//MARK:- CLASS
class LikeAnimation: UIButton {
    
    // Images
    @IBInspectable var likeImage: UIImage?
    @IBInspectable var unlikeImage: UIImage?
    
    // Bool property
    @IBInspectable var isLiked: Bool = false {
        didSet{
            isLiked == true ? self.setImage(likeImage, for: .normal) : self.setImage(unlikeImage, for: .normal)
        }
    }
    
    override func awakeFromNib() {
        self.addTarget(self, action: #selector(buttonLikeClicked), for: UIControl.Event.touchUpInside)
        self.isLiked = false
    }
    
    @objc func buttonLikeClicked(sender: UIButton) throws {
        
        UIView.animate(withDuration: 0.2,
                       animations: {
                        
                        sender.transform = CGAffineTransform(scaleX: 0.6, y: 0.6)
        },
                       completion: { _ in
                        
                        UIView.animate(withDuration: 0.2) {
                            sender.transform = CGAffineTransform.identity
                        }
        })
        
        switch sender == self {
        case true:
            isLiked = !isLiked
        default: break
        }
    }
}
