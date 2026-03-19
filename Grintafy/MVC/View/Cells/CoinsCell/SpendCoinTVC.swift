//
//  SpendCoinTVC.swift
//  Grintafy
//
//  Created by Admin on 08/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class SpendCoinTVC: UITableViewCell {

    // MARK: - Outlets
    @IBOutlet weak var labelPoints: UILabel!
    @IBOutlet weak var labelPackageCoins: UILabel!
    @IBOutlet weak var imageViewCoin: UIImageView!
    @IBOutlet weak var labelSubscriptionGrintafy: UILabel!
    
    @IBOutlet weak var labelDateTime: UILabel!
    // MARK: - Properties
    var object: CoinsModel? {
        didSet {
            labelSubscriptionGrintafy.text = object?.title ?? ""
            labelPackageCoins.text = object?.message ?? ""
            imageViewCoin.image = UIImage(named: object?.spend ?? false ? "coin_down" : "coin_up")
            labelPoints.text = "\(object?.coinsValue as? CVarArg ?? "") \("coin.coins".localized)"
            labelPoints.textColor = object?.spend ?? false ? UIColor.appColorC54242 : UIColor.colorLightGreen
            labelPackageCoins.textColor = object?.spend ?? false ? UIColor.appColorC54242 : UIColor.colorLightGreen
            labelSubscriptionGrintafy.textAlignment = L102Language.isRTL ? .right : .left
            labelPackageCoins.textAlignment = L102Language.isRTL ? .right : .left
            labelDateTime.textAlignment = L102Language.isRTL ? .right : .left
            
            if L102Language.isRTL{
                labelDateTime.text = object?.createOn?.stringToFullDateFormatForChat().string("MMM yyyy,dd",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            }else{
                labelDateTime.text = object?.createOn?.stringToFullDateFormatForChat().string("MMM dd,yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            }
        }
    }
    
    // MARK: - View Life Cycle
    
    
}

