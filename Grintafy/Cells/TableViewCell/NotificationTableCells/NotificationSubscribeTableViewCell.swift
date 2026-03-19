//
//  NotificationSubscribeTableViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 02/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class NotificationSubscribeTableViewCell: NotificationFollowingTableCell {

    @IBOutlet weak var heightConstraintBtnSubscribe: NSLayoutConstraint!
    @IBOutlet weak var btnSubscribe: UIButton!

    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if (UserSingleton.shared.isGrintafyPlus == false){
            
//            btnSubscribe.setGrintafyPlusGradient()
            btnSubscribe.isHidden = true
            heightConstraintBtnSubscribe.constant = 32
            
        }else{
            
            btnSubscribe.isHidden = true
            heightConstraintBtnSubscribe.constant = 0
            
        }
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
   
    @IBAction func didTapSubscribe(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
        
    }
    
}
