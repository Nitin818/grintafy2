//
//  DownloadedGameCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 3/4/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class DownloadedGameCell: UITableViewCell {

    @IBOutlet var imgGame: AnimatableImageView!
    @IBOutlet var lblGameTitle: UILabel!
    @IBOutlet var lblDateTime: UILabel!
    @IBOutlet var btnComments: UIButton!
    @IBOutlet var btnLikes: UIButton!
    
    @IBAction func commentsBtnAction(_ sender: Any) {
    }
    
    @IBAction func likesBtnAction(_ sender: Any) {
    }
}
