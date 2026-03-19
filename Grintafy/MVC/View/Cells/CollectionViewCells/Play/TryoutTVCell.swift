//
//  TryoutTVCell.swift
//  Grintafy
//
//  Created by admin on 29/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class TryoutTVCell: UITableViewCell {
    
    
    @IBOutlet weak var imgFlag: UIImageView!
    @IBOutlet weak var imgArea: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblWeek: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblJoinee: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var imgShield: GrintafyPlayerCardImageView!
    @IBOutlet weak var viewDateFixture: UIView!
    @IBOutlet weak var viewDateFixtureHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblDateFixture: UILabel!
    @IBOutlet weak var viewMainTrialingConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewMainLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var labelAgeGroup: UILabel!
    @IBOutlet weak var imgPriceIcon: UIImageView!
    @IBOutlet weak var imgClock: UIImageView!
    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var lblFixtureTryoutTxt: UILabel!
    
    @IBOutlet weak var imgJoining: UIImageView!
    @IBOutlet weak var mainView: UIView!
//    @IBOutlet weak var imgUserThree: UIImageView!
    @IBOutlet weak var viewUserList: UIView!
    
    @IBOutlet weak var imgLineProgress: UIImageView!
    @IBOutlet weak var lblTotalPlayerNeeded: UILabel!
    @IBOutlet weak var imgView18Plus: UIImageView!
    @IBOutlet weak var progressPlayerLineWidth: NSLayoutConstraint!
    @IBOutlet weak var imageViewLine: UIImageView!
    @IBOutlet weak var imgViewCircleGreen: UIImageView!
    @IBOutlet weak var imgShirt: UIImageView!
    
    @IBOutlet weak var lblDetails: UILabel!
    @IBOutlet weak var lblZero: UILabel!
    @IBOutlet weak var labelKmAway: UILabel!
    @IBOutlet weak var lblTryoutTxxt: UILabel!
    @IBOutlet weak var shareIconTryout: UIImageView!
    @IBOutlet weak var tryoutInnerIcon: UIImageView!
    @IBOutlet weak var tryoutTagIcon: UIImageView!
    
    @IBOutlet weak var lblOrText: UILabel!
    @IBOutlet weak var lblTryoutEarnCoin: UILabel!
    
    @IBOutlet weak var imgViewCity: UIImageView!
    @IBOutlet weak var lblCity: UILabel!
    
    @IBOutlet weak var lblDot1: UILabel!
    @IBOutlet weak var lblDot2: UILabel!
    @IBOutlet weak var lblDot3: UILabel!
    
    var colorPremium :UIColor?
    var type = ""
    var clouserTryoutShare:(()->())?
    var item : GameDetailData?  {
        didSet {
            
            if let gameData = item {
                lblTryoutTxxt.text = "Tryout".localized
                if type == "fixture"{
                    viewDateFixtureHeightConstraint.constant = 30
                    viewMainTrialingConstraint.constant = 15
                    viewMainLeadingConstraint.constant = 32
                    viewDateFixture.isHidden = false
                    lblFixtureTryoutTxt?.text = "Tryout".localized
                }else{
                    viewDateFixtureHeightConstraint.constant = 0
                    viewMainTrialingConstraint.constant = 10
                    viewMainLeadingConstraint.constant = 10
                    viewDateFixture.isHidden = true
                }
                lblOrText?.text = "or".localized
                let flag = NKVSourcesHelper.getFlagImage(by: gameData.countryCode!)
                imgFlag.image = flag
                imgFlag.contentMode = .scaleAspectFill
                imgFlag.clipsToBounds = true
                imgFlag.layer.cornerRadius = imgFlag.frame.width / 2
                
                switch gameData.status {
                case "join":
                    lblDetails.text = "Join".localized
                case "sendRequest":
                    lblDetails.text = "Join".localized
                case "rate":
                    lblDetails.text = "Rate".localized
                case "details":
                    lblDetails.text = "Details".localized
                case "needAction":
                    lblDetails.text = "buttonTitle.needAction".localized
                case "cancel":
                    lblDetails.text = "buttonTitle.cancel".localized
                case "pay":
                    lblDetails.text = "Pay".localized
                case "withdraw":
                    lblDetails.text = "Withdraw".localized
                default:
                    lblDetails.text = "".localized
                }
                
                
                lblCity?.text = item?.cityName
                imgShield?.openCardProfile = false
                imgShield?.data = item?.createdBy
                if let img = item?.createdBy?.profilePicURL?.thumbnail {
                    imgShield?.updateProfileImage(img)
                } else {
                    imgShield?.image = ^self.item?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                }
                
                //                if (^self.item?.isDeleted){
                //                    self.imgShield?.borderLayerColor = UIColor.init(hexString: "#656565")
                //
                //                }else{
                //                    self.imgShield?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                //
                //                }
                ^item?.premium == false ? (viewBottom.backgroundColor = UIColor(hexString: "0D2712"))  : (viewBottom.backgroundColor = UIColor(hexString: "604C11"))
                
                ^item?.premium == false ? (viewUserList.backgroundColor = UIColor(hexString: "42C55A"))  : (viewUserList.backgroundColor = UIColor(hexString: "FEE661"))
                
                
                if ^item?.premium == false{
                    //   imgUserThree.image = UIImage(named: "UsersThree")
                    tryoutTagIcon?.image = UIImage(named: "ic_fixture_tryout")
                    lblFixtureTryoutTxt?.textColor = UIColor(hexString: "B3E8BD")
                    tryoutInnerIcon.image = UIImage(named: "ic_fixture_tryout")
                    lblTryoutTxxt.textColor = UIColor(hexString: "B3E8BD")
                    shareIconTryout.image = UIImage(named: "normalShareIcon")
                    imgViewCity.image = UIImage(named: "map_pin")
                    imgClock.image = UIImage(named: "Clock")
                    lblDot1.textColor = UIColor(hexString: "B3E8BD")
                    lblDot2.textColor = UIColor(hexString: "B3E8BD")
                    lblDot3.textColor = UIColor(hexString: "B3E8BD")
                    lblCity.textColor = UIColor(hexString: "B3E8BD")
                    lblJoinee.textColor = UIColor.white
                    lblTime.textColor = UIColor(hexString: "B3E8BD")
                    colorPremium = UIColor(hexString: "B3E8BD")
                    lblWeek.textColor = UIColor(hexString: "B3E8BD")
                    lblPrice.textColor = UIColor(hexString: "B3E8BD")
                    labelAgeGroup.textColor = UIColor(hexString: "B3E8BD")
                    lblZero.textColor = UIColor(hexString: "B3E8BD")
                    lblDetails.textColor = UIColor.white
                    lblTotalPlayerNeeded.textColor = UIColor(hexString: "B3E8BD")
                    lblOrText?.textColor = UIColor(hexString: "B3E8BD")
                    lblTryoutEarnCoin?.textColor = UIColor(hexString: "B3E8BD")
                    imgJoining.image = UIImage(named: "Joining People (1)")
                    mainView.borderColor = UIColor.clear
                    mainView.borderWidth = 0
                    
                    var attributedText = NSMutableAttributedString()
                    let str1 = "PayCoin".localized + " "
                
                    let str2 = Int(^item?.price * 1000)
                
                   let coinsFinal = formatPoints(num: str2)
                
                    let str3 = " " + "Coins".localized
                  let attr1 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "B3E8BD")]
                    let attr2 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "FEE661")]
                  attributedText.append(NSAttributedString(string: str1, attributes: attr1 as [NSAttributedString.Key : Any]))
                  attributedText.append(NSAttributedString(string: coinsFinal, attributes: attr2 as [NSAttributedString.Key : Any]))
                  attributedText.append(NSAttributedString(string: str3, attributes: attr1 as [NSAttributedString.Key : Any]))
                    
                    if gameData.paymentType == "stcPay"{
                        imgPriceIcon?.image = UIImage(named: "CreditCardNewIconss")
                        lblOrText?.isHidden = true
                        let coinOnline = UserSingleton.shared.menuModal?.coins?.game?.online
    //                    lblEarnCoin.text = "Earn".localized + " \(coinOnline ?? 0) " + "Coin".localized
                        lblTryoutEarnCoin.attributedText = attributedText //"Pay".localized + " \(coinOnline ?? 0) " + "Coin".localized
                        lblTryoutEarnCoin?.isHidden = true
                    }else{
                        imgPriceIcon?.image = UIImage(named: "ic_game_cash")
                        lblOrText?.isHidden = true
                        lblTryoutEarnCoin?.isHidden = true
                    }
                    
                    imgShirt.image = UIImage(named: "ic_tshirt_green_new")
                    imgViewCircleGreen.image = UIImage(named: "circleGreeNewIcomss")
                    imgLineProgress.image = UIImage(named: "LineFillProgressTry")
                }else{
                    tryoutTagIcon?.image = UIImage(named: "ic_fixture_tryout_premium")
                    lblFixtureTryoutTxt?.textColor = UIColor(hexString: "FFEBB7")
                    tryoutInnerIcon.image = UIImage(named: "ic_fixture_tryout_premium")
                    lblTryoutTxxt.textColor = UIColor(hexString: "FFEBB7")
                    
                    var attributedText = NSMutableAttributedString()
                      let str1 = "PayCoin".localized + " "
                  
                      let str2 = Int(^item?.price * 1000)
                  
                     let coinsFinal = formatPoints(num: str2)
                  
                      let str3 = " " + "Coins".localized
                    let attr1 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "FFEBB7")]
                      let attr2 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "FEE661")]
                    attributedText.append(NSAttributedString(string: str1, attributes: attr1 as [NSAttributedString.Key : Any]))
                    attributedText.append(NSAttributedString(string: coinsFinal, attributes: attr2 as [NSAttributedString.Key : Any]))
                    attributedText.append(NSAttributedString(string: str3, attributes: attr1 as [NSAttributedString.Key : Any]))
                    
                    
                    if gameData.paymentType == "stcPay"{
                        imgPriceIcon?.image = UIImage(named: "ic_online_game_new")
                        lblOrText?.isHidden = true
                        let coinOnline = UserSingleton.shared.menuModal?.coins?.game?.online
    //                    lblEarnCoin.text = "Earn".localized + " \(coinOnline ?? 0) " + "Coin".localized
                        lblTryoutEarnCoin?.attributedText = attributedText //"Pay".localized + " \(coinOnline ?? 0) " + "Coin".localized
                        lblTryoutEarnCoin?.isHidden = true
                    }else{
                        imgPriceIcon?.image = UIImage(named: "ic_game_cash_premium")
                        lblOrText?.isHidden = true
                        lblTryoutEarnCoin?.isHidden = true
                    }
                    //   imgUserThree.image = UIImage(named: "ic_joined_count_premium")
                   // FEE661
                    lblDot1.textColor = UIColor(hexString: "FEE661")
                    lblDot2.textColor = UIColor(hexString: "FEE661")
                    lblDot3.textColor = UIColor(hexString: "FEE661")
                    imgClock.image = UIImage(named: "Clock Yellow")
                    imgViewCity.image = UIImage(named: "MapPinYellow")
                    lblJoinee.textColor = UIColor.black//UIColor(hexString: "604C11")
                    lblCity.textColor = UIColor(hexString: "FFEBB7")
                    lblTime.textColor = UIColor(hexString: "FFEBB7")
                    lblWeek.textColor = UIColor(hexString: "FFEBB7")
                    colorPremium = UIColor(hexString: "FFEBB7")
                    lblPrice.textColor = UIColor(hexString: "FFEBB7")
                    labelAgeGroup.textColor = UIColor(hexString: "FFEBB7")
                    lblOrText?.textColor = UIColor(hexString: "FFEBB7")
                    lblTryoutEarnCoin?.textColor = UIColor(hexString: "FFEBB7")
                    lblZero.textColor = UIColor(hexString: "FFEBB7")
                    lblDetails.textColor = UIColor.black
                    lblTotalPlayerNeeded.textColor = UIColor(hexString: "FFEBB7")
                    
                    imgJoining.image = UIImage(named: "Joining People (2)")
                    mainView.borderColor = UIColor.clear//UIColor(hexString: "D1AD46")
                    mainView.borderWidth = 1
                    
                    imgShirt.image = UIImage(named: "ic_tshirt_gold_new")
                    imgViewCircleGreen.image = UIImage(named: "circlePremiumNewIcomss")
                    imgLineProgress.image = UIImage(named: "LineFillPremiumProgressTry")
                    shareIconTryout.image = UIImage(named: "premiumShareIcon")
                    
                }
                
                self.imgShield?.shield = ^self.item?.shield
                self.imgShield?.isFemale = ^self.item?.isFemale
                
                lblTitle.text = item?.title
                if let img = item?.coverPic?.original {
                    let imgUrl = URL(string : img)
                    imgArea.sd_setImage(with: imgUrl)
                }
                lblAddress.text = gameData.address
                let currency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
                if ^item?.currencyId?.nameEn == "SAR"{
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    lblPrice?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "\("Price".localized) : \(^item?.price)",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: colorPremium ?? .white,
                      textLast: ""
                    )
                }else{
                    lblPrice?.text = "\("Price".localized) : \(^item?.price) \(^currency) "
                }
                
                
               // lblPrice?.text = "\("Price".localized) : \(^item?.price) \(^currency)"
                if let date = item?.dateWithTime {
                    //  let time = self.convertUTCToLocal(timeString: date.stringToFullDateFormat().dateToString(format: "h:mm a"))
                    //                    let date1 = !L102Language.isRTL ?  date.stringToFullDateFormat().dateToString(format: "dd MMMM YYYY") : date.stringToFullDateFormat().dateToStringArabic(format: "dd MMMM YYYY")
                    //lblTime.text = (^time).lowercased()
                    let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(date) ?? 0)/1000))
                    
                    let isToday =  ^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
                    
                    //                   let date = ^isToday ? "Today".localized : (^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.chatDate.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)))
                    
                    //                 let date = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let dateWithTime = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    
                    
                    //                 let dateExpiryTime = gameData.expiryTime?.miliSecondToDateStringWithLocale(format: "hh:mm" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    
                    if let timeExpiry = item?.expiryTime {
                        let Time12 = date.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        
                        lblTime.text = Time12 //+ "-" + Timeexpiry1
                    }
                }
                
                lblJoinee.text = "\(^gameData.joinedCount)" //"\(^gameData.joinedCount)/\(^gameData.playersNeeded)"
                lblTotalPlayerNeeded?.text = "\(^gameData.playersNeeded)"
                
                let lineWidth = self.imageViewLine.frame.width
                let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                
//                if gameData.joinedCount == gameData.playersNeeded {
//                    progressPlayerLineWidth.constant = totalLineWidth - 7
//                }
                if gameData.joinedCount ?? 0 > 60{
                    if gameData.joinedCount == gameData.playersNeeded {
                        progressPlayerLineWidth.constant = totalLineWidth - 7
                    }else{
                        progressPlayerLineWidth.constant = totalLineWidth - 20
                    }
                }else if gameData.joinedCount == gameData.playersNeeded {
                    progressPlayerLineWidth.constant = totalLineWidth - 7
                }else{
                    progressPlayerLineWidth.constant = totalLineWidth
                }
                
              //  progressPlayerLineWidth.constant = totalLineWidth
                
                if ^item?.premium == false{
                    imgView18Plus.image = UIImage(named: "18plusIconnew")
                }else{
                    imgView18Plus.image = UIImage(named: "ic_age_18_plus_group_new_gold")
                }
                
                
                if (gameData.maxAge ?? 0 >= 18) {
                    if ^item?.premium == false{
                       // imgView18Plus.image = UIImage(named: "18plusIconnew")
                    }else{
                       // imgView18Plus.image = UIImage(named: "ic_age_18_plus_group_new_gold")
                        
                    }
                }else{
                    if ^item?.premium == false{
                      //  imgView18Plus.image = UIImage(named: "ic_age_group_12_plus_dark_new")
                    }else{
                     //   imgView18Plus.image = UIImage(named: "ic_age_group_12_plus_dark_new_gold")
                        
                    }
                }
                
                if (^gameData.maxAge >= 18 && ^gameData.minAge < 18) {
                    if ^item?.premium == false{
                      //  imgView18Plus.image = UIImage(named: "ic_age_group_dark_new")
                    }else{
                      //  imgView18Plus.image = UIImage(named: "ic_age_group_dark_new_gold")
                    }
                }
                
                
            }
            
            let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
            
            if let distance = item?.distance {
                if L102Language.isRTL{
                    labelKmAway?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                    labelKmAway?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) )) " + strKmAway
                }
            }
            
//            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(item?.dateWithTime ?? "0") ?? 0)/1000))
//            if  Calendar.current.isDateInToday(dateVar) {
//                if L102Language.isRTL {
//                    lblWeek?.text =  "Today".localized
//                }
//                else {
//                    lblWeek?.text =  "Today".localized
//                }
//            }else{
                
                let weekday = item?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                                                                                   , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                if L102Language.isRTL {
                    lblWeek?.text =  ^weekday
                }
                else {
                    lblWeek?.text =  ^weekday
                }
                
          //  }

            
            if (^item?.settings?.ageType == "range") {
                
//                if L102Language.isRTL {
//                    labelAgeGroup.text  = ^item?.maxAge?.toString + " " + "to".localized + " " + ^item?.minAge?.toString
//                } else {
                    labelAgeGroup.text  = ^item?.minAge?.toString + " " + "to".localized + " " + ^item?.maxAge?.toString
              //  }
                
            } else if (^item?.settings?.ageType == "dob") {
                labelAgeGroup.text = "\("Date of birth".localized) \(^item?.settings?.dob?.stringToFullDateFormat().toString(format: "dd MMMM, yyyy"))"
                
            } else if (^item?.settings?.ageType == "yob") {
                if ^item?.settings?.yob?.count == 1{
                    labelAgeGroup.text = "\("Year of Birth".localized) \(^item?.settings?.yob?.map({$0.toString}).joined(separator: ""))"

                }else {
                    let firstIndex = item?.settings?.yob?.first ?? 0
                    let lastIndex = item?.settings?.yob?.last ?? 0
                    
                    labelAgeGroup.text = "\("Year of Birth".localized) \(firstIndex) \("to".localized) \(lastIndex)"


                    //labelAgeGroup.text = "\("Year of Birth".localized) \(^item?.settings?.yob?.map({$0.toString}).joined(separator: " · "))"
                }
            }
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgShield?.image = nil
        self.imgShield?.imageData = nil

    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        imgShield?.addTapGesture(action: { [weak self] (gesture) in
           // self?.item == nil ? self?.item?.openOtherUserProfile() : self?.item?.openOtherUserProfile()
        })

        backgroundColor = .clear
        contentView.backgroundColor = .clear
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func convertUTCToLocal(timeString: String) -> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "h:mm a"
        
        dateFormatter.locale = Locale(identifier: "en_US")
        
        dateFormatter.timeZone = TimeZone.init(abbreviation: "UTC")
        let timeUTC = dateFormatter.date(from: timeString)
        
        if timeUTC != nil {
            dateFormatter.timeZone = NSTimeZone.local
            
            let localTime = dateFormatter.string(from: timeUTC!)
            return localTime
        }
        return nil
    }

    
    @IBAction func shareNewClicked(_ sender: UIButton) {
        clouserTryoutShare?()
    }
    
}
