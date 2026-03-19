//
//  SearchNewHeaderView.swift
//  Grintafy
//
//  Created by admin on 02/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class SearchNewHeaderView: UIView {
    
    @IBOutlet weak var lblTitle: UILabel!
    
    override func awakeFromNib () {
       
    }

    class func instanceFromNib() -> SearchNewHeaderView {
        return UINib(nibName: "SearchNewHeaderView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! SearchNewHeaderView
    }


}
