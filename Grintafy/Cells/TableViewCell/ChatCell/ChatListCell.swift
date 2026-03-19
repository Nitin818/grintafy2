//
//  ChatListCell.swift
//  CapCrop
//
//  Created by cbl20 on 5/10/18.
//  Copyright © 2018 Codebrew. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions

protocol ChatListCellDelegate: class {
    func didPressLong(chatId: String?, indexPath: IndexPath?)
}

class ChatListCell: UITableViewCell {
    
    //MARK:- Outlets
    @IBOutlet weak var girirntafyPlusIcon: UIImageView!
    @IBOutlet var imgChatSenderRound: UIImageView!
    @IBOutlet weak var imgChatSender: GrintafyPlayerCardImageView!
    
    @IBOutlet weak var lblSenderName: UILabel?
    @IBOutlet weak var lblLastMessage: UILabel?
    @IBOutlet weak var lblUnreadMessageCount: UILabel?
    @IBOutlet weak var lblChatTime: UILabel?
    @IBOutlet weak var viewChatCount: UIView?
    @IBOutlet weak var lblTimerValue: UILabel!
    
    //MARK:- Properties
    var chatType : ChatType = .individual
    var customGroup: ChatGroup? {
        didSet {
            configureForCustomGroup()
        }
    }
    
    weak var delegate: ChatListCellDelegate?
    var indexPath: IndexPath?
    var chatId: String?
    
    var item : ChatMessages? {
        didSet {
            chatId = chatType == .gameGroup ? item?.chatId : item?.id
            lblTimerValue.isHidden = (chatType != .gameGroup || !(^item?.isTimer))
            if (chatType != .gameGroup || !(^item?.isTimer)) {
                lblTimerValue.text = ""
            }
            
            girirntafyPlusIcon?.isHidden = ^item?.senderId?.grintafyPlus == false
            
            if chatType == .individual{
                
//                imgChatSender.image = nil
                
                setupSenderData(item?.senderId?.profilePicURL?.original, item?.senderId?.profilePicURL?.thumbnail, item?.senderId?.fullName)
//                imgChatSender.shield = /item?.senderId?.shield
//                imgChatSender.isFemale = /item?.senderId?.isFemale
                
            }
            else if chatType == .customGroup{
                setupSenderData(item?.gameId?.coverPic?.original, item?.gameId?.coverPic?.thumbnail, item?.gameId?.title)
            }
            else{
                setupSenderDataPast(item?.gameId?.coverPic?.original, item?.gameId?.coverPic?.thumbnail, item?.gameId?.title)
            }
            
            setLastMessage(type: item?.type, text: item?.lastMessage, name: item?.playData, info: nil, mediaMsg: item?.mediaMsg, languageMsg:item?.languageMsg)
            lblUnreadMessageCount?.isHidden = item?.unreadCount == 0 ? true : false
            lblLastMessage?.textColor = ^item?.unreadCount == 0 ? #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1) :  #colorLiteral(red: 0, green: 0.8235294118, blue: 0.4509803922, alpha: 1) 
            viewChatCount?.cornerRadiusCustom  = ^viewChatCount?.frame.width / 2
            viewChatCount?.isHidden = ^lblUnreadMessageCount?.isHidden
            lblUnreadMessageCount?.text = ^item?.unreadCount?.toString
            let isToday =  ^item?.date?.toString.miliSecondToDateString(format: DateFormat.yyyy_MM_dd3.get()).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
            
            let sentAt = item?.date?.toString.miliSecondToDateString(format: !(^isToday) ? DateFormat.chatDate.get()  : DateFormat.hh_mm_a.get())
            lblChatTime?.text = ^sentAt
            self.setNeedsLayout()
            self.layoutIfNeeded()
        }
    }
    
    override func prepareForReuse() {
        
        self.imgChatSenderRound?.image = nil
        self.imgChatSender?.image = nil
        self.imgChatSender?.imageData = nil
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblLastMessage?.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        lblLastMessage?.textAlignment = L102Language.isRTL ? .right : .left
        self.addLongPressGesture { [weak self] (gesture) in
            self?.delegate?.didPressLong(chatId: self?.chatId, indexPath: self?.indexPath)
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        viewChatCount?.cornerRadiusCustom  = ^viewChatCount?.frame.width/2
    }
    
    func configureForCustomGroup() {
        guard let customGroup = customGroup else { return }
        
        chatId = customGroup._id
        chatType = .customGroup
        imgChatSender?.cornerRadiusCustom = 2.0
        lblTimerValue.isHidden = true
        
        setupSenderData(customGroup.chatId?.groupImage?.original, customGroup.chatId?.groupImage?.thumbnail, ^customGroup.chatId?.groupName)
        
        setLastMessage(type: customGroup.type, text: customGroup.lastMessage, name: customGroup.playData, info: customGroup.info, mediaMsg: customGroup.mediaMsg,  languageMsg:nil)
        lblUnreadMessageCount?.isHidden = customGroup.unreadCount == 0 ? true : false
        lblLastMessage?.textColor = ^customGroup.unreadCount == 0 ? #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1) :  #colorLiteral(red: 0, green: 0.8235294118, blue: 0.4509803922, alpha: 1)
        viewChatCount?.cornerRadiusCustom  = ^viewChatCount?.frame.width / 2
        viewChatCount?.isHidden = ^lblUnreadMessageCount?.isHidden
        lblUnreadMessageCount?.text = ^customGroup.unreadCount.toString
        let isToday =  ^customGroup.date.toString.miliSecondToDateString(format: DateFormat.yyyy_MM_dd3.get()).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
        
        let sentAt = customGroup.date.toString.miliSecondToDateString(format: !(^isToday) ? DateFormat.chatDate.get()  : DateFormat.hh_mm_a.get())
        lblChatTime?.text = ^sentAt
        self.setNeedsLayout()
        self.layoutIfNeeded()
    }
    
    ///Setup Chat Image and name
    func setupSenderData(_ imgOriginal : String? , _ imgThumbnail : String?, _ fullName: String?) {
        
//        imgChatSender?.image = R.image.ic_place_holder()
        imgChatSender.data = item
        if let img = imgThumbnail, !img.isEmpty {
            imgChatSender?.sd_setImage(with: URL(string:img),
                                       placeholderImage: ^item?.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                                       options: .highPriority, completed: nil)
            self.imgChatSender?.shield = ^item?.senderId?.shield
            self.imgChatSender?.isFemale = ^item?.senderId?.isFemale

        }else{
            imgChatSender.image = ^item?.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            self.imgChatSender?.shield = ^item?.senderId?.shield
            self.imgChatSender?.isFemale = ^item?.senderId?.isFemale

        }
        
//        self.imgChatSender?.shield = /customGroup?.chatId?.shield
//        self.imgChatSender?.isFemale = /customGroup?.chatId?.isFemale

        imgChatSenderRound.isHidden = true
        lblSenderName?.text = fullName
    }
    
    ///Setup Chat Image and name
    func setupSenderDataPast(_ imgOriginal : String? , _ imgThumbnail : String?, _ fullName: String?) {
        
        imgChatSenderRound?.image = #imageLiteral(resourceName: "gameBg")
        if let img = imgThumbnail, !img.isEmpty {
            imgChatSenderRound?.loadImageWithUrl(with: URL(string:img),
                                            placeholderImage: R.image.ic_place_holder(),
                                            options: .highPriority, completed: nil)
        }
        
        imgChatSender?.isHidden = true
        imgChatSenderRound?.isHidden = false
        lblSenderName?.text = fullName
    }
    
    func setLastMessage(type: MessageType?, text: String?, name: String?, info: InfoMessage?, mediaMsg: InfoMessage?, languageMsg : InfoMessage? ) {
        
        guard let msgType = type else { return }
        
        switch msgType {
            
        case .text:
            lblLastMessage?.text = text
            
        case .info:
            if let info = info {
                lblLastMessage?.text = L102Language.isRTL ? info.ar : info.en
                
            } else {
                lblLastMessage?.text = text
            }
            
        case .links :
            
         let  arr = languageMsg?.ar?.split("\n")
            lblLastMessage?.text =  L102Language.isRTL ? arr?.first:  languageMsg?.en
            
            
        default:
            lblLastMessage?.text = L102Language.isRTL ? "\u{200E}\(^mediaMsg?.ar) \(^name)" : "\(^name) \(^mediaMsg?.en)"
        }
    }
}

class GroupChatListCell: ChatListCell {
    
    //Only to seprate the shapes of image view.
    @IBOutlet weak var imgGroupOrGameImage: UIImageView?
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    ///Setup Chat Image and name
    override func setupSenderData(_ imgOriginal : String? , _ imgThumbnail : String?, _ fullName: String?) {
        var placeholderImage = R.image.gameBg()
        if chatType == .gameGroup {
            placeholderImage = R.image.gameBg()
        }
        else {
            placeholderImage = R.image.ic_chat_group1()
        }
        imgGroupOrGameImage?.image = placeholderImage
        if let img = imgThumbnail, !img.isEmpty {
            imgGroupOrGameImage?.loadImageWithUrl(with: URL(string:img),
                                             placeholderImage: placeholderImage,
                                             options: .highPriority, completed: nil)
        }
        lblSenderName?.text = fullName
    }
}


