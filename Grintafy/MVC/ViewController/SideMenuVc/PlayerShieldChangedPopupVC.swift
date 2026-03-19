//
//  PlayerShieldChangedPopupVC.swift
//  Grintafy
//
//  Created by admin on 01/10/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit


class PlayerShieldChangedPopupVC: UIViewController {

    //MARK: - Outlets
    @IBOutlet weak var viewBG: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDesc: UILabel!
    @IBOutlet weak var lblShieldName: UILabel!
    @IBOutlet weak var imageViewUserProfile: UIImageView!
    @IBOutlet weak var viewCardView: UIView!
    @IBOutlet weak var grintaClubCardView: GrintafyPlayerCard!
    @IBOutlet var grintaCardView: GrintafyPlayerCard?
    @IBOutlet weak var imageViewClubLinked: UIImageView!
    @IBOutlet weak var imageViewBgOfSkills: UIImageView!
    @IBOutlet weak var imageViewShieldFront: UIImageView!
    @IBOutlet weak var imageViewLargeShieldBack: UIImageView!
    @IBOutlet weak var imageViewShieldBack: UIImageView!
    @IBOutlet weak var imageViewCrown: UIImageView!
    @IBOutlet weak var imageViewShieldBottomLeft: UIImageView!
    @IBOutlet weak var imageViewShieldBottomRight: UIImageView!
    @IBOutlet weak var imageProfileLogo: UIImageView!
    @IBOutlet weak var playerCardCenterView: UIView!
    
    @IBOutlet weak var lblAgeGroup: UILabel!
    @IBOutlet weak var lblPositionKeys: UILabel?
    
    
    //MARK: - Properties
    var journeyType: JourneyType = .None
    var profileData : ProfileData?
    var imgVerified = false
    
    var getCurrentColor:UIColor{
        get{
            let color = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
            return color
        }
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        self.journeyType = .GOAT

        self.lblTitle.text = "Congratulations!".localized
        self.lblDesc.text = "Your profile has been upgrated to".localized
        
        let attributsBold = [NSAttributedString.Key.font : UIFont(name: "CircularStd-Bold", size: 12.0)]
        let attributsNormal = [NSAttributedString.Key.font : UIFont(name: "CircularStd-Book", size: 12.0)]
        
        var boldStringPart = NSMutableAttributedString(string: ^self.profileData?.info?.latestShield?.title , attributes:attributsBold)
        let attributedString = NSMutableAttributedString(string: " in ".localized, attributes:attributsNormal)
        boldStringPart.append(attributedString)
        let boldStringPart2 = NSMutableAttributedString(string: "Grintafy".localized, attributes:attributsBold)
        boldStringPart.append(boldStringPart2)
        
        self.lblShieldName.attributedText = boldStringPart
            
        
        
        if L102Language.isRTL {
            self.imageViewShieldFront.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewCrown.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewLargeShieldBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomLeft.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomRight.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        self.setUpHeaderViewProperty(profileData: self.profileData)
        updateSkills()
        self.updateShield()
        setShieldData()
        self.mutualRatingUpdate(userData: self.profileData)
        
        // Do any additional setup after loading the view.
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)

        let touch = touches.first
        guard let location = touch?.location(in: self.view) else { return }
        if touch?.view != self.viewBG {
            print("Tapped outside the view")
            self.dismiss(animated: false, completion: nil)
        }
    }
    
    
    func updateShield() {
        // Update shields
        self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 0.388083262)
        switch self.journeyType {
        case .Amateur:
            self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
            self.grintaCardView?.imageViewShieldBack.isHidden = true
            self.imageViewShieldFront?.isHidden = true
            self.imageViewShieldBack?.isHidden = true
            self.imageViewLargeShieldBack?.isHidden = true
            self.imageViewShieldBottomLeft?.isHidden = true
            self.imageViewShieldBottomRight?.isHidden = true
            self.imageViewCrown?.isHidden = true
        case .KeyPlayer:
            self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_key_player_bg")
            self.imageViewShieldFront?.image = UIImage (named: "ic_fr_nosheild_key_player")
            self.imageViewShieldBack?.image = UIImage (named: "ic_bg_nosheild_key_player")
            self.grintaCardView?.imageViewShieldBack.isHidden = false
            self.imageViewShieldBack?.isHidden = false
            self.imageViewShieldFront?.isHidden = false
            self.imageViewLargeShieldBack?.isHidden = true
            self.imageViewShieldBottomLeft?.isHidden = true
            self.imageViewShieldBottomRight?.isHidden = true
            self.imageViewCrown?.isHidden = true
        case .Pro:
            self.grintaCardView?.imageViewShieldBack?.image = UIImage (named: "ic_pro_bg")
            self.imageViewLargeShieldBack?.image = UIImage (named: "ic_bg_nosheild_pro")
//                self.imageViewShieldBack.image = UIImage (named: "ic_bg_nosheild_pro")
            self.grintaCardView?.imageViewShieldBack?.isHidden = false
            self.imageViewLargeShieldBack?.isHidden = false
            self.imageViewShieldBottomLeft?.isHidden = true
            self.imageViewShieldBottomRight?.isHidden = true
            self.imageViewShieldBack?.isHidden = true
            self.imageViewShieldFront?.isHidden = true
            self.imageViewCrown?.isHidden = true
        case .WorldClass:
            self.grintaCardView?.imageViewShieldBack?.image = UIImage (named: "ic_world_class_bg")
            self.imageViewShieldFront?.image = UIImage (named: "world_class_light")
            self.imageViewLargeShieldBack?.image = UIImage (named: "ic_bg_nosheild_world_class")
            self.grintaCardView?.imageViewShieldBack?.isHidden = false
            self.imageViewLargeShieldBack?.isHidden = false
            self.imageViewShieldFront?.isHidden = false
            self.imageViewShieldBottomLeft?.isHidden = false
            self.imageViewShieldBottomRight?.isHidden = false
            self.imageViewShieldBack?.isHidden = true
            self.imageViewCrown?.isHidden = true
        case .Legend:
            self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_bg_legendNew")
//                self.imageViewShieldFront.image = UIImage (named: "insideLegendDemoFront")
            self.imageViewLargeShieldBack?.image = UIImage (named: "ic_bg_nosheild_legend")
            self.grintaCardView?.imageViewShieldBack?.isHidden = false
            self.imageViewLargeShieldBack?.isHidden = false
            self.imageViewShieldBottomLeft?.isHidden = true
            self.imageViewShieldBottomRight?.isHidden = true
            self.imageViewShieldBack?.isHidden = true
            self.imageViewShieldFront?.isHidden = true
            self.imageViewCrown?.isHidden = true
        case .GOAT:
            self.grintaCardView?.imageViewShieldBack?.image = UIImage (named: "ic_goat_inner_background")
            self.imageViewShieldFront?.image = UIImage (named: "ic_goat_fr_nosheild")
            self.imageViewShieldBack?.image = UIImage (named: "ic_goat_bg_nosheild")
            self.grintaCardView?.imageViewShieldBack?.isHidden = false
            self.imageViewShieldFront?.isHidden = false
            self.imageViewShieldBack?.isHidden = false
            self.imageViewCrown?.isHidden = false
            self.imageViewLargeShieldBack?.isHidden = true
            self.imageViewShieldBottomLeft?.isHidden = true
            self.imageViewShieldBottomRight?.isHidden = true
        default:
            self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
            self.grintaCardView?.imageViewShieldBack?.isHidden = true
            self.imageViewShieldFront?.isHidden = true
            self.imageViewShieldBack?.isHidden = true
            self.imageViewLargeShieldBack?.isHidden = true
            self.imageViewShieldBottomLeft?.isHidden = true
            self.imageViewShieldBottomRight?.isHidden = true
            self.imageViewCrown?.isHidden = true
        }
    }
    
    func updateSkills() {
        let obj = profileData?.stats
        
        grintaCardView?.lblSkillSpeed?.text = [(Double(^obj?.speed) ?? 0.0).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        grintaCardView?.lblSkillShooting?.text = [(Double(^obj?.shooting) ?? 0.0).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        grintaCardView?.lblSkillDribbling?.text = [(Double(^obj?.dribbling) ?? 0.0).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        grintaCardView?.lblSkillPassing?.text = [(Double(^obj?.passing) ?? 0.0).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        grintaCardView?.lblSkillStamina?.text = [(Double(^obj?.stamina) ?? 0.0).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        grintaCardView?.lblSkillGrinta?.text = [(Double(^obj?.attitude) ?? 0.0).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        grintaCardView?.lblSkillDefending?.text = [(Double(^obj?.defence) ?? 0.0).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        grintaCardView?.lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ?? 0.0).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^profileData?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            grintaCardView?.lblSkillDribbling?.text = grintaCardView?.lblSkillDefending?.text
            grintaCardView?.lblSkillShooting?.text = grintaCardView?.lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            grintaCardView?.lblSkillDribbling?.text = isDefend ? grintaCardView?.lblSkillDefending?.text : grintaCardView?.lblSkillGoalKeeping?.text
        }
        
        grintaCardView?.lblNationality?.text = profileData?.nationality?.emoji
        grintaClubCardView?.lblNationality?.text = profileData?.nationality?.emoji
        grintaCardView?.imgVerified?.isHidden = !self.imgVerified
        
    }
    
    func setShieldData() {
        // Sonu:- Set shield data
        grintaCardView?.lblUserName?.textColor = .lightGray // UIColor.black.withAlphaComponent(0.8)
        var color = getCurrentColor
        switch self.journeyType {
        case .Amateur:
            imageViewBgOfSkills?.isHidden = false
            break
        case .KeyPlayer:
            color = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            playerCardCenterView?.backgroundColor = #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164)
//            playerCardCenterView.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
        case .Pro:
            color = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
            playerCardCenterView?.backgroundColor = color // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164) // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.5237050514)
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
        case .WorldClass:
            color = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
            playerCardCenterView?.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
        case .Legend:
            color = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 1) // #colorLiteral(red: 0.4911762373, green: 0.3463919638, blue: 0.355595598, alpha: 0.7835509418)
            playerCardCenterView?.backgroundColor = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8235766267) // color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
        case .GOAT:
            color = #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
            grintaCardView?.lblUserName?.textColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 0.7432577055)
            playerCardCenterView?.backgroundColor = color
            imageViewBgOfSkills?.isHidden = true
        default:
            imageViewBgOfSkills?.isHidden = false
            break
        }

        grintaCardView?.borderLayerColor = (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : color

    }
    
    private func mutualRatingUpdate(userData: ProfileData?) {
        let canShowGliveRating = GLiveConstants.isGliveEnabled && (userData?.liveRating?.toDouble() != 0)
 
        if canShowGliveRating {
            guard let playerRating = userData?.rating?.toDouble(), let gliveRating = userData?.liveRating?.toDouble() else {
               // fatalError("Expecting Glive and player rating here.")
                return
            }
            let mutual = ((playerRating + gliveRating) / 2)
            grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(mutual) * 20))
            grintaCardView?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let overAllRating = userData?.rating?.toDouble()
            grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(overAllRating) * 20))
            grintaCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small")
        }
    }
    
    // Setup Header  Property
    func setUpHeaderViewProperty (profileData : ProfileData?) {
        
        if (profileData?.clubLinked == nil){
            grintaCardView?.shieldType = self.journeyType
            grintaCardView?.shield = ^profileData?.shield
            grintaCardView?.isFemale = ^profileData?.isFemale
        }

        
        self.profileData = profileData
        grintaCardView?.lblName?.text = profileData?.fullName
        grintaClubCardView?.lblName?.text = profileData?.fullName

        imageProfileLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")

        
        // Sonu:- Set Shield's bottom Ball Border Colour
        var colorBallBorder = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (^self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))) : getCurrentColor
        switch self.journeyType {
        case .Amateur:
            break
        case .KeyPlayer:
            colorBallBorder = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        case .Pro:
            colorBallBorder = #colorLiteral(red: 0.904267132, green: 0.02177387976, blue: 0.04790299289, alpha: 1)
        case .WorldClass:
            colorBallBorder = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
        case .Legend:
            colorBallBorder = #colorLiteral(red: 0.5000674725, green: 0.2771506906, blue: 0.1834410429, alpha: 0.8912938784)
        case .GOAT:
            colorBallBorder = #colorLiteral(red: 0.7937453985, green: 0.2630487084, blue: 0.275916636, alpha: 1)
        default:
            break
        }
        imageProfileLogo.borderColor = colorBallBorder
        

        grintaCardView?.lblNationality?.text = profileData?.nationality?.emoji
        grintaClubCardView?.lblNationality?.text = profileData?.nationality?.emoji

        
        //Change
        let dob = profileData?.dob?.stringToFullDateFormat()
        let myAge = ^dob?.yearDifference
        let age = ["\(myAge)", "profileYrs".localized].joined(separator: " ")
        
        lblPositionKeys?.text = L102Language.isRTL ? ^profileData?.position?.primary?.codeAr : ^profileData?.position?.primary?.codeEn
        
        let peopleCount =  ^profileData?.liveRatedBy?.toString
        let playerRatedCount = ^profileData?.ratedBy?.toString
        let liveRating = ^profileData?.liveRating?.toFloat()
        let rating = ^profileData?.rating?.toFloat()
    
        let ageGroup = checkAgeGroup(age:myAge)
        lblAgeGroup.text = ageGroup

        
        let cityStr = (L102Language.isRTL ? profileData?.city?.ar : profileData?.city?.en) ?? ""

        //Hide the Glive rating if it is zero or Glive Disabled
        mutualRatingUpdate(userData: profileData)
        
        let followingCount = ^profileData?.following
        let followersCount = ^profileData?.followers
        let postCount = ^profileData?.postCount
        
        let username = profileData?.userName?.usernameFormat ?? ""
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        grintaCardView?.lblUserName?.text = combinedString
        grintaClubCardView?.lblUserName?.text = combinedString
                

        if let imageUrl = profileData?.profilePicUrl?.original {
            self.imageViewUserProfile.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            self.imageViewUserProfile.image = ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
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
    
    
    
    //MARK: - Actions
    

}
