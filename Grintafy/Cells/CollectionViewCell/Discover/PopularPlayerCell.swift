//
//  PopularPlayerCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/23/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class PopularPlayerCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var imageViewClubLogo: UIImageView!
    @IBOutlet weak var lblAgeGroup: UILabel!
    @IBOutlet weak var grintafyPlayerCardView: GrintafyPlayerCard!
    @IBOutlet weak var grintaClubCardView: GrintafyPlayerCard!
    @IBOutlet var lblStatsDisplay: [UILabel]!
    
    @IBOutlet weak var btnShare: UIButton?
    
    @IBOutlet weak var imageViewPlayerPic: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblPlayerName: UILabel!
    @IBOutlet weak var ratingViewPlayer: HCSStarRatingView!
    @IBOutlet weak var viewBg: UIView!

    @IBOutlet weak var lblRatingCount: UILabel!
    @IBOutlet weak var lblGameCount: UILabel!
    
    @IBOutlet weak var lblPlayerGoals: UILabel!
    @IBOutlet weak var lblPlayerAssists: UILabel!
    @IBOutlet weak var lblNutmegs: UILabel!
    
    @IBOutlet weak var btnInvite: UIButton!
    @IBOutlet weak var btnFollow: UIButton!
    @IBOutlet weak var lblPlayerPosition: UILabel!
    @IBOutlet var lblRatingValue: UILabel?
    
    @IBOutlet weak var vwHorizontalLine: UIView!
    @IBOutlet weak var vwVerticalLine: UIView!

    //@IBOutlet weak var lcConstraintsRatio: NSLayoutConstraint!
    
    //@IBOutlet weak var lcConstraintsLeadingOfStackView: NSLayoutConstraint!
    //@IBOutlet weak var lcConstraintHorizontalOfSeperatorView: NSLayoutConstraint!
    @IBOutlet weak var lblCityAndAge: UILabel!
    //MARK: - Property
    var selectedIndexPath : IndexPath?
    var modelData : PlayerData?
    
    var delegate : PlayerListTableViewCellDelegate?
    var myCreatedGameCount : Int?
    var isFromMap:Bool = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        btnInvite.setTitle("buttonTitle.invite".localized, for: .normal)
        
        if isFromMap && !AppMode.isDarkMode{
            
            //            viewBg.layer.borderColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            viewBg.layer.borderWidth = 0.0
            
        }
        
        
        
        if L102Language.isRTL {
            ratingViewPlayer.transform = CGAffineTransform(scaleX: -1, y: 1)
            for lbl in lblStatsDisplay {
            }
            
        } else {
        }
        
        print(Screen.WIDTH)
        
        //     lcConstraintsRatio.constant =  -8
        imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_placeholder_B")
        
        grintaClubCardView?.borderLayerColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))

        
//        configureClubCard()
        
    }
    
//    override func setSelected(_ selected: Bool, animated: Bool) {
//        super.setSelected(selected, animated: animated)
//        // Configure the view for the selected state
//    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageViewPlayerPic?.imageData = nil
        imageViewPlayerPic?.image = nil
        //imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_placeholder_B")
    }
    
    func configureClubCard(obj:PlayerData?){
        
        let color =  (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        
        grintafyPlayerCardView?.borderLayerColor = color
        
        grintaClubCardView?.lblName?.textColor = UIColor.black
        grintaClubCardView?.lblUserName?.textColor = UIColor.black.withAlphaComponent(0.8)
        grintaClubCardView?.lblUserName?.font = R.font.circularStdBook(size: 12.0)
        grintaClubCardView?.lblPosition?.textColor = color
        grintaClubCardView?.lblSkillSpeed?.textColor = color
        grintaClubCardView?.lblNationality?.textColor = color
        grintaClubCardView?.lblSkillGrinta?.textColor = color
        grintaClubCardView?.lblSkillPassing?.textColor = color
        grintaClubCardView?.lblSkillStamina?.textColor = color
        grintaClubCardView?.lblOverallRating?.textColor = color
        grintaClubCardView?.lblSkillShooting?.textColor = color
        grintaClubCardView?.lblSkillDribbling?.textColor = color
        grintaClubCardView?.lblSkillGoalKeeping?.textColor = color
        
        grintaClubCardView?.lblName?.text = obj?.fullName
//        grintafyPlayerCardView?.lblNationality?.text = obj?.nationality.
        
        let cityStr = (L102Language.isRTL ? obj?.city?.ar : obj?.city?.en) ?? ""
        
        let username = obj?.userName?.usernameFormat ?? ""
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        grintaClubCardView?.lblUserName?.text = combinedString

        
        grintaClubCardView?.lblSkillSpeed?.text = [(Double(^obj?.speed) ).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        grintaClubCardView?.lblSkillShooting?.text = [(Double(^obj?.shooting) ).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        grintaClubCardView?.lblSkillDribbling?.text = [(Double(^obj?.dribbling) ).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        grintaClubCardView?.lblSkillPassing?.text = [(Double(^obj?.passing) ).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        grintaClubCardView?.lblSkillStamina?.text = [(Double(^obj?.stamina) ).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        grintaClubCardView?.lblSkillGrinta?.text = [(Double(^obj?.attitude) ).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        grintaClubCardView?.lblSkillDefending?.text = [(Double(^obj?.defense) ).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        grintaClubCardView?.lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^obj?.position?.primary?.codeEn
        let secondaryPositionCode = ^obj?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            grintaClubCardView?.lblSkillDribbling?.text = grintaClubCardView?.lblSkillDefending?.text
            grintaClubCardView?.lblSkillShooting?.text = grintaClubCardView?.lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            grintaClubCardView?.lblSkillDribbling?.text = isDefend ? grintaClubCardView?.lblSkillDefending?.text : grintaClubCardView?.lblSkillGoalKeeping?.text
        }
        
        let canShowGliveRating = GLiveConstants.isGliveEnabled && (obj?.liveAvgRating?.toDouble() != 0)
        
        if canShowGliveRating {
            guard let playerRating = obj?.avgRating?.toDouble(), let gliveRating = obj?.liveAvgRating?.toDouble() else {
               // fatalError("Expecting Glive and player rating here.")
                return
            }
            let mutual = ((playerRating + gliveRating) / 2)
            grintaClubCardView?.lblOverallRating?.text = String(format: "%.0f", (^(mutual) * 20))
            grintaClubCardView?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let overAllRating = obj?.avgRating?.toDouble()
            grintaClubCardView?.lblOverallRating?.text = String(format: "%.0f", (^(overAllRating) * 20))
            grintaClubCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small")
        }
        
        if let imageUrl = obj?.profilePicURL?.original {
//            self.imageViewUserProfile.updateProfileImage(imageUrl)
            self.grintaClubCardView.imgPlayer?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            
            self.grintaClubCardView.imgPlayer?.image = ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
        let dob = obj?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        
        let myAge = myDOB.age
//        let years = (L102Language.isRTL ? "عام" : "years")
        let ageGroup = checkAgeGroup(age:myAge)
        lblAgeGroup.text = ageGroup
    }
    
    
    func configureGrintaCard(obj:PlayerData?){
        
        let color =  (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        
        grintafyPlayerCardView?.borderLayerColor = color
        
        grintafyPlayerCardView?.lblName?.textColor = UIColor.black
        grintafyPlayerCardView?.lblUserName?.textColor = UIColor.black.withAlphaComponent(0.8)
        grintafyPlayerCardView?.lblUserName?.font = R.font.circularStdBook(size: 12.0)
        grintafyPlayerCardView?.lblPosition?.textColor = color
        grintafyPlayerCardView?.lblSkillSpeed?.textColor = color
        grintafyPlayerCardView?.lblNationality?.textColor = color
        grintafyPlayerCardView?.lblSkillGrinta?.textColor = color
        grintafyPlayerCardView?.lblSkillPassing?.textColor = color
        grintafyPlayerCardView?.lblSkillStamina?.textColor = color
        grintafyPlayerCardView?.lblOverallRating?.textColor = color
        grintafyPlayerCardView?.lblSkillShooting?.textColor = color
        grintafyPlayerCardView?.lblSkillDribbling?.textColor = color
        grintafyPlayerCardView?.lblSkillGoalKeeping?.textColor = color
        
        grintafyPlayerCardView?.lblName?.text = obj?.fullName
//        grintafyPlayerCardView?.lblNationality?.text = obj?.nationality.
        
        let cityStr = (L102Language.isRTL ? obj?.city?.ar : obj?.city?.en) ?? ""
        
        let username = obj?.userName?.usernameFormat ?? ""
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        grintafyPlayerCardView?.lblUserName?.text = combinedString

        
        grintafyPlayerCardView?.lblSkillSpeed?.text = [(Double(^obj?.speed) ).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        grintafyPlayerCardView?.lblSkillShooting?.text = [(Double(^obj?.shooting) ).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        grintafyPlayerCardView?.lblSkillDribbling?.text = [(Double(^obj?.dribbling) ).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        grintafyPlayerCardView?.lblSkillPassing?.text = [(Double(^obj?.passing) ).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        grintafyPlayerCardView?.lblSkillStamina?.text = [(Double(^obj?.stamina) ).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        grintafyPlayerCardView?.lblSkillGrinta?.text = [(Double(^obj?.attitude) ).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        grintafyPlayerCardView?.lblSkillDefending?.text = [(Double(^obj?.defense) ).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        grintafyPlayerCardView?.lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^obj?.position?.primary?.codeEn
        let secondaryPositionCode = ^obj?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            grintafyPlayerCardView?.lblSkillDribbling?.text = grintafyPlayerCardView?.lblSkillDefending?.text
            grintafyPlayerCardView?.lblSkillShooting?.text = grintafyPlayerCardView?.lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            grintafyPlayerCardView?.lblSkillDribbling?.text = isDefend ? grintafyPlayerCardView?.lblSkillDefending?.text : grintafyPlayerCardView?.lblSkillGoalKeeping?.text
        }
        
        let canShowGliveRating = GLiveConstants.isGliveEnabled && (obj?.liveAvgRating?.toDouble() != 0)
        
        if canShowGliveRating {
            guard let playerRating = obj?.avgRating?.toDouble(), let gliveRating = obj?.liveAvgRating?.toDouble() else {
               // fatalError("Expecting Glive and player rating here.")
                return
            }
            let mutual = ((playerRating + gliveRating) / 2)
            grintafyPlayerCardView?.lblOverallRating?.text = String(format: "%.0f", (^(mutual) * 20))
            grintafyPlayerCardView?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let overAllRating = obj?.avgRating?.toDouble()
            grintafyPlayerCardView?.lblOverallRating?.text = String(format: "%.0f", (^(overAllRating) * 20))
            grintafyPlayerCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small")
        }
        
        if let imageUrl = obj?.profilePicURL?.original {
//            self.imageViewUserProfile.updateProfileImage(imageUrl)
            self.grintafyPlayerCardView.imgPlayer?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            
            self.grintafyPlayerCardView.imgPlayer?.image = ^obj?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
        let dob = obj?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        
        let myAge = myDOB.age
//        let years = (L102Language.isRTL ? "عام" : "years")
        let ageGroup = checkAgeGroup(age:myAge)
        lblAgeGroup.text = ageGroup
    }
    
    
    //MARK: - CONFIGURE DISCOVER PLAYER CELL
    func configureCell (model : PlayerData , indexPath : IndexPath , myCreatedGameCount: Int?) {
        
        if isFromMap && !AppMode.isDarkMode{
            
//            viewBg.layer.borderColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            viewBg.layer.borderWidth = 0.0

        }
        
        viewBg.borderColor = ^model.isFemale ? UIColor(hexString: "#D04373") : (#colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1))
        
        imageViewPlayerPic.data = model
        imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_place_holder")
        
        selectedIndexPath = indexPath
        modelData = model
        
        self.myCreatedGameCount = myCreatedGameCount
        
        imageViewPlayerPic.loadImageWithUrl(with: URL.init(string: ^model.profilePicURL?.thumbnail)  , placeholderImage:#imageLiteral(resourceName: "ic_place_holder")  , options: []) { (image, error, type, url) in
        }
        self.imageViewPlayerPic?.shield = ^model.shield
        self.imageViewPlayerPic?.isFemale = ^model.isFemale

        
        lblPlayerName.text = model.fullName
        ratingViewPlayer.value = CGFloat((^model.avgRating as NSString).floatValue)
        
        lblPlayerPosition.text = L102Language.isRTL ? model.position?.primary?.codeAr : model.position?.primary?.codeEn
        
        //Change
        let dob = model.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        
        let myAge = myDOB.age
//        let years = (L102Language.isRTL ? "عام" : "years")
        let ageGroup = checkAgeGroup(age:myAge)
        let arData = ^model.city?.en  + " · "
//        let enData = arData + /myAge.toString + " " + years
        let enData = arData + ageGroup

        lblCityAndAge.text = (L102Language.isRTL ? ^model.city?.ar : enData)
        
        if ^model.city?.ar == "" {
//            lblCityAndAge.text = /myAge.toString + " " + (L102Language.isRTL ? "عام" : "years")
            lblCityAndAge.text = ageGroup
        }
        
        lblRatingCount.text = "(" + ^model.rating?.toString + ")"
        let avgRating = model.avgRating?.toFloat()
        lblRatingValue?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        lblNutmegs.text = ^model.stats?.nutmegs?.toString
        lblGameCount.text = ^model.stats?.totalgame?.toString
        lblPlayerAssists.text = ^model.stats?.assists?.toString
        lblPlayerGoals.text = ^model.stats?.goals?.toString
        
        if model.isFollowing == true {
            setupButton(txtColor: #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), backgroundColor: #colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1), title: "string.followingDiscoverPlayer".localized)
            
        } else {
            setupButton(txtColor: #colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1), backgroundColor: #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), title: "string.follow".localized)
        }
        
        btnInvite.layer.opacity = myCreatedGameCount == 0 ? 0.66 : 1.0
        
        if myCreatedGameCount == 0 {
            
//            btnInvite?.setBackgroundColor(#colorLiteral(red: 0.8588235294, green: 0.9058823529, blue: 0.8196078431, alpha: 1), forState: .normal)
//            btnInvite?.setTitleColor(#colorLiteral(red: 0.631372549, green: 0.7058823529, blue: 0.5647058824, alpha: 1), for: .normal)
//            btnInvite?.layer.borderColor = UIColor.clear.cgColor
            
        } else {
//            btnInvite?.setBackgroundColor(#colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1), forState: .normal)
//            btnInvite?.setTitleColor(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
//            btnInvite?.layer.borderColor = #colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1)
//
            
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
    

    
    func setupButton(txtColor : UIColor , backgroundColor : UIColor , title : String) {
        
//        btnFollow?.setBackgroundColor(backgroundColor, forState: .normal)
//        btnFollow?.setTitleColor(txtColor, for: .normal)
        btnFollow?.setTitle(title, for: .normal)
    }
    
    //MARK: - Btn's Action
    @IBAction func actionInvite(_ sender: UIButton) {
        sender.ownExclusiveTouch()
        if myCreatedGameCount != 0 {
            self.delegate?.inviteAndFollowPlayer(type: 1, model: modelData, indexPath: selectedIndexPath)
        }
    }
    
    @IBAction func btnACtnShareProfile(_ sender: UIButton) {
        sender.ownExclusiveTouch()
        self.delegate?.inviteAndFollowPlayer(type: 2, model: modelData, indexPath: selectedIndexPath)


    }
    
    
    @IBAction func actionFollow(_ sender: UIButton) {
        sender.ownExclusiveTouch()
        self.delegate?.inviteAndFollowPlayer(type: 0, model: modelData, indexPath: selectedIndexPath)
    }
}
