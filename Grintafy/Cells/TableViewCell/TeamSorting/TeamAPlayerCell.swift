//
//  TeamAPlayerCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import SDWebImage



class TeamAPlayerCell: UITableViewCell {
    @IBOutlet var imgProfile: GrintafyPlayerCardImageView2?
    @IBOutlet var lblUserName: UILabel?
    @IBOutlet var lblRating: UILabel?
    @IBOutlet var lblPosition: UILabel?
    @IBOutlet var subViewGreen: UIView!
    @IBOutlet weak var imgVRating: UIImageView!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgProfile?.image = nil
        imgProfile?.imageData = nil
        
    }
    
    var player: JoinedPeople? {
        didSet {
            configureCell()
        }
    }
    
    var teamColor:TeamColor? {
        didSet {
            subViewGreen.backgroundColor = teamColor?.colorObj()
            imgProfile?.borderLayerColor = teamColor?.colorObj() ?? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
            imgProfile?.setBorderColor(color: teamColor?.colorObj() ?? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)))
        }
    }
    
    func configureCell() {
        
        guard let player = player else {
            return
        }
        
//        imgProfile?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        subViewGreen.backgroundColor = teamColor?.colorObj()
        
        subViewGreen.isHidden = ^UserSingleton.shared.loggedInUser?.data?._id != ^player._id
        lblUserName?.text = player.fullName
        
        //let avgRating = /player.avgRating?.toFloat()
        //lblRating?.text = String(format: "%.0f", ((avgRating) * 20))
       
        //imgVRating?.image = GLiveConstants.isGliveEnabled ? #imageLiteral(resourceName: "ic_star_small_12px-1") : #imageLiteral(resourceName: "ic_star_small")
        
        if let playerRating = player.avgRating?.toDouble(), let gliveRating = player.liveRating?.toDouble(), GLiveConstants.isGliveEnabled  {
            if gliveRating == 0 {
                imgVRating?.image =  #imageLiteral(resourceName: "ic_star_small")
                let average = ^player.avgRating?.toFloat()
                lblRating?.text = String(format: "%.0f", (^(average) * 20))
            } else {
                imgVRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
                let average = ((playerRating + gliveRating) / 2)
                lblRating?.text = String(format: "%.0f", (^(average) * 20))
            }
            
        }
        else {
            imgVRating?.image = #imageLiteral(resourceName: "ic_star_small")
            let average = ^player.avgRating?.toFloat()
            lblRating?.text = String(format: "%.0f", (^(average) * 20))
        }
        
        
        lblPosition?.text = L102Language.isRTL ? player.position?.primary?.codeAr : player.position?.primary?.codeEn
        imgProfile?.image = ^player.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        
        if let img = player.profilePicURL?.thumbnail, let imgUrl = URL(string : img) {
            imgProfile?.sd_imageIndicator = SDWebImageActivityIndicator.gray
            imgProfile?.sd_setImage(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        }
        
        imgProfile?.borderLayerColor = teamColor?.colorObj() ?? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
       
//    imgProfile?.shield = /player.shield
//    imgProfile?.isFemale = /player.isFemale
        
        imgProfile?.addTapGesture {[weak self] (gesture) in
            self?.openUserProfile(id: player._id)
        }
    }
    
    func openUserProfile(id : String?) {
        guard let userId = id else {
            return
        }
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        ez.topMostVC?.pushVC(vc)
        
    }
}
