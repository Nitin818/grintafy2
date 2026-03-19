//
//  ChooseRedeemCardTVCell.swift
//  Grintafy
//
//  Created by admin on 28/11/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ChooseRedeemCardTVCell: UITableViewCell {

    @IBOutlet weak var imgViewCard: UIImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var imgViewChooseCard: UIImageView!
    @IBOutlet weak var lblCoinPrice: UILabel!
    @IBOutlet weak var imgViewRadio: UIImageView!
    @IBOutlet weak var viewAlpha: UIView!
    @IBOutlet weak var stackViewGplus: UIStackView!
    
    @IBOutlet weak var stackViewWidthConstraint: NSLayoutConstraint! //115
    @IBOutlet weak var lblPremiumTxt: UILabel!
    
    var model:ResalProductDataModel?{
        didSet{
            imgViewChooseCard.loadImageWithUrl(with: URL(string: model?.photo ?? ""))
        }
    }
    
    var variantModel:ResalProductVariantModel?{
        didSet{
            lblPrice.text = variantModel?.value //"\(variantModel?.price ?? 0) SAR"
            let coinPrcee = (variantModel?.price_with_vat ?? 0.0) * Double(variantModel?.country?.coins ?? 1000)
            lblCoinPrice.text = "\(coinPrcee.removeZerosFromEnd()) " + "Coins".localized
        }
    }
    
    var productModel:GiftProductCategory?{
        didSet{
          //  imgViewChooseCard.contentMode = .scaleAspectFill
            if L102Language.isRTL{
                lblPremiumTxt?.textAlignment = .right
                lblPrice?.textAlignment = .right
                lblCoinPrice?.textAlignment = .right
            }
            imgViewChooseCard.loadImageWithUrl(with: URL(string: productModel?.image ?? ""))
            lblPrice.text = productModel?.name
        //    let coinPrcee = (productModel?.price?.vat ?? 0.0) * Double(productModel?.coins ?? 1000)
          //  lblCoinPrice.text = "\(productModel?.coins ?? 1000) " + "Coins".localized
            lblCoinPrice.text = (productModel?.coins?.roundedWithAbbreviations ?? "") + " " + "Coins".localized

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
