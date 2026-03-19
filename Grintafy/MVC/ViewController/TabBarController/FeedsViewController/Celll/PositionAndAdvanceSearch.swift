//
//  PositionAndAdvanceSearch.swift
//  Grintafy
//
//  Created by admin on 01/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class PositionAndAdvanceSearch: UITableViewCell {

    @IBOutlet weak var textFieldPostionLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var txtFieldPositions: AnimatableTextField!
    
    var advanceSearchClouser:(()->())?
    var positionClickClouser:(()->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        txtFieldPositions?.textAlignment = L102Language.isRTL ? .right : .left
        textFieldPostionLeadingConstraint?.constant = L102Language.isRTL ? 10 : 16

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func advanceSearchClicked(_ sender: UIButton) {
        advanceSearchClouser?()
    }
    
    @IBAction func positionClicked(_ sender: UIButton) {
        positionClickClouser?()
    }
    
}
