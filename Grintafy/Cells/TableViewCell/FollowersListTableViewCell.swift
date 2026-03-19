//
//  FollowersListTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 20/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
protocol DelegateIsFollowing {
    func btnFollowingPressed(indexpath : IndexPath? , isSelected : Bool?)
}

class FollowersListTableViewCell: UITableViewCell {
    
    //MARK:-  Outlets
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var imgFollowersList: GrintafyPlayerCardImageView?
    @IBOutlet weak var lblNameFollowersList: UILabel?
    @IBOutlet weak var lblUserNameFollowersList: UILabel?
    @IBOutlet weak var btnFollow: UIButton?
    @IBOutlet weak var lblRatingKeyy: UILabel!
    @IBOutlet weak var lblRatingg: UILabel!
    
    //MARK:-  Properties
    var indexPath : IndexPath?
    var delegate : DelegateIsFollowing?
    var isFollowingList: Bool?
    var isFollowing : Bool?
    var isOtherUserProfile : Bool?
    var isLikedByList = false
    var isWaitingDelay = false
    override func awakeFromNib() {
         super.awakeFromNib()
        
        imgFollowersList?.image = nil
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgFollowersList?.imageData = nil
        imgFollowersList?.image = nil
        
    }
    
    var item : FollowerFollowingData? {
        
        didSet {
            
            grintafyPlusIcon.isHidden = ^item?.grintafyPlus == false
            imgFollowersList?.image = nil
            imgFollowersList?.data = item
            let avgRating = ^item?.avgRating?.toFloat()
            lblRatingg?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            
            lblRatingKeyy?.isHidden = ^item?.isDeleted
            lblRatingKeyy?.text = L102Language.isRTL ? item?.position?.primary?.codeAr : item?.position?.primary?.codeEn
            
            if let img = item?.profilePicURL?.thumbnail {
                
                let imgUrl = URL(string : img)
                imgFollowersList?.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            }else{
                imgFollowersList?.image = ^item?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            self.imgFollowersList?.shield = ^item?.shield
            self.imgFollowersList?.isFemale = ^item?.isFemale

            isFollowing = item?.isFollowing
            lblNameFollowersList?.text = item?.fullName
            lblUserNameFollowersList?.text = "@\(^item?.userName)"
            
            
            if (item?._id != UserSingleton.shared.loggedInUser?.data?._id && ^item?.isDeleted == false) {
                
                btnFollowToggleVisibility(isHidden: false)
                
                if (item?.isFollowing == true) {
                    
                    setupButton(txtColor:AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1), backgroundColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), title: "string.following".localized)
                } else {
                    
                    setupButton(txtColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), backgroundColor: AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), title: "string.follow".localized)
                }
                
            } else {
                
                btnFollow?.isHidden = true
            }
        }
    }
    
    //MARK:- Setup Follow button
    
    func btnFollowToggleVisibility(isHidden : Bool) {
        
        btnFollow?.isHidden = isHidden
    }
    
    func setupButton(txtColor : UIColor , backgroundColor : UIColor , title : String) {
        
        btnFollow?.setBackgroundColor(backgroundColor, forState: .normal)
        btnFollow?.setTitleColor(txtColor, for: .normal)
        btnFollow?.setTitle(title, for: .normal)
    }
    
    //MARK:- Action Follow
    
    @IBAction func actionBtnFollow(_ sender: UIButton) {
        
        if isWaitingDelay{
            return
        }
        
        isWaitingDelay = true
        
        ez.runThisAfterDelay(seconds: 1) {
            self.isWaitingDelay = false
        }
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        delegate?.btnFollowingPressed(indexpath: indexPath , isSelected : isFollowing)
        
    }
}
