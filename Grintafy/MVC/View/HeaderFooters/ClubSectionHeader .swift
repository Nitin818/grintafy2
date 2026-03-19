//
//  ClubSectionHeader .swift
//  Grintafy
//
//  Created by admin on 29/08/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import Foundation
import UIKit

class ClubSectionHeader: UIView {
    
    @IBOutlet weak var btnViewAll: UIButton!
    @IBOutlet weak var imageViewProfileImage: GrintafyPlayerCardImageView2!
    @IBOutlet weak var lblName: LabelRadioTitle!
    
    var itemData:Clubs?
    
    override func awakeFromNib () {
        
        imageViewProfileImage?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile2(userId: self?.itemData?._id)
        }
        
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
    

    
    class func instanceFromNib() -> ClubSectionHeader {
        return UINib(nibName: "ClubSectionHeader", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! ClubSectionHeader
    }

}
