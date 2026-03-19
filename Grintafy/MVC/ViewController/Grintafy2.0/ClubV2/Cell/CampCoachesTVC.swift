//
//  CampCoachesTVC.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class CampCoachesTVC: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var imageViewCoach: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelCoachName: UILabel!
    @IBOutlet weak var labelTagCoach: UILabel!
    @IBOutlet weak var imgArrowIcon: UIImageView!
    
    // MARK: - Properties
    var object: CampCoachData? {
        didSet {
            labelCoachName.text = object?.name ?? ""
            labelTagCoach.text = object?.designation ?? ""
            
            imgArrowIcon.transform =  L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
            
            imageViewCoach?.addTapGesture { [weak self] (gesture) in
                self?.openOtherUserProfile2(userId: self?.object?._id)
            }
            imageViewCoach.data = object?.image
           
        }
    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
   
}

// MARK: - Action
extension CampCoachesTVC {
    @IBAction func actionTag(_ sender: UIButton) {
    }
}
