//
//  DiscoverChallengeTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 24/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverChallengeTableViewCell: UITableViewCell {

    @IBOutlet weak var viewJoin: UIView!
    @IBOutlet weak var lblJoinButton: UILabel!
    var sectionData:DiscoverSectionData?{
        didSet{
            setForChallege()
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        
        lblJoinButton.textColor = AppMode.isDarkMode ?  UIColor.white : UIColor.colorOldGreen
        // Initialization code
    }

    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var lblChallengeTitle: UILabel!
    @IBOutlet weak var lblChallengeSubtitle: UILabel!
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setForChallege(){
        
        let challenge = sectionData?.challenge
        
        UserSingleton.shared.challenge = challenge
        
        lblChallengeTitle.text = ^challenge?.title
        lblChallengeSubtitle.text = ^challenge?.description
        imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkMode : ^challenge?.logo?.lightMode,placeHolderImage: nil)
        viewJoin.backgroundColor = AppMode.isDarkMode ? UIColor.init(hexString: "#132E20") : UIColor.white
        
    }
    
    @IBAction func didTapChallenge(_ sender: Any) {
        
        let vc = StoryboardScene.Challenge.challengeLandingViewController.instantiate()
        vc.challenge = sectionData?.challenge

        ez.topMostVC?.pushVC(vc)
    }
}
