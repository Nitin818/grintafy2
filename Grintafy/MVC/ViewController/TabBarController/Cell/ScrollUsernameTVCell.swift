//
//  ScrollUsernameTVCell.swift
//  Grintafy
//
//  Created by admin on 19/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class ScrollUsernameTVCell: UITableViewCell {

    @IBOutlet weak var lblHi: UILabel!
    @IBOutlet weak var lblUsername: UILabel!
    @IBOutlet weak var stackBottomConstraint: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
