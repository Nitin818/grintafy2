//
//  NotificationGameNewTVCell.swift
//  Grintafy
//
//  Created by admin on 07/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions

class NotificationGameNewTVCell: UITableViewCell {
    
    @IBOutlet weak var imgGame: UIImageView!
    @IBOutlet weak var imgCircle: UIImageView!
    @IBOutlet weak var shieldImg: UIImageView!
    @IBOutlet weak var lblShield: UILabel!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblGameDesc: UILabel!
    @IBOutlet weak var lblTimeWeek: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblPaymentType: UILabel!
    @IBOutlet weak var lblEarnCoin: UILabel!
//    @IBOutlet weak var lblJoinPlayerName: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblUsers: UILabel!
    @IBOutlet weak var lblDot: UILabel!
    @IBOutlet weak var belowViewHeight: NSLayoutConstraint!
//    @IBOutlet weak var stackViewJoinee: UIStackView!
//    @IBOutlet weak var imgJoiner: GrintafyPlayerCardImageView!
//    @IBOutlet weak var collectionViewJoinee: UICollectionView!
    @IBOutlet weak var imgGrantifyPlus: UIImageView!
    @IBOutlet weak var belowContentView: UIView!
    @IBOutlet weak var imgClock: UIImageView!
    @IBOutlet weak var imgCoin: UIImageView!
    @IBOutlet weak var imgThreeUser: UIImageView!
//    @IBOutlet weak var collectionJoineeWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgViewJoining: UIImageView!
    @IBOutlet weak var lblDotTime: UILabel!
    @IBOutlet weak var mainView: UIView!
//    @IBOutlet weak var viewMainCaptainVsCaptain: UIView!
//    @IBOutlet weak var viewMainCaptainHeightConstraint: NSLayoutConstraint!
//    @IBOutlet weak var imgViewCaptain: GrintafyPlayerCardImageView!
//    @IBOutlet weak var imgViewCaptainrightback1: GrintafyPlayerCardImageView!
//    @IBOutlet weak var imgViewCaptainRightBack2: GrintafyPlayerCardImageView!
//    @IBOutlet weak var lblVS: UILabel!
//    @IBOutlet weak var imgViewCaptain2: GrintafyPlayerCardImageView!
//    @IBOutlet weak var imgViewLeftback1Captain: GrintafyPlayerCardImageView!
//    @IBOutlet weak var imgViewLeftback2Captain: GrintafyPlayerCardImageView!
//    @IBOutlet weak var lblScoreCardFirstCaptain: UILabel!
//    @IBOutlet weak var lblScoreCardSecondCaptain: UILabel!
//    @IBOutlet weak var captainRightViewLeadingConstraint: NSLayoutConstraint!
//    @IBOutlet weak var captainLeftViewTrailingConstraint: NSLayoutConstraint!
//    @IBOutlet weak var lblQuestionMark: UILabel!
    @IBOutlet weak var viewDateFixtureHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewMainTrailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewMainLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnAccept: UIButton!
    @IBOutlet weak var btnReject: UIButton!
    @IBOutlet weak var stackViewButtons: UIStackView!
    @IBOutlet weak var btnSubscribe: UIButton!
    
  //  @IBOutlet weak var stackViewHieghttConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgUser: GrintafyPlayerCardImageView!
    
    @IBOutlet weak var lblNoti: UILabel!
    var selectedIndexPath : IndexPath?
    var delegate : NotifcationRequestTableCellDelegate?
    var arr = [String]()
    var type = ""
    var notiModel : NotificationListModel?
    
    var item : GameData?  {
        didSet {
            if let gameData = item {
                imgGrantifyPlus?.isHidden = ^item?.premium == false
                lblShield.text = ^gameData.gameType?.capitalizedFirst().localized
                if(^gameData.gameType?.contains("amateur")) {
                    shieldImg.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_amateur_plus") : #imageLiteral(resourceName: "ic_level_amateur")
                }else if (^gameData.gameType?.contains("intermediate")) {
                    shieldImg.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_intermediate_plus") : #imageLiteral(resourceName: "ic_level_intermediate")
                }else {
                    shieldImg.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_pro_plus") : #imageLiteral(resourceName: "ic_level_pro")
                }
                
                ^item?.premium == false ? (belowContentView.backgroundColor = UIColor(hexString: "0D2712"))  : (belowContentView.backgroundColor = UIColor(hexString: "604C11"))
                
                if ^item?.premium == false{
                    imgViewJoining.image = UIImage(named: "Joining People (1)")
                    imgCoin.image = UIImage(named: "ic_coins")
                    imgThreeUser.image = UIImage(named: "UsersThree")
                    imgClock.image = UIImage(named: "Clock")
                    lblTime.textColor = UIColor(hexString: "B3E8BD")
                    lblTimeWeek.textColor = UIColor(hexString: "B3E8BD")
                    lblDotTime.textColor = UIColor(hexString: "B3E8BD")
                    lblPaymentType.textColor = UIColor(hexString: "B3E8BD")
                  //  lblJoinPlayerName.textColor = UIColor(hexString: "B3E8BD")
                    lblUsers.textColor = UIColor(hexString: "B3E8BD")
                    lblShield.textColor = UIColor(hexString: "B3E8BD")
                    mainView.borderColor = UIColor.clear
                    mainView.borderWidth = 0
                }else{
                    lblTime.textColor = UIColor(hexString: "FFEBB7")
                    lblTimeWeek.textColor = UIColor(hexString: "FFEBB7")
                    lblDotTime.textColor = UIColor(hexString: "FFEBB7")
                    lblPaymentType.textColor = UIColor(hexString: "FFEBB7")
                  //  lblJoinPlayerName.textColor = UIColor(hexString: "FFEBB7")
                    lblUsers.textColor = UIColor(hexString: "604C11")
                    lblShield.textColor = UIColor(hexString: "FFEBB7")
                    imgViewJoining.image = UIImage(named: "Joining People (2)")
                    imgCoin.image = UIImage(named: "ic_coin_new_premium")
                    imgThreeUser.image = UIImage(named: "ic_joined_count_premium")
                    imgClock.image = UIImage(named: "Clock Yellow")
                    mainView.borderColor = UIColor(hexString: "D1AD46")
                    mainView.borderWidth = 1
                }
                
                lblGameTitle.text = item?.title
                lblGameDesc.text = item?.address
               // lblPaymentType.text = "\(String(describing: gameData.price))"
                if let img = item?.coverPic?.original {
                    let imgUrl = URL(string : img)
                    imgGame.sd_setImage(with: imgUrl)
                }
                
                let currency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
                if gameData.paymentType == "stcPay"{
                    lblPaymentType?.text = "\(^item?.price) \(^currency) Online"
                }else{
                    lblPaymentType?.text = "\(^item?.price) \(^currency) Cash"
                }
                lblEarnCoin.text = ""
                lblDot.text = ""
                if let distance = gameData.distance {
                    lblDistance.text = String(format: "%.1f", distance/1000) + " " + "kmAway".localized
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
                
                lblUsers.text = "\(^gameData.joinedCount)/\(^gameData.playersNeeded)"

                let date = item?.dateWithTime?.stringToFullDateFormat()
                let dateInSecond = date?.millisecondsSince1970 // second
                let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
                
                let flag = NKVSourcesHelper.getFlagImage(by: gameData.countryCode!)
                imgCircle.image = flag
                imgCircle.contentMode = .scaleAspectFill
                imgCircle.clipsToBounds = true
                imgCircle.layer.cornerRadius = imgCircle.frame.width / 2
               // imgCircle.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
                
                if (^gameData.premium){
                    
//                    playerCountView?.handleColor = Color.colorGrintafyPlusYellow
//                    playerCountView?.colorBetweenHandles = Color.colorGrintafyPlusYellow
//                    playerCountView?.maxLabelColor = UIColor.black
//                    imageViewTshirt?.image = UIImage(named: "premium_tshirt")

                }else{
                    
//                    playerCountView?.handleColor = Color.red
//                    playerCountView?.colorBetweenHandles = Color.red
//                    playerCountView?.maxLabelColor = UIColor.white
//                    imageViewTshirt?.image = UIImage(named: "ic_6")

                }
                
                
//                if gameData.captainVsCaptain == true || gameData.captainSet == true{
//                 
//                    viewMainCaptainVsCaptain.isHidden = false
//                    viewMainCaptainHeightConstraint.constant = 111
//                    
//                    if gameData.teamAScore == nil {
//                        lblScoreCardFirstCaptain.text = ""
//                        lblScoreCardSecondCaptain.text = ""
//                        captainRightViewLeadingConstraint.constant = 28.33
//                        captainLeftViewTrailingConstraint.constant = 28.33
//                    }else{
//                        lblScoreCardFirstCaptain.text = "\(gameData.teamAScore ?? 0)"
//                        lblScoreCardSecondCaptain.text = "\(gameData.teamBScore ?? 0)"
//                        captainRightViewLeadingConstraint.constant = 0
//                        captainLeftViewTrailingConstraint.constant = 0
//                    }
//                    
//                    if gameData.teamB?.count == 0{
//                        lblQuestionMark.isHidden = false
//                    }else{
//                        lblQuestionMark.isHidden = true
//                    }
//                    
//                    if gameData.teamA?.count == 1{
//                      //  imgViewCaptain.isRedShield = true
//                        imgViewCaptain.data = gameData.teamA?[0].playerId
//                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
//                        imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
//                        
//                        imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewCaptainrightback1.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewCaptainrightback1.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                        
//                        imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                    }else if gameData.teamA?.count == 2{
//                       // imgViewCaptain.isRedShield = true
//                        imgViewCaptain.data = gameData.teamA?[0].playerId
//                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
//                        imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
//                        
//                       // imgViewCaptainrightback1.isRedShield = true
//                        imgViewCaptainrightback1.data = gameData.teamA?[1].playerId
//                        imgViewCaptainrightback1.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
//                        imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
//                        
//                        imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                    }else if gameData.teamA?.count ?? 0 >= 3{
//                       // imgViewCaptain.isRedShield = true
//                        imgViewCaptain.data = gameData.teamA?[0].playerId
//                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
//                        imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
//                        
//                       // imgViewCaptainrightback1.isRedShield = true
//                        imgViewCaptainrightback1.data = gameData.teamA?[1].playerId
//                        imgViewCaptainrightback1.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
//                        imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
//                        
//                      //  imgViewCaptainRightBack2.isRedShield = true
//                        imgViewCaptainRightBack2.data = gameData.teamA?[2].playerId
//                        imgViewCaptainRightBack2.updateProfileImage(^gameData.teamA?[2].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptainRightBack2?.shield = ^gameData.teamA?[2].playerId?.shield
//                        imgViewCaptainRightBack2?.isFemale = ^gameData.teamA?[2].playerId?.isFemale
//                    }
//                    
//                    if gameData.teamB?.count == 1{
//                       // imgViewCaptain2.isRedShield = true
//                        imgViewCaptain2.data = gameData.teamB?[0].playerId
//                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
//                        imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
//                        
//                        imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                        
//                        imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                    }else if gameData.teamB?.count == 2{
//                       // imgViewCaptain2.isRedShield = true
//                        imgViewCaptain2.data = gameData.teamB?[0].playerId
//                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
//                        imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
//                        
//                       // imgViewLeftback1Captain.isRedShield = true
//                        imgViewLeftback1Captain.data = gameData.teamB?[1].playerId
//                        imgViewLeftback1Captain.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
//                        imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
//                        imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
//                        
//                        imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                    }else if gameData.teamB?.count ?? 0 >= 3{
//                      //  imgViewCaptain2.isRedShield = true
//                        imgViewCaptain2.data = gameData.teamB?[0].playerId
//                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
//                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
//                        imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
//                        
//                       // imgViewLeftback1Captain.isRedShield = true
//                        imgViewLeftback1Captain.data = gameData.teamB?[1].playerId
//                        imgViewLeftback1Captain.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
//                        imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
//                        imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
//                        
//                       // imgViewLeftback2Captain.isRedShield = true
//                        imgViewLeftback2Captain.data = gameData.teamB?[2].playerId
//                        imgViewLeftback2Captain.updateProfileImage(^gameData.teamB?[2].playerId?.profilePicURL?.thumbnail)
//                        imgViewLeftback2Captain?.shield = ^gameData.teamB?[2].playerId?.shield
//                        imgViewLeftback2Captain?.isFemale = ^gameData.teamB?[2].playerId?.isFemale
//                    }else{
//                        imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewCaptain2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewCaptain2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                        
//                        imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                        
//                        imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//                        
//                    }
//                }else{
                    //viewMainCaptainVsCaptain.isHidden = true
                   // viewMainCaptainHeightConstraint.constant = 0
              //  }
            }
            
            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(item?.dateWithTime ?? "0") ?? 0)/1000))
            if Calendar.current.isDateInToday(dateVar) {
                if L102Language.isRTL {
                    lblTimeWeek?.text =  "Today".localized
                }
                else {
                    lblTimeWeek?.text =  "Today".localized
                }
            }else{
                let weekday = item?.dateWithTime?.miliSecondToDateStringWithLocale(format: "EEEE"
                    , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                if L102Language.isRTL {
                    lblTimeWeek?.text =  ^weekday
                }
                else {
                    lblTimeWeek?.text =  ^weekday
                }
            }
//            if ^item?.friends?.count > 6 {
//                if let arr = item?.friends?.prefix(6) {
//                    arrProfileBubble = Array(arr)
//                }
//                let count = (item?.friends?.count)! - 6
//                lblJoinPlayerName.isHidden = false
//                lblJoinPlayerName.text = "+" + count.toString + " " + (L102Language.isRTL ? "مزيد" : "more".localized)
//
//            } else {
               // lblJoinPlayerName.isHidden = true
           // }
//            self.arrProfileBubble =  item?.joinees
            
            
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
     //   configureCollectionView()
     //   configureCollectionView()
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
    
    //MARK:  configureCollectionView()
//    func configureCollectionView () {
//        collectionViewJoinee.registerNibCollectionCell(nibName: CellIdentifiers.profileBubbleCollectionCell.rawValue)
//        collectionDataSource = CollectionViewDataSourceDiscover(items: arr, collectionView: collectionViewJoinee, cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue, headerIdentifier: "", cellHeight: 10, cellWidth: 13, configureCellBlock: { [weak self] (cell, item, indexPath) in
////        collectionDataSource = CollectionViewDataSourceDiscoverActiveGames.init(items: arrProfileBubble , collectionView: collectionViewJoinee, cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue, headerIdentifier: nil, cellHeight: 20, cellWidth: 16, configureCellBlock: { [weak self] (cell, item, indexPath) in
//            
//            
//            guard let cell = cell as? profileBubbleCollectionCell else { return }
//            
//            if let itemm = self?.arrProfileBubble{
//                if indexPath?.row == 0{
//                    if self?.arrProfileBubble?.count ?? 0 > 0{
//                        cell.imageViewPlayerPic.data = self?.arrProfileBubble?[0]
//                        cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[0].profilePicURL?.thumbnail ?? "")
//                        cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[0].shield
//                        cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[0].isFemale
////                        cell.imageViewPlayerPic?.frame = "join_player"
//                    }
//                }else if indexPath?.row == 1{
//                    if self?.arrProfileBubble?.count == 2{
//                        cell.imageViewPlayerPic.data = self?.arrProfileBubble?[1]
//                        cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[1].profilePicURL?.thumbnail ?? "")
//                        cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[1].shield
//                        cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[1].isFemale
//                    }
//                }
//                
//                if self?.extraFiends ?? 0 > 1{
//                    if let name1 = self?.arrProfileBubble?[0].userName{
//                        if let name2 = self?.arrProfileBubble?[1].userName{
//                            if let count1 = self?.extraFiends {
////                                self?.lblJoinPlayerName.text = name1 + ", " + name2 + " and ".localized + "\(count1) " + "other friends joined this game".localized
//                            }
//                        }
//                    }
//
//                }else if self?.extraFiends == 1{
//                    
//                    if let name1 = self?.arrProfileBubble?[0].userName{
//                        if let name2 = self?.arrProfileBubble?[1].userName{
//                            if let count1 = self?.extraFiends {
//                                self?.lblJoinPlayerName.text = name1 + ", " + name2 + " and ".localized + "\(count1) " + "other friend joined this game".localized
//                            }
//                        }
//                    }
// 
//                }else{
//                    if self?.arrProfileBubble?.count ?? 0 == 1{
//                        if let name1 = self?.arrProfileBubble?[0].userName{
//                            self?.lblJoinPlayerName.text = name1 + " joined this game".localized
//                        }
//                        
//                    }else if self?.arrProfileBubble?.count ?? 0 == 2{
//                        if let name1 = self?.arrProfileBubble?[0].userName{
//                            if let name2 = self?.arrProfileBubble?[1].userName{
//                                self?.lblJoinPlayerName.text = name1 + " and " + name2 + " joined this game".localized
//                            }
//                        }
//                    }
//                }
//                
//                
//                // let modal = itemm[indexPath!.row]
//                
//                    // if let modal = item as? JoinedPeopleProfilePicURL {
//                    cell.lblCount.text = ""
//                    print(indexPath?.row)
//                    // print(self?.arrProfileBubble?.count ?? 0)
//                
//                    
//                    //                cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
//                if self?.extraFiends ?? 0 > 0 {
//                        //                    if indexPath?.row == (self?.arrProfileBubble?.count ?? 0)-2 && self?.arrProfileBubble?.count ?? 0 != 5{
//                        if indexPath?.row == 2 {
//                            
////                            cell.imageViewPlayerPic.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "join_player")
////                            cell.imageViewPlayerPic.borderLayerColor = UIColor.white
////                            cell.imageViewPlayerPic.image =  UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//                            
//                            cell.imageViewPlayerPic.data = ManualImageData(image: UIImage.image(with: UIColor(hexString: "42C55A")), isFemale: false, frame: "join_player")
//                            
//                            cell.imageViewPlayerPic.image =  UIImage.image(with: UIColor(hexString: "42C55A"))
//            
//                                let count = (self?.item?.friends?.count)!
//                            cell.lblCount.text = "+" + (self?.extraFiends.toString ?? "")
//  
//                        }else {
//
//                        }
//                    }else {
//
//                    }
//                   cell.imageViewPlayerPic.borderLayerColor = .white//AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//            }
//            self?.collectionViewJoinee.bringSubviewToFront(cell)
//            
//            }, aRowSelectedListener: { (indexPath, item) in
//                
//        }, willDisplayCell: { [weak self] (indexPath) in
//            
//            if let cell1 = self?.collectionViewJoinee.cellForItem(at: indexPath) {
//                self?.collectionViewJoinee.bringSubviewToFront(cell1)
//            }
//            }, scrollViewDelegate: {  (scrollView) in
//        })
//        
//        
//        self.collectionViewJoinee.dataSource = collectionDataSource
//        self.collectionViewJoinee.delegate   = collectionDataSource
//    }
    
    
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
        
        
         delegate?.actionAcceptReject(model : notiModel , indexPath : selectedIndexPath , isAccepted : true)
    }
    
    @IBAction func actionReject(_ sender: Any) {
      
        delegate?.actionAcceptReject(model : notiModel , indexPath : selectedIndexPath ,  isAccepted : false)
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
        
        stackViewButtons.isHidden = isRequestAction
        selectedIndexPath = indexpath
        self.notiModel = model
        
        imgUser.data = model.senderId
        imgUser.image = ^model.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        if let imageUrl = model.senderId?.profilePicURL?.thumbnail{
            imgUser.loadImageWithUrl(with: URL(string: ^imageUrl), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        }
        self.imgUser?.shield = ^model.senderId?.shield
        self.imgUser?.isFemale = ^model.senderId?.isFemale

//        imageViewOnlineGameIcon.isHidden = !(^model.gameId?.isStcPay)
//        imageViewOnlineGameIcon.image =  #imageLiteral(resourceName: "ic_online_card")
        
        lblGameTitle.text = model.gameId?.title
        if type == "JOIN_REQUEST" {
//            lblNoShowTitle?.text = "No Show".localized
//            let noShowCount = ^model.senderId?.noShowCount
//            lblNoShowCount?.text = (noShowCount).toString + " " + (noShowCount == 1 ? "time".localized : "times".localized)
            
        } else {
//            lblNoShowTitle?.text = ""
//            lblNoShowCount?.text = ""
        }
        
        
        if let date = model.gameId?.date {
            
            let dateString = date.miliSecondToDateStringWithLocale(format: "MMMM dd · EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
          //  lblGameDateTime.text = dateString + " · " + "\u{200E}" + ^model.gameId?.time?.lowercased()
        }
       // imageViewGame.image = UIImage(named: "gameBg")
        if let gameImageOriginal = model.gameId?.coverPic?.thumbnail, !gameImageOriginal.isEmpty {
//            imageViewGame.loadImageWithUrl(with: URL(string: gameImageOriginal), placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: nil)
        }
        
        imgUser?.addTapGesture {[weak self] (gesture) in
            
            self?.openUserProfile(id : ^model.senderId?._id)
        }
        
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
      //  lblTime?.text = time
    }
    
    //MARK: - Open User Profile
    func openUserProfile(id : String?) {
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        
        vc.otherUserId = id
         ez.topMostVC?.pushVC(vc)
    }
    
}

