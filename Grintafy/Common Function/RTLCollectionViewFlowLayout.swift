//
//  RTLCollectionViewFlowLayout.swift
//  Grintafy
//
//  Created by sandeep on 08/04/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class RTLCollectionViewFlowLayout: UICollectionViewFlowLayout {
    
    override init() {
        super.init()
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }
    
    func setup() {
        // setting up some inherited values
        self.scrollDirection = .horizontal
    }
    
    override var flipsHorizontallyInOppositeLayoutDirection: Bool {
        return L102Language.isRTL ? true : false
    }
    
    override var developmentLayoutDirection: UIUserInterfaceLayoutDirection {
        return L102Language.isRTL ? UIUserInterfaceLayoutDirection.rightToLeft : UIUserInterfaceLayoutDirection.leftToRight
    }
}

class ArabicCollectionFlow: UICollectionViewFlowLayout {
    
    override init() {
        super.init()
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }
    
    func setup() {
        // setting up some inherited values
        self.scrollDirection = .horizontal
    }
    
    override var flipsHorizontallyInOppositeLayoutDirection: Bool {
        return L102Language.isRTL
    }
    
}
