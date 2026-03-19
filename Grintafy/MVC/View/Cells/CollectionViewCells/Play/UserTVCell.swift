//
//  UserTVCell.swift
//  Grintafy
//
//  Created by admin on 29/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class UserTVCell: UITableViewCell {
    
    @IBOutlet weak var shieldUserImgView: GrintafyPlayerCardImageView!
    @IBOutlet weak var playerNameLbl: UILabel!
    @IBOutlet weak var ratingLbl: UILabel!
    @IBOutlet weak var keyPositionLbl: UILabel!
    @IBOutlet weak var chatBtn: UIButton!
    @IBOutlet weak var lblCaptainStatus: UILabel!
    @IBOutlet weak var viewCaptainStatus: UIView!
    
    var chatJoinedHidden = false
    
    var item2 : PlayerIdData?  {
        didSet {
            
            if item2?.label != ""{
                viewCaptainStatus?.isHidden = false
                switch item2?.label {
                case "captainA":
                    lblCaptainStatus?.text = "Captain A".localized
                case "captainB":
                    lblCaptainStatus?.text = "Captain B".localized
                case "teamA":
                    lblCaptainStatus?.text = "Team A".localized
                case "teamB":
                    lblCaptainStatus?.text = "Team B".localized
                default:
                    viewCaptainStatus?.isHidden = true
                }
               // lblCaptainStatus?.text = item2?.label
            }else{
                viewCaptainStatus?.isHidden = true
            }
 
           // grintafyPlusIcon?.isHidden = ^item2?.grintafyPlus == false
            keyPositionLbl?.isHidden = ^item2?.isDeleted
            playerNameLbl?.text = item2?.fullName
            keyPositionLbl?.text = L102Language.isRTL ? item2?.position?.primary?.codeAr : item2?.position?.primary?.codeEn
            
            let avgRating = ^item2?.avgRating?.toFloat()
            ratingLbl?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            
            if chatJoinedHidden == false{
                chatBtn?.isHidden = ^UserSingleton.shared.loggedInUser?.data?._id == ^item2?._id || ^item2?.isDeleted
            }else{
                chatBtn?.isHidden = false
            }
            
            shieldUserImgView?.data = item2
            if let img = item2?.profilePicUrl?.thumbnail {
                shieldUserImgView?.updateProfileImage(img)
            } else {
                shieldUserImgView?.image = ^self.item2?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            if (^self.item2?.isDeleted){
                self.shieldUserImgView?.borderLayerColor = UIColor.init(hexString: "#656565")

            }else{
                self.shieldUserImgView?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            }
            
            self.shieldUserImgView?.shield = ^self.item2?.shield
            self.shieldUserImgView?.isFemale = ^self.item2?.isFemale

        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        shieldUserImgView?.image = nil
        self.shieldUserImgView?.imageData = nil

    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        shieldUserImgView?.addTapGesture(action: { [weak self] (gesture) in
            self?.item2 == nil ? self?.item2?.openOtherUserProfile() : self?.item2?.openOtherUserProfile()
        })

        backgroundColor = .clear
        contentView.backgroundColor = .clear
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func openChat(_ sender: Any) {
        guard let player = item2 else {
            return
        }
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        
        vc.recieverData = (id : player._id , name : ^player.fullName, profilePicURL : ^player.profilePicUrl?.thumbnail)
//        vc.shield = /item?.shield
        vc.isFemale = item2 == nil ? ^item2?.isFemale : ^item2?.isFemale
        ez.topMostVC?.pushVC(vc)
    }
    
}
