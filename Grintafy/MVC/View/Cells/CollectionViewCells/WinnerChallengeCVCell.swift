//
//  WinnerChallengeCVCell.swift
//  Grintafy
//
//  Created by admin on 13/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class WinnerChallengeCVCell: UICollectionViewCell {

    @IBOutlet weak var winnerImg: GrintafyPlayerCardImageView!
    @IBOutlet weak var winnerNameLbl: UILabel!
    @IBOutlet weak var btnDidSelect: UIButton!
    
    var didSelectClouser:((Int)->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
//        let dataa = JoinedPeopleProfilePicURL()
//        dataa.questionMarkShield = false
//        winnerImg.isFemale = false
//        winnerImg?.data = dataa
        winnerImg.image = #imageLiteral(resourceName: "ic_place_holder")
        winnerImg.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        winnerImg.imageData = nil
    }
    
    override func prepareForReuse() {
        winnerImg.image = nil
        self.winnerImg.imageData = nil

    }
    
    
    func configureBubbleCell (imageUrl : String?) {
       // imgUrl = imageUrl
//        imageViewPlayerPic.data = imageUrl
        winnerImg.image = nil
        guard let imageUrl = imageUrl else {return}
        winnerImg.updateProfileImage(imageUrl)
        winnerImg.loadImageWithUrl(with: URL(string: imageUrl), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority) { [weak self] (img, error, cacheType, url) in
            if ^url?.absoluteString != imageUrl {
                self?.winnerImg.image = #imageLiteral(resourceName: "ic_place_holder")
            }
        }
        
    }
    
    
    @IBAction func didSelectClicked(_ sender: UIButton) {
        didSelectClouser?(sender.tag)
    }
    
}
