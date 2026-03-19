//
//  ChallengeActiveInActiveTableViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 11/10/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class ChallengeActiveInActiveTableViewCell: UITableViewCell {

    @IBOutlet weak var imageViewBackground: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        selectionStyle = .none
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    func configureCell(data:Challenge?){
        
        if let url = URL.init(string: data?.backgroundImage ?? "https://grintafybucket.s3-us-west-2.amazonaws.com/challenges/banner/611deaa352690a4938d136e7_banner_5_EN_3x.png"){
            imageViewBackground.loadImageWithUrl(with: url)
        }
        
    }
    
}
    