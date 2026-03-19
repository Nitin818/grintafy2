//
//  JoinedPlayerTableViewCell.swift
//  Grintafy
//
//  Created by cbl16 on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class JoinedPlayerTableViewCell: UITableViewCell {
    
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var imgPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblKeyPosition: UILabel?
    @IBOutlet weak var lblPlayerName: UILabel?
    @IBOutlet weak var lblRating: UILabel?
    @IBOutlet weak var lblPhoneNumber: UILabel?
    @IBOutlet weak var viewStarRating: HCSStarRatingView?
    @IBOutlet var btnChat: UIButton!
    @IBOutlet weak var stackViewLblCaptain: UIStackView!
    @IBOutlet weak var lblCaptainStatus: UILabel!
    @IBOutlet weak var viewCaptainStatus: UIView!
    
    var isTryout:Bool = false
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgPlayer?.image = nil
        self.imgPlayer?.imageData = nil

    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        if L102Language.isRTL {
            lblPhoneNumber?.textAlignment = .right
            viewStarRating?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
//        btnChat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_org"):#imageLiteral(resourceName: "ic_chat_group.png") , for: .normal)
//        btnChat.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)

//        lblPhoneNumber?.addTapGesture { [weak self] (gesture) in
//            let phoneNo = ^self?.item?.countryCode2 + "-" + ^self?.item?.mobileNo
//            self?.callToANumber(number: (^phoneNo).replacingOccurrences(of: "-", with: ""))
//        }
        
        imgPlayer?.addTapGesture(action: { [weak self] (gesture) in
            self?.item == nil ? self?.item2?.openOtherUserProfile() : self?.item?.openOtherUserProfile()
        })

        backgroundColor = .clear
        contentView.backgroundColor = .clear
    }
    
    var item : JoinedPosition?  {
        didSet {
            
            
            
            grintafyPlusIcon?.isHidden = ^item?.grintafyPlus == false
            lblKeyPosition?.isHidden = ^item?.isDeleted
            lblPlayerName?.text = item?.fullName
            lblKeyPosition?.text = L102Language.isRTL ? item?.position?.primary?.codeAr : item?.position?.primary?.codeEn
            
            let avgRating = ^item?.avgRating?.toFloat()
            lblRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            
            btnChat?.isHidden = ^UserSingleton.shared.loggedInUser?.data?._id == ^item?._id || ^item?.isDeleted
            
        
            imgPlayer?.data = item
            if let img = item?.profilePicUrl?.thumbnail {
                imgPlayer?.updateProfileImage(img)
            } else {
                imgPlayer?.image = ^self.item?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            if (^self.item?.isDeleted){
                self.imgPlayer?.borderLayerColor = UIColor.init(hexString: "#656565")

            }else{
                self.imgPlayer?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            }
            
            self.imgPlayer?.shield = ^self.item?.shield
            self.imgPlayer?.isFemale = ^self.item?.isFemale

        }
    }
    
    var item2 : PlayerIdData?  {
        didSet {
            
//            if item2?.label != ""{
//                stackViewLblCaptain?.isHidden = false
//                lblCaptainStatus?.text = item2?.label
//            }else{
//                stackViewLblCaptain?.isHidden = true
//            }
            
            grintafyPlusIcon?.isHidden = ^item2?.grintafyPlus == false
            lblKeyPosition?.isHidden = ^item2?.isDeleted
            lblPlayerName?.text = item2?.fullName
            lblKeyPosition?.text = L102Language.isRTL ? item2?.position?.primary?.codeAr : item2?.position?.primary?.codeEn
            
            let avgRating = ^item2?.avgRating?.toFloat()
            lblRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            
            btnChat?.isHidden = ^UserSingleton.shared.loggedInUser?.data?._id == ^item2?._id || ^item2?.isDeleted
            
        
            imgPlayer?.data = item2
            if let img = item2?.profilePicUrl?.thumbnail {
                imgPlayer?.updateProfileImage(img)
            } else {
                imgPlayer?.image = ^self.item2?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            if (^self.item?.isDeleted){
                self.imgPlayer?.borderLayerColor = UIColor.init(hexString: "#656565")

            }else{
                self.imgPlayer?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            }
            
            self.imgPlayer?.shield = ^self.item2?.shield
            self.imgPlayer?.isFemale = ^self.item2?.isFemale

        }
    }
    
    // MARK: - ------------- Call A number---------------
    func callToANumber(number : String) {
        
        if let url = URL(string: "tel://\(number)") {
            
            if #available(iOS 10, *) {
                UIApplication.shared.open(url)
                
            } else {
                UIApplication.shared.openURL(url)
            }
        }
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
        vc.isFemale = item == nil ? ^item2?.isFemale : ^item?.isFemale
        ez.topMostVC?.pushVC(vc)
    }
    
    
}
