//
//  FeedAdsTableViewCell.swift
//  Grintafy
//
//  Created by OSX on 07/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class FeedAdsTableViewCell: UITableViewCell {

    @IBOutlet weak var lblAdsDescr: UILabel!
    @IBOutlet weak var imageViewAds: UIImageView!
    
    @IBOutlet weak var lblTitle: UILabel!
    var selectedIndexPath : IndexPath?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func configureAdsCell( model : Feeds , indexPath : IndexPath ) {
    
        if let original  = model.adsImage?.original {
            imageViewAds.loadImageWithUrl(with: URL(string: original), completed: nil)
        }
        
        lblAdsDescr.text = model.adsDesc ?? ""
        lblTitle.text = model.adsTitle
    }

}
