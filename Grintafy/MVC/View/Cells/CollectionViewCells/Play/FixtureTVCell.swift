//
//  FixtureTVCell.swift
//  Grintafy
//
//  Created by admin on 17/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class FixtureTVCell: UITableViewCell {
    
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblGameText: UILabel!
    @IBOutlet weak var btnCheckGames: UIButton!
    @IBOutlet weak var btnCreateGame: UIButton!
    
    var checkGameAction:((Int)->())?
    
    var item : GameDetailData?  {
        didSet {
            
            if let gameData = item {
               // lblGameText.text = item?.title
            }
            
           /* if let gameData = item {
                imgGrantifyPlus?.isHidden = ^item?.premium == false
                lblShield.text = ^gameData.gameType?.capitalizedFirst()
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
                    lblJoinPlayerName.textColor = UIColor(hexString: "B3E8BD")
                    lblUsers.textColor = UIColor(hexString: "B3E8BD")
                    lblShield.textColor = UIColor(hexString: "B3E8BD")
                    mainView.borderColor = UIColor.clear
                    mainView.borderWidth = 0
                }else{
                    lblTime.textColor = UIColor(hexString: "FFEBB7")
                    lblTimeWeek.textColor = UIColor(hexString: "FFEBB7")
                    lblDotTime.textColor = UIColor(hexString: "FFEBB7")
                    lblPaymentType.textColor = UIColor(hexString: "FFEBB7")
                    lblJoinPlayerName.textColor = UIColor(hexString: "FFEBB7")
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
                        let Time12 = date.miliSecondToDateStringWithLocale(format: "HH:mm" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "HH:mm" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        lblTime.text = Time12 + "-" + Timeexpiry1
                    }
                    lblUsers.text = "\(^gameData.joined)/\(^gameData.playersNeeded)"
                }
                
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
                
                
                if gameData.captainVsCaptain == true || gameData.captainSet == true{
                 
                    viewMainCaptainVsCaptain.isHidden = false
                    viewMainCaptainHeightConstraint.constant = 111
                    
                    if gameData.teamAScore == nil {
                        lblScoreCardFirstCaptain.text = ""
                        lblScoreCardSecondCaptain.text = ""
                        captainRightViewLeadingConstraint.constant = 28.33
                        captainLeftViewTrailingConstraint.constant = 28.33
                    }else{
                        lblScoreCardFirstCaptain.text = "\(gameData.teamAScore ?? 0)"
                        lblScoreCardSecondCaptain.text = "\(gameData.teamBScore ?? 0)"
                        captainRightViewLeadingConstraint.constant = 0
                        captainLeftViewTrailingConstraint.constant = 0
                    }
                    
                    if gameData.teamB?.count == 0{
                        lblQuestionMark.isHidden = false
                    }else{
                        lblQuestionMark.isHidden = true
                    }
                    
                    if gameData.teamA?.count == 1{
                      //  imgViewCaptain.isRedShield = true
                        imgViewCaptain.data = gameData.teamA?[0].playerId
                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                        imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                        
                        imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewCaptainrightback1.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptainrightback1.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                        imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamA?.count == 2{
                       // imgViewCaptain.isRedShield = true
                        imgViewCaptain.data = gameData.teamA?[0].playerId
                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                        imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                        
                       // imgViewCaptainrightback1.isRedShield = true
                        imgViewCaptainrightback1.data = gameData.teamA?[1].playerId
                        imgViewCaptainrightback1.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
                        imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                        
                        imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamA?.count ?? 0 >= 3{
                       // imgViewCaptain.isRedShield = true
                        imgViewCaptain.data = gameData.teamA?[0].playerId
                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                        imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                        
                       // imgViewCaptainrightback1.isRedShield = true
                        imgViewCaptainrightback1.data = gameData.teamA?[1].playerId
                        imgViewCaptainrightback1.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
                        imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                        
                      //  imgViewCaptainRightBack2.isRedShield = true
                        imgViewCaptainRightBack2.data = gameData.teamA?[2].playerId
                        imgViewCaptainRightBack2.updateProfileImage(^gameData.teamA?[2].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptainRightBack2?.shield = ^gameData.teamA?[2].playerId?.shield
                        imgViewCaptainRightBack2?.isFemale = ^gameData.teamA?[2].playerId?.isFemale
                    }
                    
                    if gameData.teamB?.count == 1{
                       // imgViewCaptain2.isRedShield = true
                        imgViewCaptain2.data = gameData.teamB?[0].playerId
                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                        imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                        
                        imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                        imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamB?.count == 2{
                       // imgViewCaptain2.isRedShield = true
                        imgViewCaptain2.data = gameData.teamB?[0].playerId
                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                        imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                        
                       // imgViewLeftback1Captain.isRedShield = true
                        imgViewLeftback1Captain.data = gameData.teamB?[1].playerId
                        imgViewLeftback1Captain.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
                        imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                        
                        imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamB?.count ?? 0 >= 3{
                      //  imgViewCaptain2.isRedShield = true
                        imgViewCaptain2.data = gameData.teamB?[0].playerId
                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                        imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                        
                       // imgViewLeftback1Captain.isRedShield = true
                        imgViewLeftback1Captain.data = gameData.teamB?[1].playerId
                        imgViewLeftback1Captain.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
                        imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                        
                       // imgViewLeftback2Captain.isRedShield = true
                        imgViewLeftback2Captain.data = gameData.teamB?[2].playerId
                        imgViewLeftback2Captain.updateProfileImage(^gameData.teamB?[2].playerId?.profilePicURL?.thumbnail)
                        imgViewLeftback2Captain?.shield = ^gameData.teamB?[2].playerId?.shield
                        imgViewLeftback2Captain?.isFemale = ^gameData.teamB?[2].playerId?.isFemale
                    }else{
                        imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewCaptain2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptain2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                        imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                        imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                    }
                }else{
                    viewMainCaptainVsCaptain.isHidden = true
                    viewMainCaptainHeightConstraint.constant = 0
                }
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
                arrProfileBubble = item?.friends
           // }
//            self.arrProfileBubble =  item?.joinees
            arr.removeAll()
            if arrProfileBubble?.count ?? 0 > 0{
                extraFiends = item?.extraFriends ?? 0
                if extraFiends > 0{
                    arr.append("1")
                    arr.append("2")
                    arr.append("3")
                    collectionJoineeWidthConstraint.constant = 45
                }else if arrProfileBubble?.count == 1{
                    arr.append("1")
                 collectionJoineeWidthConstraint.constant = 20
                }else if arrProfileBubble?.count == 2 {
                    arr.append("1")
                    arr.append("2")
                    collectionJoineeWidthConstraint.constant = 33
                }
          
                collectionViewJoinee.reloadData()
            }*/
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        if UserSingleton.isClubAccount == true{
            btnCheckGames?.isHidden = true
            btnCreateGame?.setTitle("Create a tryout".localized, for: .normal)
        }else{
            btnCreateGame?.setTitle("Create Game".localized, for: .normal)
            btnCheckGames?.setTitle("Check Games".localized, for: .normal)
        }
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
    @IBAction func btnCheckGameClick(_ sender: UIButton) {
        checkGameAction?(sender.tag)
    }
}
