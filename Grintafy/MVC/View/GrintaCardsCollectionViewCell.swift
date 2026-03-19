//
//  GrintaCardsCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/04/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class GrintaCardsCollectionViewCell: FSPagerViewCell {
    
    @IBOutlet weak var viewPremiumCards: UIView!
    @IBOutlet weak var imageViewLogoClubAccount: UIImageView!
    @IBOutlet weak var viewClubCenter: UIView!
    @IBOutlet weak var viewPlayerCenter: UIView!
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var imageViewLogoClub: UIImageView!
    @IBOutlet weak var imageViewFlagPlayer: UIImageView!
    @IBOutlet weak var imageViewFlag: UIImageView!
    
    @IBOutlet weak var imageViewClub: UIImageView!
    @IBOutlet weak var lblAgeGroupPlayer: UILabel!
    @IBOutlet weak var lblAgeGroup: UILabel!
    @IBOutlet weak var viewClub: UIView!
    @IBOutlet weak var viewPlayer: UIView!
    @IBOutlet weak var grintaPlayerCard: GrintafyPlayerCard!
    @IBOutlet weak var grintaClubCard: GrintafyPlayerCard!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        grintaClubCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        grintaPlayerCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        viewPremiumCards.subviews.forEach { view in
            view.removeFromSuperview()
        }
    }

    
    func configureClubCard(obj:PlayerData?){
        
        setClubCardColors(obj: obj)
        
        viewPremiumCards.isHidden = true
        viewPlayer.isHidden = true
        viewClub.isHidden = false
        
        grintaClubCard?.lblName?.text = obj?.fullName
        
        grintaClubCard?.lblNationality?.text = obj?.nationalityObj?.emoji
        
        grintaClubCard.imgVerified?.isHidden = ^obj?.grintaVerified == false
        
        let cityStr = (L102Language.isRTL ? obj?.city?.ar : obj?.city?.en) ?? ""
        
        let username = obj?.userName?.usernameFormat ?? ""
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        grintaClubCard?.lblUserName?.text = combinedString

        
        grintaClubCard?.lblSkillSpeed?.text = [(Double(^obj?.speed) ).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        grintaClubCard?.lblSkillShooting?.text = [(Double(^obj?.shooting) ).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        grintaClubCard?.lblSkillDribbling?.text = [(Double(^obj?.dribbling) ).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        grintaClubCard?.lblSkillPassing?.text = [(Double(^obj?.passing) ).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        grintaClubCard?.lblSkillStamina?.text = [(Double(^obj?.stamina) ).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        grintaClubCard?.lblSkillGrinta?.text = [(Double(^obj?.attitude) ).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        grintaClubCard?.lblSkillDefending?.text = [(Double(^obj?.defense) ).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        grintaClubCard?.lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^obj?.position?.primary?.codeEn
        let secondaryPositionCode = /obj?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            grintaClubCard?.lblSkillDribbling?.text = grintaClubCard?.lblSkillDefending?.text
            grintaClubCard?.lblSkillShooting?.text = grintaClubCard?.lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            grintaClubCard?.lblSkillDribbling?.text = isDefend ? grintaClubCard?.lblSkillDefending?.text : grintaClubCard?.lblSkillGoalKeeping?.text
        }
        
        if let imageUrl = obj?.profilePicURL?.original {
//            self.imageViewUserProfile.updateProfileImage(imageUrl)
            self.imageViewClub?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: /obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            
            self.imageViewClub?.image = ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
        let dob = obj?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        
        let myAge = myDOB.age
//        let years = (L102Language.isRTL ? "عام" : "years")
        let ageGroup = checkAgeGroup(age:myAge)
        lblAgeGroup.text = ageGroup
        
        let canShowGliveRating = GLiveConstants.isGliveEnabled && (obj?.liveAvgRating?.toDouble() != 0)
        
        if canShowGliveRating {
            guard let playerRating = obj?.avgRating?.toDouble(), let gliveRating = obj?.liveAvgRating?.toDouble() else {
               // fatalError("Expecting Glive and player rating here.")
                return
            }
            let mutual = ((playerRating + gliveRating) / 2)
            grintaClubCard?.lblOverallRating?.text = String(format: "%.0f", (^(mutual) * 20))
            grintaClubCard?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let overAllRating = obj?.avgRating?.toDouble()
            grintaClubCard?.lblOverallRating?.text = String(format: "%.0f", (^(overAllRating) * 20))
            grintaClubCard?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small")
        }
        
        
    }
    
    private func setClubCardColors(obj:PlayerData?){
        
        let color = (obj?.clubColor ?? "").isEmpty ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: obj?.clubColor ?? "")
        
        grintaClubCard?.borderLayerColor = color
        
        grintaClubCard?.lblName?.textColor = UIColor.black
        grintaClubCard?.lblUserName?.textColor = UIColor.black.withAlphaComponent(0.8)
        grintaClubCard?.lblUserName?.font = R.font.circularStdBook(size: 12.0)
 
        grintaClubCard?.backgroundColor = UIColor(hexString: "#202020")
        viewClubCenter.backgroundColor = color
        
        imageViewLogoClubAccount.borderColor = color
        
    }
    
    private func setClubLinkedPlayerCardColors(obj:PlayerData?){
        
        let color = (obj?.clubLinked?.clubColor ?? "").isEmpty ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: obj?.clubLinked?.clubColor ?? "")
        
        grintaPlayerCard?.borderLayerColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        
        grintaPlayerCard?.lblName?.textColor = UIColor.black
        grintaPlayerCard?.lblUserName?.textColor = UIColor.black.withAlphaComponent(0.8)
        grintaPlayerCard?.lblUserName?.font = R.font.circularStdBook(size: 12.0)
        grintaPlayerCard?.lblPosition?.textColor = color
        grintaPlayerCard?.lblSkillSpeed?.textColor = color
        grintaPlayerCard?.lblNationality?.textColor = color
        grintaPlayerCard?.lblSkillGrinta?.textColor = color
        grintaPlayerCard?.lblSkillPassing?.textColor = color
        grintaPlayerCard?.lblSkillStamina?.textColor = color
        grintaPlayerCard?.lblOverallRating?.textColor = color
        grintaPlayerCard?.lblSkillShooting?.textColor = color
        grintaPlayerCard?.lblSkillDribbling?.textColor = color
        grintaPlayerCard?.lblSkillGoalKeeping?.textColor = color
        grintaPlayerCard?.backgroundColor = UIColor(hexString: "#202020")
        viewPlayerCenter.backgroundColor = color
        grintaPlayerCard?.isFemale = false

        imageViewLogoClub.borderColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color

        imageViewLogo.borderColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        
        setShields(shield: ^obj?.shield,isFemale:false, isClub: true)
        

    }
    
    private func setPlayerCardColors(obj:PlayerData?){
        
        var color = ^obj?.isFemale ? UIColor.colorfemale : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))

        grintaPlayerCard?.borderLayerColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        
        grintaPlayerCard?.lblName?.textColor = UIColor.white
        grintaPlayerCard?.lblUserName?.textColor = UIColor.lightGray
    
        grintaPlayerCard?.lblPosition?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillSpeed?.textColor = UIColor.white
        grintaPlayerCard?.lblNationality?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillGrinta?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillPassing?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillStamina?.textColor = UIColor.white
        grintaPlayerCard?.lblOverallRating?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillShooting?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillDribbling?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillGoalKeeping?.textColor = UIColor.white
        
        grintaPlayerCard?.borderLayerColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        grintaPlayerCard?.shield = ^obj?.shield
        
        viewPlayerCenter.backgroundColor = UIColor(hexString: "#4D4D4D")
        grintaPlayerCard?.backgroundColor = UIColor(hexString: "#404040")
        
        imageViewLogoClub.borderColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        imageViewLogo.borderColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        
        setShields(shield: ^obj?.shield,isFemale: ^obj?.isFemale,isClub: false)
    }
    
    private func setShields(shield:Int?,isFemale:Bool,isClub:Bool){
        
        grintaPlayerCard.imageViewShieldBG.image = nil
        grintaPlayerCard.hideAllShieldImage()
        
        let shieldType = JourneyType(rawValue: ^shield)
        
        switch shieldType {
            
        case .Amateur:
            
            grintaPlayerCard.imageViewShieldBG.image = nil
            
            break
        case .KeyPlayer:
            
            grintaPlayerCard.imageViewKeyPlayer.isHidden = false
            break
        case .Pro:
            grintaPlayerCard.imageViewPro.isHidden = false
            break
        case .WorldClass:
            grintaPlayerCard.imageViewWorlClass.isHidden = false
            grintaPlayerCard.imageViewWorlClass.image = isClub ? UIImage(named: "big_shield_world_class_club") : UIImage(named: "big_shield_world_class")
            break
        case .Legend:
            grintaPlayerCard.imageViewLegend.isHidden = false
            break
        case .GOAT:
            grintaPlayerCard.imageViewGoat.isHidden = false
            break
        default:
            grintaPlayerCard.imageViewShieldBG.image = nil
            break
        }
        
        if (shieldType != .Amateur && shieldType != .None){
            
            grintaPlayerCard?.lblName?.textColor = UIColor.white
            grintaPlayerCard?.lblUserName?.textColor = shieldType?.getUserNameTextColor()
        
            grintaPlayerCard?.lblPosition?.textColor = UIColor.white
            grintaPlayerCard?.lblSkillSpeed?.textColor = UIColor.white
            grintaPlayerCard?.lblNationality?.textColor = UIColor.white
            grintaPlayerCard?.lblSkillGrinta?.textColor = UIColor.white
            grintaPlayerCard?.lblSkillPassing?.textColor = UIColor.white
            grintaPlayerCard?.lblSkillStamina?.textColor = UIColor.white
            grintaPlayerCard?.lblOverallRating?.textColor = UIColor.white
            grintaPlayerCard?.lblSkillShooting?.textColor = UIColor.white
            grintaPlayerCard?.lblSkillDribbling?.textColor = UIColor.white
            grintaPlayerCard?.lblSkillGoalKeeping?.textColor = UIColor.white
            
            grintaPlayerCard.imageViewShieldBG.image = UIImage (named: shieldType?.shieldBackground() ?? "")
            grintaPlayerCard.borderLayerColor = shieldType?.getBorderColor() ?? .white
            viewPlayerCenter.backgroundColor = shieldType?.centerViewColor() ?? .gray
            imageViewLogo.borderColor = shieldType?.getBallColor() ?? .white
            imageViewLogoClub.borderColor = shieldType?.getBallColor() ?? .white

            grintaPlayerCard.imageViewCardBG.isHidden = true
            grintaPlayerCard?.isFemale = false
            
            
            if L102Language.isRTL{
                
                grintaPlayerCard.imageViewShieldBG.transform = CGAffineTransform(scaleX: -1, y: 1)
                grintaPlayerCard.imageViewPro.transform = CGAffineTransform(scaleX: -1, y: 1)
                grintaPlayerCard.imageViewGoat.transform = CGAffineTransform(scaleX: -1, y: 1)
                grintaPlayerCard.imageViewKeyPlayer.transform = CGAffineTransform(scaleX: -1, y: 1)
                grintaPlayerCard.imageViewPro.transform = CGAffineTransform(scaleX: -1, y: 1)
                grintaPlayerCard.imageViewLegend.transform = CGAffineTransform(scaleX: -1, y: 1)
                
                //Static values
                grintaPlayerCard.horizontalCLegend.constant = 3
                grintaPlayerCard.horizontalCPro.constant = 3
                grintaPlayerCard.horizontalCGoat.constant = -0.5
                grintaPlayerCard.horizontalCKeyPlayer.constant = 2
                grintaPlayerCard.horizontalCWorlClass.constant = -1
                
            }

        }else{
            
            grintaPlayerCard?.isFemale = isFemale

            grintaPlayerCard.imageViewCardBG.isHidden = false
            grintaPlayerCard.imageViewShieldBG.image = nil
            viewPlayerCenter.backgroundColor = UIColor(hexString: "606060")
            
        }
        
    }
    
    private func setTopPlayersColors(obj:PlayerData?,indexPath:IndexPath){
        
        let color = indexPath.row == 0 ? UIColor.colorGold : indexPath.row == 1 ? UIColor.colorSilver : UIColor.colorBronze

        grintaPlayerCard?.borderLayerColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        
        grintaPlayerCard?.lblName?.textColor = UIColor.white
        grintaPlayerCard?.lblUserName?.textColor = UIColor.lightGray
    
        grintaPlayerCard?.lblPosition?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillSpeed?.textColor = UIColor.white
        grintaPlayerCard?.lblNationality?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillGrinta?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillPassing?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillStamina?.textColor = UIColor.white
        grintaPlayerCard?.lblOverallRating?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillShooting?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillDribbling?.textColor = UIColor.white
        grintaPlayerCard?.lblSkillGoalKeeping?.textColor = UIColor.white
        
        grintaPlayerCard?.borderLayerColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        grintaPlayerCard.isFemale = false
        
        viewPlayerCenter.backgroundColor = UIColor(hexString: "#4D4D4D")
        grintaPlayerCard?.backgroundColor = UIColor(hexString: "#404040")
        
        imageViewLogoClub.borderColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        imageViewLogo.borderColor = ^obj?.isDeleted ? UIColor.init(hexString: "#656565") : color
        
        grintaPlayerCard.imageViewShieldBG.image = nil
        grintaPlayerCard.imageViewCardBG.isHidden = false
        
        grintaPlayerCard.hideAllShieldImage()
    }
    
    func configureGrintaCard(obj:PlayerData?,indexPath:IndexPath,isTopPlayers:Bool = false){
        
        if isTopPlayers && indexPath.row <= 2{
            
            viewClub.isHidden = true
            viewPlayer.isHidden = false
            viewPremiumCards.isHidden = true

            self.setNormalShields(obj: obj)
            self.setTopPlayersColors(obj: obj, indexPath: indexPath)
            
        }else{
            
            self.setShieldRelatedData(profileData: obj)
            
        }
        
    }
    
    func setShieldRelatedData(profileData : PlayerData?){
        
        viewPremiumCards?.subviews.forEach { view in
            view.removeFromSuperview()
        }
        
        switch (ENUM_SHIELDS_NEW(rawValue: ^profileData?.frame)) {
            
        case .al_hilal_sfc:
            viewPremiumCards?.isHidden = false
            viewClub?.isHidden = true
            viewPlayer?.isHidden = true
            
            let view = Shield_Shark.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)  / 2,y: (viewPremiumCards.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
          //  view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
            break
        case .zamalek_sc:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Archer.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)  / 2,y: (viewPremiumCards.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
         //   view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            break
        case .al_ahly_sc:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Eagle.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)  / 2,y: (viewPremiumCards.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
          //  view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            break
        case .al_ahli_saudi_fc:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Tiger.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)  / 2,y: (viewPremiumCards.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
         //   view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            break
        case .al_ittihad:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
     //       view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer
            viewPremiumCards.addSubview(view)
            
        case .liverpool:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_WalkAlone.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
        //    view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .manchester_united_fc:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Devil.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
       //     view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .fcb_barcelona:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_FCB.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .real_madrid:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Royal.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
     //       view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .juventus_fc:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Star.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
         //   view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .paris_saint_germain:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Tower.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
       //     view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .al_shabab_fc:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Grey_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .ac_milan:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Eagle_Two.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
        //    view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .al_nassr_fc:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Sword.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
      //      view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
        case .fc_bayern_munich:
            viewPremiumCards.isHidden = false
            viewClub.isHidden = true
            viewPlayer.isHidden = true
            
            let view = Shield_Spikes.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumCards.frame.size.width)/2,y: (viewPremiumCards.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData(profileData: profileData)
    //        view.viewVerificationBadge.isHidden = profileData?.packageEnum == .dreamer

            viewPremiumCards.addSubview(view)
            
            break
        default:
            setNormalShields(obj: profileData)
            break
            
        }
    
    }
    
    func setNormalShields(obj:PlayerData?){
        
        if !(obj?.clubLinked?.clubColor ?? "").isEmpty {
            
            self.setClubLinkedPlayerCardColors(obj: obj)
            
        }else{
            
            self.setPlayerCardColors(obj: obj)

        }
        
        grintaPlayerCard?.lblName?.text = obj?.fullName
        
        if (^obj?.isDeleted){
            
            grintaPlayerCard.lblPosition?.text = "--"
            
        }else{
            
            grintaPlayerCard.lblPosition?.text = L102Language.isRTL ? obj?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^obj?._id) : obj?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^obj?._id)
            
        }
        
//        if (grintaPlayerCard.lblPosition?.text == Utility.shared.getNotSet(playerId: ^obj?._id)){
//            grintaPlayerCard.lblPosition?.font = R.font.circularStdBook(size: 14)
//        }
        
        grintaPlayerCard?.lblNationality?.text = (^obj?.isDeleted) ? "--" : obj?.nationalityObj?.emoji
        
       
        self.imageViewLogoClub.isHidden = obj?.clubLinked == nil
        self.imageViewLogo.isHidden = false
        
        self.imageViewLogoClub.loadImageWithUrl(with: URL(string: ^obj?.clubLinked?.clubProfilePicUrl?.thumbnail))
        
        let cityStr = (L102Language.isRTL ? obj?.city?.ar : obj?.city?.en) ?? ""
        
        let username = obj?.userName?.usernameFormat ?? ""
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        grintaPlayerCard?.lblUserName?.text = combinedString

        grintaPlayerCard.imgVerified?.isHidden = ^obj?.grintaVerified == false
        grintaPlayerCard?.lblSkillSpeed?.text = [(Double(^obj?.speed) ).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        grintaPlayerCard?.lblSkillShooting?.text = [(Double(^obj?.shooting) ).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        grintaPlayerCard?.lblSkillDribbling?.text = [(Double(^obj?.dribbling) ).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        grintaPlayerCard?.lblSkillPassing?.text = [(Double(^obj?.passing) ).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        grintaPlayerCard?.lblSkillStamina?.text = [(Double(^obj?.stamina) ).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        grintaPlayerCard?.lblSkillGrinta?.text = [(Double(^obj?.attitude) ).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        grintaPlayerCard?.lblSkillDefending?.text = [(Double(^obj?.defense) ).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        grintaPlayerCard?.lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^obj?.position?.primary?.codeEn
        let secondaryPositionCode = ^obj?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            grintaPlayerCard?.lblSkillDribbling?.text = grintaPlayerCard?.lblSkillDefending?.text
            grintaPlayerCard?.lblSkillShooting?.text = grintaPlayerCard?.lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            grintaPlayerCard?.lblSkillDribbling?.text = isDefend ? grintaPlayerCard?.lblSkillDefending?.text : grintaPlayerCard?.lblSkillGoalKeeping?.text
        }
        
        
        if let imageUrl = obj?.profilePicURL?.original {

            self.grintaPlayerCard.imgPlayer?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            
            self.grintaPlayerCard.imgPlayer?.image = ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
        let dob = obj?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        
        let myAge = myDOB.age
//        let years = (L102Language.isRTL ? "عام" : "years")
        let ageGroup = checkAgeGroup(age:myAge)
        
        
        lblAgeGroupPlayer.text = (^obj?.isDeleted) ? "--" : ageGroup
        
        let canShowGliveRating = GLiveConstants.isGliveEnabled && (obj?.liveAvgRating?.toDouble() != 0)
        
        if canShowGliveRating {
            guard let playerRating = obj?.avgRating?.toDouble(), let gliveRating = obj?.liveAvgRating?.toDouble() else {
               // fatalError("Expecting Glive and player rating here.")
                return
            }
            let mutual = ((playerRating + gliveRating) / 2)
            grintaPlayerCard?.lblOverallRating?.text = String(format: "%.0f", (^(mutual) * 20))
            grintaPlayerCard?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let overAllRating = obj?.avgRating?.toDouble()
            grintaPlayerCard?.lblOverallRating?.text = String(format: "%.0f", (^(overAllRating) * 20))
            grintaPlayerCard?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small")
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
}

