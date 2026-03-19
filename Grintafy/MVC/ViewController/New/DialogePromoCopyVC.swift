//
//  DialogePromoCopyVC.swift
//  Grintafy
//
//  Created by admin on 06/11/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class DialogePromoCopyVC: UIViewController {
    
    @IBOutlet weak var viewBG: UIView!
    
    var applyClouser :(()->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {[self] in
            viewBG.backgroundColor = UIColor.black.withAlphaComponent(0.75)
        })
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {[self] in
            applyClouser?()
        }
    }
}
