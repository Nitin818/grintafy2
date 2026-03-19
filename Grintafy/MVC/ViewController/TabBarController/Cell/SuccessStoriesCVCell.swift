//
//  SuccessStoriesCVCell.swift
//  Grintafy
//
//  Created by admin on 29/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class SuccessStoriesCVCell: UICollectionViewCell {
    
    @IBOutlet weak var successImgView: UIImageView!
    @IBOutlet weak var successProfileImgView: GrintafyPlayerCardImageView!
    
    var data:Feeds?{
        didSet{
         //   successImgView?.image = UIImage(named: "succestestimage")
            successImgView?.loadImageWithUrl(with: URL(string: data?.activityImage?[0].thumbnail ?? ""))
            successImgView?.cornerRadius = 8
            
            successProfileImgView.data = data
            if let imageUrl = data?.createdByimage?.original {
                successProfileImgView.loadImageWithUrl(with: URL(string: imageUrl), completed: nil)
                
            } else {
                successProfileImgView.image = #imageLiteral(resourceName: "ic_place_holder")
            }
            
            self.successProfileImgView?.shield = ^data?.createdByimage?.shield
            self.successProfileImgView?.isFemale = ^data?.createdByimage?.isFemale
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    

}
