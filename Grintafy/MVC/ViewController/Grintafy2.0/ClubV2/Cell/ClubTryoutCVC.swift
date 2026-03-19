//
//  ClubTryoutCVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 19/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ClubTryoutCVC: UICollectionViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var imageViewTryout: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelTryoutName: UILabel!
    @IBOutlet weak var labelTryoutSubtitle: UILabel!
    @IBOutlet weak var labelKmAway: UILabel!
    @IBOutlet weak var labelDate: UILabel!
    @IBOutlet weak var labelTime: UILabel!
    @IBOutlet weak var labelPrice: UILabel!
    @IBOutlet weak var labelTryoutCount: UILabel!
    @IBOutlet weak var imageViewTryoutBg: UIImageView!
    
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var lblNoDataTxtt: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var viewMainTrailingConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewMainLeadingConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var imgFlag: UIImageView!
    @IBOutlet weak var imgArea: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblWeek: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblJoinee: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var imgShield: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelAgeGroup: UILabel!
    @IBOutlet weak var imgPriceIcon: UIImageView!
    @IBOutlet weak var imgClock: UIImageView!
    @IBOutlet weak var viewBottom: UIView!
    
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
    
    @IBOutlet weak var lblTryoutTxxt: UILabel!
    @IBOutlet weak var shareIconTryout: UIImageView!
    @IBOutlet weak var tryoutInnerIcon: UIImageView!
    
    @IBOutlet weak var imgViewNoData: UIImageView!
    
    @IBOutlet weak var imgViewCity: UIImageView!
    @IBOutlet weak var lblCity: UILabel!
    
    @IBOutlet weak var lblDot1: UILabel!
    @IBOutlet weak var lblDot2: UILabel!
    @IBOutlet weak var lblDot3: UILabel!
    @IBOutlet weak var btnJoin: UIButton!
    
    var clouserUploadClick : (()->())?
    var type = ""
    var clouserTryoutShare:(()->())?
    var allTry = false
    var tryClubTabSection = false
    var tryClubProfileSection = false
    var colorPremium :UIColor?
    var object : GameDetailData?  {
        didSet {
            
            if let gameData = object {
                lblTryoutTxxt?.text = "Tryout".localized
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
                
                
                
                lblCity?.text = object?.cityName
                imgShield?.openCardProfile = false
                imgShield?.data = object?.createdBy
                if let img = object?.createdBy?.profilePicURL?.thumbnail {
                    imgShield?.updateProfileImage(img)
                } else {
                    imgShield?.image = ^self.object?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                }
                
                //                if (^self.item?.isDeleted){
                //                    self.imgShield?.borderLayerColor = UIColor.init(hexString: "#656565")
                //
                //                }else{
                //                    self.imgShield?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                //
                //                }
                ^object?.premium == false ? (viewBottom.backgroundColor = UIColor(hexString: "0D2712"))  : (viewBottom.backgroundColor = UIColor(hexString: "604C11"))
                
                ^object?.premium == false ? (viewUserList.backgroundColor = UIColor(hexString: "42C55A"))  : (viewUserList.backgroundColor = UIColor(hexString: "FEE661"))
                
                
                
                if ^object?.premium == false{
                 //   imgUserThree.image = UIImage(named: "UsersThree")
                    tryoutInnerIcon.image = UIImage(named: "ic_fixture_tryout")
                    lblTryoutTxxt.textColor = UIColor(hexString: "B3E8BD")
                    shareIconTryout.image = UIImage(named: "normalShareIcon")
                    imgClock.image = UIImage(named: "Clock")
                    imgViewCity.image = UIImage(named: "map_pin")
                    lblDot1.textColor = UIColor(hexString: "B3E8BD")
                    lblDot2.textColor = UIColor(hexString: "B3E8BD")
                    lblDot3.textColor = UIColor(hexString: "B3E8BD")
                    lblCity.textColor = UIColor(hexString: "B3E8BD")
                    lblJoinee.textColor = UIColor.white
                    lblTime.textColor = UIColor(hexString: "B3E8BD")
                    lblWeek.textColor = UIColor(hexString: "B3E8BD")
                    lblPrice.textColor = UIColor(hexString: "B3E8BD")
                    labelAgeGroup.textColor = UIColor(hexString: "B3E8BD")
                    lblZero.textColor = UIColor(hexString: "B3E8BD")
                    lblDetails.textColor = UIColor.white
                    lblTotalPlayerNeeded.textColor = UIColor(hexString: "B3E8BD")
                    colorPremium = UIColor(hexString: "B3E8BD")
                    imgJoining.image = UIImage(named: "Joining People (1)")
                    mainView.borderColor = UIColor.clear
                    mainView.borderWidth = 0
                    
                    if gameData.paymentType == "stcPay"{
                        imgPriceIcon?.image = UIImage(named: "CreditCardNewIconss")
                    }else{
                        imgPriceIcon?.image = UIImage(named: "ic_game_cash")
                    }
                   
                    imgShirt.image = UIImage(named: "ic_tshirt_green_new")
                    imgViewCircleGreen.image = UIImage(named: "circleGreeNewIcomss")
                    imgLineProgress.image = UIImage(named: "LineFillProgressTry")
                }else{
                    tryoutInnerIcon.image = UIImage(named: "ic_fixture_tryout_premium")
                    lblTryoutTxxt.textColor = UIColor(hexString: "FFEBB7")
                    if gameData.paymentType == "stcPay"{
                        imgPriceIcon?.image = UIImage(named: "ic_online_game_new")
                    }else{
                        imgPriceIcon?.image = UIImage(named: "ic_game_cash_premium")
                    }
                 //   imgUserThree.image = UIImage(named: "ic_joined_count_premium")
                    
                    lblDot1.textColor = UIColor(hexString: "FEE661")
                    lblDot2.textColor = UIColor(hexString: "FEE661")
                    lblDot3.textColor = UIColor(hexString: "FEE661")
                    imgViewCity.image = UIImage(named: "MapPinYellow")
                    imgClock.image = UIImage(named: "Clock Yellow")
                    lblJoinee.textColor = UIColor.black//UIColor(hexString: "604C11")
                    lblTime.textColor = UIColor(hexString: "FFEBB7")
                    lblWeek.textColor = UIColor(hexString: "FFEBB7")
                    lblCity.textColor = UIColor(hexString: "FFEBB7")
                    lblPrice.textColor = UIColor(hexString: "FFEBB7")
                    labelAgeGroup.textColor = UIColor(hexString: "FFEBB7")
                    colorPremium = UIColor(hexString: "FFEBB7")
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
                
                self.imgShield?.shield = ^self.object?.shield
                self.imgShield?.isFemale = ^self.object?.isFemale
                
                lblTitle.text = object?.title
                if let img = object?.coverPic?.original {
                    let imgUrl = URL(string : img)
                    imgArea.sd_setImage(with: imgUrl)
                }
                lblAddress.text = gameData.address
                let currency = L102Language.isRTL ? (^object?.currencyId?.nameAr) : (^object?.currencyId?.nameEn)
                
                
                if ^object?.currencyId?.nameEn == "SAR"{
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    lblPrice?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "\("".localized)\(^object?.price)",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: colorPremium ?? .white,
                      textLast: ""
                    )
                }else{
                    lblPrice?.text = "\("".localized)\(^object?.price) \(^currency) "
                }

              //  lblPrice?.text = "\("Price".localized) : \(^object?.price) \(^currency) "
                if let date = object?.dateWithTime {
                    //  let time = self.convertUTCToLocal(timeString: date.stringToFullDateFormat().dateToString(format: "h:mm a"))
                    //                    let date1 = !L102Language.isRTL ?  date.stringToFullDateFormat().dateToString(format: "dd MMMM YYYY") : date.stringToFullDateFormat().dateToStringArabic(format: "dd MMMM YYYY")
                    //lblTime.text = (^time).lowercased()
                    let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(date) ?? 0)/1000))
                    
                    let isToday =  ^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
                    
                    //                   let date = ^isToday ? "Today".localized : (^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.chatDate.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)))
                    
                    //                 let date = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let dateWithTime = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    
                    
                    //                 let dateExpiryTime = gameData.expiryTime?.miliSecondToDateStringWithLocale(format: "hh:mm" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    
                    if let timeExpiry = object?.expiryTime {
                        let Time12 = date.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        
                        lblTime.text = Time12 //+ "-" + Timeexpiry1
                    }
                }
                
                lblJoinee.text = "\(^gameData.joinedCount)" //"\(^gameData.joinedCount)/\(^gameData.playersNeeded)"
                lblTotalPlayerNeeded?.text = "\(^gameData.playersNeeded)"
                
                if tryClubProfileSection == true{
                  //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                        var lineWidth = 0.0
                        if gameData.joinedCount ?? 0 < 100 {
                            lineWidth = UIScreen.main.bounds.width - 134//self.imageViewLine.frame.width //- 115
                        }else{
                            lineWidth = UIScreen.main.bounds.width - 137
                        }
                        let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                        if gameData.joinedCount == gameData.playersNeeded {
                            progressPlayerLineWidth.constant = UIScreen.main.bounds.width - 134 //self.frame.width - 105//totalLineWidth - 10
                        }else{
                            progressPlayerLineWidth.constant = totalLineWidth
                        }
                   // }
                }else if tryClubTabSection == true{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [self] in
                        var lineWidth = 0.0
                        if gameData.joinedCount ?? 0 < 100 {
                            lineWidth = UIScreen.main.bounds.width - 130//self.frame.width - 95//self.imageViewLine.frame.width //- 115
                        }else{
                            lineWidth = UIScreen.main.bounds.width - 160
                        }
                        let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                        if gameData.joinedCount == gameData.playersNeeded {
                            progressPlayerLineWidth.constant = UIScreen.main.bounds.width - 150//totalLineWidth - 10
                        }else{
                            progressPlayerLineWidth.constant = totalLineWidth
                        }
                    }
                
                }else if allTry == false {
                    var lineWidth = 0.0
                    if gameData.joinedCount ?? 0 < 100 {
                        lineWidth = UIScreen.main.bounds.width - 117//self.frame.width - 92//self.imageViewLine.frame.width //- 115
                    }else{
                        lineWidth = UIScreen.main.bounds.width - 142
                    }
                    let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                    if gameData.joinedCount == gameData.playersNeeded {
                        progressPlayerLineWidth.constant = UIScreen.main.bounds.width - 117//totalLineWidth - 10
                    }else{
                        progressPlayerLineWidth.constant = totalLineWidth
                    }
                }else{
                    var lineWidth = 0.0
                    if gameData.joinedCount ?? 0 < 100 {
                        lineWidth = UIScreen.main.bounds.width - 100//self.frame.width - 70//self.imageViewLine.frame.width
                    }else{
                        lineWidth = UIScreen.main.bounds.width - 115
                    }
                    let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                    if gameData.joinedCount == gameData.playersNeeded {
                        progressPlayerLineWidth.constant = totalLineWidth - 10
                    }else{
                        progressPlayerLineWidth.constant = totalLineWidth
                    }
                    
                }
               // progressPlayerLineWidth.constant = totalLineWidth
                
                if ^object?.premium == false{
                    imgView18Plus.image = UIImage(named: "18plusIconnew")
                }else{
                    imgView18Plus.image = UIImage(named: "ic_age_18_plus_group_new_gold")
                }
                
                if (gameData.maxAge ?? 0 >= 18) {
                    if ^object?.premium == false{
                       // imgView18Plus.image = UIImage(named: "18plusIconnew")
                    }else{
                       // imgView18Plus.image = UIImage(named: "ic_age_18_plus_group_new_gold")
                        
                    }
                }else{
                    if ^object?.premium == false{
                      //  imgView18Plus.image = UIImage(named: "ic_age_group_12_plus_dark_new")
                    }else{
                      //  imgView18Plus.image = UIImage(named: "ic_age_group_12_plus_dark_new_gold")
                        
                    }
                }
                
                if (^gameData.maxAge >= 18 && ^gameData.minAge < 18) {
                    if ^object?.premium == false{
                       // imgView18Plus.image = UIImage(named: "ic_age_group_dark_new")
                    }else{
                        //imgView18Plus.image = UIImage(named: "ic_age_group_dark_new_gold")
                    }
                }
                
                
            }
            
            let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
            
            if let distance = object?.distance {
                if L102Language.isRTL{
                    labelKmAway?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                    labelKmAway?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) )) " + strKmAway
                }
            }
            
            
//            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(object?.dateWithTime ?? "0") ?? 0)/1000))
//            if  Calendar.current.isDateInToday(dateVar) {
//                if L102Language.isRTL {
//                    lblWeek?.text =  "Today".localized
//                }
//                else {
//                    lblWeek?.text =  "Today".localized
//                }
//            }else{
                
                let weekday = object?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                                                                                      , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                if L102Language.isRTL {
                    lblWeek?.text =  ^weekday
                }
                else {
                    lblWeek?.text =  ^weekday
                }
                
            //}

            
            if (^object?.settings?.ageType == "range") {
                
//                if L102Language.isRTL {
//                    labelAgeGroup.text  = ^object?.maxAge?.toString + " " + "to".localized + " " + ^object?.minAge?.toString
//                } else {
                    labelAgeGroup.text  = ^object?.minAge?.toString + " " + "to".localized + " " + ^object?.maxAge?.toString
               // }
                
            } else if (^object?.settings?.ageType == "dob") {
                labelAgeGroup.text = "\("Date of birth".localized) \(^object?.settings?.dob?.stringToFullDateFormat().toString(format: "dd MMMM, yyyy"))"
                
            } else if (^object?.settings?.ageType == "yob") {
                if ^object?.settings?.yob?.count == 1{
                    labelAgeGroup.text = "\("Year of Birth".localized) \(^object?.settings?.yob?.map({$0.toString}).joined(separator: ""))"

                }else {
                    let firstIndex = object?.settings?.yob?.first ?? 0
                    let lastIndex = object?.settings?.yob?.last ?? 0
                    
                    labelAgeGroup.text = "\("Year of Birth".localized) \(firstIndex) \("to".localized) \(lastIndex)"


                    //labelAgeGroup.text = "\("Year of Birth".localized) \(^item?.settings?.yob?.map({$0.toString}).joined(separator: " · "))"
                }
              /*  labelAgeGroup.text = "\("Year of Birth".localized) \(^object?.settings?.yob?.map({$0.toString}).joined(separator: " · "))"*/
            }
        }
    }
    
    // MARK: - Properties
    /*var object: GameDetailData? {
        didSet {
          /*  labelTryoutName.text = object?.title ?? ""
            labelTryoutSubtitle.text = object?.address ?? ""
            imageViewTryoutBg.loadImageWithUrl(with: URL(string: object?.coverPic?.original ?? ""))
            
            imageViewTryout?.data = object?.createdBy
            
            let currency = L102Language.isRTL ? (^object?.currencyId?.nameAr) : (^object?.currencyId?.nameEn)
            labelPrice?.text = "\(^object?.price) \(^currency)"
            
            if let date = object?.dateWithTime {
                
                if let timeExpiry = object?.expiryTime {
                    let Time12 = date.miliSecondToDateStringWithLocale(format: "HH:mm" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "HH:mm" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    labelTime.text = Time12 + "-" + Timeexpiry1
                }
            }
            
            labelTryoutCount.text = "\(^object?.joinedCount)/\(^object?.playersNeeded)"
            
            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(object?.dateWithTime ?? "0") ?? 0)/1000))
            if  Calendar.current.isDateInToday(dateVar) {
                if L102Language.isRTL {
                    labelDate?.text =  "Today".localized
                }
                else {
                    labelDate?.text =  "Today".localized
                }
            }else{
                
                let weekday = object?.dateWithTime?.miliSecondToDateStringWithLocale(format: "EEEE"
                                                                                     , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                if L102Language.isRTL {
                    labelDate?.text =  ^weekday
                }
                else {
                    labelDate?.text =  ^weekday
                }
                
            }
            
            let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
            
            if let distance = object?.distance {
                if L102Language.isRTL{
                    labelKmAway?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                    labelKmAway?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) )) " + strKmAway
                }
            }
            
            if (^object?.settings?.ageType == "range") {
                
                if L102Language.isRTL {
                    labelAgeGroup.text  = ^object?.maxAge?.toString + " - " + ^object?.minAge?.toString
                } else {
                    labelAgeGroup.text  = ^object?.minAge?.toString + " - " + ^object?.maxAge?.toString
                }
                
            } else if (^object?.settings?.ageType == "dob") {
                labelAgeGroup.text = "\("Date of birth".localized) \(^object?.settings?.dob?.stringToFullDateFormat().toString(format: "dd MMMM, yyyy"))"
                
            } else if (^object?.settings?.ageType == "yob") {
                labelAgeGroup.text = "\("Year of Birth".localized) \(^object?.settings?.yob?.map({$0.toString}).joined(separator: " · "))"
            }*/
        }
    }*/

    // MARK: - View Life Cycle
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgShield?.image = nil
        self.imgShield?.imageData = nil

    }

    override func awakeFromNib() {
        super.awakeFromNib()
        btnJoin?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 14)
        btnJoin?.setTitle("Join".localized, for: .normal)
        // Initialization code
        imgShield?.addTapGesture(action: { [weak self] (gesture) in
           // self?.item == nil ? self?.item?.openOtherUserProfile() : self?.item?.openOtherUserProfile()
        })

        backgroundColor = .clear
        contentView.backgroundColor = .clear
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
    
    
    @IBAction func joinClicked(_ sender: UIButton) {
        clouserUploadClick?()
    }
    
}
