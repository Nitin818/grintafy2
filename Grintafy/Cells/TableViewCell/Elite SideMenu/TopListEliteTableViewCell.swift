//
//  TopListEliteTableViewCell.swift
//  Grintafy
//
//  Created by Apple on 07/11/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class TopListEliteTableViewCell: UITableViewCell {

    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var constantHeight: NSLayoutConstraint!
    @IBOutlet weak var backGroundView: AnimatableView!
    @IBOutlet weak var lblRankNo: UILabel!
    @IBOutlet weak var imgView: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblFullName: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var imgStar: UIImageView!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var lblTimes: UILabel!
    
    var topItem : PlayerData?{
        didSet{
            self.setDataInCell()
        }
    }
    
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imgView.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imgView?.image = nil
        imgView?.imageData = nil
        imgView?.data = nil
    }
    
    func setDataInCell(){
        
        grintafyPlusIcon.isHidden = ^topItem?.grintafyPlus == false
        
        self.lblFullName.text = ^topItem?.fullName
        let avgRating = ^topItem?.avgRating?.toFloat()
        self.lblRating.text = String(format: "%.0f", (^(avgRating) * 20))
        
        self.lblPosition.text = ^topItem?.position?.primary?.codeEn
        
        if ^topItem?.value == 1{
            self.lblTimes.text =  "\(^topItem?.value) " + "time".localized
        }
        else{
            self.lblTimes.text =  "\(^topItem?.value) " + "times".localized
        }
        
        self.imgView.data = topItem
        self.imgView.loadImageWithUrl(with: URL.init(string:  ^topItem?.profilePicURL?.original), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
        self.imgView.shield = ^topItem?.shield
        self.imgView.isFemale = ^topItem?.isFemale

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
