//
//  ManOfTheMatchCVCell.swift
//  Grintafy
//
//  Created by admin on 30/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ManOfTheMatchCVCell: UICollectionViewCell {
    
    @IBOutlet weak var imgViewManOfTheMatchLogo: UIImageView!
    @IBOutlet weak var imageViewMain: UIImageView!
    @IBOutlet weak var lblGameName: UILabel!
    @IBOutlet weak var lblGameDesc: UILabel!
    @IBOutlet weak var btnVoteNow: UIButton!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblDistnace: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var imgPrice: UIImageView!
    
    var clouserVote:((String)->())?
    
    var item : GameDetailData?  {
        didSet {
            if let gameData = item {
                lblGameName.text = "Select man of the match".localized
                btnVoteNow?.setTitle("Vote Now".localized, for: .normal)
                
                if gameData.paymentType == "stcPay"{
                    imgPrice?.image = UIImage(named: "CreditCardNewIconss")
                }else{
                    imgPrice?.image = UIImage(named: "ic_game_cash")
                }
                
                lblGameDesc.text = item?.title
                lblLocation.text = item?.address
               // lblPaymentType.text = "\(String(describing: gameData.price))"
                if let img = gameData.coverPic?.original {
                    let imgUrl = URL(string : img)
                    imageViewMain.sd_setImage(with: imgUrl)
                }
                if let distance = item?.distance {
                    let disStr = String(format:"%.1f",distance/1000)
                  //  lblDistnace.text = disStr  + " " + "kmAwayManOf".localized//" " + "string.km".localized
                    
                    if L102Language.isRTL{
                        
                        lblDistnace.text = "على بعد"  + " " + disStr + "كم"//" " + "string.km".localized

                    }else{
                        
                        lblDistnace.text = disStr  + " " + "kmAwayManOf".localized//" " + "string.km".localized

                        
                    }
                    
                }
                
                if L102Language.isRTL{
                    imgViewManOfTheMatchLogo.image = UIImage(named: "ic_man_of_match_arabic")
                }else if L102Language.isSpanish{
                    imgViewManOfTheMatchLogo.image = UIImage(named: "ic_man_of_match_spanish")
                }else{
                    imgViewManOfTheMatchLogo.image = UIImage(named: "manOfMatchLogoNeww")
                }

                
                
                
                let currency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
                if gameData.paymentType == "stcPay"{
                    lblPrice?.text = "\(^item?.price) \(^currency)"
                }else{
                    lblPrice?.text = "\(^item?.price) \(^currency)"
                }
                
                if let date = item?.dateWithTime {
                    let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(date) ?? 0)/1000))
                    let isToday =  ^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
                    if let timeExpiry = item?.expiryTime {
                        let Time12 = date.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        lblTime.text = Time12 //+ "-" + Timeexpiry1
                    }
                }
                
                let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(item?.dateWithTime ?? "0") ?? 0)/1000))
                if Calendar.current.isDateInToday(dateVar) {
                    if L102Language.isRTL {
                        lblDate?.text =  "Today".localized
                    }
                    else {
                        lblDate?.text =  "Today".localized
                    }
                }else{
                    let weekday = item?.dateWithTime?.miliSecondToDateStringWithLocale(format: "EEEE"
                        , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                    if L102Language.isRTL {
                        lblDate?.text =  ^weekday
                    }
                    else {
                        lblDate?.text =  ^weekday
                    }
                }
                
                
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    @IBAction func btnVoteNowClick(_ sender: Any) {
        if let votee = clouserVote{
            votee(item?._id ?? "")
        }
    }
}
