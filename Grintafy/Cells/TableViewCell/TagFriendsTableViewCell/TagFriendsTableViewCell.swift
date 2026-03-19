//
//  TagFriendsTableViewCell.swift
//  Grintafy
//
//  Created by NAVEEN on 23/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class TagFriendsTableViewCell: UITableViewCell {

    @IBOutlet weak var imageViewProfilePic: UIImageView!
    @IBOutlet weak var lblFullName: UILabel!    
    @IBOutlet weak var lblUserName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        lblFullName.textAlignment = L102Language.isRTL ? .right : .left
        lblUserName.textAlignment = L102Language.isRTL ? .right : .left
        
        
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @objc func configure(model : FollowerFollowingData ) {
        
        self.contentView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        self.lblFullName.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        self.lblUserName.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        self.imageViewProfilePic.backgroundColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        
        
        
        if let urlString = model.profilePicURL?.thumbnail {
    
            imageViewProfilePic.loadImageWithUrl(with: URL(string: urlString), completed: nil)
        } else {
            imageViewProfilePic.image = R.image.ic_place_holder()
        }

        lblFullName.text = model.fullName
        
        if let name = model.userName {
            lblUserName.text = "@".appending(name)
        }
    }
    
}
