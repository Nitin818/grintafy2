//
//  SortPlayerView.swift
//  Grintafy
//
//  Created by Apple on 22/10/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class SortPlayerView: UIView {

    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblPos: UILabel!
    @IBOutlet weak var imgStar: UIImageView!
    @IBOutlet weak var imgGrintaImage: GrintafyPlayerCardImageView2!
    
    var hideThisPlayer = false
    
    var playerIdA = ""
    var playerIdB = ""
    
    
}
