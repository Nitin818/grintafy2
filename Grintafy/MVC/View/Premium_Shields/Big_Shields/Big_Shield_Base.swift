//
//  Big_Shield_Base.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 23/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
import EZSwiftExtensions
class Big_Shield_Base:UIView{
    
    @IBOutlet weak var lblUsername: UILabel!
    @IBOutlet weak var lblNotSet: UILabel!
    @IBOutlet weak var viewNotSet: UIView!
    @IBOutlet weak var viewVerificationBadge: UIView!
    @IBOutlet weak var btnChat: UIButton!

    @IBOutlet weak var stackViewStats: UIStackView!
    @IBOutlet weak var viewShield: UIView!
    @IBOutlet weak var viewStats: UIView!
    
    @IBOutlet weak var lblSkillPAC: UILabel!
    @IBOutlet weak var lblSkillDRI: UILabel!
    @IBOutlet weak var lblSkillSTM: UILabel!
    @IBOutlet weak var lblDefending: UILabel!

    @IBOutlet weak var lblSkillSHO: UILabel!
    @IBOutlet weak var lblSkillPAS: UILabel!
    @IBOutlet weak var lblSkillGRT: UILabel!
    @IBOutlet weak var lblGoalKeeping: UILabel!

    @IBOutlet weak var lblName: UILabel!
    
    @IBOutlet weak var imageViewClubLogoTile: UIImageView!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var lblNationality: UILabel!
    @IBOutlet weak var imageViewPlayer: UIImageViewWithMask!
    
    func setLayout(){
        
        viewVerificationBadge?.isHidden = true
        btnChat?.isHidden = true
        btnChat?.setImage(#imageLiteral(resourceName: "ic_chat_org"), for: .normal)
        
        btnChat?.setBackgroundColor(UIColor.color_bg_new, forState: .normal)
        imageViewPlayer?.contentMode = .scaleAspectFill
//        viewShield?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
//        stackViewStats?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
//        viewStats?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        
        
    }
 
    func updateData(profileData:ProfileData?) -> UIView? {
        
        if !(^profileData?.dataEnter){
            
            viewNotSet.isHidden = false
            
        }else{
            
            viewNotSet.isHidden = true
            
        }
        
        
        for recognizer in imageViewPlayer?.gestureRecognizers ?? [] {
            imageViewPlayer?.removeGestureRecognizer(recognizer)
        }
        
        imageViewPlayer?.addTapGesture { (_) in
            self.enlargeImage(image: profileData?.profilePicUrl?.original?.url,
                              refernceView: self.imageViewPlayer)
        }
        
        let orgRating = profileData?.stats?.orgAvgRating
        
        let obj = profileData?.stats

        lblUsername.text = "@" + ^profileData?.userName
        
        imageViewPlayer?.loadImageWithUrl(with: profileData?.profilePicUrl?.thumbnail?.url,
                                    placeholderImage: ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                               options: .highPriority,
                               completed: nil)
        
        if let playerRating = profileData?.rating?.toFloat(),
            let liveRating = profileData?.liveRating?.toFloat(),
            liveRating != 0,
            GLiveConstants.isGliveEnabled {

            let avgRating = ((playerRating + liveRating)/2)
            lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            
            if (^orgRating != 0 && ^profileData?.grintafyPlus && (profileData?.packageEnum == .organizer || profileData?.packageEnum == .goat)){
                let avgRating = (^profileData?.rating?.toDouble() + ^orgRating)/(2) //if organizer rating have then only get average
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))

            }else{
                let avgRating = ^profileData?.rating?.toDouble()
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            }
            

//            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        lblPosition?.text = L102Language.isRTL ? profileData?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^profileData?._id) : profileData?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^profileData?._id)
//        if (lblPosition?.text == Utility.shared.getNotSet(playerId: ^profileData?._id)){
//            lblPosition?.font = R.font.circularStdBook(size: 8)
//        }
        lblNationality?.text = profileData?.nationality?.emoji
        lblName.text = profileData?.fullName
        
        lblSkillPAC?.text = [(Double(^obj?.speed) ?? 0.0).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillSHO?.text = [(Double(^obj?.shooting) ?? 0.0).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDRI?.text = [(Double(^obj?.dribbling) ?? 0.0).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPAS?.text = [(Double(^obj?.passing) ?? 0.0).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillSTM?.text = [(Double(^obj?.stamina) ?? 0.0).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGRT?.text = [(Double(^obj?.attitude) ?? 0.0).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblDefending?.text = [(Double(^obj?.defence) ?? 0.0).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblGoalKeeping?.text = [(Double(^obj?.goalKeeping) ?? 0.0).ratingMultiplyTwenty, "GKR"].joined(separator: " ")

        let primaryPositionCode = ^profileData?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.position?.secondary?.codeEn

        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")

        if isDefend && isGoalKeeping {
            lblSkillDRI?.text = ^lblDefending?.text
            lblSkillSHO?.text = ^lblGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDRI?.text = isDefend ? ^lblDefending?.text : ^lblGoalKeeping?.text
        }
        
        lblNotSet?.text = Utility.shared.getNotSet(playerId: ^profileData?._id, forSkills: true)
        
        return viewNotSet
    }
    
    
    func updateData(profileData:PlayerData?) {
        
        for recognizer in imageViewPlayer?.gestureRecognizers ?? [] {
            imageViewPlayer?.removeGestureRecognizer(recognizer)
        }
        
        imageViewPlayer?.addTapGesture { (_) in
            self.enlargeImage(image: profileData?.profilePicURL?.original?.url,
                              refernceView: self.imageViewPlayer)
        }
        
        let orgRating = ^profileData?.orgAvgRating

        let obj = profileData

        lblUsername.text = "@" + ^profileData?.userName
        
        imageViewPlayer?.loadImageWithUrl(with: profileData?.profilePicURL?.thumbnail?.url,
                                    placeholderImage: ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                               options: .highPriority,
                               completed: nil)
        
        if let playerRating = profileData?.rating?.toFloat,
            let liveRating = profileData?.liveAvgRating?.toFloat(),
            liveRating != 0,
            GLiveConstants.isGliveEnabled {

            let avgRating = ((playerRating + liveRating)/2)
            lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            
            if (^orgRating != 0 && ^profileData?.grintafyPlus && (profileData?.packageEnum == .organizer || profileData?.packageEnum == .goat)){
                
                let avgRating = (^profileData?.rating?.toDouble + ^orgRating)/(2) //if organizer rating have then only get average
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                

            }else{
                
                let avgRating = ^profileData?.rating?.toDouble
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                
            }
            
//            let avgRating = ^profileData?.rating?.toFloat
//            lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        lblPosition?.text = L102Language.isRTL ? profileData?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^profileData?._id) : profileData?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^profileData?._id)
//        if (lblPosition?.text == Utility.shared.getNotSet(playerId: ^profileData?._id)){
//            lblPosition?.font = R.font.circularStdBook(size: 8)
//        }
        lblNationality?.text = profileData?.nationalityObj?.emoji
        lblName.text = profileData?.fullName
        
        lblSkillPAC?.text = [(Double(^obj?.speed) ).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillSHO?.text = [(Double(^obj?.shooting) ).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDRI?.text = [(Double(^obj?.dribbling) ).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPAS?.text = [(Double(^obj?.passing) ).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillSTM?.text = [(Double(^obj?.stamina) ).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGRT?.text = [(Double(^obj?.attitude) ).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblDefending?.text = [(Double(^obj?.defense) ).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblGoalKeeping?.text = [(Double(^obj?.goalKeeping) ).ratingMultiplyTwenty, "GKR"].joined(separator: " ")

        let primaryPositionCode = ^profileData?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.position?.secondary?.codeEn

        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")

        if isDefend && isGoalKeeping {
            lblSkillDRI?.text = ^lblDefending?.text
            lblSkillSHO?.text = ^lblGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDRI?.text = isDefend ? ^lblDefending?.text : ^lblGoalKeeping?.text
        }
        
        lblNotSet?.text = Utility.shared.getNotSet(playerId: ^profileData?._id, forSkills: true)
    }
    
    func updateData(profileData:JoinedPosition?) {
        
        let orgRating = ^profileData?.stats?.orgAvgRating
        
        let obj = profileData

        if let imageUrl = profileData?.profilePic?.original {
            imageViewPlayer?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        }else {
            imageViewPlayer?.image = ^profileData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
        imageViewPlayer.addTapGesture { _ in
            
            self.openOtherUserProfile2(userId: ^profileData?._id)
            
        }
        
        lblUsername.text = "@" + ^profileData?.userName
        
        if let playerRating = profileData?.avgRating?.toFloat(),
            let liveRating = profileData?.liveRating?.toFloat(),
            liveRating != 0,
            GLiveConstants.isGliveEnabled {

            let avgRating = ((playerRating + liveRating)/2)
            lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            
            if (^orgRating != 0 && ^profileData?.grintafyPlus && (profileData?.packageEnum == .organizer || profileData?.packageEnum == .goat)){
                let avgRating = (^profileData?.avgRating?.toDouble() + ^orgRating)/(2) //if organizer rating have then only get average
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))

            }else{
                let avgRating = ^profileData?.avgRating?.toDouble()
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            }
            
//            let avgRating = ^profileData?.rating?.toFloat()
//            lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        lblPosition?.text = L102Language.isRTL ? profileData?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^profileData?._id) : profileData?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^profileData?._id)
//        if (lblPosition?.text == Utility.shared.getNotSet(playerId: ^profileData?._id)){
//            lblPosition?.font = R.font.circularStdBook(size: 8)
//        }
        lblNationality?.text = profileData?.nationality?.emoji
        lblName.text = profileData?.fullName
        
        lblSkillPAC?.text = [(Double(^obj?.speed) ?? 0.0).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillSHO?.text = [(Double(^obj?.shooting) ?? 0.0).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDRI?.text = [(Double(^obj?.dribbling) ?? 0.0).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPAS?.text = [(Double(^obj?.passing) ?? 0.0).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillSTM?.text = [(Double(^obj?.stamina) ?? 0.0).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGRT?.text = [(Double(^obj?.attitude) ?? 0.0).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblDefending?.text = [(Double(^obj?.defense) ?? 0.0).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblGoalKeeping?.text = [(Double(^obj?.goalKeeping) ?? 0.0).ratingMultiplyTwenty, "GKR"].joined(separator: " ")

        let primaryPositionCode = ^profileData?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.position?.secondary?.codeEn

        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")

        if isDefend && isGoalKeeping {
            lblSkillDRI?.text = ^lblDefending?.text
            lblSkillSHO?.text = ^lblGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDRI?.text = isDefend ? ^lblDefending?.text : ^lblGoalKeeping?.text
        }
        
        lblNotSet?.text = Utility.shared.getNotSet(playerId: ^profileData?._id, forSkills: true)
    }
    
    func updateData12(profileData:PeopleData?) {
        
        let orgRating = ^profileData?.playerId?.avgRating
        
        let obj = profileData?.playerId

        if let imageUrl = profileData?.playerId?.profilePicURL?.original {
            imageViewPlayer?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^profileData?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        }else {
            imageViewPlayer?.image = ^profileData?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
        imageViewPlayer.addTapGesture { _ in
            
            self.openOtherUserProfile2(userId: obj?._id)
            
        }
        
        lblUsername.text = "@" + ^profileData?.playerId?.userName
        
        if let playerRating = profileData?.playerId?.avgRating?.toFloat(),
       
            GLiveConstants.isGliveEnabled {

            let avgRating = ((playerRating)/2)
            lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            
            if (^Int(orgRating) != 0 && ^profileData?.playerId?.grintafyPlus && (profileData?.playerId?.packageEnum == .organizer || profileData?.playerId?.packageEnum == .goat)){
                let ratingg = ^profileData?.playerId?.avgRating?.toDouble()
                let avgRating = (ratingg + ^Double(orgRating))/(2) //if organizer rating have then only get average
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))

            }else{
                let avgRating = ^profileData?.playerId?.avgRating?.toDouble()
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            }
            
//            let avgRating = ^profileData?.rating?.toFloat()
//            lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        lblPosition?.text = L102Language.isRTL ? profileData?.playerId?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^profileData?._id) : profileData?.playerId?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^profileData?._id)
//        if (lblPosition?.text == Utility.shared.getNotSet(playerId: ^profileData?._id)){
//            lblPosition?.font = R.font.circularStdBook(size: 8)
//        }
        lblNationality?.text = profileData?.playerId?.nationality?.emoji
        lblName.text = profileData?.playerId?.fullName
        
        lblSkillPAC?.text = [(Double(^obj?.speed2)).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillSHO?.text = [(Double(^obj?.shooting2)).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDRI?.text = [(Double(^obj?.dribbling2)).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPAS?.text = [(Double(^obj?.passing2)).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillSTM?.text = [(Double(^obj?.stamina2)).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGRT?.text = [(Double(^obj?.attitude2)).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblDefending?.text = [(Double(^obj?.defence2)).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblGoalKeeping?.text = [(Double(^obj?.goalKeeping2)).ratingMultiplyTwenty, "GKR"].joined(separator: " ")

        let primaryPositionCode = profileData?.playerId?.position?.primary?.codeEn
        let secondaryPositionCode = profileData?.playerId?.position?.secondary?.codeEn

        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")

        if isDefend && isGoalKeeping {
            lblSkillDRI?.text = ^lblDefending?.text
            lblSkillSHO?.text = ^lblGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDRI?.text = isDefend ? ^lblDefending?.text : ^lblGoalKeeping?.text
        }
        
        lblNotSet?.text = Utility.shared.getNotSet(playerId: ^profileData?._id, forSkills: true)
    }
    
    func enlargeImage(image : URL? , refernceView : UIView) {
        
        //MARK:- Enlarge Image
        var arrImages = [INSPhotoViewable]()
        guard let imgUrl = image else { return }
        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: nil)
        arrImages.append(img)
        
        
        let currentPhoto = arrImages[0]
        let galleryPreview = INSPhotosViewController(photos:arrImages, initialPhoto: currentPhoto, referenceView: refernceView)
        
        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }
        
        if ez.topMostVC != galleryPreview {
        }
    }
}
