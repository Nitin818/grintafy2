//
//  CampDescriptionTVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 07/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class CampDescriptionTVC: UITableViewCell {

    // MARK: - Outlets
    @IBOutlet weak var labelDescription: UILabel!
    @IBOutlet weak var labelTitle: UILabel!
    // MARK: - Properties
    var object: CampDescriptionData? {
        didSet {
            labelDescription.text = object?.detail ?? ""
            labelTitle.text = object?.title ?? ""
        }
    }
    
    var objectEarnCoin: CampDescriptionData? {
        didSet {
            labelDescription.text = objectEarnCoin?.description ?? ""
            labelTitle.text = objectEarnCoin?.title ?? ""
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
