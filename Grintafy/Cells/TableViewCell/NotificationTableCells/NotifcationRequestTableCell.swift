//
//  NotifcationRequestTableCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 04/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions


protocol  NotifcationRequestTableCellDelegate {
    
    func actionAcceptReject(model : NotificationListModel? , indexPath : IndexPath? , isAccepted : Bool)
}


class NotifcationRequestTableCell: UITableViewCell {
    
    @IBOutlet weak var imgPriceIcon: UIImageView!
    @IBOutlet weak var btnSubscribe: UIButton!
    //MARK:- Outlets
    @IBOutlet weak var imageViewOnlineGameIcon: UIImageView!
    @IBOutlet weak var imgUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblNoti: UILabel!
   // @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblDateTime: UILabel!
    @IBOutlet weak var stackViewButtons: UIStackView!
    
    @IBOutlet weak var btnAccept: UIButton!
    @IBOutlet weak var btnReject: UIButton!
    
    
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblGameDateTime: UILabel!
    @IBOutlet weak var imageViewGame: UIImageView!
    @IBOutlet weak var lblNoShowCount: UILabel?
    @IBOutlet var lblNoShowTitle: UILabel?
    @IBOutlet weak var imgViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgCircle: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblNewTime: UILabel!
    @IBOutlet weak var lblGameDesc: UILabel!
    @IBOutlet weak var lblShield: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblUser: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var viewBottomHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewCaptainMainView: UIView!
    @IBOutlet weak var imgViewCaptain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainrightback1: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainRightBack2: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblVS: UILabel!
    @IBOutlet weak var imgViewCaptain2: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback1Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback2Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblScoreCardFirstCaptain: UILabel!
    @IBOutlet weak var lblScoreCardSecondCaptain: UILabel!
    @IBOutlet weak var captainRightViewLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var captainLeftViewTrailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblQuestionMark: UILabel!
    @IBOutlet weak var lblJoinNow: UILabel!
    @IBOutlet weak var lblJoinNowHeightConstraint: NSLayoutConstraint!//36//15
    
    @IBOutlet weak var imgClock: UIImageView!
    @IBOutlet weak var acceptRejectView: UIView!
    @IBOutlet weak var belowView: UIView!
    @IBOutlet weak var lblDot: UILabel!
    @IBOutlet weak var imgShield: UIImageView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var lblTime: UILabel!
    
    var delegate : NotifcationRequestTableCellDelegate?
    var selectedIndexPath : IndexPath?
    var notiModel : NotificationListModel?
    var colorPremium :UIColor?
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgUser?.image = R.image.ic_place_holder()
        self.imgUser?.imageData = nil

    }
    
    func configureStcDesign(){
//        if notiModel?.gameDetail?.elite == true && notiModel?.type == "JOIN_INVITE" {
        if notiModel?.gameDetail?.tryOut == false && notiModel?.type == "JOIN_INVITE" {
            btnAccept?.setTitle("Accept".localized, for: .normal)
         //   notiModel?.gameDetail?.paymentType = "cash"
        }else{
            btnAccept?.setTitle("Pay Online".localized, for: .normal)
        }
        
        if ^notiModel?.gameDetail?.isStcPay && (notiModel?.type == "PAY_STC_TO_JOIN"){
            
            btnReject?.setTitle("Withdraw".localized, for: .normal)
//            if notiModel?.gameDetail?.elite == true {
            if notiModel?.gameDetail?.tryOut == false {
                if let gameDate = notiModel?.gameDetail?.dateWithTime?.toDateFromMilliseconds() {
                    if gameDate < Date() {
                        print("Game time is in the past")
                        btnReject?.isHidden = true
                    } else {
                        print("Game time is in the future")
                        btnReject?.isHidden = false
                    }
                }else{
                    btnReject?.isHidden = false
                }
            }else{
                btnReject?.isHidden = false
            }
            
        }else{
            
            btnReject?.setTitle("Reject".localized, for: .normal)
            btnReject?.isHidden = false
            
        }
        
    }
    
    @IBAction func didTapSubscribe(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
        
    }
    
    //MARK:- Actions
    @IBAction func actionAccept(_ sender: Any) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
         delegate?.actionAcceptReject(model : notiModel , indexPath : selectedIndexPath , isAccepted : true)
    }
    
    @IBAction func actionReject(_ sender: Any) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        delegate?.actionAcceptReject(model : notiModel , indexPath : selectedIndexPath ,  isAccepted : false)
    }


    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Initialization code
      //  stackViewButtons.isHidden = false
    
        if L102Language.isRTL {
            lblNoShowTitle?.textAlignment = .left
            lblNoShowCount?.textAlignment = .left
        } else {
            lblNoShowTitle?.textAlignment = .right
            lblNoShowCount?.textAlignment = .right
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    //MARK:- Functions
    func configureColl(model : NotificationListModel , indexpath : IndexPath , isRequestAction : Bool, type: String) {
        
        if (^model.gameId?.premium && UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.isGrintafyPlusAvail && isRequestAction){
            
            btnAccept?.isHidden = false
            btnReject?.isHidden = false
            btnSubscribe?.isHidden = true
//            btnSubscribe?.setGrintafyPlusGradient()
            
        }else{
            
            btnAccept?.isHidden = false
            btnReject?.isHidden = false
            btnSubscribe?.isHidden = true
        }
        
        if let gameData = model.gameId{
            
            
            if gameData.captainVsCaptain == true || gameData.captainSet == true{
                viewCaptainMainView?.isHidden = false
                imgViewHeightConstraint?.constant = 250
                if gameData.teamAScore == nil {
                    lblScoreCardFirstCaptain?.text = ""
                    lblScoreCardSecondCaptain?.text = ""
                    captainRightViewLeadingConstraint?.constant = 28.33
                    captainLeftViewTrailingConstraint?.constant = 28.33
                }else{
                    lblScoreCardFirstCaptain?.text = "\(gameData.teamAScore ?? 0)"
                    lblScoreCardSecondCaptain?.text = "\(gameData.teamBScore ?? 0)"
                    captainRightViewLeadingConstraint?.constant = 0
                    captainLeftViewTrailingConstraint?.constant = 0
                }
                
                if gameData.teamB?.count == 0{
                    lblQuestionMark?.isHidden = false
                }else{
                    lblQuestionMark?.isHidden = true
                }
                lblJoinNow?.text = "JOIN NOW".localized
                if gameData.teamB?.count == 0{
                    if gameData.isCreator == false{
                        lblJoinNow?.isHidden = false
                        lblJoinNowHeightConstraint?.constant = 36
                    }else{
                        lblJoinNow?.isHidden = true
                        lblJoinNowHeightConstraint?.constant = 8
                    }
                }else{
                    lblJoinNow?.isHidden = true
                }
                
                
                if gameData.teamA?.count == 1{
                  //  imgViewCaptain.isRedShield = true
                    imgViewCaptain?.data = gameData.teamA?[0].playerId
                    imgViewCaptain?.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                    imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                    
                    imgViewCaptainrightback1?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewCaptainrightback1?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewCaptainrightback1?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    
                    imgViewCaptainRightBack2?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewCaptainRightBack2?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewCaptainRightBack2?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                }else if gameData.teamA?.count == 2{
                   // imgViewCaptain.isRedShield = true
                    imgViewCaptain?.data = gameData.teamA?[0].playerId
                    imgViewCaptain?.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                    imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                    
                   // imgViewCaptainrightback1.isRedShield = true
                    imgViewCaptainrightback1?.data = gameData.teamA?[1].playerId
                    imgViewCaptainrightback1?.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
                    imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                    
                    imgViewCaptainRightBack2?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewCaptainRightBack2?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewCaptainRightBack2?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                }else if gameData.teamA?.count ?? 0 >= 3{
                   // imgViewCaptain.isRedShield = true
                    imgViewCaptain?.data = gameData.teamA?[0].playerId
                    imgViewCaptain?.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                    imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                    
                   // imgViewCaptainrightback1.isRedShield = true
                    imgViewCaptainrightback1?.data = gameData.teamA?[1].playerId
                    imgViewCaptainrightback1?.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
                    imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                    
                  //  imgViewCaptainRightBack2.isRedShield = true
                    imgViewCaptainRightBack2?.data = gameData.teamA?[2].playerId
                    imgViewCaptainRightBack2?.updateProfileImage(^gameData.teamA?[2].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptainRightBack2?.shield = ^gameData.teamA?[2].playerId?.shield
                    imgViewCaptainRightBack2?.isFemale = ^gameData.teamA?[2].playerId?.isFemale
                }
                
                if gameData.teamB?.count == 1{
                   // imgViewCaptain2.isRedShield = true
                    imgViewCaptain2?.data = gameData.teamB?[0].playerId
                    imgViewCaptain2?.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                    imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                    
                    imgViewLeftback1Captain?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback1Captain?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewLeftback1Captain?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    
                    imgViewLeftback2Captain?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback2Captain?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewLeftback2Captain?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                }else if gameData.teamB?.count == 2{
                   // imgViewCaptain2.isRedShield = true
                    imgViewCaptain2?.data = gameData.teamB?[0].playerId
                    imgViewCaptain2?.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                    imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                    
                   // imgViewLeftback1Captain.isRedShield = true
                    imgViewLeftback1Captain?.data = gameData.teamB?[1].playerId
                    imgViewLeftback1Captain?.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
                    imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
                    imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                    
                    imgViewLeftback2Captain?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback2Captain?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewLeftback2Captain?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                }else if gameData.teamB?.count ?? 0 >= 3{
                  //  imgViewCaptain2.isRedShield = true
                    imgViewCaptain2?.data = gameData.teamB?[0].playerId
                    imgViewCaptain2?.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                    imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                    imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                    
                   // imgViewLeftback1Captain.isRedShield = true
                    imgViewLeftback1Captain?.data = gameData.teamB?[1].playerId
                    imgViewLeftback1Captain?.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
                    imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
                    imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                    
                   // imgViewLeftback2Captain.isRedShield = true
                    imgViewLeftback2Captain?.data = gameData.teamB?[2].playerId
                    imgViewLeftback2Captain?.updateProfileImage(^gameData.teamB?[2].playerId?.profilePicURL?.thumbnail)
                    imgViewLeftback2Captain?.shield = ^gameData.teamB?[2].playerId?.shield
                    imgViewLeftback2Captain?.isFemale = ^gameData.teamB?[2].playerId?.isFemale
                }else{
                    imgViewCaptain2?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewCaptain2?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewCaptain2?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    
                    imgViewLeftback1Captain?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback1Captain?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewLeftback1Captain?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    
                    imgViewLeftback2Captain?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                    imgViewLeftback2Captain?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                    imgViewLeftback2Captain?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    
                }
            }else{
                viewCaptainMainView?.isHidden = true
                imgViewHeightConstraint?.constant = 160
            }
            
            let flag = NKVSourcesHelper.getFlagImage(by: gameData.countryCode!)
            imgCircle?.image = flag
            imgCircle?.contentMode = .scaleAspectFill
            imgCircle?.clipsToBounds = true
            if let img = imgCircle{
                imgCircle?.layer.cornerRadius = img.frame.width / 2
            }
            lblTitle?.text = gameData.title
            lblGameDesc?.text = gameData.address
            
            if let distance = gameData.distance {
                
                if L102Language.isRTL{
                    
                    lblDistance?.text = "على بعد"  + " " + String(format: "%.1f", distance/1000) + "كم"//" " + "string.km".localized

                }else{
                    
                    lblDistance?.text = String(format: "%.1f", distance/1000) + " " + "kmAway".localized
                }
            }
            
            lblShield?.text = ^gameData.gameType?.capitalizedFirst().localized
            
            
            
            if(^gameData.gameType?.contains("amateur")) {
//                if gameData.elite == true{
//                    imgShield.image = UIImage(named: "ic_level_elite_amateur")
//                }else{
                    imgShield?.image = #imageLiteral(resourceName: "ic_level_amateur")
           //     }
            }else if (^gameData.gameType?.contains("intermediate")) {
//                if gameData.elite == true{
//                    imgShield.image = UIImage(named: "ic_level_elite_intermediate")
//                }else{
                    imgShield?.image = #imageLiteral(resourceName: "ic_level_intermediate")
             //   }
            }else {
//                if gameData.elite == true{
//                    imgShield.image = UIImage(named: "ic_level_elite_pro")
//                }else{
                    imgShield?.image = #imageLiteral(resourceName: "ic_level_pro")
            //    }
            }
            
            
            
            if gameData.elite == true{
                imgClock?.image = UIImage(named: "ClockEliteIcon")
                belowView?.backgroundColor = UIColor(hexString: "329844")
                acceptRejectView?.backgroundColor = UIColor(hexString: "329844")
                lblDot?.textColor = UIColor(hexString: "604C11")
                if gameData.paymentType == "stcPay"{
                    imgPriceIcon?.image = UIImage(named: "creditcard_game_newelite")
                }else{
                    imgPriceIcon?.image = UIImage(named: "ic_game_cash_newelite")
                }
            }else{
                imgClock?.image = UIImage(named: "Clock")
                belowView?.backgroundColor = UIColor(hexString: "0D2712")
                acceptRejectView?.backgroundColor = UIColor(hexString: "0D2712")
                lblDot?.textColor = UIColor(hexString: "B3E8BD")
                if gameData.paymentType == "stcPay"{
                    imgPriceIcon?.image = UIImage(named: "CreditCardNewIconss")
                }else{
                    imgPriceIcon?.image = UIImage(named: "ic_game_cash")
                }
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.acceptRejectView?.roundCorners([.bottomLeft,.bottomRight], radius: 8)
                self.belowView?.cornerRadius = 0
                self.mainView?.roundCorners([.topLeft,.topRight], radius: 0)
                
            }
            
//            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(gameData.dateWithTime ?? "0") ?? 0)/1000))
//            if Calendar.current.isDateInToday(dateVar) {
//                if L102Language.isRTL {
//                    lblDate?.text =  "Today".localized
//                }
//                else {
//                    lblDate?.text =  "Today".localized
//                }
//            }else{
                let weekday = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                    , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                if L102Language.isRTL {
                    lblDate?.text =  ^weekday
                }
                else {
                    lblDate?.text =  ^weekday
                }
          //  }
            
            if let date = gameData.dateWithTime {
                let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(date) ?? 0)/1000))
                let isToday =  ^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
                if let timeExpiry = gameData.expiryTime {
                    let Time12 = date.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    lblTime?.text = Time12 + "-" + Timeexpiry1
                }
            }
            
            lblUser?.text = "\(^gameData.joinedCount)/\(^gameData.playersNeeded)"
            colorPremium = UIColor(hexString: "B3E8BD")
            let currency = L102Language.isRTL ? (^gameData.currencyId?.nameAr) : (^gameData.currencyId?.nameEn)
            if gameData.paymentType == "stcPay"{
                
                if ^gameData.currencyId?.nameEn == "SAR"{
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    lblPrice?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "\(^gameData.totalPrice)",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: colorPremium ?? .white,
                      textLast: "OnlineNotification".localized
                    )
                }else{
                    lblPrice?.text = "\(^gameData.totalPrice) \(^currency) " + "OnlineNotification".localized
                }
                
               // lblPrice?.text = "\(^gameData.price) \(^currency) " + "OnlineNotification".localized
            }else{
                
                if ^gameData.currencyId?.nameEn == "SAR"{
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    lblPrice?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "\(^gameData.totalPrice)",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: colorPremium ?? .white,
                      textLast: "Cash".localized
                    )
                }else{
                    lblPrice?.text = "\(^gameData.totalPrice) \(^currency) " + "Cash".localized
                }
                
            //    lblPrice?.text = "\(^gameData.price) \(^currency) " + "Cash".localized
            }
            
        }
            
        stackViewButtons?.isHidden = isRequestAction
        
        if stackViewButtons?.isHidden == true{
            viewBottomHeightConstraint?.constant = 0
        }else{
            viewBottomHeightConstraint?.constant = 60
        }
        
        selectedIndexPath = indexpath
        self.notiModel = model
        imgUser?.data = model.senderId
        imgUser?.image = ^model.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        if let imageUrl = model.senderId?.profilePicURL?.thumbnail{
            imgUser?.loadImageWithUrl(with: URL(string: ^imageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        }
        self.imgUser?.shield = ^model.senderId?.shield
        self.imgUser?.isFemale = ^model.senderId?.isFemale

//        imageViewOnlineGameIcon.isHidden = !(^model.gameId?.isStcPay)
//        imageViewOnlineGameIcon.image =  #imageLiteral(resourceName: "ic_online_card")
//        
        lblGameTitle?.text = model.gameId?.title
        if type == "JOIN_REQUEST" {
            lblNoShowTitle?.text = "No Show".localized
            let noShowCount = ^model.senderId?.noShowCount
            lblNoShowCount?.text = (noShowCount).toString + " " + (noShowCount == 1 ? "time".localized : "times".localized)
            
        } else {
            lblNoShowTitle?.text = ""
            lblNoShowCount?.text = ""
        }
        
        
        if let date = model.gameId?.date {
            
            let dateString = date.miliSecondToDateStringWithLocale(format: "MMMM dd · EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            lblGameDateTime?.text = dateString + " · " + "\u{200E}" + ^model.gameId?.time?.lowercased()
            //lblNewTime?.text = dateString + " · " + "\u{200E}" + ^model.gameId?.time?.lowercased()
        }
        
        if let date = model.gameId?.dateWithTime  {
            let isToday =  date.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
            if let timeExpiry = model.gameId?.expiryTime {
                let Time12 = date.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                lblNewTime?.text = Time12 + "-" + Timeexpiry1
            }
        }
        
        imageViewGame?.image = UIImage(named: "gameBg")
        if let gameImageOriginal = model.gameId?.coverPic?.thumbnail, !gameImageOriginal.isEmpty {
            imageViewGame?.loadImageWithUrl(with: URL(string: gameImageOriginal), placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: nil)
        }
        
        imgUser?.addTapGesture {[weak self] (gesture) in
            
            self?.openUserProfile(id : ^model.senderId?._id)
        }
        lblNoti?.textAlignment = L102Language.isRTL ? .right : .left
        lblNoti.text = L102Language.isRTL ? model.message?.ar : model.message?.en
        self.getTimeDifference(model: model)
    }
    
    
    // MARK: - getTimeDifference
    func getTimeDifference(model : NotificationListModel) {
        
        let date = model.timeStamp?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2 - offset) / 1000.0
            offsetTimeCalculation (offset : offSet.toInt, type : .second)
        }
    }
    
    // func get Time Difference
    
    func offsetTimeCalculation (offset : Int , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: offset.toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
            //        case .month:
            //            self.timeSet(time: offset.toString + " " + "LabelTitle.Month".localized)
            //        }
            
        case .month:
            if offset < 12 {
                self.timeSet(time: "\(Int(offset)) " + "LabelTitle.Month".localized)
            } else {
                offsetTimeCalculation(offset: offset / 12, type: .year)
            }
            
        case .year:
            self.timeSet(time: "\(Int(offset)) " + "LabelTitle.year".localized)
        }
    }
    
    func timeSet(time : String?) {
        lblTime?.text = time
    }
    
    //MARK: - Open User Profile
    func openUserProfile(id : String?) {
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        
        vc.otherUserId = id
         ez.topMostVC?.pushVC(vc)
    }
}

extension String {
    /// Convert milliseconds string to Date
    func toDateFromMilliseconds() -> Date? {
        guard let milliseconds = Double(self) else { return nil }
        return Date(timeIntervalSince1970: milliseconds / 1000.0)
    }
}
