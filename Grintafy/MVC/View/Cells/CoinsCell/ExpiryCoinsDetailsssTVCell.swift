//
//  ExpiryCoinsDetailsssTVCell.swift
//  Grintafy
//
//  Created by admin on 24/01/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class ExpiryCoinsDetailsssTVCell: UITableViewCell {

    @IBOutlet weak var lblExpiryDate: UILabel!
    @IBOutlet weak var lblExpCoins: UILabel!
    @IBOutlet weak var imgViewSelected: UIImageView!
    
    var coinsExpiryData: CoinsModel? {
        didSet{
            lblExpCoins?.text = "\(coinsExpiryData?.coinsValue as? CVarArg ?? "")"// \("coin.coins".localized)"
         /*   if L102Language.isRTL{
                lblExpiryDate?.text = coinsExpiryData?.createOn?.stringToFullDateFormatForChat().string("dd,M,yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            }else{
                lblExpiryDate?.text = coinsExpiryData?.createOn?.stringToFullDateFormatForChat().string("dd,M,yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            }*/
            lblExpiryDate?.text = coinsExpiryData?.createOn?.stringToFullDateFormatForChat().string("MMM dd,  yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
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
