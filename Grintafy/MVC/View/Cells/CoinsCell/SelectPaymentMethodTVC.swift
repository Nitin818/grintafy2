//
//  SelectPaymentMethodTVC.swift
//  Grintafy
//
//  Created by Admin on 07/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class SelectPaymentMethodTVC: UITableViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func actionSelected(_ sender : UIButton){
        sender.isSelected = !sender.isSelected
    }
}
