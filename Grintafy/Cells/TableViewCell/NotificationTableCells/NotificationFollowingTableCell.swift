//
//  NotificationFollowingTableCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 04/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions
import ActiveLabel

protocol DelegateGetFieldDetails {
    func getFieldDetails(_ fieldId : String?)
}


class NotificationFollowingTableCell: UITableViewCell {
    
    //MARK:- Outlets
    
    @IBOutlet weak var imgUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblNoti: ActiveLabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet var constraintTitleHeight: NSLayoutConstraint!
    @IBOutlet var constraintNotifHeight: NSLayoutConstraint!
    
    var isShowFieldDetail : Bool?
    var delegate : DelegateGetFieldDetails?
    var model:NotificationListModel?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
    
        // Initialization code
        let customSendAGoodWishes = ActiveType.custom(pattern: "Send a private message for good wishes.".localized)
        let customClickHere = ActiveType.custom(pattern: "Click for more details and request to join".localized)
        
        lblNoti?.enabledTypes = [.url,customSendAGoodWishes,customClickHere]
        lblNoti?.customColor = [customSendAGoodWishes:AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)]
        
        lblNoti?.configureLinkAttribute = { (type,attributes,isSelected) in
            var atts = attributes
            let underLineColor: UIColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            _ = NSUnderlineStyle.single.rawValue
           
            atts[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.single.rawValue
            atts[NSAttributedString.Key.foregroundColor] = underLineColor
            atts[NSAttributedString.Key.underlineColor] = underLineColor
            
            return atts
        }
        
        self.lblNoti?.handleCustomTap(for: customSendAGoodWishes) { (url) in
            
            let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
            vc.idOfMultipleBirthday = ^self.model?._id
            vc.isNeedBackButton = true
            ez.topMostVC?.pushVC(vc)
            
        }
        
        self.lblNoti?.handleCustomTap(for: customClickHere) { (url) in
            
            let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
            vc.idOfMultipleGameAround = ^self.model?._id
            vc.isNeedBackButton = true
            ez.topMostVC?.pushVC(vc)
            
        }
        
        // tap Gesture on URL & userName
        self.lblNoti?.handleURLTap { [weak self] (url) in
            self?.openLinkInBrowser(url: url.absoluteString)
        }
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imgUser?.image = UIImage(named:"grintaLogo")
        self.imgUser?.imageData = nil

      //  imgUser.image = R.image.ic_place_holder()
    }
    
    //MARK: - Functions
    func configureColl(model : NotificationListModel ,indexpath : IndexPath ) {
                
        self.model = model
        print("isShowFieldDetail" ,^isShowFieldDetail)
        constraintTitleHeight?.constant = 0
        constraintNotifHeight?.isActive = true
        lblTitle?.text = model.title
        lblNoti?.textAlignment = L102Language.isRTL ? .right : .left
        
        model.isShowFieldDetail = ^isShowFieldDetail
        imgUser?.data = model

        let imageUrl = ^isShowFieldDetail ? model.groundId?.mainImage?.thumbnail : model.senderId?.profilePicURL?.thumbnail
        
        imgUser?.loadImageWithUrl(with: URL(string: ^imageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        
        self.imgUser?.shield = ^model.senderId?.shield
        self.imgUser?.isFemale = ^model.senderId?.isFemale

        imgUser?.addTapGesture {[weak self] (gesture) in
            
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
        
            ^self?.isShowFieldDetail ? self?.delegate?.getFieldDetails(^model.groundId?._id) : self?.openUserProfile(id : ^model.senderId?._id)
        }

        lblNoti?.text = L102Language.isRTL ? model.message?.ar : model.message?.en
        self.getTimeDifference(model: model)
    }
    
    // MARK: - getTimeDifference
    
    func getTimeDifference(model : NotificationListModel) {
        
        let date = model.timeStamp?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Int(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
        }
    }
    
    // func get Time Difference
    
    func offsetTimeCalculation (offset : Int , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: offset.toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
//        case .month:
//            self.timeSet(time: offset.toString + " " + "LabelTitle.Month".localized)
//        }
            
        case .month:
            if offset < 12 {
                self.timeSet(time: "\(Int(offset)) " + "LabelTitle.Month".localized)
            } else {
                offsetTimeCalculation(offset: offset / 12, type: .year)
            }
            
        case .year:
            self.timeSet(time: "\(Int(offset)) " + "LabelTitle.year".localized)
        }
        
    }
    
    func timeSet(time : String?) {
        
        lblTime?.text = time
    }
    
    //MARK: - Open User Profile
    
    func openUserProfile(id : String?) {
    
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
         ez.topMostVC?.pushVC(vc)
        
    }
    
    

    //MARK: - Open Browser
    func openLinkInBrowser (url : String) {
        
        var link = "http://"
        
        if url.contains("http") || url.contains("Http") {
            
            link = url
            
        }else {
            
            link.append(url)
            
        }
        
        guard let url = URL(string: link) else {
            return //be safe
        }
        
        DispatchQueue.main.async(execute: {
            
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
        })
    }


}
