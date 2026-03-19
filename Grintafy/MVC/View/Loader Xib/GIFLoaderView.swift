//
//  GIFLoaderView.swift
//  Grintafy
//
//  Created by Sierra 4 on 22/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class GIFLoaderView: UIView {
    //MARK:- Outlets
    
    @IBOutlet weak var imgViewGIf: UIImageView!
    @IBOutlet weak var lblPercent: UILabel!
    
    //MARK:- Properties
    let view = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        
    }

}
