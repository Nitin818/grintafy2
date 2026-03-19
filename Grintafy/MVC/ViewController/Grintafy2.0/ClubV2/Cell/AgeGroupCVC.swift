//
//  AgeGroupCVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 07/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class AgeGroupCVC: UICollectionViewCell {

    // MARK: - Outlets
    @IBOutlet weak var labelAgeGroup: UILabel!
    @IBOutlet weak var viewDot: UIView!
    @IBOutlet weak var viewDotLC: NSLayoutConstraint!
    @IBOutlet weak var viewDotTC: NSLayoutConstraint!
    @IBOutlet weak var viewDotWC: NSLayoutConstraint!
    
    // MARK: - Properties
     
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
