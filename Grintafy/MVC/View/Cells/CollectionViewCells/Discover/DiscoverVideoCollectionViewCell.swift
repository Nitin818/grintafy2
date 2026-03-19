//
//  DiscoverVideoTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 24/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class DiscoverVideoCollectionViewCell: PopularVideosCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        
        imageViewPlayerPic?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile2(userId: ^self?.feed?.createdById)
        }

    }

    
}
