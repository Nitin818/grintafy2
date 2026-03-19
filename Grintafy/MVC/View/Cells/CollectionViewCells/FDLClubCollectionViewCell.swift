//
//  FDLClubCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 18/07/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class FDLClubCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var lblNo: UILabel!
    @IBOutlet weak var imageViewLogoClubAccount: UIImageView!
    @IBOutlet weak var viewClubCenter: UIView!

    
    @IBOutlet weak var imageViewClub: UIImageView!
    @IBOutlet weak var lblAgeGroup: UILabel!
    @IBOutlet weak var viewClub: UIView!
    @IBOutlet weak var grintaClubCard: GrintafyPlayerCard!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        grintaClubCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

    }
    
    override func prepareForReuse() {
        
        super.prepareForReuse()
      
    }

    
    func configureClubCard(obj:PlayerData?,indexPath:IndexPath?){
        
        lblNo.text = "\(^indexPath?.row + 1)."
        
        setClubCardColors(obj: obj)
        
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
        let secondaryPositionCode = ^obj?.position?.secondary?.codeEn
        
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
            self.imageViewClub?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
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
            grintaClubCard?.lblOverallRating?.text = String(format: "%.0f", (/(mutual) * 20))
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
