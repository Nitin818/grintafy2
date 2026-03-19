//
//  CoachDescriptionVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class CoachDescriptionVc: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var labelHeaderTtitle: UILabel!
    @IBOutlet weak var imageViewCoach: GrintafyPlayerCardImageView!
    @IBOutlet weak var imageViewBg: UIImageView!
    
    @IBOutlet weak var labelAbout: UILabel!
    @IBOutlet weak var labelAboutTitle: UILabel!
    
    @IBOutlet weak var labelExperience: UILabel!
    @IBOutlet weak var labelExperienceTitle: UILabel!
    
    @IBOutlet weak var buttonBack: UIButton!
    
    // MARK: - Properties
    var object: CampCoachData?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        detailSetup()
        localizationSetup()
    }
    
}
// MARK: - Custom Methods
extension CoachDescriptionVc {
  
    func localizationSetup() {
        labelAbout.text = "campDetail.about".localized
        labelExperience.text = "campCoaches.experience".localized
        labelAbout.font =  R.font.circularStdBold(size: 17)
        labelExperience.font =  R.font.circularStdBold(size: 17)
        
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func detailSetup() {
        labelHeaderTtitle.text = object?.name ?? ""
        labelAboutTitle.text = object?.about ?? ""
        labelExperienceTitle.text = object?.experience ?? ""
        imageViewCoach?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile2(userId: self?.object?._id)
        }
        imageViewCoach.data = object?.image
       
    }
}

// MARK: - Action
extension CoachDescriptionVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionShare(_ sender: UIButton) {
        
    }

}
