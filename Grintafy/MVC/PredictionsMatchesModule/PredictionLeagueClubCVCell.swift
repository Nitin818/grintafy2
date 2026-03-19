//
//  PredictionLeagueClubCVCell.swift
//  Grintafy
//
//  Created by admin on 28/11/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PredictionLeagueClubCVCell: UICollectionViewCell {
    
    @IBOutlet weak var leagueClubImgView: UIImageView!
    @IBOutlet weak var leagueClubTitleLbl: UILabel!
    
    var teams : Team2?{
        didSet{
            leagueClubImgView?.loadImageWithUrl(with: URL(string: teams?.image ?? ""))
            leagueClubTitleLbl?.text = teams?.name
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        clipsToBounds = false
             contentView.clipsToBounds = false

        leagueClubImgView.contentMode = .scaleAspectFit
        leagueClubTitleLbl.textAlignment = .center
      //  leagueClubTitleLbl.font = UIFont.systemFont(ofSize: 12)
        //leagueClubTitleLbl.isHidden = true
    }
    
    override func prepareForReuse() {
           super.prepareForReuse()
       // leagueClubTitleLbl?.isHidden = true
       }
    
//    func setDimmed(_ dim: Bool) {
//        if dim {
//            self.contentView.alpha = 0.45     // dimmed
//        } else {
//            self.contentView.alpha = 1.0      // normal
//        }
//    }
    
    func setDimmed(_ dim: Bool, animated: Bool = true) {
        let targetAlpha: CGFloat = dim ? 0.35 : 1.0
        if animated {
            UIView.animate(withDuration: 0.18) {
                self.contentView.alpha = targetAlpha
                // if you have overlays or labels that also need alpha change, set them here
                // self.dimOverlay.isHidden = !dim
            }
        } else {
            self.contentView.alpha = targetAlpha
            // self.dimOverlay.isHidden = !dim
        }
    }

}
