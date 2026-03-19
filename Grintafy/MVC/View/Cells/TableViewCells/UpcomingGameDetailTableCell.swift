//
//  UpcomingGameDetailTableCell.swift
//  Grintafy
//
//  Created by admin on 28/05/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class UpcomingGameDetailTableCell: UITableViewCell {

    @IBOutlet weak var imageViewGrintafyPlusIcon: UIImageView!
    @IBOutlet weak var imageViewPin: UIImageView!
    @IBOutlet weak var imageViewFirstJoined: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgExpiredLabel: UIImageView!
    @IBOutlet weak var viewPastLabel: UIView!
    @IBOutlet weak var viewLabel: UIView!
    
    @IBOutlet weak var lblExpired: UILabel!
    @IBOutlet weak var constraintWidthViewPastLabel: NSLayoutConstraint!
    
    weak var delegateUpcoming : DelegateShareGame?
    @IBOutlet weak var btnShare: UIButton!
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
    var collectionDataSource : CollectionViewDataSource?
    var selectedIndexPath : IndexPath?
    weak var delegate : DelegateShareGamePlayer?
    var indexPath : IndexPath?
    var isFromFDL = false
    
    func setUpTheme() {

       
       }

    override func prepareForReuse() {
        
//        btnGameOption?.setTitleColor(UIColor.white, for: .normal)
        imageViewFirstJoined.superview?.isHidden = true
        imgOrganisor.superview?.isHidden = true
        
        imageViewFirstJoined?.isHidden = true
        imgOrganisor.isHidden = true
        imgGame.image = nil
        imgOrganisor.image = #imageLiteral(resourceName: "ic_place_holder")
        self.imgOrganisor.imageData = nil

    }

    override func awakeFromNib() {
        super.awakeFromNib()
        
        lblExpired?.text = "Expired".localized
        imgExpiredLabel?.image = UIImage(named: "ic_ended_tryout")
        
        
        setUpTheme()

        configureCollectionView()
        
        if L102Language.isRTL {
            lblDate.textAlignment = .right
            lblPrice.textAlignment = .left
            imgExpiredLabel?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            constraintWidthViewPastLabel?.constant = 62
        } else {
            lblDate.textAlignment = .left
            lblPrice.textAlignment = .right
            imgExpiredLabel?.transform = CGAffineTransform.init(scaleX: 1, y: 1)
            constraintWidthViewPastLabel?.constant = 72
        }
//        contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
    }
    
    var item : DiscoverGameData?{
        
        didSet {
            
            imageViewPin.isHidden = ^item?.pinned == false
            imageViewGrintafyPlusIcon.isHidden = ^item?.premium == false
            
            if (^item?.pinned){// || (^item?.showGolden){
                
                btnGameOption?.setGrintafyPlusColor()
//                btnGameOption?.setTitleColor(UIColor.colorGrintafyPlusYellow, for: .normal)
//                btnGameOption?.setTitleColor(UIColor.black, for: .normal)
                
            }else{
                btnGameOption?.layer.shadowRadius = 0
                btnGameOption?.backgroundColor = UIColor.clear//AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                btnGameOption?.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
                btnGameOption?.borderColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            }
            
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
          
//            imageViewStcPay.isHidden = ^item?.paymentType != "stcPay"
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
                imgBar.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_bar_green") : #imageLiteral(resourceName: "ic_label_game_new")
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
                imgBar.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_bar_white_new") : #imageLiteral(resourceName: "ic_bar_white_new")
                lblDayAndTime?.textColor =    #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
                
                imageViewStcPay?.image = (^item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card_black") : #imageLiteral(resourceName: "ic_online_card_black")
                lblGameType.textColor = UIColor.black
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
        
        
        //premium shield color red pending
        if (^item?.isCreator){ //not showing organizer image in joined
            imageViewFirstJoined?.isHidden = ^arrProfileBubble?.count == 0
            imageViewFirstJoined?.isHiddenDefault = arrProfileBubble?.count == 0 ? true : false

            imageViewFirstJoined.data = self.arrProfileBubble?.first
            imageViewFirstJoined.superview?.isHidden = ^arrProfileBubble?.count == 0
            imgOrganisor.superview?.isHidden = true
            
            imgOrganisor.isHidden = true
            imgOrganisor.isHiddenDefault = true
            imgOrganisor.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            imgOrganisor.shield = ^self.arrProfileBubble?.first?.shield
            imgOrganisor.isFemale = ^self.arrProfileBubble?.first?.isFemale
            if arrProfileBubble?.count ?? 0 > 0 {
                if (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail != nil {
                    
                    imageViewFirstJoined?.sd_setImage(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
                    imageViewFirstJoined?.isFemale = false
    //                imgOrganisor?.loadImageWithUrl(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""))
                }
            }
        }else{ //showing joined
            
            imgOrganisor.isRedShield = true
            imgOrganisor.data = self.arrProfileBubble?.first
            imgOrganisor.superview?.isHidden = ^arrProfileBubble?.count == 0
            imageViewFirstJoined.superview?.isHidden = true
            
            imageViewFirstJoined?.isHidden = true
            imageViewFirstJoined?.isHiddenDefault = true
            imgOrganisor.isHidden = ^arrProfileBubble?.count == 0
            imgOrganisor.isHiddenDefault = arrProfileBubble?.count == 0 ? true : false
            imgOrganisor.isFemale = false
            imgOrganisor.borderLayerColor = UIColor.colorRed
            imgOrganisor.border.strokeColor = UIColor.colorRed.cgColor
            
            if arrProfileBubble?.count ?? 0 > 0 {
                if (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail != nil {
                    
                    imgOrganisor.sd_setImage(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
                    imgOrganisor.isFemale = false
    //                imgOrganisor?.loadImageWithUrl(with: URL(string: (self.arrProfileBubble?[0])?.profilePicURL?.thumbnail ?? ""))
                }
            }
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
                if self?.arrProfileBubble?.count ?? 0 > 4 {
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
        self.delegateUpcoming?.shareGame(IndexPath(), type: DeeplinkType.gameShared, id: item?._id, gameDate: item?.date, time: item?.time, title: item?.title)
        
    }
    
    @IBAction func joinBtnAction(_ sender: UIButton) {
        
      
             
        
        
    }

}
