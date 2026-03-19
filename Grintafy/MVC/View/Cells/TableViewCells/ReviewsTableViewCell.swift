//
//  ReviewsTableViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 02/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ReviewsTableViewCell: UITableViewCell {

    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblReview: UILabel!
    @IBOutlet weak var viewRating: FixedCosmosView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var imageViewRatedBy: GrintafyPlayerCardImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCell(data:ReviewData){
        
        imageViewRatedBy.data = data.ratedBy
        imageViewRatedBy.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.imageViewRatedBy?.shield = ^data.ratedBy?.shield
        self.imageViewRatedBy?.isFemale = ^data.ratedBy?.isFemale
        
        lblName.text = ^data.ratedBy?.fullName
        lblUserName.text = ^data.ratedBy?.userName?.usernameFormat
        viewRating.rating = Double(^data.stars)
        lblReview.text = ^data.review
    }
    
    
    func configureFieldCell(data:FieldReviewData){
        
        imageViewRatedBy.data = data.ratedBy
        imageViewRatedBy.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.imageViewRatedBy?.shield = ^data.ratedBy?.shield
        self.imageViewRatedBy?.isFemale = ^data.ratedBy?.isFemale
        
        lblName.text = ^data.ratedBy?.fullName
        lblUserName.text = ^data.ratedBy?.userName?.usernameFormat
        viewRating.rating = Double(^data.rating)
        lblReview.text = ^data.review
    }

}
