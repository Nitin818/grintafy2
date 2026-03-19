//
//  DescriptionTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 16/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class DescriptionTableViewCell: UITableViewCell {

    @IBOutlet weak var lblText: LabelTitleGreen!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
