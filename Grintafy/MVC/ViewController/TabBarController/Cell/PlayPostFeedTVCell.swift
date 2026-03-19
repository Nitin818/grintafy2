//
//  PlayPostFeedTVCell.swift
//  Grintafy
//
//  Created by admin on 28/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PlayPostFeedTVCell: UITableViewCell {
    
    var postPlayClouser :((Int)->())?

    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var playIcon: UIImageView!
    
    @IBOutlet weak var lblPlayTxt: UILabel!
    @IBOutlet weak var lblTopFeedTxt: UILabel!
    @IBOutlet weak var lblTryoutsTxt: UILabel!
    @IBOutlet weak var lblPlayerTxt: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        lblPlayTxt.font = UIFont(name: "CircularStd-Medium", size: 14)
        lblTopFeedTxt.font = UIFont(name: "CircularStd-Medium", size: 14)
        lblTryoutsTxt.font = UIFont(name: "CircularStd-Medium", size: 14)
        lblPlayerTxt.font = UIFont(name: "CircularStd-Medium", size: 14)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func playPostClicked(_ sender: UIButton) {
        postPlayClouser?(sender.tag)
    }
    
}
