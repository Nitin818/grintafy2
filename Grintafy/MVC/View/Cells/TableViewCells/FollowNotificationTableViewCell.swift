//
//  FollowNotificationTableViewCell.swift
//  Grintafy
//
//  Created by admin on 05/07/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class FollowNotificationTableViewCell: BirthdayNotificationTableViewCell {

    @IBOutlet weak var btnNotYet: UIButton!
    @IBOutlet weak var btnFollow: UIButtonGreenColor!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        btnNotYet.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnNotYet.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    override func configureColl(model: NotificationListModel, indexpath: IndexPath) {
        
        notificationModel = model
       
        print("isShowFieldDetail" ,^isShowFieldDetail)
        lblNoti.textAlignment = L102Language.isRTL ? .right : .left
        
         let imageUrl = ^isShowFieldDetail ? model.groundId?.mainImage?.thumbnail : model.senderId?.profilePicURL?.thumbnail
            imgUser.loadImageWithUrl(with: URL(string: ^imageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        
        self.imgUser.data = model
        self.imgUser?.shield = ^model.senderId?.shield
        self.imgUser?.isFemale = ^model.senderId?.isFemale

        imgUser?.addTapGesture {[weak self] (gesture) in
            
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
        
            self?.openUserProfile(id : ^model.senderId?._id)
        }

        lblNoti.text = (L102Language.isRTL ? ^model.message?.ar : ^model.message?.en)//"\u{202A}\(L102Language.isRTL ? /model.message?.ar : /model.message?.en)\u{202C}"

        self.getTimeDifference(model: model)
                
    }
    
}
