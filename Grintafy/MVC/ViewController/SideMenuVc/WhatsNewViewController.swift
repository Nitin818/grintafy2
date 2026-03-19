//
//  WhatsNewViewController.swift
//  Grintafy
//
//  Created by admin on 05/10/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class WhatsNewViewController: CustomPopUpViewController {

    @IBOutlet weak var viewPopup: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    
    override func setUpTheme() {
        
    }
    
    @IBAction func didTapViewDetails(_ sender: Any) {
        
        self.dismissPopUp(view: popUpTypeView(type: .whatsNew)) {
            
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            vc.isMyprofile = true
            vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
            vc.isFromTryout = false
            vc.scrollToAchievemnt = true
            ez.topMostVC?.pushVC(vc)
            
        }
        
    }
    
    override func selectPopType(type: PopType) {
        
      
        viewPopup.isHidden = true
       
        switch type{
            
        case .whatsNew:
            
            viewPopup.isHidden = false
     
        default:
            break
        }
        
    }
    
    override func popUpTypeView(type: PopType) -> UIView {
        
        switch type{
            
        case .whatsNew:
            
            return viewPopup

            
        default:
            break
        }
        return UIView()
    }
    
}
