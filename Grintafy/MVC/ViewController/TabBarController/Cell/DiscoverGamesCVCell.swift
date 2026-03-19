//
//  DiscoverGamesCVCell.swift
//  Grintafy
//
//  Created by admin on 03/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class DiscoverGamesCVCell: UICollectionViewCell {
    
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
    @IBOutlet weak var lblJoinPlayerName: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblUsers: UILabel!
    @IBOutlet weak var lblDot: UILabel!
    @IBOutlet weak var belowViewHeight: NSLayoutConstraint!
    @IBOutlet weak var stackViewJoinee: UIStackView!
    @IBOutlet weak var imgJoiner: GrintafyPlayerCardImageView!
    @IBOutlet weak var collectionViewJoinee: UICollectionView!
    @IBOutlet weak var imgGrantifyPlus: UIImageView!
    @IBOutlet weak var belowContentView: UIView!
    @IBOutlet weak var imgClock: UIImageView!
    @IBOutlet weak var imgCoin: UIImageView!
  //  @IBOutlet weak var imgThreeUser: UIImageView!
    @IBOutlet weak var collectionJoineeWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgViewJoining: UIImageView!
    @IBOutlet weak var lblDotTime: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var viewMainCaptainVsCaptain: UIView!
    @IBOutlet weak var viewMainCaptainHeightConstraint: NSLayoutConstraint!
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
  //  @IBOutlet weak var lblFixtureDate: UILabel!
  //  @IBOutlet weak var viiewDateFixture: UIView!
 //   @IBOutlet weak var viewDateFixtureHeightConstraint: NSLayoutConstraint!
 //   @IBOutlet weak var viewMainTrailingConstraint: NSLayoutConstraint!
  //  @IBOutlet weak var viewMainLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblJoinNow: UILabel!
    @IBOutlet weak var lblJoinNowHeightConstraint: NSLayoutConstraint!//36//15
  //  @IBOutlet weak var lblGameTxtFix: UILabel!
    
    @IBOutlet weak var viewTypeStatus: UIView!
    
    @IBOutlet weak var imgLineProgress: UIImageView!
    @IBOutlet weak var lblTotalPlayerNeeded: UILabel!
    @IBOutlet weak var progressPlayerLineWidth: NSLayoutConstraint!
    @IBOutlet weak var imageViewLine: UIImageView!
    @IBOutlet weak var imgViewCircleGreen: UIImageView!
    @IBOutlet weak var imgShirt: UIImageView!
    
    @IBOutlet weak var viewJoineeFriendHeghtConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var stackJoineeBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblDetails: UILabel!
    @IBOutlet weak var lblZero: UILabel!
    @IBOutlet weak var shareGameIcon: UIImageView!
//    @IBOutlet weak var gameTagIcon: UIImageView!
    @IBOutlet weak var imgViewGameShield: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewGameShieldWidthConstraint: NSLayoutConstraint! //30
    @IBOutlet weak var stackViewGameTitleLeadingConstraint: NSLayoutConstraint! //10
    @IBOutlet weak var lblEarnCoinsNew: UILabel!
    @IBOutlet weak var lblGenderr: UILabel!
    @IBOutlet weak var imgViewGenderIcon: UIImageView!
    @IBOutlet weak var btnShare: UIButton!
    
    var collectionDataSource : CollectionViewDataSource?
    var arrProfileBubble : [JoinedPeopleProfilePicURL]?
    var extraFiends = 0
    var arr = [String]()
    var type = ""
    var clouserShare:((Int)->())?
    var comeFromFixture = ""
    var colorPremium :UIColor?
    
    var item : GameDetailData?  {
        didSet {
            if let gameData = item {
                lblDot?.text = "or".localized
                if item?.elite == true{
                    imgGrantifyPlus?.isHidden = false
                }else{
                    imgGrantifyPlus?.isHidden = ^item?.premium == false
                }
                lblShield.text = ^gameData.gameType?.capitalizedFirst().localized
                if(^gameData.gameType?.contains("amateur")) {
//                    if item?.elite == true{
//                        shieldImg.image = UIImage(named: "ic_level_elite_amateur")
//                    }else{
                        shieldImg.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_amateur_plus") : #imageLiteral(resourceName: "ic_level_amateur")
                 //   }
                }else if (^gameData.gameType?.contains("intermediate")) {
//                    if item?.elite == true{
//                        shieldImg.image = UIImage(named: "ic_level_elite_intermediate")
//                    }else{
                        shieldImg.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_intermediate_plus") : #imageLiteral(resourceName: "ic_level_intermediate")
                 //   }
                }else {
//                    if item?.elite == true{
//                        shieldImg.image = UIImage(named: "ic_level_elite_pro")
//                    }else{
                        shieldImg.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_pro_plus") : #imageLiteral(resourceName: "ic_level_pro")
                  //  }
                }
                
                if gameData.settings?.gender == "mixed"{
                    imgViewGenderIcon?.image = UIImage(named: "mixGenderIcon")
                }else if gameData.settings?.gender == "male"{
                    imgViewGenderIcon?.image = UIImage(named: "maleGenderIcon")
                }else{
                    imgViewGenderIcon?.image = UIImage(named: "FemaleGenderIcon")
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                  //  mainView?.layer.cornerRadius = 8
                }
                
                lblGenderr?.text = gameData.settings?.gender

                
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
                imgViewGameShield?.openCardProfile = false
                imgViewGameShield?.data = item?.createdBy
                if let img = item?.createdBy?.profilePicURL?.thumbnail {
                    imgViewGameShield?.updateProfileImage(img)
                } else {
                    imgViewGameShield?.image = ^self.item?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                }
                
                if gameData.settings?.gender == "female"{
                    if ^item?.premium == false{
                        imgViewGameShield?.isFemale = true
                    }else{
                        imgViewGameShield?.isFemale = ^self.item?.isFemale
                    }
                }else{
                    imgViewGameShield?.isFemale = ^self.item?.isFemale
                }
                
                
                
                self.imgViewGameShield?.shield = ^self.item?.shield
              //  self.imgViewGameShield?.isFemale = ^self.item?.isFemale

                
                if item?.elite == true{
                    belowContentView.backgroundColor = UIColor(hexString: "329844")
                }else{
                    ^item?.premium == false ? (belowContentView.backgroundColor = UIColor(hexString: "0D2712"))  : (belowContentView.backgroundColor = UIColor(hexString: "604C11"))
                }
                
                if item?.elite == true{
                    viewTypeStatus.backgroundColor = UIColor(hexString: "42C55A")
                }else{
                    ^item?.premium == false ? (viewTypeStatus.backgroundColor = UIColor(hexString: "42C55A"))  : (viewTypeStatus.backgroundColor = UIColor(hexString: "FEE661"))
                }
                let currency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)

                if item?.elite == true{
                    imgGrantifyPlus?.image = UIImage(named: "ic_grintafy_game_elite_icon")
                    shareGameIcon.image = UIImage(named: "normalShareIcon")
                    imgViewJoining.image = UIImage(named: "Joining People (1)")
                    if gameData.paymentType == "stcPay"{
                        imgCoin?.image = UIImage(named: "creditcard_game_newelite")
                    }else{
                        imgCoin?.image = UIImage(named: "ic_game_cash_newelite")
                    }
               //     imgThreeUser.image = UIImage(named: "UsersThree")
                    imgClock.image = UIImage(named: "ClockEliteIcon")
                    lblTime.textColor = UIColor(hexString: "B3E8BD")
                    colorPremium = UIColor(hexString: "B3E8BD")
                    lblGenderr.textColor = UIColor(hexString: "B3E8BD")
                    lblTimeWeek.textColor = UIColor(hexString: "B3E8BD")
                    lblDotTime.textColor = UIColor(hexString: "604C11")
                    lblDot.textColor = UIColor(hexString: "B3E8BD")
                    lblEarnCoin.textColor = UIColor(hexString: "B3E8BD")
                    lblPaymentType.textColor = UIColor(hexString: "B3E8BD")
                    lblJoinPlayerName.textColor = UIColor(hexString: "B3E8BD")
                    lblUsers.textColor = UIColor(hexString: "329844")
                    lblShield.textColor = UIColor(hexString: "B3E8BD")
                    mainView.borderColor = UIColor.colorLightGreen
                    mainView.borderWidth = 1
                    lblZero.textColor = UIColor(hexString: "B3E8BD")
                    lblDetails.textColor = UIColor.white
                    lblTotalPlayerNeeded.textColor = UIColor(hexString: "B3E8BD")
                    
                    imgShirt.image = UIImage(named: "tshirtGameNewElite")
                    imgViewCircleGreen.image = UIImage(named: "circleEliteNewIcomss")
                    imgLineProgress.image = UIImage(named: "LineFillProgressTryNewElite")
                    
                    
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
                      if coinData?.gameEnabled == true {
                          let coinOnline = UserSingleton.shared.menuModal?.coins?.game?.online
                          //                    lblEarnCoin.text = "Earn".localized + " \(coinOnline ?? 0) " + "Coin".localized
                          lblEarnCoin.attributedText = attributedText //"Pay".localized + " \(coinOnline ?? 0) " + "Coin".localized
                          lblDot?.isHidden = false
                          lblEarnCoin?.isHidden = false
                      }else{
                          lblDot?.isHidden = true
                          lblEarnCoin?.isHidden = true
                      }
                      
                      if ^item?.currencyId?.nameEn == "SAR"{
                          let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                          lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                            text: "\(^item?.price)",
                            icon: "\u{e900}",
                            textFont: textFont,
                            iconSize: 12,
                            textColor: colorPremium ?? .white,
                            textLast: "Online".localized
                          )
                      }else{
                          lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Online".localized
                      }

                     // lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Online".localized

                  }else{
                      let coinCash = UserSingleton.shared.menuModal?.coins?.game?.cash
                      //lblEarnCoin.text = "Earn".localized + " \(coinCash ?? 0) " + "Coin".localized
                      
                      //lblEarnCoin.text = "Pay".localized + " \(coinCash ?? 0) " + "Coin".localized
                      
                      lblEarnCoin.attributedText = attributedText
                      
                      if ^item?.currencyId?.nameEn == "SAR"{
                          let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                          lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                            text: "\(^item?.price)",
                            icon: "\u{e900}",
                            textFont: textFont,
                            iconSize: 12,
                            textColor: colorPremium ?? .white,
                            textLast: "Cash".localized
                          )
                      }else{
                          lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Cash".localized
                      }
                      
                 //     lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Cash".localized
                      lblDot?.isHidden = true
                      lblEarnCoin?.isHidden = true
                  }
                }else if ^item?.premium == false{
                  //  gameTagIcon.image = UIImage(named: "ic_fixture_game")
               //     lblGameTxtFix.textColor = UIColor(hexString: "B3E8BD")
                    shareGameIcon.image = UIImage(named: "normalShareIcon")
                    imgViewJoining.image = UIImage(named: "Joining People (1)")
                    if gameData.paymentType == "stcPay"{
                         imgCoin?.image = UIImage(named: "CreditCardNewIconss")
                        /*if let imagePath = Bundle.main.path(forResource: "CreditCardNewIconss123", ofType: "webp") {
                            let imageURL = URL(fileURLWithPath: imagePath)
                            imgCoin?.sd_setImage(with: imageURL)
                        }*/
                    }else{
                        imgCoin?.image = UIImage(named: "ic_game_cash")
                    }
                    //     imgThreeUser.image = UIImage(named: "UsersThree")
                    imgClock.image = UIImage(named: "Clock")
                    lblTime.textColor = UIColor(hexString: "B3E8BD")
                    colorPremium = UIColor(hexString: "B3E8BD")
                    lblGenderr.textColor = UIColor(hexString: "B3E8BD")
                    lblTimeWeek.textColor = UIColor(hexString: "B3E8BD")
                    lblDotTime.textColor = UIColor(hexString: "B3E8BD")
                    lblDot.textColor = UIColor(hexString: "B3E8BD")
                    lblEarnCoin.textColor = UIColor(hexString: "B3E8BD")
                    lblPaymentType.textColor = UIColor(hexString: "B3E8BD")
                    lblJoinPlayerName.textColor = UIColor(hexString: "B3E8BD")
                    lblUsers.textColor = UIColor.white//UIColor(hexString: "B3E8BD")
                    lblShield.textColor = UIColor(hexString: "B3E8BD")
                    mainView.borderColor = UIColor.clear
                    mainView.borderWidth = 0
                    lblZero.textColor = UIColor(hexString: "B3E8BD")
                    lblDetails.textColor = UIColor.white
                    lblTotalPlayerNeeded.textColor = UIColor(hexString: "B3E8BD")
                    
                    imgShirt.image = UIImage(named: "ic_tshirt_green_new")
                    imgViewCircleGreen.image = UIImage(named: "circleGreeNewIcomss")
                    imgLineProgress.image = UIImage(named: "LineFillProgressTry")
                    
                    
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
                      if coinData?.gameEnabled == true {
                          let coinOnline = UserSingleton.shared.menuModal?.coins?.game?.online
                          //                    lblEarnCoin.text = "Earn".localized + " \(coinOnline ?? 0) " + "Coin".localized
                          lblEarnCoin.attributedText = attributedText //"Pay".localized + " \(coinOnline ?? 0) " + "Coin".localized
                          lblDot?.isHidden = false
                          lblEarnCoin?.isHidden = false
                      }else{
                          lblDot?.isHidden = true
                          lblEarnCoin?.isHidden = true
                      }
                      if ^item?.currencyId?.nameEn == "SAR"{
                          let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                          lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                            text: "\(^item?.price)",
                            icon: "\u{e900}",
                            textFont: textFont,
                            iconSize: 12,
                            textColor: colorPremium ?? .white,
                            textLast: "Online".localized
                          )
                      }else{
                          lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Online".localized
                      }
                      
                   //   lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Online".localized
   
                  }else{
                      let coinCash = UserSingleton.shared.menuModal?.coins?.game?.cash
                      //lblEarnCoin.text = "Earn".localized + " \(coinCash ?? 0) " + "Coin".localized
                      
                      //lblEarnCoin.text = "Pay".localized + " \(coinCash ?? 0) " + "Coin".localized
                      
                      lblEarnCoin.attributedText = attributedText
                      
                      
                      if ^item?.currencyId?.nameEn == "SAR"{
                          let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                          lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                            text: "\(^item?.price)",
                            icon: "\u{e900}",
                            textFont: textFont,
                            iconSize: 12,
                            textColor: colorPremium ?? .white,
                            textLast: "Cash".localized
                          )
                      }else{
                          lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Cash".localized
                      }
                      
                      
                      //lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Cash".localized
                      lblDot?.isHidden = true
                      lblEarnCoin?.isHidden = true
                  }
                    
                    
                }else{
               //     gameTagIcon.image = UIImage(named: "ic_fixture_game_premium")
                 //   lblGameTxtFix.textColor = UIColor(hexString: "FFEBB7")
                    lblTime.textColor = UIColor(hexString: "FFEBB7")
                    colorPremium = UIColor(hexString: "FFEBB7")
                    lblTimeWeek.textColor = UIColor(hexString: "FFEBB7")
                    lblDotTime.textColor = UIColor(hexString: "FFEBB7")
                    lblDot.textColor = UIColor(hexString: "FFEBB7")
                    lblGenderr.textColor = UIColor(hexString: "FFEBB7")
                    lblEarnCoin.textColor = UIColor(hexString: "FFEBB7")
                    lblPaymentType.textColor = UIColor(hexString: "FFEBB7")
                    lblJoinPlayerName.textColor = UIColor(hexString: "FFEBB7")
                    lblUsers.textColor = UIColor.black//UIColor(hexString: "604C11")
                    lblShield.textColor = UIColor(hexString: "FFEBB7")
                    imgViewJoining.image = UIImage(named: "Joining People (2)")
//                    imgCoin.image = UIImage(named: "ic_coin_new_premium")
                    if gameData.paymentType == "stcPay"{
                        imgCoin?.image = UIImage(named: "ic_online_game_new")
                    }else{
                        imgCoin?.image = UIImage(named: "ic_game_cash_premium")
                    }
            //        imgThreeUser.image = UIImage(named: "ic_joined_count_premium")
                    imgClock.image = UIImage(named: "Clock Yellow")
                    mainView.borderColor = UIColor.clear //UIColor(hexString: "D1AD46")
                    mainView.borderWidth = 0//1
                    lblZero.textColor = UIColor(hexString: "FFEBB7")
                    lblDetails.textColor = UIColor.black
                    lblTotalPlayerNeeded.textColor = UIColor(hexString: "FFEBB7")
                    
                    imgShirt.image = UIImage(named: "ic_tshirt_gold_new")
                    imgViewCircleGreen.image = UIImage(named: "circlePremiumNewIcomss")
                    imgLineProgress.image = UIImage(named: "LineFillPremiumProgressTry")
                    shareGameIcon.image = UIImage(named: "premiumShareIcon")
                    
                    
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
                  
                  
                    lblEarnCoinsNew.textColor = UIColor(hexString: "FFEBB7")
                  if gameData.paymentType == "stcPay"{
                      if coinData?.gameEnabled == true {
                          let coinOnline = UserSingleton.shared.menuModal?.coins?.game?.online
                          //                    lblEarnCoin.text = "Earn".localized + " \(coinOnline ?? 0) " + "Coin".localized
                          lblEarnCoin.attributedText = attributedText //"Pay".localized + " \(coinOnline ?? 0) " + "Coin".localized
                          lblDot?.isHidden = false
                          lblEarnCoin?.isHidden = false
                      }else{
                          lblDot?.isHidden = true
                          lblEarnCoin?.isHidden = true
                      }
                      if ^item?.currencyId?.nameEn == "SAR"{
                          let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                          lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                            text: "\(^item?.price)",
                            icon: "\u{e900}",
                            textFont: textFont,
                            iconSize: 12,
                            textColor: colorPremium ?? .white,
                            textLast: "Online".localized
                          )
                      }else{
                          lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Online".localized
                      }

                     // lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Online".localized

                  }else{
                      let coinCash = UserSingleton.shared.menuModal?.coins?.game?.cash
                      //lblEarnCoin.text = "Earn".localized + " \(coinCash ?? 0) " + "Coin".localized
                      
                      //lblEarnCoin.text = "Pay".localized + " \(coinCash ?? 0) " + "Coin".localized
                      
                      lblEarnCoin.attributedText = attributedText
                      
                      if ^item?.currencyId?.nameEn == "SAR"{
                          let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                          lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                            text: "\(^item?.price)",
                            icon: "\u{e900}",
                            textFont: textFont,
                            iconSize: 12,
                            textColor: colorPremium ?? .white,
                            textLast: "Cash".localized
                          )
                      }else{
                          lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Cash".localized
                      }
                      
                    //  lblPaymentType?.text = "\(^item?.price) \(^currency) " + "Cash".localized
                      lblDot?.isHidden = true
                      lblEarnCoin?.isHidden = true
                  }
                    
                    
                    
                }
                lblJoinNow?.text = "Join Now".localized
                lblGameTitle.text = item?.title
                lblGameDesc.text = item?.address
               // lblPaymentType.text = "\(String(describing: gameData.price))"
                if let img = item?.coverPic?.original {
                    let imgUrl = URL(string : img)
                    imgGame.sd_setImage(with: imgUrl)
                }
                
                if gameData.paymentType == "stcPay"{
                    let coinOnline = UserSingleton.shared.menuModal?.coins?.game?.online
                    lblEarnCoinsNew.text = "Earn".localized + " \(coinOnline ?? 0) " + "Coin".localized
                }else{
                    let coinCash = UserSingleton.shared.menuModal?.coins?.game?.cash
                    lblEarnCoinsNew.text = "Earn".localized + " \(coinCash ?? 0) " + "Coin".localized
                }

               // lblDot.text = ""
                if let distance = gameData.distance {
                    lblDistance.text = String(format: "%.1f", distance/1000) + " " + "kmAway".localized
                }
                if let date = item?.dateWithTime {
                    let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(date) ?? 0)/1000))
                    let isToday =  ^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
                    if let timeExpiry = item?.expiryTime {
                        let Time12 = date.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        let Timeexpiry1 = String(timeExpiry).miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        lblTime.text = Time12 + "-" + Timeexpiry1
                    }
                }
                
           //     lblUsers.text = "\(^gameData.joinedCount)/\(^gameData.playersNeeded)"
                
                
                lblUsers.text = "\(^gameData.joinedCount)" //"\(^gameData.joinedCount)/\(^gameData.playersNeeded)"
                lblTotalPlayerNeeded?.text = "\(^gameData.playersNeeded)"
                
//                let lineWidth = self.imageViewLine.frame.width
                
                if comeFromFixture == "fixture"{
                    var lineWidth = Screen.WIDTH - 114//self.frame.width - 114
                    
                    if gameData.joinedCount ?? 0 > 9 {
                        lineWidth = Screen.WIDTH - 120
                    }
                    
                    let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                    if gameData.joinedCount == gameData.playersNeeded {
                        progressPlayerLineWidth.constant = totalLineWidth - 10
                    }else{
                        progressPlayerLineWidth.constant = totalLineWidth
                    }
                    
                }else if comeFromFixture == "Play Game" {
                  /*  let lineWidth = Screen.WIDTH - 114
                    //let lineWidth = self.frame.width - 92
                    
                    let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                    if gameData.joinedCount == gameData.playersNeeded {
                        progressPlayerLineWidth.constant = totalLineWidth - 10
                    }else{
                        progressPlayerLineWidth.constant = totalLineWidth
                    }*/
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [self] in
                        let lineWidth = self.imageViewLine.frame.width
                        
                        let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                        if gameData.joinedCount == gameData.playersNeeded {
                            progressPlayerLineWidth.constant = totalLineWidth - 10
                        }else{
                            progressPlayerLineWidth.constant = totalLineWidth
                        }
                    }
                }else{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [self] in
                        let lineWidth = self.imageViewLine.frame.width
                        
                        let totalLineWidth = (CGFloat(gameData.joinedCount ?? 0) / CGFloat(gameData.playersNeeded ?? 0)) * lineWidth
                        if gameData.joinedCount == gameData.playersNeeded {
                            progressPlayerLineWidth.constant = totalLineWidth - 10
                        }else{
                            progressPlayerLineWidth.constant = totalLineWidth
                        }
                    }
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
                
                if gameData.captainVsCaptain == true || gameData.captainSet == true {
                    
                    self.imgViewGameShieldWidthConstraint.constant = 0 //30
                    self.stackViewGameTitleLeadingConstraint.constant = 0 //10
                    
                }else{
                    self.imgViewGameShieldWidthConstraint.constant = 30
                    self.stackViewGameTitleLeadingConstraint.constant = 10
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
                    
                    if gameData.teamB?.count == 0{
                        if gameData.isCreator == false{
                            lblJoinNow.isHidden = false
                            lblJoinNowHeightConstraint.constant = 36
                        }else{
                            lblJoinNow.isHidden = true
                            lblJoinNowHeightConstraint.constant = 8
                        }
                    }else{
                        lblJoinNow.isHidden = true
                    }
                    
                    if gameData.teamA?.count == 1{
                      //  imgViewCaptain.isRedShield = true
                        imgViewCaptain.data = gameData.teamA?[0].playerId
                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                        
                        if gameData.settings?.gender == "female"{
                            if ^item?.premium == false{
                                imgViewCaptain?.isFemale = true
                            }else{
                                imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                            }
                            imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                            imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                        }else{
                            imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                            imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                            imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        }
                        
                        imgViewCaptainrightback1.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptainrightback1.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                  
                        imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamA?.count == 2{
                       // imgViewCaptain.isRedShield = true
                        imgViewCaptain.data = gameData.teamA?[0].playerId
                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                        
                        if gameData.settings?.gender == "female"{
                            if ^item?.premium == false{
                                imgViewCaptain?.isFemale = true
                                imgViewCaptainrightback1?.isFemale = true
                            }else{
                                imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                                imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                            }
                          
                            imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                        }else{
                            imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                            imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                            imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        }
                        
                       // imgViewCaptainrightback1.isRedShield = true
                        imgViewCaptainrightback1.data = gameData.teamA?[1].playerId
                        imgViewCaptainrightback1.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
                       
                        imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamA?.count ?? 0 >= 3{
                       // imgViewCaptain.isRedShield = true
                        imgViewCaptain.data = gameData.teamA?[0].playerId
                        imgViewCaptain.updateProfileImage(^gameData.teamA?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain?.shield = ^gameData.teamA?[0].playerId?.shield
                       
                        
                        if gameData.settings?.gender == "female"{
                            if ^item?.premium == false{
                                imgViewCaptain?.isFemale = true
                                imgViewCaptainrightback1?.isFemale = true
                                imgViewCaptainRightBack2?.isFemale = true
                            }else{
                                imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                                imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                                imgViewCaptainRightBack2?.isFemale = ^gameData.teamA?[2].playerId?.isFemale
                            }
                        }else{
                            imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                            imgViewCaptainrightback1?.isFemale = ^gameData.teamA?[1].playerId?.isFemale
                            imgViewCaptainRightBack2?.isFemale = ^gameData.teamA?[2].playerId?.isFemale
                        }
                        
                        
                       // imgViewCaptainrightback1.isRedShield = true
                        imgViewCaptainrightback1.data = gameData.teamA?[1].playerId
                        imgViewCaptainrightback1.updateProfileImage(^gameData.teamA?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptainrightback1?.shield = ^gameData.teamA?[1].playerId?.shield
                      
                        
                      //  imgViewCaptainRightBack2.isRedShield = true
                        imgViewCaptainRightBack2.data = gameData.teamA?[2].playerId
                        imgViewCaptainRightBack2.updateProfileImage(^gameData.teamA?[2].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptainRightBack2?.shield = ^gameData.teamA?[2].playerId?.shield
                      
                    }
                    
                    if gameData.teamB?.count == 1{
                       // imgViewCaptain2.isRedShield = true
                        imgViewCaptain2.data = gameData.teamB?[0].playerId
                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                      
                        
                        if gameData.settings?.gender == "female"{
                            if ^item?.premium == false{
                                imgViewCaptain2?.isFemale = true
                            }else{
                                imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                            }
                            imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                            
                            
                            imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                        }else{
                            imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                            imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                            
                            
                            imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        }
                        
                     
                        imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                 
                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamB?.count == 2{
                       // imgViewCaptain2.isRedShield = true
                        imgViewCaptain2.data = gameData.teamB?[0].playerId
                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
//                        imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                        
                       // imgViewLeftback1Captain.isRedShield = true
                        imgViewLeftback1Captain.data = gameData.teamB?[1].playerId
                        imgViewLeftback1Captain.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
                     
                        
                        
                        if gameData.settings?.gender == "female"{
                            
                            if ^item?.premium == false{
                                imgViewCaptain2?.isFemale = true
                                imgViewLeftback1Captain?.isFemale = true
                            }else{
                                imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                                imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                            }
                            
                            
                            imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                        }else{
                            imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                            imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                            imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        }
                        
                    
                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                    }else if gameData.teamB?.count ?? 0 >= 3{
                      //  imgViewCaptain2.isRedShield = true
                        imgViewCaptain2.data = gameData.teamB?[0].playerId
                        imgViewCaptain2.updateProfileImage(^gameData.teamB?[0].playerId?.profilePicURL?.thumbnail)
                        imgViewCaptain2?.shield = ^gameData.teamB?[0].playerId?.shield
                       
                        
                       // imgViewLeftback1Captain.isRedShield = true
                        imgViewLeftback1Captain.data = gameData.teamB?[1].playerId
                        imgViewLeftback1Captain.updateProfileImage(^gameData.teamB?[1].playerId?.profilePicURL?.thumbnail)
                        imgViewLeftback1Captain?.shield = ^gameData.teamB?[1].playerId?.shield
                     
                        
                        // imgViewLeftback2Captain.isRedShield = true
                        imgViewLeftback2Captain.data = gameData.teamB?[2].playerId
                        imgViewLeftback2Captain.updateProfileImage(^gameData.teamB?[2].playerId?.profilePicURL?.thumbnail)
                        imgViewLeftback2Captain?.shield = ^gameData.teamB?[2].playerId?.shield
                        
                        
                        
                        if gameData.settings?.gender == "female"{
                            
                            if ^item?.premium == false{
                                imgViewCaptain2?.isFemale = true
                                imgViewLeftback1Captain?.isFemale = true
                                imgViewLeftback2Captain?.isFemale = true
                            }else{
                                imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                                imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                                imgViewLeftback2Captain?.isFemale = ^gameData.teamB?[2].playerId?.isFemale
                            }
                            
                        }else{
                            imgViewCaptain2?.isFemale = ^gameData.teamB?[0].playerId?.isFemale
                            imgViewLeftback1Captain?.isFemale = ^gameData.teamB?[1].playerId?.isFemale
                            imgViewLeftback2Captain?.isFemale = ^gameData.teamB?[2].playerId?.isFemale
                        }
                        
                    }else{
                        
                        if gameData.settings?.gender == "female"{
                            imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                            imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                            imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                            
                        }else{
                            
                            imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                            imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                            imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                            
                        }
                        
                  
                        imgViewCaptain2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewCaptain2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                     
                        imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                     
                        imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
                        
                    }
                }else{
                    viewMainCaptainVsCaptain.isHidden = true
                    viewMainCaptainHeightConstraint.constant = 0
                }
            }
            
//            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(item?.dateWithTime ?? "0") ?? 0)/1000))
//            if Calendar.current.isDateInToday(dateVar) {
//                if L102Language.isRTL {
//                    lblTimeWeek?.text =  "Today".localized
//                }
//                else {
//                    lblTimeWeek?.text =  "Today".localized
//                }
//            }else{
                let weekday = item?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                    , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                if L102Language.isRTL {
                    lblTimeWeek?.text =  ^weekday
                }
                else {
                    lblTimeWeek?.text =  ^weekday
                }
          //  }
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
                
                configureViewGameCell()
//                collectionViewJoinee.dataSource = collectionDataSource
//                collectionViewJoinee.delegate = collectionDataSource
//                collectionViewJoinee.reloadData()
            }
            
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
     //   configureCollectionView()
        configureCollectionView()
    }
    
    
    
    func timeSet(time : String?) {
        
        // lblTime?.text = time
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
    func configureCollectionView () {
        collectionViewJoinee.registerNibCollectionCell(nibName: CellIdentifiers.profileBubbleCollectionCell.rawValue)
        collectionDataSource = CollectionViewDataSourceDiscover(items: arr, collectionView: collectionViewJoinee, cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue, headerIdentifier: "", cellHeight: 10, cellWidth: 13, configureCellBlock: { [weak self] (cell, item, indexPath) in
//        collectionDataSource = CollectionViewDataSourceDiscoverActiveGames.init(items: arrProfileBubble , collectionView: collectionViewJoinee, cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue, headerIdentifier: nil, cellHeight: 20, cellWidth: 16, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            
            guard let cell = cell as? profileBubbleCollectionCell else { return }
            
            if let itemm = self?.arrProfileBubble{
                if indexPath?.row == 0{
                    if self?.arrProfileBubble?.count ?? 0 > 0{
                        cell.imageViewPlayerPic.data = self?.arrProfileBubble?[0]
                        cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[0].profilePicURL?.thumbnail ?? "")
                        cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[0].shield
                        cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[0].isFemale
//                        cell.imageViewPlayerPic?.frame = "join_player"
                    }
                }else if indexPath?.row == 1{
                    if self?.arrProfileBubble?.count == 2{
                        cell.imageViewPlayerPic.data = self?.arrProfileBubble?[1]
                        cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[1].profilePicURL?.thumbnail ?? "")
                        cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[1].shield
                        cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[1].isFemale
                    }
                }
                
                if self?.extraFiends ?? 0 > 1{
                    if let name1 = self?.arrProfileBubble?[0].userName{
                        if let name2 = self?.arrProfileBubble?[1].userName{
                            if let count1 = self?.extraFiends {
                                self?.lblJoinPlayerName.text = name1 + ", " + name2 + " and ".localized + "\(count1) " + "other friends joined this game".localized
                            }
                        }
                    }

                }else if self?.extraFiends == 1{
                    
                    if let name1 = self?.arrProfileBubble?[0].userName{
                        if let name2 = self?.arrProfileBubble?[1].userName{
                            if let count1 = self?.extraFiends {
                                self?.lblJoinPlayerName.text = name1 + ", " + name2 + " and ".localized + "\(count1) " + "other friend joined this game".localized
                            }
                        }
                    }
 
                }else{
                    if self?.arrProfileBubble?.count ?? 0 == 1{
                        if let name1 = self?.arrProfileBubble?[0].userName{
                            self?.lblJoinPlayerName.text = name1 + " joined this game".localized
                        }
                        
                    }else if self?.arrProfileBubble?.count ?? 0 == 2{
                        if let name1 = self?.arrProfileBubble?[0].userName{
                            if let name2 = self?.arrProfileBubble?[1].userName{
                                self?.lblJoinPlayerName.text = name1 + " and " + name2 + " joined this game".localized
                            }
                        }
                    }
                }
                
                
                // let modal = itemm[indexPath!.row]
                
                    // if let modal = item as? JoinedPeopleProfilePicURL {
                    cell.lblCount.text = ""
                    print(indexPath?.row)
                    // print(self?.arrProfileBubble?.count ?? 0)
                
                    
                    //                cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                if self?.extraFiends ?? 0 > 0 {
                        //                    if indexPath?.row == (self?.arrProfileBubble?.count ?? 0)-2 && self?.arrProfileBubble?.count ?? 0 != 5{
                        if indexPath?.row == 2 {
                            
//                            cell.imageViewPlayerPic.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "join_player")
//                            cell.imageViewPlayerPic.borderLayerColor = UIColor.white
//                            cell.imageViewPlayerPic.image =  UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                            
                            cell.imageViewPlayerPic.data = ManualImageData(image: UIImage.image(with: UIColor(hexString: "42C55A")), isFemale: false, frame: "join_player")
                            
                            cell.imageViewPlayerPic.image =  UIImage.image(with: UIColor(hexString: "42C55A"))
            
                                let count = (self?.item?.friends?.count)!
                            cell.lblCount.text = "+" + (self?.extraFiends.toString ?? "")
  
                        }else {

                        }
                    }else {

                    }
                   cell.imageViewPlayerPic.borderLayerColor = .white//AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            }
            self?.collectionViewJoinee.bringSubviewToFront(cell)
            
            }, aRowSelectedListener: { (indexPath, item) in
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            if let cell1 = self?.collectionViewJoinee.cellForItem(at: indexPath) {
                self?.collectionViewJoinee.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
        })
        
        
        self.collectionViewJoinee.dataSource = collectionDataSource
        self.collectionViewJoinee.delegate   = collectionDataSource
    }
    
    
    func configureViewGameCell () {
        collectionDataSource?.items = arr
        collectionViewJoinee.reloadData()
    }
    
    @IBAction func shareClicked(_ sender: UIButton) {
        clouserShare?(sender.tag)
    }
}
