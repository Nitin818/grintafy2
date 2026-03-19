//
//  TryoutCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 21/04/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import MBCircularProgressBar
//import RangeSeekSlider
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

class TryoutCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var imageViewTShirt: UIImageView!
    @IBOutlet weak var lblGameType: UILabel!
    @IBOutlet weak var imageViewFlag: UIImageView!
    @IBOutlet weak var wConstraintPromoted: NSLayoutConstraint!
    @IBOutlet weak var imageViewPromoted: UIImageView!
    @IBOutlet weak var imageViewStcPay: UIImageView!
    @IBOutlet weak var imgOrganizer: GrintafyPlayerCardImageView2!
    @IBOutlet weak var JoinedCollectionView: UICollectionView!
    
    @IBOutlet weak var lbljoinedCount: UILabel!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblDayAndTime: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var imgGame: UIImageView!
    @IBOutlet weak var btnGamePrivacy: UIButton!
    @IBOutlet weak var lblPlayerTotalCount: UILabel?
    @IBOutlet weak var playerCountView: RangeSeekSlider?
    @IBOutlet var btnGameOptions: UIButton?
    @IBOutlet weak var btnGLive: UIButton?
    @IBOutlet weak var vwDateTime: UIView!
    @IBOutlet weak var imgBar: UIImageView!
    let disposeBag = DisposeBag()
    
    weak var delegate : DelegateShareGame?
    var arrProfileBubble : [JoinedPeopleProfilePicURL]?
    var collectionDataSource : CollectionViewDataSource?
    
    var isFromFDL = false
    
    override func prepareForReuse() {
        
        super.prepareForReuse()
        
        imgGame.image = nil
        imgOrganizer.image = #imageLiteral(resourceName: "ic_place_holder")
        self.imgOrganizer.imageData = nil
        
        if let playerView = playerCountView {
            
            playerView.selectedMaxValue = CGFloat(0)
          
        }
    }
    
    func setUpTheme() {
        
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
//        btnGameOptions?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
        
//        themeService.rx
//            .bind({ $0.discoverJoinButtonBorderColor }, to: ((btnGameOptions?.rx.borderColor)!))
//            .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((btnGameOptions?.rx.backgroundColor)!))
//            .disposed(by: self.disposeBag)
        
       
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
//        configureCollectionView()
        setUpTheme()
        
        if L102Language.isRTL {
            lblDate.textAlignment = .right
            lblPrice.textAlignment = .right
            
        } else {
            lblDate.textAlignment = .left
            lblPrice.textAlignment = .left
        }
    }
    
    var item : DiscoverGameData? {
        
        didSet {

            if (^item?.premium){

                playerCountView?.handleColor = Color.colorGrintafyPlusYellow
                playerCountView?.colorBetweenHandles = Color.colorGrintafyPlusYellow
                playerCountView?.maxLabelColor = UIColor.black
                imageViewTShirt.image = UIImage(named: "premium_tshirt")

                btnGameOptions?.setGrintafyPlusColor()
            }else{
                playerCountView?.handleColor = Color.red
                playerCountView?.colorBetweenHandles = Color.red
                playerCountView?.maxLabelColor = UIColor.white
                imageViewTShirt?.image = UIImage(named: "ic_6")
                btnGameOptions?.layer.shadowRadius = 0
                btnGameOptions?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                btnGameOptions?.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)
                btnGameOptions?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white
            }

            
//            if (^item?.tryOut){

//                btnGameOptions?.setGrintafyPlusWithBorder()
//                btnGameOptions?.setTitleColor(UIColor.black, for: .normal)
//                btnGameOptions?.borderColor = UIColor.clear
//            }
            
//            if (^item?.premium){
//
//                btnGameOptions?.setGrintafyPlusGradient()
//                btnGameOptions?.setTitleColor(UIColor.black, for: .normal)
//                btnGameOptions?.borderColor = UIColor.clear
////                grintafyPlusIcon?.isHidden = false
//            }else{
//
//                btnGameOptions?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                btnGameOptions?.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)
//                btnGameOptions?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white
////                grintafyPlusIcon?.isHidden = true
//            }
            
            if (item?.settings?.showPlayers != nil){
                
                JoinedCollectionView.isHidden = ^item?.settings?.showPlayers == false && ^item?.isCreator == false
                
            }else{
                
                JoinedCollectionView.isHidden = false
                
            }
            
            let gameType = ^item?.tryOut ? "Tryout" : "Game"
            lblGameType.text = getPaymentTypeText(paymentType: ^item?.paymentType, isTryout: ^item?.tryOut)
            
            imageViewFlag.image = item?.nationality?.flag
            
            imageViewPromoted?.isHidden = !(^item?.isPromoted)
            imageViewPromoted?.image = L102Language.isRTL ? #imageLiteral(resourceName: "ic_promoted-arabic") : UIImage(named: "ic_promoted".localized)
            wConstraintPromoted?.constant = ^item?.isPromoted ? 55 : 8
            
            
//            imageViewStcPay?.isHidden = /item?.paymentType != "stcPay"
            
            btnGLive?.isHidden = !(^item?.enableGLive) || !GLiveConstants.isGliveEnabled
            imgGame?.image = UIImage(named: "gameBg")
            if let img = item?.coverPic?.original , let thumb =  item?.coverPic?.thumbnail{
                
                let imgUrl = URL(string : img)
                let thumbUrl = URL(string : thumb)
                
                imgGame?.loadImageWithUrl(with: thumbUrl, placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                    self?.imgGame?.loadImageWithUrl(with: imgUrl, placeholderImage: (image == nil ? UIImage(named: "gameBg") : image) , options: .highPriority, completed: nil)
                })
            }
            
            if let img = item?.createdBy?.profilePicURL?.original , let thumb =  item?.createdBy?.profilePicURL?.thumbnail{
                
                let imgUrl = URL(string : img)
                let thumbUrl = URL(string : thumb)
                
                imgOrganizer.sd_setImage(with: thumbUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder") , options: .highPriority, completed: nil)
               
                
            }
            
            
            lblGameTitle?.text = item?.title
            lblDate?.text = "\("Date".localized) : " + ^(item?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM", locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue))
            let currency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
            lblPrice?.text = "\("Price".localized) : \(^currency) \(^item?.price)"
            
            let isPrivate = ^item?.isPrivate
            btnGamePrivacy.setImage((isPrivate) ? #imageLiteral(resourceName: "ic_private") : #imageLiteral(resourceName: "ic_public"), for: .normal)
            
            let weekday = item?.date?.miliSecondToDateStringWithLocale(format: "EEEE"
                , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            if L102Language.isRTL {
                lblDayAndTime?.text =  ^weekday + " · " + "\u{200E}" + ^(item?.time)?.lowercased()
            }
            else {
                lblDayAndTime?.text =  ^weekday + " · " + ^(item?.time)?.lowercased()
            }
            
            if let distance = item?.distance {
                if L102Language.isRTL{
                    lblDistance?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                    lblDistance?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) ))" + " " + "string.km".localized
                }
            }
            
            //            if let progressView = viewProgressBar {
            //
            //                guard let joined = item?.joined else {return}
            //                guard let total = item?.playersNeeded else {return}
            //                progressView.value = CGFloat(joined / total)
            //            }
            
            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(item?.date ?? "0") ?? 0)/1000))
            if  Calendar.current.isDateInToday(dateVar) {
                imgBar.image = AppMode.isDarkMode ? (#imageLiteral(resourceName: "ic_bar_green")) : #imageLiteral(resourceName: "ic_label_game_new")
                lblDayAndTime?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) :  #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
                if L102Language.isRTL {
                    lblDayAndTime?.text =  "Today".localized + " · " + "\u{200E}" + ^(item?.time)?.lowercased()
                }
                else {
                    lblDayAndTime?.text =  "Today".localized + " · " + ^(item?.time)?.lowercased()
                }
                imageViewStcPay.image = (^item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card") : #imageLiteral(resourceName: "ic_online_card")
                lblGameType.textColor = UIColor.white
            } else {
                imgBar.image = (AppMode.isDarkMode ? (#imageLiteral(resourceName: "ic_bar_white_new")) : #imageLiteral(resourceName: "ic_bar_white_new"))//isFromFDL ? #imageLiteral(resourceName: "ic_bar_yellow") : (AppMode.isDarkMode ? (#imageLiteral(resourceName: "ic_bar_white_new")) : #imageLiteral(resourceName: "ic_bar_white_new"))
                lblDayAndTime?.textColor =    #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
                imageViewStcPay.image = (^item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card_black") : #imageLiteral(resourceName: "ic_online_card_black")
                lblGameType.textColor = UIColor.black
                
//                if isFromFDL{
//                    
//                    lblDayAndTime?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) :  #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
//                    imageViewStcPay?.image = (/item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card") : #imageLiteral(resourceName: "ic_online_card")
//                    lblGameType?.textColor = UIColor.white
//                }
             
            }
            
            if L102Language.isRTL{
                imgBar.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            } else {
                imgBar.transform = CGAffineTransform.init(scaleX: 1, y: 1)
            }
            
            
            if let playerView = playerCountView {
                
                if L102Language.isRTL {
                    playerView.transform = CGAffineTransform(scaleX: -1, y: 1)
                    playerView.changeMaxLabelRotation()
                }
                
                guard let joined = item?.joined else {return}
                guard let total = item?.playersNeeded else {return}
                //                playerView.selectedMaxValue = CGFloat(joined)
                playerView.maxValue = CGFloat(total)
                playerView.selectedMaxValue = CGFloat(joined)
                lblPlayerTotalCount?.text = ^total.toString
                
                if (playerView.handleImage != nil){
                    
                    if (^playerView.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                        
                        playerView.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                        
                    }
                    
                }
            }
        }
    }
    
    
    @IBAction func shareBtnAction(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        self.delegate?.shareGame(IndexPath(), type: DeeplinkType.gameShared, id: item?._id, gameDate: item?.date, time: item?.time, title: item?.title)
        
        
    }
    
    
    @IBAction func joinBtnAction(_ sender: Any) {
        
    }
}

