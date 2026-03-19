//
//  BirthdayNotificationTableViewCell.swift
//  Grintafy
//
//  Created by admin on 08/06/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import ActiveLabel
import IBAnimatable
//import GrowingTextView

class BirthdayNotificationTableViewCell: NotificationFollowingTableCell,UITextViewDelegate {

    @IBOutlet weak var hConstraintMsg: NSLayoutConstraint!
    @IBOutlet weak var imageVewEditIIcon: UIImageView!
    @IBOutlet weak var btnSend: UIButtonGreenColor!
    @IBOutlet weak var textFieldMessage: TextFieldDropDown!
    @IBOutlet weak var textViewMessage:GrowingTextView!

    override func awakeFromNib() {

        textViewMessage?.tintColor = UIColor.white
        textViewMessage?.placeholder = "Happy Birthday !".localized
        textViewMessage?.placeholderColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor.darkGray
        textViewMessage?.delegate = self
        // Initialization code
    }
    
    var notificationModel:NotificationListModel?
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        textViewMessage?.text = ""
        imageVewEditIIcon?.isHidden = false
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    override func configureColl(model: NotificationListModel, indexpath: IndexPath) {
        
        notificationModel = model
        
        textViewMessage?.text = model.birthdayMessageText
        imageVewEditIIcon?.isHidden = !(^textViewMessage.text?.isEmpty)

        
        if L102Language.isRTL{
            textFieldMessage?.textAlignment = .right
            textViewMessage?.textAlignment = .right
        }else{
            textFieldMessage?.textAlignment = .left
            textViewMessage?.textAlignment = .left
        }
        
        textFieldMessage?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        textFieldMessage?.placeHolderColor2 = AppMode.isDarkMode ? UIColor.lightGray : UIColor.darkGray
        
        print("isShowFieldDetail" ,^isShowFieldDetail)
        lblNoti?.textAlignment = L102Language.isRTL ? .right : .left
        
         let imageUrl = ^isShowFieldDetail ? model.groundId?.mainImage?.thumbnail : model.senderId?.profilePicURL?.thumbnail
            imgUser?.loadImageWithUrl(with: URL(string: ^imageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        
        imgUser?.data = model
        self.imgUser?.shield = ^model.senderId?.shield
        self.imgUser?.isFemale = ^model.senderId?.isFemale

        imgUser?.addTapGesture {[weak self] (gesture) in
            
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
        
            self?.openUserProfile(id : ^model.senderId?._id)
        }

//        let customType = ActiveType.custom(pattern: "^.(\\b\(/model.senderId?.fullName)\\b)?.$") //Regex that looks for "with"
//        lblNoti.enabledTypes = [customType]
        lblNoti?.text = "\u{202A}\(L102Language.isRTL ? ^model.message?.ar : ^model.message?.en)\u{202C}"
//        lblNoti.customColor[customType] = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        lblNoti.handleCustomTap(for: customType) { [weak self] element in
//
//            if Utility.shared.guestLogin() {
//                Utility.shared.showGuestLoginPopUp()
//                return
//            }
//
//            self?.openUserProfile(id : /model.senderId?._id)
//        }
        
        self.getTimeDifference(model: model)
        
//        self.hConstraintMsg.constant = self.lblNoti.frame.size.height + 16
        
    }
   
    
    func textViewDidChange(_ textView: UITextView) {
        imageVewEditIIcon?.isHidden = !(^textViewMessage.text?.isEmpty)

        notificationModel?.birthdayMessageText = textView.text
    }
    
    
    @IBAction func didChanngeMessage(_ sender: UITextField) {
        
        imageVewEditIIcon?.isHidden = !(^textFieldMessage.text?.isEmpty)
        
    }
    
}
