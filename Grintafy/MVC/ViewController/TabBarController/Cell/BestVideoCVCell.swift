//
//  BestVideoCVCell.swift
//  Grintafy
//
//  Created by admin on 03/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class BestVideoCVCell: UICollectionViewCell {
    
    @IBOutlet weak var imgViewVideo: UIImageView!
    
    var data:Feeds?{
        didSet{
            imgViewVideo?.loadImageWithUrl(with: URL(string: data?.activityImage?[0].thumbnail ?? ""))
            imgViewVideo?.cornerRadius = 8
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
