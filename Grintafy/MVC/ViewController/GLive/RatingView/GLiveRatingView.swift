//
//  GLiveRatingView.swift
//  Grintafy
//
//  Created by Apple on 06/03/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol RatingViewDelegate{
    func showAlert()
}


class GLiveRatingView: UIView {

    @IBOutlet weak var imageViewPlayerPic: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblPlayerName: UILabel!
    @IBOutlet weak var lblPlayerPosition: UILabel!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblGameDateAndTime: UILabel!
    @IBOutlet weak var lblTopBarTitle: UILabel!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var lcConstraintBottomBtnHeight: NSLayoutConstraint!
    @IBOutlet var collectionViewRating: [UIView]? //Defense , Goal Keeping
    @IBOutlet var ratingViewCollection: [FixedCosmosView]!
    @IBOutlet var titleLabels: [UILabel]!
    @IBOutlet var imgRatedBy: GrintafyPlayerCardImageView!
    @IBOutlet var lblPositionRatedBy: UILabel!
    @IBOutlet var lblNameRatedBy: UILabel!
    @IBOutlet var imgRatedTo: GrintafyPlayerCardImageView!
    @IBOutlet var positionRatedTo: UILabel!
    @IBOutlet var lblNameRatedTo: UILabel!
    @IBOutlet var subViewBothPlayersInfo: UIView!
    @IBOutlet var subViewSinglePlayerInfo: UIView!
    @IBOutlet var lblGameTitleBoth: UILabel!
    @IBOutlet var lblGameDateAndTimeBoth: UILabel!
    @IBOutlet var imgArrow: UIImageView!
    var screenDelegate:RatingViewDelegate?
    @IBOutlet var contentView: UIView!
    @IBOutlet var vwStamina: UIView!
    @IBOutlet var vwSpeed: UIView!
    @IBOutlet var vwDribbling: UIView!
    @IBOutlet var vwPassing: UIView!
    @IBOutlet var vwShooting: UIView!
    @IBOutlet var vwGrinta: UIView!
    @IBOutlet var vwDefence: UIView!
    @IBOutlet var vwGoalKeeping: UIView!
    @IBOutlet weak var vwScrollBg: UIScrollView!

    var speed      = "0.0"
    var shooting   = "0.0"
    var stamina    = "0.0"
    var dribbling  = "0.0"
    var passing    = "0.0"
    var attitude   = "0.0"
    var defense   = "0.0"
    var goalKeeping  = "0.0"
    
    var gameId : String?
    var starColor: RatingStarColor = .red
    
    //MARK:- property
    var playerRated: ((_ success: Bool) -> Void)?
    var playerData : RatePlayerData?
    var playerPreFillData : RatingByIndividualData?
    var gameDetailModel : GameDetailModel?
    var isFromRatePlayer = false
    var isRatingPopupShown = false
    var isFromLive = false
    let disposeBag = DisposeBag()

    init(frame:CGRect,delegate:RatingViewDelegate,playerData:RatePlayerData,gameId:String,gameDetailModel:GameDetailModel,starColor:UIColor,playerRated:((_ success: Bool) -> Void)?){
    super.init(frame: frame)
    self.playerData = playerData
    self.gameId = gameId
    self.gameDetailModel = gameDetailModel
    self.starColor = .blue
    self.screenDelegate = delegate
    self.playerRated = playerRated
    viewDidLoad()
   
}
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        viewDidLoad()
    }
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRatedBy.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRatedTo.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblPlayerPosition.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblPositionRatedBy.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        positionRatedTo.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        imgArrow.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_arrow_rating_dark") : #imageLiteral(resourceName: "ic_arrow_rating")

        themeService.rx
            .bind({ $0.backgroundColor }, to: (vwScrollBg.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTitle.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameDateAndTime.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTitleBoth.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameDateAndTimeBoth.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblNameRatedBy.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblNameRatedTo.rx.textColor))
            .disposed(by: self.disposeBag)
        
        themeService.rx
            .bind({ $0.myGamesGameRequestTextColor }, to: (lblPlayerPosition.rx.textColor))
            .bind({ $0.chatSliderColor }, to: (lblPlayerPosition.rx.backgroundColor))
            .bind({ $0.myGamesGameRequestTextColor }, to: (lblPositionRatedBy.rx.textColor))
            .bind({ $0.chatSliderColor }, to: (lblPositionRatedBy.rx.backgroundColor))
            .bind({ $0.myGamesGameRequestTextColor }, to: (positionRatedTo.rx.textColor))
            .bind({ $0.chatSliderColor }, to: (positionRatedTo.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSubmit.rx.backgroundColor))
            
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwStamina.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwSpeed.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwDribbling.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwPassing.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwShooting.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwGrinta.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwDefence.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwGoalKeeping.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[0].rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[1].rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[2].rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[3].rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[4].rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[5].rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[6].rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[7].rx.textColor))
            .disposed(by: self.disposeBag)


    }
    
    func viewDidLoad() {
        intialSetUp()
        self.addBottomView()
        ratingChanged(ratingViewCollection[0])
        setUpTheme()

    }
    
    func addBottomView() {
        guard UIScreen.main.bounds.height >= 812 else { return }
        
        let height: CGFloat = 15.0 //keep same as bottom constraint
        let subView = UIView(frame: CGRect(x: 0, y: UIScreen.main.bounds.size.height - height, width: UIScreen.main.bounds.size.width, height: height))
        subView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) // Constants.greenThemeColor
        subView.layer.zPosition = 123321
        self.addSubview(subView)
    }
    
    
    //MARK: - Custom Method
    func intialSetUp() {
       Bundle.main.loadNibNamed("GLiveRatingView", owner: self, options: nil)
        
        self.contentView.frame = self.bounds
        
        self.contentView.autoresizingMask = [.flexibleWidth,.flexibleHeight]
        self.addSubview(self.contentView)
        titleLabels.forEach() { $0.textAlignment = L102Language.isRTL ? .right : .left }
        lblGameTitle.textAlignment = L102Language.isRTL ? .right : .left
        lblGameDateAndTime.textAlignment = L102Language.isRTL ? .right : .left
        
        _ = collectionViewRating?.map({ $0.isHidden = true })
        
        let primaryPositionCode = playerData?.position?.primary?.codeEn
        let secondaryPositionCode = playerData?.position?.secondary?.codeEn
        
        self.collectionViewRating?[0].isHidden = !(primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        self.collectionViewRating?[1].isHidden = !(primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if L102Language.isRTL {
            if #available(iOS 10.0, *) {
                imgArrow.image = imgArrow.image?.withHorizontallyFlippedOrientation()
            } else {
                imgArrow.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
            
            for ratingView in ratingViewCollection {
                ratingView.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        ratingViewCollection.forEach { (view) in
            
            view.starSize = 24
            view.parentView = view
            view.emptyColor = UIColor.lightGray
            view.emptyBorderColor = UIColor.clear
            view.filledBorderColor = UIColor.clear
            view.filledColor = starColor.colour
            view.didTouchCosmos = didTouchCosmos
            view.settings.disablePanGestures = false
            view.settings.starMargin = 0

        }
        
        if playerPreFillData?.isRated == 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                self.showRateBackPopUp()
            }
            //ez.runThisAfterDelay(seconds: 3) { [weak self] in
                //self?.showRateBackPopUp()
           // }
        }
        
        if isFromRatePlayer {
            subViewSinglePlayerInfo.isHidden = true
            lcConstraintBottomBtnHeight.constant = 0
            lblTopBarTitle.text = "You got rated".localized
            btnSubmit.isHidden = true
            
            let primaryPositionCode = playerPreFillData?.position?.primary?.codeEn
            let secondaryPositionCode = playerPreFillData?.position?.secondary?.codeEn
            
            self.collectionViewRating?[0].isHidden = !(primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
            self.collectionViewRating?[1].isHidden = !(primaryPositionCode == "GK" || secondaryPositionCode == "GK")
            
            lblPositionRatedBy.text = L102Language.isRTL ? playerPreFillData?.ratedBy?.position?.primary?.codeAr : playerPreFillData?.ratedBy?.position?.primary?.codeEn
            lblNameRatedBy.text = playerPreFillData?.ratedBy?.fullName
            if let imageUrl = playerPreFillData?.ratedBy?.profilePicURL?.original {
                imgRatedBy.loadImageWithUrl(with: URL(string : imageUrl), completed: nil)
            }
            imgRatedBy?.shield = ^playerPreFillData?.ratedBy?.shield
            imgRatedBy?.isFemale = ^playerPreFillData?.ratedBy?.isFemale

            let user = UserSingleton.shared.loggedInUser?.data
            positionRatedTo.text = L102Language.isRTL ? user?.position?.primary?.codeAr : user?.position?.primary?.codeEn
            lblNameRatedTo.text = user?.fullName
            if let imageUrl = user?.profilePicURL?.original {
                imgRatedTo.loadImageWithUrl(with: URL(string : imageUrl), completed: nil)
            }
            imgRatedTo?.shield = ^user?.shield
            imgRatedTo?.isFemale = ^user?.isFemale

            for ratingView in ratingViewCollection {
                ratingView.isUserInteractionEnabled = false
            }
            
            ratingViewCollection[0].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.speed))
            ratingViewCollection[1].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.stamina))
            ratingViewCollection[2].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.dribbling))
            ratingViewCollection[3].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.passing))
            ratingViewCollection[4].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.shooting))
            ratingViewCollection[5].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.attitude))
            ratingViewCollection[6].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.defense))
            ratingViewCollection[7].rating = Double(cgFloatValue(strValue: ^playerPreFillData?.goalKeeping))
            
            self.setGameData(date: playerPreFillData?.date , time : playerPreFillData?.time , gameTitle : playerPreFillData?.gameTitle , gameAddress : playerPreFillData?.address)
            
        } else {
            subViewBothPlayersInfo.isHidden = true
            lblPlayerName.textAlignment = L102Language.isRTL ? .right : .left
            lblPlayerName.text =   playerData?.userName
            lblPlayerPosition.text = L102Language.isRTL ? playerData?.position?.primary?.codeAr : playerData?.position?.primary?.codeEn
            
            //            if let imageUrl = playerData?.profilePicURL?.original {
            //                imageViewPlayerPic.loadImageWithUrl(with: URL(string : imageUrl), completed: nil)
            //            }
            imageViewPlayerPic.updateProfileImage(playerData?.profilePicURL?.original)
            imageViewPlayerPic?.shield = ^playerData?.shield
            imageViewPlayerPic?.isFemale = ^playerData?.isFemale
            
            for ratingView in ratingViewCollection {
                ratingView.rating = 0.0
            }

        }
        
        if let gameData = gameDetailModel?.data {
            self.setGameData(date: gameData.date , time : gameData.time  , gameTitle : gameData.title , gameAddress : gameData.address)
        }
    }
    
    private func didTouchCosmos(_ rating: Double,_ view:FixedCosmosView?) {
        
        if let ratingView = view{
            
            ratingView.rating = rating
            ratingChanged(ratingView)
        }
        
    }
    
    func showRateBackPopUp() {
        let name = playerPreFillData?.ratedBy?.fullName
        let completeString = ["howWas".localized, ^name, "rateBackAlert".localized].joined(separator: " ")
        completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (answer) in
            if answer == "Yes".localized {
                self?.rateOtherPlayer()
            }
        }
    }
    
    @IBAction func btnActionBack(_ sender: Any) {
       self.removeFromSuperview()
    }
    
    
    func rateOtherPlayer() {
        
//        self.setGameData(date: playerPreFillData?.date , time : playerPreFillData?.time , gameTitle : playerPreFillData?.gameTitle , gameAddress : playerPreFillData?.address)
//        let gameDetail = GameDetailModel(JSON: [:])
//        let gameData = GameDetailData(JSON: [:])
//        gameData?.date = playerPreFillData?.date
//        gameData?.title = playerPreFillData?.gameTitle
//        gameData?.address = playerPreFillData?.address
//        gameDetail?.data = gameData
//        let vc = StoryboardScene.MyGames.playerRatingViewController.instantiate()
//        vc.playerData = playerPreFillData?.ratedBy?.playerData()
//        vc.gameId = playerPreFillData?.gameId
//        vc.gameDetailModel = gameDetail
//        pushVC(vc)
    }
    
    func cgFloatValue(strValue: String) -> CGFloat {
        let floatValue = (^strValue as NSString).floatValue
        
        if floatValue > 0.0 {
            return CGFloat(floatValue)
            
        } else {
            let intValue = (^strValue as NSString).intValue
            return CGFloat(intValue)
        }
    }
    
    func setGameData(date: String? , time :String? , gameTitle : String? , gameAddress : String? ) {
        
        lblGameTitle.text = gameTitle
        lblGameTitleBoth.text = gameTitle
        //lblGameAddress.text = gameAddress
        
        let date1 = date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let dayName = date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if L102Language.isRTL {
            lblGameDateAndTime.text = ^date1  +  " · "  + "\u{200E}" + ^time  +  " · " + ^dayName
            lblGameDateAndTimeBoth.text = ^date1  +  " · "  + "\u{200E}" + ^time  +  " · " + ^dayName
        } else {
            
            lblGameDateAndTime.text = ^date1  +  " · "   + ^time + " · " +  ^dayName
            lblGameDateAndTimeBoth.text = ^date1  +  " · "   + ^time + " · " +  ^dayName
        }
        
    }
    
    func setPlayerSkillValue(index : Int , ratingView : FixedCosmosView) {
        
        
        switch index {
            
        case 0:
            speed     = String(format: "%.1f", ratingView.rating)
            
        case 1:
            stamina   = String(format: "%.1f", ratingView.rating)
            
        case 2:
            dribbling = String(format: "%.1f", ratingView.rating)
            
        case 3:
            passing   = String(format: "%.1f", ratingView.rating)
            
        case 4:
            shooting  = String(format: "%.1f", ratingView.rating)
            
        case 5:
            attitude  = String(format: "%.1f", ratingView.rating)
            
        case 6:
            defense  = String(format: "%.1f", ratingView.rating)
            
        case 7:
            goalKeeping  = String(format: "%.1f", ratingView.rating)
            
        default:
            break
        }
    }
    
    @IBAction func ratingChanged(_ sender: Any) {
        var index = 0
        var nonRatedCount = 0
        print("Rating Collections", ratingViewCollection.count)
        for titleLbl in titleLabels{
            print(titleLbl.text)
        }
    
        for ratingView in ratingViewCollection {
            print("Rating Values:",ratingView.rating)
            if index == 6 {
                if !(^self.collectionViewRating?[0].isHidden) && ratingView.rating == 0.0 {
                    nonRatedCount += 1
                }
            } else if index == 7 {
                if !(^self.collectionViewRating?[1].isHidden) && ratingView.rating == 0.0 {
                    nonRatedCount += 1
                }
            } else if ratingView.rating == 0.0 {
                print(index)
                nonRatedCount += 1
            }
            index += 1
        }
        
        
        let btnTitle = nonRatedCount > 0 ? (nonRatedCount == 1 ? L102Language.isRTL ?
        "متبقي \(nonRatedCount) مهاره لم يتم تقيمها"
                   : "\(nonRatedCount) \("skill remaining to rate".localized)" : L102Language.isRTL ?
                   "متبقي \(nonRatedCount) مهاره لم يتم تقيمها"
                              : "\(nonRatedCount) \("skills remaining to rate".localized)") : "Submit Rating".localized
        btnSubmit.setTitle(btnTitle, for: .normal)
    }
    
    func getRatingRouter() -> Router {
        
        var index = 0
        
        for ratingView in ratingViewCollection {
            
            setPlayerSkillValue(index : index  , ratingView : ratingView)
            index += 1
        }
        
        
        if starColor == .red {
            return GameEndPoint.ratePlayers(playerId: playerData?._id, speed: speed, shooting: shooting, dribbling: dribbling, passing: passing, stamina: stamina, attitude: attitude , gameId:  gameId, defense: ^self.collectionViewRating?[0].isHidden ? nil : defense, goalKeeping: ^self.collectionViewRating?[1].isHidden ? nil : goalKeeping, note: nil)
        } else {
            return GLiveEndPoint.ratePlayer(playerId: playerData?._id, speed: speed, shooting: shooting, dribbling: dribbling, passing: passing, stamina: stamina, attitude: attitude , gameId:  gameId, defense: ^self.collectionViewRating?[0].isHidden ? nil : defense, goalKeeping: ^self.collectionViewRating?[1].isHidden ? nil : goalKeeping, note: nil)
        }
    }
    
    
    //MARK: - API'S RATING PLAYER
    
    func apiPlayerRating (router : Router) {
        
        //  GameEndPoint.getPeopleToRate(gameId: gameId)
        
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(_) :
                self?.playerRated?(true)
               self?.removeFromSuperview()
                
                //                StoreReviewHelper.shared.rateTheApp()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: true)
        
    }
    
    @IBAction func actionSubmitRating(_ sender: Any) {
        
        
        let router = self.getRatingRouter()
        
        if speed == "0.0" && shooting == "0.0" && stamina == "0.0" && dribbling == "0.0" && passing == "0.0" && attitude == "0.0" && defense == "0.0" && goalKeeping == "0.0" {
            
        } else {
            
            if !(isRatingPopupShown) {
                if  speed == "0.0" || shooting == "0.0" || stamina == "0.0" || dribbling == "0.0" || passing == "0.0" || attitude == "0.0" || (!(^self.collectionViewRating?[0].isHidden) && defense == "0.0") || (!(^self.collectionViewRating?[1].isHidden) && goalKeeping == "0.0") {
                    
                    isRatingPopupShown  = true
                    
                    screenDelegate?.showAlert()
                   
                }else {
                    self.apiPlayerRating(router: router)
                }
            }else {
                self.apiPlayerRating(router: router)
            }
            
        }
    }
}
