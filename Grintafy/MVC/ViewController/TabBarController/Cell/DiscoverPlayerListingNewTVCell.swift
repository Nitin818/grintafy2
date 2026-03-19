//
//  DiscoverPlayerListingNewTVCell.swift
//  Grintafy
//
//  Created by admin on 30/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class DiscoverPlayerListingNewTVCell: UITableViewCell {
    
    @IBOutlet weak var profilePlayerImgView: GrintafyPlayerCardImageView!
    @IBOutlet weak var usernameLbl: UILabel!
    @IBOutlet weak var ratingView: HCSStarRatingView!
    @IBOutlet weak var lblCity: UILabel!
    
    @IBOutlet weak var gameCountLbl: UILabel!
    @IBOutlet weak var gameLbl: LabelTitle!
    
    @IBOutlet weak var totmCountLbl: UILabel!
    @IBOutlet weak var totmLbl: LabelTitle!
    
    @IBOutlet weak var momCountLbl: UILabel!
    @IBOutlet weak var momLbl: LabelTitle!
    
    @IBOutlet weak var grintaCountLbl: UILabel!
    @IBOutlet weak var grintaLbl: LabelTitle!
    
    @IBOutlet weak var btnFollow: UIButton!
    @IBOutlet weak var btnInvite: UIButton!
    
    @IBOutlet weak var positionLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    
    @IBOutlet weak var grintaPlusIcon: UIImageView!
    
    var followClouser:((Int)->())?
    var inviteClouser:((Int)->())?
    
    var item2 : PlayerIdData?  {
        didSet {
            btnFollow.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 14)
            positionLbl.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            positionLbl.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            positionLbl.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            usernameLbl?.text = item2?.fullName
            let avgRating = ^item2?.avgRating?.toFloat()
           // ratingLbl?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            
            profilePlayerImgView.data = item2
            if let imageUrl = item2?.profilePicURL?.thumbnail {
                profilePlayerImgView.loadImageWithUrl(with: URL(string: imageUrl), completed: nil)
                
            } else {
                profilePlayerImgView.image = #imageLiteral(resourceName: "ic_place_holder")
            }
            
            self.profilePlayerImgView?.shield = ^item2?.shield
            self.profilePlayerImgView?.isFemale = ^item2?.isFemale
            
            if L102Language.isRTL {
                ratingView?.transform = CGAffineTransform(scaleX: -1, y: 1)
                gameCountLbl?.textAlignment = .right
                totmCountLbl?.textAlignment = .right
                momCountLbl?.textAlignment = .right
                grintaCountLbl?.textAlignment = .right
            }
            let rating = ^item2?.avgRating?.toFloat()
            ratingView?.value = CGFloat(rating)
            
            positionLbl.text = L102Language.isRTL ? item2?.position?.primary?.codeAr : item2?.position?.primary?.codeEn
            positionLbl.isHidden = item2?.position?.primary == nil
            btnInvite?.setTitle("InvitePlayers".localized, for: .normal)
            
            if (^item2?.grintafyPlus){
                
                self.positionLbl.borderColor = UIColor.colorGrintafyPlusYellow
                self.positionLbl.textColor = UIColor.colorGrintafyPlusYellow
                self.mainView.borderColor = UIColor.colorGrintafyPlusYellow
                grintaPlusIcon.isHidden = false
                self.mainView.borderWidth = 1
                btnFollow?.setTitleColor(UIColor.colorGrintafyPlusYellow, for: .normal)
                btnFollow?.setImage(UIImage(named: "GrintafyPlusIconSmall"), for: .normal)

            }else{
                
                self.positionLbl.borderColor = (JourneyType(rawValue: ^item2?.shield) == .Amateur) ? (^item2?.isFemale ? UIColor(hexString: "#D04373") : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : JourneyType(rawValue: ^item2?.shield)?.getBallColor()
                self.positionLbl.textColor = self.positionLbl.borderColor
                self.mainView.borderColor = UIColor.clear
                self.mainView.borderWidth = 0
                grintaPlusIcon.isHidden = true
                btnFollow?.setImage(nil, for: .normal)
                btnFollow?.setTitleColor(UIColor.colorLightGreen, for: .normal)

            }
            
//            let playerRatedCount = ^item2?.ratedBy?.toString
//            rateLbl?.text = "(\(playerRatedCount))"
            let dob = item2?.dob?.stringToFullDateFormat()
            let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
            
            let myAge = myDOB.age
            let years = (L102Language.isRTL ? "عام" : "years")
            let arData =  L102Language.isRTL ? ^item2?.city?.ar  + " · " : ^item2?.city?.en  + " · "
            let enData = arData + ^myAge.toString + " " + years
         
            if ^item2?.city?.ar == "" {
                lblCity.text = ^myAge.toString + " " + (L102Language.isRTL ? "عام" : "years".localized)
            }
            else{
                lblCity.text = enData
                    ///myAge.toString + " " + (L102Language.isRTL ? "عام" : "years")
            }
            
            gameCountLbl?.text = "\(^item2?.gamePlayed)"
            totmCountLbl?.text = "\(^item2?.totm)"
            grintaCountLbl?.text = "\(^item2?.attitudePlayer * 20)%"
            momCountLbl?.text = "\(^item2?.manOfTheMatch)"
            
         
            updateFollowBtn(following: item2?.isFollowing ?? false)
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateFollowBtn(following:Bool){
        if following == true{
            btnFollow?.setTitle("string.following".localized, for: .normal)
        }else{
            btnFollow?.setTitle("string.follow".localized, for: .normal)
        }
    }
    
    @IBAction func followClicked(_ sender: UIButton) {
        followClouser?(sender.tag)
    }
    
    @IBAction func inviteClicked(_ sender: UIButton) {
        inviteClouser?(sender.tag)
    }
    
    @IBAction func shareClicked(_ sender: UIButton) {
        guard let userID = item2?._id else  {return}
        GIFLoader.shared.showGIFLoaderXib()
        let text = L102Language.isRTL ? "سلام، شوف الملف الرياضي للاعب هذا في قرنتافاي ، شكله لعيب! ممكن نطلبه يلعب معنا تمرين او مباراه عبر التطبيق✊🏼" : "Hey, check out this player’s profile on Grintafy, we could invite him for a pickup game through the app , he seems good ✊🏼".localized
        self.CreateBranchIOLink(type: DeeplinkType.userProfileShare.rawValue , id : userID, txt: text)
        
    }
    
}
