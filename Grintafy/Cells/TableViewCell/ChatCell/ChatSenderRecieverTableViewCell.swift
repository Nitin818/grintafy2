//
//  ChatRecieverTableViewCell.swift
//  ArabLife
//
//  Created by OSX on 02/01/18.
//  Copyright © 2018 OSX. All rights reserved.

// For Both Sender and Receiver

import UIKit
import IBAnimatable

class ChatSenderRecieverTableViewCell: UITableViewCell {

    //MARK:- Outlets
    @IBOutlet weak var lblMessage: SRCopyableLabel?
    @IBOutlet weak var lblSenderName: UILabel?
    @IBOutlet weak var lblMessageTime: UILabel?
    @IBOutlet weak var lblChatDate: UILabel?
    @IBOutlet weak var chatTimeViewHeightConstraint: NSLayoutConstraint?
    @IBOutlet var imgBubbleCorner: UIImageView?
    @IBOutlet var subViewChatBubble: AnimatableView?
    
    //MARK:- Properties
    var hasAddedGesture = false
    var indexPath: IndexPath?
    var item : ChatMessage? {
        didSet{
            
            
            lblMessage?.text = ^item?.text
            lblMessage?.font = R.font.circularStdBook(size: 14.0)
            lblSenderName?.font = R.font.circularStdBold(size: 14.0)
            if let chatSenderObj = item?.senderId {
                
                lblSenderName?.text = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? "You".localized : ^chatSenderObj.fullName
                lblSenderName?.textColor = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? .white : item?.color
            } else {
                lblSenderName?.text = ^item?.senderId2 == UserSingleton.shared.loggedInUser?.data?._id ? "You".localized : ^item?.fullName
                lblSenderName?.textColor = item?.color
            }
            
            
            let sentAt = item?.date?.toString.miliSecondToDateStringWithLocale(format: DateFormat.hh_mm_a.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue))
            lblMessageTime?.text = ^sentAt
            
             let isToday =  ^item?.date?.toString.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
            
            let date = ^isToday ? "Today".localized : (^item?.date?.toString.miliSecondToDateStringWithLocale(format: DateFormat.chatDate.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)))
            
            lblChatDate?.text = ^date
            
            if L102Language.isRTL, let chatSenderObj = item?.senderId {
                if #available(iOS 10.0, *) {
                    imgBubbleCorner?.image = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? #imageLiteral(resourceName: "grey").withHorizontallyFlippedOrientation() : #imageLiteral(resourceName: "white").withHorizontallyFlippedOrientation()
                } else {
                    imgBubbleCorner?.transform = CGAffineTransform(scaleX: -1, y: 1)
                }
                subViewChatBubble?.cornerSides = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? [.topRight, .bottomRight , .bottomLeft] : [.topLeft, .bottomRight , .bottomLeft]
            }
        }
    }
    
    //Func open URL
    func openURL(url : URL?) {
        guard let url = url else {return}
        Utility.shared.openLinkInBrowser(url: url)
    }
}
