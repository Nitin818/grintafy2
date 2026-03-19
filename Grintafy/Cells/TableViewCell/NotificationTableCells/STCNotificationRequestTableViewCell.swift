//
//  STCNotificationRequestTableViewCell.swift
//  Grintafy
//
//  Created by Interns on 29/09/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class STCNotificationRequestTableViewCell: NotifcationRequestTableCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        

        btnAccept.setTitle("Pay Online".localized, for: .normal)
        btnAccept.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
//        btnAccept.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_online_card") : #imageLiteral(resourceName: "ic_online_card_black"), for: .normal)
        
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

      
    }
  

}
