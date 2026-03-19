//
//  InviteViaGroupCell.swift
//  Grintafy
//
//  Created by Apple on 16/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class InviteViaGroupCell: UITableViewCell {

    @IBOutlet weak var lblGroupName: UILabel?
    @IBOutlet weak var lblGroupDetail: UILabel?
    @IBOutlet weak var lblGroupDate: UILabel?
    @IBOutlet weak var imgViewGroup: UIImageView?
    @IBOutlet weak var bgView: UIView?
    @IBOutlet weak var dimView: UIView!
    
    var groupDetail: ChatGroup? {
        didSet {
            configureCell()
        }
    }
    
    func configureCell() {
        
        lblGroupName?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        lblGroupDetail?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
//        lblUserName.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        let isToday =  ^groupDetail?.date.toString.miliSecondToDateString(format: DateFormat.yyyy_MM_dd3.get()).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
        
        lblGroupName?.text = groupDetail?.groupName
        let info = groupDetail?.lastMsg
        lblGroupDetail?.text = L102Language.isRTL ? info?.ar : info?.en
        lblGroupDate?.text = groupDetail?.date.toString.miliSecondToDateString(format: !(^isToday) ? DateFormat.chatDate.get()  : DateFormat.hh_mm_a.get())
        imgViewGroup?.setImage(groupDetail?.groupImage?.thumbnail)
        bgView?.backgroundColor = ^groupDetail?.isSelected ? AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1) : AppMode.isDarkMode ? .clear : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        
        if groupDetail?.disableChat == true{
            dimView.isHidden = false
        }else{
            dimView.isHidden = true
        }
    }

}
