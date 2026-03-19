//
//  DailyStreakCVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 23/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class DailyStreakCVC: UICollectionViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var labelCount: UILabel!
    @IBOutlet weak var imageViewSelectStreak: UIImageView!
    @IBOutlet weak var imageViewUnselected: UIImageView!
    @IBOutlet weak var viewBg: UIView!
    
    // MARK: - Properties
    var object: DailyStreak? {
        didSet {
            viewBg.backgroundColor = object?.data?.playerId ?? "" == "" ? UIColor.clear : UIColor.colorLightGreen
            imageViewUnselected.isHidden = !(object?.data?.playerId ?? "" == "")
            let imageName = object?.data?.playerId ?? "" == "" ? "ic_currentStreakUnSelected_v2" : "ic_currentStreakSelected_v2"
            imageViewSelectStreak.image = UIImage(named: imageName)
        }
    }

    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
