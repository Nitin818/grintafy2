//
//  ReviewPopUpTableCell.swift
//  Grintafy
//
//  Created by NAVEEN on 24/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class ReviewPopUpTableCell: UITableViewCell {
    
    
    @IBOutlet weak var imageViewProfilePic: GrintafyPlayerCardImageView!
    @IBOutlet weak var ratingView: HCSStarRatingView?
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblFullName: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    
    @IBOutlet weak var lblFieldReview: UILabel!
    @IBOutlet weak var lblRecurrebtDate: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        self.contentView.backgroundColor = .clear
        lblRating.textColor = AppMode.isDarkMode ? .white : .black
        lblFieldReview.textColor = AppMode.isDarkMode ? .white : .black
        ratingView?.backgroundColor = .clear
        
        if L102Language.isRTL {
            ratingView?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCell (model : FieldReviewData , indexPath : IndexPath ) {
    
        imageViewProfilePic.data = model.ratedBy
        if let imageUrl = model.ratedBy?.profilePicURL?.thumbnail {
            
            imageViewProfilePic.loadImageWithUrl(with: URL(string: imageUrl), completed: nil)
            
        } else {
            
            imageViewProfilePic.image = nil
            
        }
        
        imageViewProfilePic.shield = ^model.ratedBy?.shield
        imageViewProfilePic.isFemale = ^model.ratedBy?.isFemale
        
        lblFullName.text = model.ratedBy?.fullName
        lblFieldReview.text = model.review
        
        if let value = model.rating {
            
            ratingView?.value = CGFloat(value)
            
            lblRating.text =  String(Int(value/5.0 * 100)) // String(format:"%.1f", value)
        }
        
        //Change
        if !L102Language.isRTL {
            
            lblDate.text =  model.ratedOn?.stringToFullDateFormat().toString(format: "MMM dd YYYY , EEE")
            
        } else {
            
            lblDate.text =  model.ratedOn?.stringToFullDateFormat().dateToStringArabic(format : "MMMM dd YYYY , EEEE")
            
        }
        
        
    }
    
    func configureCellRecurrentDate(model : String) {
        
        let date = model.miliSecondToDateStringWithLocale(format: "dd MMMM YYYY , EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        lblRecurrebtDate.text =  date
    }


}
