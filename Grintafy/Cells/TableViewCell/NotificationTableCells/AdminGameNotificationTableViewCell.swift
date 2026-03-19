//
//  AdminGameNotificationTableViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 08/02/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class AdminGameNotificationTableViewCell: NotifcationRequestTableCell {

    @IBOutlet weak var lblNotificationSubtitle: LabelRadioTitle!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    override func configureColl(model: NotificationListModel, indexpath: IndexPath, isRequestAction: Bool, type: String) {
        super.configureColl(model: model, indexpath: indexpath, isRequestAction: isRequestAction, type: type)
        
        lblNoti?.text = model.title
        lblNotificationSubtitle?.text = L102Language.isRTL ? model.message?.ar : model.message?.en

    }
    
}
