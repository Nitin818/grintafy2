//
//  BaseMessageCell.swift
//  Grintafy
//
//  Created by sandeep on 18/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

protocol MessageCellDelegate: class {
    func playAudio(indexPath: IndexPath?, item : ChatMessage?, sender: UIButton)
    func pauseAudio(indexPath: IndexPath?)
    func resetAudio(indexPath: IndexPath?)
    func playVideo(url: URL?)
    func showImageViewer(original: String?, thumbnail:String?, refernceView : UIView, thumbnailImg: UIImage?, caption: String?)
    func openGoogleMapApp(latitude: Double , longitude: Double)
}

var commonGameId = ""


class BaseMessageCell: UITableViewCell {

    //MARK:- Outlets
    @IBOutlet weak var lblMessageTime: SRCopyableLabel?
    @IBOutlet var imgBubbleCorner: UIImageView?
    @IBOutlet var imgBubbleSenderCorner: UIImageView?
    @IBOutlet var subViewChatBubble: AnimatableView?
    @IBOutlet var subViewChatSenderBubble: AnimatableView?
    @IBOutlet var subViewChatSender2Bubble: AnimatableView?
    @IBOutlet weak var lblChatDate: UILabel?
    @IBOutlet weak var chatTimeViewHeightConstraint: NSLayoutConstraint?
    @IBOutlet weak var lblSenderName: UILabel?
    @IBOutlet var imgSentStatus: UIImageView?
    @IBOutlet weak var senderNameHeight: NSLayoutConstraint?
    
    weak var delegate: MessageCellDelegate?
    var hasAddedGesture = false
    var indexPath: IndexPath?
    var item : ChatMessage? {
        didSet{
            configureCellUI()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.semanticContentAttribute = .forceLeftToRight
        self.semanticContentAttribute = .forceLeftToRight
        self.subViewChatBubble?.semanticContentAttribute = .forceLeftToRight
        
        self.imgBubbleSenderCorner?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_patch_new") : #imageLiteral(resourceName: "grey")
        self.subViewChatSenderBubble?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.8588235294, green: 0.9803921569, blue: 0.7568627451, alpha: 1)
        self.subViewChatSender2Bubble?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.8588235294, green: 0.9803921569, blue: 0.7568627451, alpha: 1)
//        self.subViewChatBubble?.backgroundColor = AppMode.isDarkMode ? .red : .black
    }
    
    func configureCellUI() {
        let sentAt = item?.date?.toString.miliSecondToDateStringWithLocale(format: DateFormat.hh_mm_a.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue))
        lblMessageTime?.text = ^sentAt
        
        if L102Language.isRTL, let chatSenderObj = item?.senderId {
//            if #available(iOS 10.0, *) {
//                imgBubbleCorner?.image = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? #imageLiteral(resourceName: "grey").withHorizontallyFlippedOrientation() : #imageLiteral(resourceName: "white").withHorizontallyFlippedOrientation()
//            } else {
//                imgBubbleCorner?.transform = CGAffineTransform(scaleX: -1, y: 1)
//            }
//            subViewChatBubble?.cornerSides = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? [.topRight, .bottomRight , .bottomLeft] : [.topLeft, .bottomRight , .bottomLeft]
        }
        
        let isToday =  ^item?.date?.toString.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
        
        let date = ^isToday ? "Today".localized : (^item?.date?.toString.miliSecondToDateStringWithLocale(format: DateFormat.chatDate.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)))
        
        lblChatDate?.text = ^date
        
        if let chatSenderObj = item?.senderId {
            
            lblSenderName?.text = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? "You".localized : ^chatSenderObj.fullName
            lblSenderName?.textColor = chatSenderObj._id == UserSingleton.shared.loggedInUser?.data?._id ? UIColor(red: 0, green: 0, blue: 0, alpha: 0.3) : item?.color
        } else {
            lblSenderName?.text = ^item?.senderId2 == UserSingleton.shared.loggedInUser?.data?._id ? "You".localized : ^item?.fullName
            lblSenderName?.textColor = item?.color
        }
        
        updateStatus(status: item?.messageStatus ?? .waiting)
    }
    
    func updateStatus(status: MessageStatus) {
        
        switch status {
        case .waiting:
            imgSentStatus?.image = R.image.ic_clock()
            
        case .sent:
            imgSentStatus?.image = R.image.ic_sent_msg()
            
        case .delivered:
            imgSentStatus?.image = R.image.ic_recieved_msgCopy()
            
        case .seen:
            imgSentStatus?.image = R.image.ic_recieved_msg_img()
        }
    }
    
    //Func open URL
    func openURL(url : URL?) {
        guard let url = url else {return}
        Utility.shared.openLinkInBrowser(url: url)
    }
}
