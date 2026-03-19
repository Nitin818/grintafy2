//
//  AchievmentJourneyInfoTblCell.swift
//  Grintafy
//
//  Created by admin on 28/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit

class AchievmentJourneyInfoTblCell: UITableViewCell {

    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblPoints: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
