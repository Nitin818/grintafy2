//
//  InviteResultsTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 30/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import EZSwiftExtensions
import UIKit
protocol DelegateIsInvited {
    
    func btnInvitePressed(indexPath: IndexPath?, isRemoveRequest: Bool)
    
}

class InviteResultsTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var imgUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblUserRating: UILabel!
    
    @IBOutlet weak var btnInvite: UIButton!
    
    @IBOutlet weak var ratingViewPlayer :HCSStarRatingView!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgUser?.image = nil
        self.imgUser?.imageData = nil

    }
    
    var isWaitingDelay = false
    var indexPath : IndexPath?
    var delegate : DelegateIsInvited?
    var item : UserList? {
        didSet {
            
            self.imgUser.image = nil
            
            imgUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            imgUser.data = item
            if let img = item?.profilePicURL?.thumbnail {
                
                let imgUrl = URL(string : img)
                imgUser.loadImageWithUrl(with: imgUrl)
                self.imgUser?.shield = ^item?.shield
                self.imgUser?.isFemale = ^item?.isFemale
                
            } else {
                
                imgUser.image = ^item?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                self.imgUser?.shield = ^item?.shield
                self.imgUser?.isFemale = ^item?.isFemale

            }
            
            grintafyPlusIcon?.isHidden = ^item?.grintafyPlus == false

//            lblUserName.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
//            lblUserRating.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)

            lblUserName.text = item?.fullName
            let avgRating = ^item?.avgRating?.toFloat()
            lblUserRating.text = String(format: "%.0f", (^(avgRating) * 20))
            lblPosition.text = ^item?.position?.primary?.codeEn
            
//            ratingViewPlayer?.value = CGFloat(avgRating)
//            print("Is Invited",item?.isInvited)
//            print("Is Requested",item?.isRequested)
//            print("Is Accepted",item?.isAccepted)
       
            if (^item?.isInvited || ^item?.isRequested || ^item?.isAccepted) {
                
                if ^item?.isAccepted{
                    
                    let titleText =   "Joined_invite".localized
                    btnInvite.setTitle( titleText, for: .normal)
                    
                }else{
                    
                     let titleText = ^item?.isInvited ? "string.invited".localized : (^item?.isAccepted ? "Joined_invite".localized : "Requested".localized)
                    btnInvite.setTitle( titleText, for: .normal)

                }
              
               // btnInvite.setTitle( titleText, for: .normal)
                btnInvite.backgroundColor =  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
                btnInvite.setTitleColor(UIColor.white, for: .normal)
//                btnInvite.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                btnInvite.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) :  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
                
            } else {
                
                btnInvite.setTitle("buttonTitle.invite".localized , for: .normal)
                btnInvite.backgroundColor = UIColor.clear
                btnInvite.setTitleColor(#colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1), for: .normal)
//                btnInvite.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) :  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
//                btnInvite.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                btnInvite.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
                
            }
        }
        
    }

    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if L102Language.isRTL {
            ratingViewPlayer?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    //MARK:- Action Invite
    @IBAction func actionBtnInvite(_ sender: UIButton) {
        
        if (isWaitingDelay){
            return
        }
        
        isWaitingDelay = true
        
        if(sender.titleLabel?.text == "buttonTitle.invite".localized) {
            
            delegate?.btnInvitePressed(indexPath: self.indexPath, isRemoveRequest: false)
            sender.setTitle("string.invited".localized , for: .normal)
            btnInvite.backgroundColor =  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            btnInvite.setTitleColor(UIColor.white, for: .normal)
        }
        else {
            delegate?.btnInvitePressed(indexPath: self.indexPath, isRemoveRequest: true)
        }
        
        ez.runThisAfterDelay(seconds: 1) {
            
            self.isWaitingDelay = false
        }
    }
    
}
