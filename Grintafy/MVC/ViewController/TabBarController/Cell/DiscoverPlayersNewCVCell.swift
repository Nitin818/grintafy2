//
//  DiscoverPlayersNewCVCell.swift
//  Grintafy
//
//  Created by admin on 29/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class DiscoverPlayersNewCVCell: UICollectionViewCell {
    
    @IBOutlet weak var profileImgView: GrintafyPlayerCardImageView!
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var playerRatingView: HCSStarRatingView!
    @IBOutlet weak var rateLbl: UILabel!
    @IBOutlet weak var cityLbl: UILabel!
    @IBOutlet weak var btnFollowing: UIButton!
    @IBOutlet weak var btnInvite: UIButton!
    
    var followClouser:((Int)->())?
    var inviteClouser:((Int)->())?
    
    var item2 : PlayerIdData?  {
        didSet {
            
            userNameLbl?.text = item2?.fullName
            let avgRating = ^item2?.avgRating?.toFloat()
           // ratingLbl?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            
            profileImgView.data = item2
            if let imageUrl = item2?.profilePicURL?.thumbnail {
                profileImgView.loadImageWithUrl(with: URL(string: imageUrl), completed: nil)
                
            } else {
                profileImgView.image = #imageLiteral(resourceName: "ic_place_holder")
            }
            
            self.profileImgView?.shield = ^item2?.shield
            self.profileImgView?.isFemale = ^item2?.isFemale
            
            if L102Language.isRTL {
                playerRatingView?.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
            let rating = ^item2?.avgRating?.toFloat()
            playerRatingView?.value = CGFloat(rating)
            
            let playerRatedCount = ^item2?.ratedBy?.toString
            rateLbl?.text = "(\(playerRatedCount))"
            
            let cityStr = (L102Language.isRTL ? item2?.city?.ar : item2?.city?.en) ?? ""
            let dob = item2?.dob?.stringToFullDateFormat()
            let myAge = ^dob?.yearDifference
            _ = ["\(myAge)", "profileYrs".localized].joined(separator: " ")
            let ageGroup = checkAgeGroup(age:myAge)
            cityLbl?.text = " · " + cityStr + " · " + ageGroup
            btnInvite?.setTitle("InvitePlayers".localized, for: .normal)
            updateFollowBtn(following: item2?.isFollowing ?? false)
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func updateFollowBtn(following:Bool){
        if following == true{
            btnFollowing?.setTitle("string.following".localized, for: .normal)
        }else{
            btnFollowing?.setTitle("string.follow".localized, for: .normal)
        }
    }
    
    
    @IBAction func followedClick(_ sender: UIButton) {
        followClouser?(sender.tag)
    }
    
    @IBAction func btnInviteClicked(_ sender: UIButton) {
        inviteClouser?(sender.tag)
    }
    
    func checkAgeGroup(age:Int) -> String{
        if age >= 13 && age < 14{
            return "U14"
        }else if age >= 14 && age < 15{
            return "U15"
        }else if age >= 15 && age < 16{
            return "U16"
        }else if age >= 16 && age < 17{
            return "U17"
        }else if age >= 17 && age < 18{
            return "U18"
        }else if age >= 18 && age < 19{
            return "U19"
        }else if age >= 19 && age < 20{
            return "U20"
        }else if age >= 20 && age < 24{
            return "20+"
        }else if age >= 24{
            return "24+"
        }
        return "U13"
    }
    
}
