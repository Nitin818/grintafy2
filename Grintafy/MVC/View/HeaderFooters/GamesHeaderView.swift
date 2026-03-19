//
//  GamesHeaderView.swift
//  Grintafy
//
//  Created by admin on 27/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class GamesHeaderView: UIView {

    // MARK: - Outlets
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var imgFilter: UIImageView!
    @IBOutlet weak var lblFilterText: UILabel!
    @IBOutlet weak var viewMain: UIView!
    
    // MARK: - Properties
    var redirectTofilter: (() -> Void)?
    var fieldScreen = false
    
    // MARK: - View Life Cycle
    override func awakeFromNib () {
       
    }

    class func instanceFromNib() -> GamesHeaderView {
        return UINib(nibName: "GamesHeaderView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! GamesHeaderView
    }
    
   
}

// MARK: - Action
extension GamesHeaderView {
    @IBAction func actionFilter(_ sender: UIButton) {
        redirectTofilter?()
    }
}
