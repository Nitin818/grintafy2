//
//  AchievmentSummaryInfoTblCell.swift
//  Grintafy
//
//  Created by admin on 03/10/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchievmentSummaryInfoTblCell: UITableViewCell {
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblPoints: UILabel!
    @IBOutlet weak var lblDesc: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
