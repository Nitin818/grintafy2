//
//  GameCreationSuccessViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 07/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class GameCreationSuccessViewController: BaseViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var imageViewGameBG: UIImageView!
    @IBOutlet weak var lblJoinedCount: UILabel!
    @IBOutlet weak var lblGameLevel: UILabel!
    @IBOutlet weak var imageViewGameLevel: UIImageView!
    @IBOutlet weak var lblPaymentType: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblToday: UILabel!
    @IBOutlet weak var lblKmAway: UILabel!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblFieldAddress: UILabel!
    @IBOutlet weak var viewGameHeightConstraint: NSLayoutConstraint! //187//290
    @IBOutlet weak var viewCaptainMain: UIView!
    @IBOutlet weak var viewCaptainMainHeightConstraint: NSLayoutConstraint! //111
    @IBOutlet weak var imgViewCaptain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainrightback1: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainRightBack2: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblVS: UILabel!
    @IBOutlet weak var imgViewCaptain2: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback1Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewLeftback2Captain: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelSuccessful: UILabel!
    @IBOutlet weak var buttonEditGameTryout: UIButton!
    @IBOutlet weak var imgPaymentIcon: UIImageView!
    @IBOutlet weak var lblJoinNow: UILabel!
    @IBOutlet weak var lblJoinNowHeightConstraint: NSLayoutConstraint!//36//15
    @IBOutlet weak var lblQuestionMark: UILabel!
    
    // MARK: - Properties
    var gameDetailData:GameDetailData?
    var comeFrom: Comefrom?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setData()
        localizationHandle()
    }
    
    
    func setData() {
        
        if let gameData = gameDetailData {
            lblJoinNow?.text = "Join Now".localized
            lblGameTitle?.text = gameData.title
            
            
            guard let lat = gameData.location?[1] , let long = gameData.location?[0] else {return}
            
            Utility.shared.calculateAddress(lat: lat, long: long) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
                
              //  if !(city?.isEmpty ?? true) {
                    
                    self?.lblFieldAddress.text = ^fullAddress
                    
               // }
                
            }
            
            if let distance = gameData.distance {
                
                lblKmAway.text = String(format: "%.1f", distance/1000) + " " + "kmAway".localized
            }
            
            let currency = L102Language.isRTL ? (^gameData.currencyId?.nameAr) : (^gameData.currencyId?.nameEn)
            if gameData.paymentType == "stcPay"{
                imgPaymentIcon?.image = UIImage(named: "CreditCardNewIconss")
               // lblPaymentType?.text = "\(^gameData.price) \(^currency) " + "Online".localized
                
                if ^gameData.currencyId?.nameEn == "SAR"{
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "\(^gameData.price)",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: UIColor(hexString: "B3E8BD"),
                      textLast: "Online".localized
                    )
                }else{
                    lblPaymentType?.text = "\(^gameData.price) \(^currency) " + "Online".localized

                }
                
                
                
            }else{
                imgPaymentIcon?.image = UIImage(named: "ic_game_cash")
               // lblPaymentType?.text = "\(^gameData.price) \(^currency) " + "Cash".localized
                
                
                if ^gameData.currencyId?.nameEn == "SAR"{
                    let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
                    lblPaymentType?.attributedText = NSAttributedString.withTextAndIcon(
                      text: "\(^gameData.price)",
                      icon: "\u{e900}",
                      textFont: textFont,
                      iconSize: 12,
                      textColor: UIColor(hexString: "B3E8BD"),
                      textLast: "Cash".localized
                    )
                }else{
                    lblPaymentType?.text = "\(^gameData.price) \(^currency) " + "Cash".localized

                }
                
            }
            
            
//            if gameData.paymentType == "stcPay"{
//                lblPaymentType?.text = "Pay Online".localized
//            }else{
//                lblPaymentType?.text = "Pay Cash".localized
//            }
            
            
            lblGameLevel.text = ^gameData.gameType?.capitalizedFirst().localized
            
            if(^gameData.gameType?.contains("amateur")) {
                
//                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_amateur_plus") : #imageLiteral(resourceName: "ic_level_amateur")
                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_amateur") : #imageLiteral(resourceName: "ic_level_amateur")

                
            }else if (^gameData.gameType?.contains("intermediate")) {
                
//                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_intermediate_plus") : #imageLiteral(resourceName: "ic_level_intermediate")
                
                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_intermediate") : #imageLiteral(resourceName: "ic_level_intermediate")
                
            }else {
                
             //   imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_pro_plus") : #imageLiteral(resourceName: "ic_level_pro")
                
                imageViewGameLevel.image = ^gameData.premium ? #imageLiteral(resourceName: "ic_level_pro"): #imageLiteral(resourceName: "ic_level_pro")
                
            }
            
            if ^gameData.captainVsCaptain == true{
                viewGameHeightConstraint.constant = 290
                viewCaptainMainHeightConstraint.constant = 111
                viewCaptainMain.isHidden = false
                
            }else{
                viewGameHeightConstraint.constant = 187
                viewCaptainMain.isHidden = true
                viewCaptainMainHeightConstraint.constant = 0
            }
            
//            if gameData.teamB?.count == 0{
//                if gameData.isCreator == false{
//                    lblJoinNow.isHidden = false
//                    lblJoinNowHeightConstraint.constant = 36
//                }else{
//                    lblJoinNow.isHidden = true
//                    lblJoinNowHeightConstraint.constant = 8
//                }
//            }else{
//                lblJoinNow.isHidden = true
//            }
            
            lblJoinedCount.text = "\(^gameData.playersNeeded)" //"\(^gameData.joined)/\(^gameData.playersNeeded)"
            //   lblTime.text = " " + ^gameData.duration + " " + "string.hrs".localized
            
            let date =  ^gameData.dateWithTime
            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(date) ?? 0)/1000))
            let isToday =  ^gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: DateFormat.yyyy_MM_dd3.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)).stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
            var timeExpiry:String = String(^gameData.expiryTime)
            let Time12 = date.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            let Timeexpiry1 = timeExpiry.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            lblTime?.text = " " + Time12 + "-" + Timeexpiry1
            
            setDate(gameData:gameData)
            let userData = UserSingleton.shared.loggedInUser?.data
            imgViewCaptain?.image = ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imgViewCaptain?.data = userData
            imgViewCaptain?.isRedShield = true
            if let img = userData?.profilePicURL?.thumbnail {
                let imgUrl = URL(string : img)
                
                imgViewCaptain?.loadImageWithUrl(with: imgUrl)
                imgViewCaptain?.isPremium = ^userData?.grintafyPlus
                imgViewCaptain?.shield = ^userData?.shield
                imgViewCaptain?.isFemale = ^userData?.isFemale
            }
            imgViewCaptain.isPremium = ^userData?.grintafyPlus
            imgViewCaptain?.shield = ^userData?.shield
            imgViewCaptain?.isFemale = ^userData?.isFemale
            
            if gameData.settings?.gender == "female"{
                imgViewCaptain?.isFemale = true
                imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: true, frame: "female")
                lblQuestionMark?.textColor = UIColor(hexString: "#D04373")
            }else{
                imgViewCaptain?.isFemale = ^gameData.teamA?[0].playerId?.isFemale
                imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
            }

//            imgViewCaptain.data = gameData.createdBy
//            imgViewCaptain.updateProfileImage(gameData.createdBy?.profilePicURL?.thumbnail)
//            imgViewCaptain?.shield = ^gameData.shield
//            imgViewCaptain?.isFemale = ^gameData.isFemale
            
           // imgViewCaptainrightback1.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
            imgViewCaptainrightback1.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
            imgViewCaptainrightback1.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            
          //  imgViewCaptainRightBack2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
            imgViewCaptainRightBack2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
            imgViewCaptainRightBack2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            
//            imgViewCaptain2.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
            imgViewCaptain2.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
            imgViewCaptain2.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            
//            imgViewLeftback1Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
            imgViewLeftback1Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
            imgViewLeftback1Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            
//            imgViewLeftback2Captain.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
            imgViewLeftback2Captain.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
            imgViewLeftback2Captain.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
            
        }
        
    }
   
    
    func setDate(gameData:GameDetailData){
        
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(gameData.date ?? "0") ?? 0)/1000))
        if Calendar.current.isDateInToday(dateVar) {
            
            if L102Language.isRTL {
                lblToday?.text =  "Today".localized.lowercased()
            }
            else {
                lblToday?.text =  "Today".localized.lowercased()
            }

        }else{
         
            let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            lblToday?.text =  ^date
        }
        
    }
    
    @IBAction func didTapShare(_ sender: Any) {
        
        guard let gameData = gameDetailData else {return}
        GIFLoader.shared.showGIFLoaderXib()
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
//        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData._id, txt: ^text)
    }
    
    @IBAction func didTapEditGame(_ sender: UIButton) {
        moveOneTime = false
        NotificationCenter.default.post(name: .updateEditGameNotification, object: nil, userInfo: ["data": gameDetailData?._id ?? "","data1": comeFrom ?? .createGame])
        self.dismiss(animated: true)
        //openEditGame(gameId: gameDetailData?._id)
    }
    
    @IBAction func didTapGoToFixture(_ sender: UIButton) {
        if comeFrom == .createGame {
           // self.tabBarController?.selectedIndex = 1
            NotificationCenter.default.post(name: .updateFixtureTabNotification, object: nil)
            UserDefaults.standard.setValue(true, forKey: "backScrenn")
            UserDefaults.standard.synchronize()
             self.dismiss(animated: true)
        }
        
        
        if comeFrom == .addTryout{
            NotificationCenter.default.post(name: .updateFixtureTabNotification, object: nil)
            self.dismiss(animated: true) {
                NotificationCenter.default.post(name: Notification.Name("NotificationRefreshTryout"), object: nil)
                NotificationCenter.default.post(name: Notification.Name("NotificationPushFixture"), object: nil)
            }
        }
    }
    
    
    func openEditGame(gameId: String?) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: nil, isCreator: nil, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if weakSelf.comeFrom == .addTryout {
                    let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                    vc.isGameEdit = true
                    vc.isFromTryout = true
                    vc.gameDetailModel = response
//                    vc.modalPresentationStyle = .fullScreen
                    ez.topMostVC?.presentVC(vc)
                 //   ez.topMostVC?.presentVC(vc)
                    
                } else {
                    let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                    vc.isGameEdit = true
                    vc.gameDetailModel = response
                    ez.topMostVC?.pushVC(vc)
                }
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func localizationHandle() {
        labelSuccessful.text =  comeFrom == .addTryout ? "tryout.tryoutSuccessful".localized : "tryout.gameSuccessful".localized
        buttonEditGameTryout.setTitle(comeFrom == .addTryout ? "tryout.editTryout".localized : "Edit Game".localized, for: .normal)
    }
    
}

