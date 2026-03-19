//
//  LiveCommentCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 3/4/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class LiveCommentCell: UITableViewCell {

    @IBOutlet var imgProfile: GrintafyPlayerCardImageView!
    @IBOutlet var lblUsername: UILabel!
    @IBOutlet var lblTime: UILabel!
    @IBOutlet var lblComment: UILabel!
    
    var comment: LiveComment? {
        didSet {
            configureCell()
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgProfile?.image = nil
        imgProfile?.imageData = nil
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    func configureCell() {
        lblUsername.text = comment?.fullName
        lblComment.text = comment?.text
        setTimeDuration()
        
        imgProfile.data = comment
        imgProfile.image = ^comment?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        if let imageUrl = comment?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
            imgProfile.sd_imageIndicator = SDWebImageActivityIndicator.gray
            imgProfile.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            self.imgProfile?.shield = ^comment?.shield
            self.imgProfile?.isFemale = ^comment?.isFemale

        }
    }
    
    // MARK: - getTimeDifference
    func setTimeDuration() {
        
        let date = comment?.date?.dateFull
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
        }
    }
    
    // func get Time Difference
    func offsetTimeCalculation (offset : Double , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
//        case .month:
//            self.timeSet(time: Int(offset).toString + " " + "LabelTitle.Month".localized)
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
        lblTime.text = time
    }
}
