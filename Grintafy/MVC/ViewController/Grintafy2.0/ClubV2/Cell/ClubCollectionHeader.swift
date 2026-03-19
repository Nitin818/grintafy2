//
//  ClubCollectionHeader.swift
//  Grintafy
//
//  Created by CBL-MacMini on 19/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ClubCollectionHeader: UICollectionReusableView {
    
    // MARK: - Outlets
    @IBOutlet weak var labelClubHeaderTitle: UILabel!
    @IBOutlet weak var buttonSeeAll: UIButton!
    
    // MARK: - Properties
    var seeAllBlock: (()->Void)?
    

    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        localizatonSetup()
    }
}

// MARK: - Custom Methods
extension ClubCollectionHeader {
    
    func localizatonSetup() {
       // buttonSeeAll.setTitle("club.seeall".localized, for: .normal)
        if L102Language.isRTL{
            buttonSeeAll.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
}

// MARK: - Action
extension ClubCollectionHeader {
    @IBAction func actionSeeAll(_ sender: UIButton) {
        seeAllBlock?()
    }
}
