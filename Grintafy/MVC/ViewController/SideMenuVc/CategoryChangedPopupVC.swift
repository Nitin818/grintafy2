//
//  CategoryChangedPopupVC.swift
//  Grintafy
//
//  Created by admin on 03/10/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class CategoryChangedPopupVC: UIViewController {

    
    //MARK: - Outlets
    @IBOutlet weak var popupBG: UIView!
    @IBOutlet weak var imgViewCategory: UIImageView!
    @IBOutlet weak var lblPageTitle: UILabel!
    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var lblCategoryTitle: UILabel!
    @IBOutlet weak var lblCategoryName: UILabel!
    @IBOutlet weak var progressView: PentagonalProgressBar!
    @IBOutlet weak var lblXP: UILabel!
    @IBOutlet weak var viewXP: UIView!
    
    
    
    //MARK: - Properties
    var profileData : ProfileData?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
        lblPageTitle.text = "Congratulations!".localized
        lblSubtitle.text = "You have unlock a new badge.".localized
        
        let xpPoints = (^profileData?.info?.latestAchievement?.points >= 1000) ? "\(^profileData?.info?.latestAchievement?.points / 1000)" + "k".localized + " XP" : "\(^profileData?.info?.latestAchievement?.points) XP"
        lblXP.text = "+\(xpPoints)"
      
        progressView.color = #colorLiteral(red: 0.2586424351, green: 0.7879402041, blue: 0.353548497, alpha: 1)
        progressView.progress = 1
        
        lblCategoryTitle.text = ^profileData?.info?.latestAchievement?.title
        lblCategoryName.text = ^profileData?.info?.latestAchievement?.description
        
                
        if let img = profileData?.info?.latestAchievement?.logo {
            let imgUrl = URL(string : img)
            imgViewCategory.loadImageWithUrl(with: imgUrl)
        }
        
        viewXP.layer.masksToBounds = false
        
        // Do any additional setup after loading the view.
    }
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)

        let touch = touches.first
        guard let location = touch?.location(in: self.view) else { return }
        if touch?.view != self.popupBG {
            print("Tapped outside the view")
            self.dismiss(animated: false, completion: nil)
        }
    }
    

    //MARK: - Actions
    
    

}
