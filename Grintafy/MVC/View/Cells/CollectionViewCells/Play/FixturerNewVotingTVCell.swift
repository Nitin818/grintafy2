//
//  FixturerNewVotingTVCell.swift
//  Grintafy
//
//  Created by admin on 29/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class FixturerNewVotingTVCell: UITableViewCell {
    
    @IBOutlet weak var lblDateFixture: UILabel!
    @IBOutlet weak var imgViewVotingGame: UIImageView!
    @IBOutlet weak var lblVotingGameTitle: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var btnSelectManOfTheMatch: UIButton!
    
    var item : GameDetailData?  {
        didSet {
            
            if let gameData = item {
               
                if let img = item?.coverPic?.original {
                    let imgUrl = URL(string : img)
                    imgViewVotingGame.sd_setImage(with: imgUrl)
                }
                
                lblVotingGameTitle.text = item?.title
                
                let currency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
                if gameData.paymentType == "stcPay"{
                    lblPrice?.text = "\(^item?.price) \(^currency)"
                }else{
                    lblPrice?.text = "\(^item?.price) \(^currency)"
                }
                
                if let distance = item?.distance {
                    let disStr = String(format:"%.1f",distance/1000)
                    if let addtesss = item?.address {
                        lblAddress.text = addtesss + " - " + disStr + " " + "string.km".localized
                    }
                }
          
            }
            
        }
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
