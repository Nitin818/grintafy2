//
//  DiscoverGameMapCollectionViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//
protocol DelegateShareGamePlayer: class {
    
    //DeeplinkType :  case postShared  = "0" ,case fieldShared = "1",case gameShared  = "2",case userProfileShare = "3", case appShare = "4"
    func shareGame(_ indexPath : IndexPath? , type : DeeplinkType? , gameData: DiscoverGameData?)
}


import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable
import EZSwiftExtensions

class DiscoverGameMapCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewPin: UIImageView!
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var viewDiscountLable: AnimatableView!
    @IBOutlet weak var lblGameType: UILabel!
    @IBOutlet weak var imageViewFlag: UIImageView!
    @IBOutlet weak var wConstraintPromoted: NSLayoutConstraint!
    @IBOutlet weak var imageViewPromoted: UIImageView!
    @IBOutlet weak var imageViewStcPay: UIImageView!
    @IBOutlet weak var imgGame: UIImageView!
    @IBOutlet weak var imgOrganisor: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgBar: UIImageView!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    //@IBOutlet weak var lblMatchTypeAndDateTime: UILabel!
    @IBOutlet weak var btnIsPrivate: UIButton!
    @IBOutlet weak var lblJoinedCount: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var JoinedCollectionView: UICollectionView!
    @IBOutlet weak var viewSelectedGame: UIView!
    @IBOutlet weak var lblDayAndTime: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var btnGameOption: UIButton?
    @IBOutlet var offsetWidth: NSLayoutConstraint?
    @IBOutlet weak var btnGLive: UIButton?
    let disposeBag = DisposeBag()

    var arrProfileBubble : [JoinedPeopleProfilePicURL]?
    var collectionDataSource : CollectionViewDataSourceDiscoverActiveGames?
    var selectedIndexPath : IndexPath?
    weak var delegate : DelegateShareGamePlayer?
    var indexPath : IndexPath?
    
    var isFromFDL = false
    
    func setUpTheme() {

        viewDiscountLable?.cornerSides = L102Language.isRTL ? [.topRight,.bottomRight] : [.topLeft,.bottomLeft]
       AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        
        
        
//           btnGameOption?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)

//           themeService.rx
//               .bind({ $0.discoverJoinButtonBorderColor }, to: ((btnGameOption?.rx.borderColor)!))
//               .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((btnGameOption?.rx.backgroundColor)!))
//               .disposed(by: self.disposeBag)
       }

    override func prepareForReuse() {
        
        imgGame.image = nil
        imgOrganisor.image = #imageLiteral(resourceName: "ic_place_holder")
        self.imgOrganisor.imageData = nil

    }

    override func awakeFromNib() {
        super.awakeFromNib()
        
        grintafyPlusIcon?.addTapGesture { _ in
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.premium_game
            ez.topMostVC?.present(vc, animated: false)
            
        }
        
        setUpTheme()

        configureCollectionView()
        
        if L102Language.isRTL {
            lblDate?.textAlignment = .right
            lblPrice?.textAlignment = .right
        } else {
            lblDate?.textAlignment = .left
            lblPrice?.textAlignment = .left
        }
//        contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
    }
    
    var item : DiscoverGameData?{
        
        didSet {
            
            imageViewPin?.isHidden = ^item?.pinned == false
            
            grintafyPlusIcon?.isHidden = ^item?.premium == false
            
            if (^item?.pinned){
                btnGameOption?.setGrintafyPlusColor()
//                btnGameOption?.setTitleColor(UIColor.black, for: .normal)
//                btnGameOption?.borderColor = UIColor.clear

            }else{
                btnGameOption?.layer.shadowRadius = 0
                btnGameOption?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                btnGameOption?.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)
                btnGameOption?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white
            }
            
            
            (viewDiscountLable?.subviews.first as? UILabel)?.text = "Discount".localized
            viewDiscountLable?.isHidden = (item?.promo ?? false) == false
            
            if (item?.settings?.showPlayers != nil){
                
                JoinedCollectionView.isHidden = ^item?.settings?.showPlayers == false && ^item?.isCreator == false
            }else{
                JoinedCollectionView.isHidden = false
                
            }
            
            let gameType = ^item?.tryOut ? "Tryout" : "Game"
            lblGameType.text = getPaymentTypeText(paymentType: ^item?.paymentType, isTryout: ^item?.tryOut)
            
            imageViewFlag?.image = item?.nationality?.flag
            
            //Change
            imageViewPromoted?.image = L102Language.isRTL ? #imageLiteral(resourceName: "ic_promoted-arabic") : UIImage(named: "ic_promoted".localized)
            imageViewPromoted?.isHidden = !(^item?.isPromoted)
            wConstraintPromoted?.constant = ^item?.isPromoted ? 55 : 4
          
//            imageViewStcPay.isHidden = /item?.paymentType != "stcPay"
            imgGame?.image = UIImage(named: "gameBg")
            btnGLive?.isHidden = !(^item?.enableGLive) || !(GLiveConstants.isGliveEnabled)
            if let img = item?.coverPic?.original , let thumb =  item?.coverPic?.thumbnail{
                
                let imgUrl = URL(string : img)
                let thumbUrl = URL(string : thumb)
                
                imgGame?.loadImageWithUrl(with: thumbUrl, placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                    self?.imgGame?.loadImageWithUrl(with: imgUrl, placeholderImage: (image == nil ? UIImage(named: "gameBg") : image) , options: .highPriority, completed: nil)
                })
            }
            
            lblGameTitle?.text = item?.title
            lblDate?.text = "\("Date".localized) : " + ^(item?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM", locale: Keys.localeEN.rawValue))
//
            let textCurrency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
            
            L102Language.isRTL ? Keys.localeAr.rawValue : L102Language.isSpanish ? "en_ES" : Keys.localeEN.rawValue
            
            lblPrice?.text = "\(textCurrency) \(^item?.price)"
//            lblPrice?.text = "\("Price".localized) : \(textCurrency) \(/item?.price)"
            let weekday = item?.date?.miliSecondToDateStringWithLocale(format: "EEEE"
                , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            if L102Language.isRTL {
                lblDayAndTime?.text =  ^weekday + " · " + "\u{200E}" + ^(item?.time)?.lowercased()
            }
            else {
                lblDayAndTime?.text =  ^weekday + " · " + ^(item?.time)?.lowercased()
            }
            
            let isPrivate = ^item?.isPrivate
            btnIsPrivate.setImage((isPrivate) ? #imageLiteral(resourceName: "ic_private") : #imageLiteral(resourceName: "ic_public"), for: .normal)
            
           
            let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
            
           
            if let distance = item?.distance {
                if L102Language.isRTL{
                     lblDistance?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                    lblDistance?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) ))" + " " + strKmAway
                }
                
            }
            
            let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(item?.date ?? "0") ?? 0)/1000))
            if  Calendar.current.isDateInToday(dateVar) {
                imgBar.image =  AppMode.isDarkMode ? (#imageLiteral(resourceName: "ic_bar_green")) : #imageLiteral(resourceName: "ic_label_game_new")
                lblDayAndTime?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) :  #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
                if L102Language.isRTL {
                    lblDayAndTime?.text =  "Today".localized + " · " + "\u{200E}" + ^(item?.time)?.lowercased()
                }
                else {
                    lblDayAndTime?.text =  "Today".localized + " · " + ^(item?.time)?.lowercased()
                }

                imageViewStcPay?.image = (^item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card") : #imageLiteral(resourceName: "ic_online_card")
                lblGameType.textColor = UIColor.white
                
            } else {
                imgBar.image = (AppMode.isDarkMode ? (#imageLiteral(resourceName: "ic_bar_white_new")) : #imageLiteral(resourceName: "ic_bar_white_new"))//isFromFDL ? #imageLiteral(resourceName: "ic_bar_yellow") :  (AppMode.isDarkMode ? (#imageLiteral(resourceName: "ic_bar_white_new")) : #imageLiteral(resourceName: "ic_bar_white_new"))
                lblDayAndTime?.textColor =    #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
                
                imageViewStcPay?.image = (/item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card_black") : #imageLiteral(resourceName: "ic_online_card_black")
                lblGameType.textColor = UIColor.black
                
//                if isFromFDL{
//                    
//                    lblDayAndTime?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) :  #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
//                    imageViewStcPay?.image = (/item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card") : #imageLiteral(resourceName: "ic_online_card")
//                    lblGameType?.textColor = UIColor.white
//                }
            }
            
//            if (^item?.pinned){
//                imgBar.image = #imageLiteral(resourceName: "Golden_label_plain")
//            }
            
            if L102Language.isRTL{
                imgBar.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            } else {
                imgBar.transform = CGAffineTransform.init(scaleX: 1, y: 1)
            }


        }
    }
    
    func configureMapViewGameCell (model : DiscoverGameData? , indexPath : IndexPath) {
        
       
//        imageViewStcPay.isHidden = /model?.paymentType != "stcPay"
        
//        imageViewStcPay?.image = (/item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card") : #imageLiteral(resourceName: "ic_online_card")
        
        if ^model?.joinedPeople?.count > 6 {
            
            if let arr = model?.joinedPeople?.prefix(6) {
                arrProfileBubble = Array(arr)
            }
            
            let count = (model?.joinedPeople?.count)! - 6
            lblJoinedCount.isHidden = true
            lblJoinedCount.text = "+" + count.toString + " " + (L102Language.isRTL ? "مزيد" : "more".localized)
            
        } else {
            lblJoinedCount.isHidden = true
            arrProfileBubble = model?.joinedPeople
        }
        
        self.imgOrganisor.image = nil

        
        if arrProfileBubble?.count ?? 0 > 0 {
            imgOrganisor.isRedShield = true
            imgOrganisor.data = self.arrProfileBubble?[0]
            if (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail != nil {
                
                imgOrganisor.sd_setImage(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
                
//                imgOrganisor?.loadImageWithUrl(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""))
            }else{
                self.imgOrganisor.image = ^(self.arrProfileBubble?[0])?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

            }
            self.imgOrganisor?.shield = ^(self.arrProfileBubble?[0])?.shield
            self.imgOrganisor?.isFemale = ^(self.arrProfileBubble?[0])?.isFemale

        }
        
        collectionDataSource?.items = arrProfileBubble
        JoinedCollectionView.reloadData()
    }
    
    
    //MARK:-  configureCollectionView()
    func configureCollectionView () {

        JoinedCollectionView.registerNibCollectionCell(nibName: CellIdentifiers.profileBubbleCollectionCell.rawValue)
        
        collectionDataSource = CollectionViewDataSourceDiscoverActiveGames.init(items: arrProfileBubble , collectionView: JoinedCollectionView, cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue, headerIdentifier: nil, cellHeight: 28, cellWidth: 16, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? profileBubbleCollectionCell else { return }
            
            if let modal = item as? JoinedPeopleProfilePicURL {
                cell.lblCount.text = ""
                print(indexPath?.row)
                print(self?.arrProfileBubble?.count ?? 0)
                
                cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                if ^indexPath?.row >= 4 {
                    if indexPath?.row == (self?.arrProfileBubble?.count ?? 0)-2 && self?.arrProfileBubble?.count ?? 0 != 5{
                        
                        
                        
                        cell.imageViewPlayerPic.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
                        cell.imageViewPlayerPic.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
                        
                        if self?.item?.joinedPeople?.count ?? 0 > 5 {
                            
                            if let arr = self?.item?.joinedPeople?.prefix(5) {
                                self?.arrProfileBubble = Array(arr)
                            }
                            
                            let count = (self?.item?.joinedPeople?.count)! - 5
                            cell.lblCount.text = "+" + count.toString
                            
                        } else {
                            cell.lblCount.text = ""
                        }

                    }else {
                        
                        if (^indexPath?.row < ^self?.arrProfileBubble?.count){
                            return
                        }
                        
                        cell.imageViewPlayerPic.data = self?.arrProfileBubble?[(indexPath?.row ?? 0)+1]
                        cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[(indexPath?.row ?? 0)+1].profilePicURL?.thumbnail ?? "")
                        cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[(indexPath?.row ?? 0)+1].shield
                        cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[(indexPath?.row ?? 0)+1].isFemale
                    }
                }else {
                    
                    cell.imageViewPlayerPic.data = self?.arrProfileBubble?[(indexPath?.row ?? 0)+1]

                    cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[(indexPath?.row ?? 0)+1].profilePicURL?.thumbnail ?? "")
                    cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[(indexPath?.row ?? 0)+1].shield
                    cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[(indexPath?.row ?? 0)+1].isFemale
                }
                
                
                cell.imageViewPlayerPic.layer.borderWidth = 0.0
                
            }
            
            self?.JoinedCollectionView.bringSubviewToFront(cell)
            
            }, aRowSelectedListener: { (indexPath, item) in
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            if let cell1 = self?.JoinedCollectionView.cellForItem(at: indexPath) {
                self?.JoinedCollectionView.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.JoinedCollectionView.dataSource = collectionDataSource
        self.JoinedCollectionView.delegate   = collectionDataSource
    }
    
    //GameSharing
    @IBAction func shareBtnAction(_ sender: UIButton) {
        //
        
        sender.ownExclusiveTouch()
        
        self.delegate?.shareGame(self.indexPath, type: DeeplinkType.gameShared, gameData: item)
        
    }
    
    @IBAction func joinBtnAction(_ sender: UIButton) {
        
    }
}

