//
//  CoachesPopupViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class CoachesPopupViewController: UIViewController {

    @IBOutlet weak var lblExperience: LabelSubTitle!
    @IBOutlet weak var lblAbout: LabelSubTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var lblSubtitle: LabelSubTitle!
    @IBOutlet weak var imageViewProfile: UIImageView!
    
    var coachData:CampCoachData?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        lblExperience.text = ^coachData?.experience
        lblAbout.text = ^coachData?.about
        lblTitle.text = ^coachData?.name
        lblSubtitle.text = ^coachData?.designation
        imageViewProfile.setImage(^coachData?.image)
        imageViewProfile.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }

    @IBAction func didTapClose(_ sender: Any) {
        
        self.dismiss(animated: false, completion: nil)
        
    }
}
