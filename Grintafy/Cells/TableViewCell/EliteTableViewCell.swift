//
//  EliteTableViewCell.swift
//  Grintafy
//
//  Created by Apple on 06/11/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class EliteTableViewCell: UITableViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
