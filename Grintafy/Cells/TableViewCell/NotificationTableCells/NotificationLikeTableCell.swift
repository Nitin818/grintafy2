//
//  NotificationLikeTableCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 04/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions


class NotificationLikeTableCell: UITableViewCell {
    
    //MARK:- Outlets
    
    @IBOutlet weak var imgUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblNoti: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var imgNoti: UIImageView!
    @IBOutlet weak var lblSubNoti: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        lblSubNoti.text = ""
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgUser?.image = #imageLiteral(resourceName: "ic_place_holder")
        self.imgUser?.imageData = nil

    }
    
    //MARK: - Functions
    func configureColl(model : NotificationListModel ,indexpath : IndexPath?) {
        
        imgUser?.data = model.senderId
        if let imageUrl = model.senderId?.profilePicURL?.thumbnail {
            imgUser?.loadImageWithUrl(with: URL(string: imageUrl), completed: nil)
        } else {
            imgUser?.image = ^model.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        self.imgUser?.shield = ^model.senderId?.shield
        self.imgUser?.isFemale = ^model.senderId?.isFemale

        imgUser?.addTapGesture {[weak self] (gesture) in
            self?.openUserProfile(id : ^model.senderId?._id)
        }
        
        if let postData = model.PostData {
            
            switch (model.PostData?.feedType) {
                
            case "Text"? , "ScoreCard"?  ,"Location"? :
                checkImageAndTextFeed(model: postData)
                
                
            case "Media"? :
                checkVideoAndText(model: postData)
                
            default :
                break
            }
        }
        
        lblNoti?.text = L102Language.isRTL ? model.message?.ar : model.message?.en
        self.getTimeDifference(model: model)
    }
    
    //MARK: - Functions
    func configureCollForAdminImageNotification(model : NotificationListModel ,indexpath : IndexPath?) {
        
        imgUser?.data = model.senderId
        if let imageUrl = model.senderId?.profilePicURL?.thumbnail {
            imgUser?.loadImageWithUrl(with: URL(string: imageUrl), completed: nil)
        } else {
            imgUser?.image = ^model.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        self.imgUser?.shield = ^model.senderId?.shield
        self.imgUser?.isFemale = ^model.senderId?.isFemale

        imgUser?.addTapGesture {[weak self] (gesture) in
            self?.openUserProfile(id : ^model.senderId?._id)
        }
        
        if let imageURL = model.image {

            imgNoti?.loadImageWithUrl(with: URL(string : imageURL), completed: nil)
            
        }else {
        
            imgNoti?.image = nil
        }
        
        lblNoti?.text = model.title
        lblSubNoti?.text = L102Language.isRTL ? model.message?.ar : model.message?.en
        self.getTimeDifference(model: model)
    }
    
    //MARK: - check for data Content
    
    func checkImageAndTextFeed(model: PostData) {
    
        if model.activityImage?.count != 0 {
        
            if let imageURL = model.activityImage?[0].original {

                imgNoti?.loadImageWithUrl(with: URL(string : imageURL), completed: nil)
                
            }else {
            
                imgNoti?.image = nil
            }
            
        }
        
        imgNoti?.isHidden =  model.activityImage?.count == 0
        lblSubNoti?.text = model.textFeed
    
    }

    func checkVideoAndText(model: PostData) {
        
        if let imageURL =  model.activityImage?[0].thumbnail {
            
            imgNoti?.loadImageWithUrl(with: URL(string : imageURL), completed: nil)
            
        }else {
            
            imgNoti?.image = nil
        }
        
        imgNoti?.isHidden =  model.activityImage?.count == 0
        lblSubNoti?.text = model.textFeed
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


}
