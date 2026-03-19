//
//  LiveGameCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 3/2/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class LiveGameCell: UITableViewCell {

    @IBOutlet weak var imageViewFlag: UIImageView!
    @IBOutlet weak var imageViewPaymentType: UIImageView!
    @IBOutlet weak var lblGameType: UILabel!
    @IBOutlet weak var imgGame: UIImageView!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var btnIsPrivate: UIButton!
    @IBOutlet weak var lblJoinedCount: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var JoinedCollectionView: UICollectionView!
    @IBOutlet weak var lblDayAndTime: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var btnGameOption: UIButton?
    
    var arrProfileBubble : [JoinedPeopleProfilePicURL]?
    var collectionDataSource : CollectionViewDataSource?
    var selectedIndexPath : IndexPath?
    weak var delegate : DelegateShareGamePlayer?
    var indexPath : IndexPath?
    let disposeBag = DisposeBag()

    var item : DiscoverGameData?{
        
        didSet {
            
            if (item?.settings?.showPlayers != nil){
                
                JoinedCollectionView.isHidden = ^item?.settings?.showPlayers == false && ^item?.isCreator == false
            }else{
                JoinedCollectionView.isHidden = false
                
            }
            
            //Change
            imageViewFlag.image = item?.nationality?.flag
            
            imageViewPaymentType?.image = (^item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card_black") : #imageLiteral(resourceName: "ic_online_card_black")
            let gameType = ^item?.tryOut ? "Tryout" : "Game"
            lblGameType?.text = getPaymentTypeText(paymentType: ^item?.paymentType, isTryout: ^item?.tryOut)
            
            imgGame?.image = UIImage(named: "gameBg")
            if let img = item?.coverPic?.original , let thumb =  item?.coverPic?.thumbnail{
                
                let imgUrl = URL(string : img)
                let thumbUrl = URL(string : thumb)
                
                imgGame?.loadImageWithUrl(with: thumbUrl, placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                    self?.imgGame?.loadImageWithUrl(with: imgUrl, placeholderImage: (image == nil ? UIImage(named: "gameBg") : image) , options: .highPriority, completed: nil)
                })
            }
            
            lblGameTitle?.text = item?.title
            lblDate?.text = "\("Date".localized) : " + ^(item?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM", locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue))
            
            let currencyText = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
            lblPrice?.text = "\("Price".localized) : \(currencyText) \(^item?.price)"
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
            
            //let date = item?.date?.miliSecondToDateStringWithLocale(format: L102Language.isRTL ? "dd MMMM · EEEE" : "dd MMMM · EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            //            if L102Language.isRTL {
            //                lblMatchTypeAndDateTime?.text =  "\(/item?.matchType?.ar) · " + "\u{200E}"  + /date + " · " + "\u{200E}" + /(item?.time)?.lowercased()
            //            }else {
            //                lblMatchTypeAndDateTime?.text =  "\(/item?.matchType?.en)" + " · " + /date + " · " + /(item?.time)?.lowercased()
            //            }
            
            let strKmAway = /L102Language.isRTL ? "على بعد كم" : "km away".localized
            if let distance = item?.distance {
                if L102Language.isRTL{
                    lblDistance?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                    lblDistance?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) ))" + " " + strKmAway
                }
                
            }
        }
    }
    
    func setUpTheme() {

       AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
           btnGameOption?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)

           themeService.rx
               .bind({ $0.discoverJoinButtonBorderColor }, to: ((btnGameOption?.rx.borderColor)!))
               .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((btnGameOption?.rx.backgroundColor)!))
               .disposed(by: self.disposeBag)
       }

    override func awakeFromNib() {
        
        super.awakeFromNib()
        setUpTheme()

        configureCollectionView()
        
        if L102Language.isRTL {
            lblDate.textAlignment = .right
            lblPrice.textAlignment = .right
        } else {
            lblDate.textAlignment = .left
            lblPrice.textAlignment = .left
        }
    }
    
    func  configureMapViewGameCell (model : DiscoverGameData? , indexPath : IndexPath) {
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
        
        collectionDataSource?.items = arrProfileBubble
        JoinedCollectionView.reloadData()
    }
    //MARK:-  configureCollectionView()
    func configureCollectionView () {
        
        collectionDataSource = CollectionViewDataSource.init(items: arrProfileBubble , collectionView: JoinedCollectionView, cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue, headerIdentifier: nil, cellHeight: 28, cellWidth: 16, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? profileBubbleCollectionCell else { return }
            
            if let modal = item as? JoinedPeopleProfilePicURL {
                
                cell.imageViewPlayerPic.data = modal
                cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                cell.imageViewPlayerPic?.shield = ^modal.shield
                cell.imageViewPlayerPic?.isFemale = ^modal.isFemale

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
        
        sender.ownExclusiveTouch()
        
        self.delegate?.shareGame(self.indexPath, type: DeeplinkType.gameShared, gameData: item)
    }
}
