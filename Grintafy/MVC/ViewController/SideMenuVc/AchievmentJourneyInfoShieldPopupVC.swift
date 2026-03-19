//
//  AchievmentJourneyInfoShieldPopupVC.swift
//  Grintafy
//
//  Created by admin on 03/10/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class AchievmentJourneyInfoShieldPopupVC: UIViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var imageView: UIImageView!
    var isFromSAFF = false
    //MARK: - Properties
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        if L102Language.isRTL {
            imageView.image = UIImage (named: isFromSAFF ? (AppMode.isDarkMode ? "future_star_arabic" : "future_star_white_arabic") : "ic_popup_journey_arabic")
        }else {
            imageView.image = UIImage (named: isFromSAFF ? (AppMode.isDarkMode ? "future_star" : "future_star_white") : "ic_popup_journey")
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)

        let touch = touches.first
        guard let location = touch?.location(in: self.view) else { return }
        if touch?.view != self.imageView {
            print("Tapped outside the view")
            self.dismiss(animated: false, completion: nil)
        }
    }
    
    
    //MARK: - Actions

}
