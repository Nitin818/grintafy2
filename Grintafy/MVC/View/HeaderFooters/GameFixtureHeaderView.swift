//
//  GameFixtureHeaderView.swift
//  Grintafy
//
//  Created by admin on 05/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class GameFixtureHeaderView: UIView {

    // MARK: - View Life Cycle
    override func awakeFromNib () {
       
    }

    class func instanceFromNib() -> GameFixtureHeaderView {
        return UINib(nibName: "GameFixtureHeaderView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! GameFixtureHeaderView
    }

}
