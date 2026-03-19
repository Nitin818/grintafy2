//
//  FavClubPredictionCVCell.swift
//  Grintafy
//
//  Created by admin on 15/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class FavClubPredictionCVCell: UICollectionViewCell {
    
    @IBOutlet weak var clubFavImgView: UIImageView!
    @IBOutlet weak var lblFavClubTxt: UILabel!
    
    var teams : Team1?{
        didSet{
            clubFavImgView?.loadImageWithUrl(with: URL(string: teams?.image ?? ""))
//            lblFavClubTxt?.text = teams?.name
//            lblFavClubTxt.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        }
    }
    
    var leagues : PredictionLeagueData?{
        didSet{
            clubFavImgView?.loadImageWithUrl(with: URL(string: leagues?.image ?? ""))
          //  lblFavClubTxt?.text = leagues?.name
          //  lblFavClubTxt.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        lblFavClubTxt.textColor = .white
        clubFavImgView.contentMode = .scaleAspectFit
        
        // Let the scaled cell extend visually outside the collection view
        contentView.clipsToBounds = false
        clipsToBounds = false
    }
    
}
