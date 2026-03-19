//
//  RatingByPeopleTableViewCell.swift
//  Grintafy
//
//  Created by OSX on 21/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import IBAnimatable

class RatingByPeopleTableViewCell: UITableViewCell {

    @IBOutlet weak var viewRating: UIView!
    @IBOutlet weak var imgPeople: GrintafyPlayerCardImageView!
    @IBOutlet weak var viewStarsRating: HCSStarRatingView!
    @IBOutlet weak var lblNameRatingBy: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgPeople?.image = R.image.ic_place_holder()
        self.imgPeople?.imageData = nil

    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        viewRating?.isHidden = UserSingleton.shared.isHideRating
        
        if L102Language.isRTL {
            viewStarsRating.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblNameRatingBy.textAlignment = .right
            
        } else {
            lblNameRatingBy.textAlignment = .left
        }
    }
    
    var item : RatedByData? {
        
        didSet {
            
            imgPeople.data = item?.ratedBy
            if let img = item?.ratedBy?.profilePicURL?.thumbnail {
                
                let imgUrl = URL(string : img)
                imgPeople.loadImageWithUrl(with: imgUrl)
                
            } else {
                
                imgPeople.image = nil
            }
            self.imgPeople?.shield = ^item?.ratedBy?.shield
            self.imgPeople?.isFemale = ^item?.ratedBy?.isFemale

            
            lblNameRatingBy.text = item?.ratedBy?.fullName
            
            let avgRating = ^item?.avgRating?.toFloat()
            
            lblRating.text = String(format: "%.0f", (^(avgRating) * 20))
            viewStarsRating.value = CGFloat(avgRating)

            if let starsFromProfile = item?.stars{
                lblRating.text = "\(starsFromProfile * 20)"
                viewStarsRating.value = CGFloat(starsFromProfile)

            }
            
        }
    }
}
