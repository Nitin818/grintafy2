//
//  ClubSubChallengeHeaderCVCell.swift
//  Grintafy
//
//  Created by admin on 17/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class ClubSubChallengeHeaderCVCell: UICollectionViewCell {
    
    @IBOutlet weak var lblChallengeName: UILabel!
    @IBOutlet weak var lblChallengeDesc: UILabel!
    @IBOutlet weak var imgViewBG: UIImageView!
    
    var object: ClubHomeModel? {
        didSet {
            imgViewBG.loadImageWithUrl(with: URL(string: object?.image ?? ""))
            lblChallengeName?.text = object?.title
            lblChallengeDesc?.text = object?.description
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
