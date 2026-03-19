//
//  GameDetailsBaseCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/18/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol DelegateShareGame: class {
    
    //DeeplinkType :  case postShared  = "0" ,case fieldShared = "1",case gameShared  = "2",case userProfileShare = "3", case appShare = "4"
    func shareGame(_ indexPath : IndexPath? , type : DeeplinkType? , id : String?, gameDate: String?, time: String?, title: String?)
}

class GameDetailsBaseCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewTshirt: UIImageView!
    @IBOutlet weak var imageViewGrintafyPlus: UIImageView!
    @IBOutlet weak var imageViewPin: UIImageView!
    @IBOutlet weak var imageViewFlag: UIImageView!
    @IBOutlet weak var lblPlayerTotalCount: UILabel!
    @IBOutlet weak var playerCountView: RangeSeekSlider!
    @IBOutlet weak var lblGameType: UILabel!
    @IBOutlet weak var imageViewStcPay: UIImageView!

    @IBOutlet var lblDayAndTime: UILabel!
    @IBOutlet var lblDistance: UILabel?
    @IBOutlet var lblMatchName: UILabel?
    @IBOutlet var lblDate: UILabel?
    @IBOutlet var lblAmount: UILabel?
    @IBOutlet var imgBg: UIImageView?
    @IBOutlet weak var btnGameOption: UIButton?
    @IBOutlet weak var btnIsPrivate: UIButton?
    @IBOutlet weak var btnGLive: UIButton?
    @IBOutlet weak var vwDateTime: UIView!
    @IBOutlet weak var imgBar: UIImageView!

    weak var delegate : DelegateShareGame?
    var gameData: DiscoverGameData? {
        didSet {
            configureCell()
//            imageViewStcPay?.isHidden = /gameData?.paymentType != "stcPay"
        }
    }
    let disposeBag = DisposeBag()
    
    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
//        vwDateTime.theme.backgroundColor = themed { $0.backgroundColor }

        themeService.rx
//            .bind({ $0.backgroundColor }, to: (vwDateTime.rx.backgroundColor))
            .disposed(by: self.disposeBag)

    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        if let playerView = playerCountView {
            
            playerView.selectedMaxValue = CGFloat(0)
          
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        
        setUpTheme()

        if L102Language.isRTL {
            lblDate?.textAlignment = .right
            lblAmount?.textAlignment = .left
            lblMatchName?.textAlignment = .right
            
        } else {
            lblDate?.textAlignment = .left
            lblAmount?.textAlignment = .right
            lblMatchName?.textAlignment = .left
        }
        
        if L102Language.isRTL{
            imgBar?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        } else {
            imgBar?.transform = CGAffineTransform.init(scaleX: 1, y: 1)
        }
    }
    
    func configureCell() {
        guard let gameData = self.gameData else {
            return
        }
        
        imageViewGrintafyPlus?.isHidden = ^gameData.premium == false
        imageViewPin?.isHidden = ^gameData.pinned == false
        imageViewFlag?.image = gameData.nationality?.flag
        
        let gameType = ^gameData.tryOut ? "Tryout" : "Game"
        lblGameType.text = getPaymentTypeText(paymentType: ^gameData.paymentType, isTryout: ^gameData.tryOut)
        
        btnGLive?.isHidden = !(^gameData.enableGLive) || !(GLiveConstants.isGliveEnabled)
        lblMatchName?.text = gameData.title
        if L102Language.isRTL {
            lblDayAndTime?.text =  ^(gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE", locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)) + " · " + "\u{200E}" + "\(^gameData.time)"
        }
        else {
            lblDayAndTime?.text =  ^(gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE", locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)) + " · \(^gameData.time)"
        }
        lblDate?.text = "\("Date".localized) : " + ^(gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMMM", locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue))
        
        let currency = L102Language.isRTL ? (gameData.currencyId?.nameAr) :  (gameData.currencyId?.nameEn)
        lblAmount?.text = "\(^currency) \(^gameData.price)"
        
        let distanceStr = "\(String(describing: (^gameData.distance/1000).rounded(toPlaces: 1) )) "
            //String.init(format: "%.1f", (/gameData.distance)/1000)
        if L102Language.isRTL{
            lblDistance?.text = "على بعد \(String(describing: (^gameData.distance/1000).rounded(toPlaces: 1))) كم";
        }else{
            lblDistance?.text = (distanceStr.toDouble()?.cleanValue ?? "0.0") + " " + "LabelTitle.kmAway".localized
            
        }
        
        let isPrivate = ^gameData.isPrivate
        btnIsPrivate?.setImage((isPrivate) ? #imageLiteral(resourceName: "ic_private") : #imageLiteral(resourceName: "ic_public"), for: .normal)
        
        imgBg?.image = UIImage(named: "gameBg")
        if let img = gameData.coverPic?.original , let thumb =  gameData.coverPic?.thumbnail{
            
            let imgUrl = URL(string : img)
            let thumbUrl = URL(string : thumb)
            
            imgBg?.loadImageWithUrl(with: thumbUrl, placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                self?.imgBg?.loadImageWithUrl(with: imgUrl, placeholderImage: (image == nil ? UIImage(named: "gameBg") : image) , options: .highPriority, completed: nil)
            })
        }
        
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(gameData.date ?? "0") ?? 0)/1000))
        if  Calendar.current.isDateInToday(dateVar) {

            imgBar?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_bar_green") : #imageLiteral(resourceName: "ic_label_game_new")

//            vwDateTime.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 0.5) : #colorLiteral(red: 0.8862745098, green: 0.1882352941, blue: 0.1882352941, alpha: 0.5)

            lblDayAndTime?.textColor = AppMode.isDarkMode ?  #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) :  #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
            if L102Language.isRTL {
                lblDayAndTime?.text =  "Today".localized + " · " + "\u{200E}" + ^(gameData.time)?.lowercased()
            }
            else {
                lblDayAndTime?.text =  "Today".localized + " · " + ^(gameData.time)?.lowercased()
            }
            
            imageViewStcPay?.image = (^gameData.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card") : #imageLiteral(resourceName: "ic_online_card")
            lblGameType.textColor = UIColor.white

        } else {
            
            imgBar?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_bar_white_new") : #imageLiteral(resourceName: "ic_bar_white_new")

            lblDayAndTime?.textColor =    #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
//            vwDateTime.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.5) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.5)
            
            imageViewStcPay?.image = (^gameData.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card_black") : #imageLiteral(resourceName: "ic_online_card_black")
            lblGameType.textColor = UIColor.black
        }
        
        if let playerView = playerCountView {
            
            if L102Language.isRTL {
                playerView.transform = CGAffineTransform(scaleX: -1, y: 1)
                playerView.changeMaxLabelRotation()
            }
            
            guard let joined = gameData.joined else {return}
            guard let total = gameData.playersNeeded else {return}
            //                playerView.selectedMaxValue = CGFloat(joined)
            playerView.maxValue = CGFloat(total)
            playerView.selectedMaxValue = CGFloat(joined)
            lblPlayerTotalCount?.text = ^total.toString
            
            if (playerView.handleImage != nil){
                
                if (^playerView.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    playerView.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
            
            if (^gameData.premium){
                
                playerCountView?.handleColor = Color.colorGrintafyPlusYellow
                playerCountView?.colorBetweenHandles = Color.colorGrintafyPlusYellow
                playerCountView?.maxLabelColor = UIColor.black
                imageViewTshirt?.image = UIImage(named: "premium_tshirt")

            }else{
                
                playerCountView?.handleColor = Color.red
                playerCountView?.colorBetweenHandles = Color.red
                playerCountView?.maxLabelColor = UIColor.white
                imageViewTshirt?.image = UIImage(named: "ic_6")

            }
        }
    }
    
    @IBAction func shareBtnAction(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        self.delegate?.shareGame(IndexPath(), type: DeeplinkType.gameShared, id: gameData?._id, gameDate: gameData?.date, time: gameData?.time, title: gameData?.title)
        
    }
    
    @IBAction func teamBtnAction(_ sender: Any) {

    }
    
    @IBAction func inviteBtnAction(_ sender: Any) {
        
    }
}

