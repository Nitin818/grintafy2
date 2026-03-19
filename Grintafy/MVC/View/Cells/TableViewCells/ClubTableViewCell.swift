//
//  ClubTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 05/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class ClubTableViewCell: UITableViewCell {

    @IBOutlet weak var btnViewAll: UIButton!
    @IBOutlet weak var imageViewProfileImage: GrintafyPlayerCardImageView2!
    @IBOutlet weak var lblName: LabelRadioTitle!
    
    var itemData:Clubs?
    
    override func awakeFromNib () {
        
        imageViewProfileImage?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile2(userId: self?.itemData?._id)
        }
    }
   
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(itemData:Clubs?){
        
        self.itemData = itemData
        
        if let img = itemData?.profilePicURL?.thumbnail{
            
            let imgUrl = URL(string : img)
            
            imageViewProfileImage.sd_setImage(with: imgUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder") , options: .highPriority, completed: nil)
           
            
        }
        
        btnViewAll.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)

        lblName.text = ^itemData?.clubName
        
    }
}
