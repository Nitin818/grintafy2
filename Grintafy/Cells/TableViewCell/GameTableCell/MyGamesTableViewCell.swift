//
//  MyGamesTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 06/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

protocol MyGamesTableDelegate {
    func btnMyGamesPressed(indexpath : IndexPath?)
    
}


class MyGamesTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imageViewFlag: UIImageView!
    @IBOutlet weak var lblGameType: UILabel!
    @IBOutlet weak var imageViewPayment: UIImageView!
    @IBOutlet weak var imgField: UIImageView!
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var btnGameAction: UIButton?
    @IBOutlet weak var btnGameIsPrivate: UIButton?
    @IBOutlet weak var lblIsStandBy: UILabel?
    @IBOutlet weak var lblDayAndTime: UILabel?
    @IBOutlet weak var lblDate: UILabel?
    @IBOutlet weak var btnShare: UIButton?
    @IBOutlet var subViewInviteStatus: AnimatableView?
    @IBOutlet var lblInviteStatus: UILabel?
    @IBOutlet var subViewUpper: AnimatableView?
    @IBOutlet weak var btnGLive: UIButton?
    
    var indexPath : IndexPath?
    var delegate : MyGamesTableDelegate?
    var delegateShare : DelegateShareGame?
    var gametype = String()
    
    var item : GamesListData? {
        didSet {
            
            if (^item?.premium){ //|| (^item?.showGolden){
                
                btnGameAction?.setGrintafyPlusColor()                
            }else{
                
                btnGameAction?.layer.shadowRadius = 0
                btnGameAction?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                btnGameAction?.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)

            }
            
            imageViewFlag?.image = item?.nationality?.flag

//            imageViewPayment?.isHidden = /item?.paymentType != "stcPay"
            imageViewPayment.image = (^item?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card_black") : #imageLiteral(resourceName: "ic_online_card_black")
            let gameType = ^item?.tryOut ? "Tryout" : "Game"
            lblGameType?.text = getPaymentTypeText(paymentType: ^item?.paymentType, isTryout: ^item?.tryOut)

            btnGLive?.isHidden = !(^item?.enableGLive) || !(GLiveConstants.isGliveEnabled)
            imgField?.image = UIImage(named: "gameBg")
            if let img = item?.coverPic?.original , let thumb =  item?.coverPic?.thumbnail{
                
                let imgUrl = URL(string : img)
                let thumbUrl = URL(string : thumb)
                
                imgField?.loadImageWithUrl(with: thumbUrl, placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                    self?.imgField?.loadImageWithUrl(with: imgUrl, placeholderImage: (image == nil ? UIImage(named: "gameBg") : image) , options: .highPriority, completed: nil)
                })
            }
            if let isStandBy = item?.isStandBy {
                
                lblIsStandBy?.isHidden = !isStandBy == true
                
            }else {
                lblIsStandBy?.isHidden  = true
            }

            lblFieldName?.text = item?.title
            lblDate?.text = "\("Date".localized) : " + ^(item?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM", locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue))
            
            let currency = L102Language.isRTL ? (^item?.currencyId?.nameAr) : (^item?.currencyId?.nameEn)
            
            lblPrice?.text = "\(^currency) \(^item?.price)"
            let weekday = item?.date?.miliSecondToDateStringWithLocale(format: "EEEE"
                , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            if L102Language.isRTL {
                lblDayAndTime?.text =  ^weekday + " · " + "\u{200E}" + ^(item?.time)?.lowercased()
            }
            else {
                lblDayAndTime?.text =  ^weekday + " · " + ^(item?.time)?.lowercased()
            }
            
            
            let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
            
            if let distance = item?.distance {
                if L102Language.isRTL{
                    lblDistance?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                      lblDistance?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) )) " + strKmAway
                }
              
            }
            
            let value = ^item?.isPrivate
            btnGameIsPrivate?.isSelected = value
        }
    }
    
    override func awakeFromNib() {
        
        super.awakeFromNib()
        subViewInviteStatus?.isHidden = true
        if L102Language.isRTL {

            lblFieldName?.textAlignment = .right
            lblPrice.textAlignment = .left
            //lblGameMatchTypeTimeDate?.textAlignment = .right
            
        } else {
            
            lblFieldName?.textAlignment = .left
            lblPrice.textAlignment = .right
            //lblGameMatchTypeTimeDate?.textAlignment = .left
        }
    }

    
    
    @IBAction func actionBtnGameOption(_ sender: UIButton) {
        
        delegate?.btnMyGamesPressed(indexpath: indexPath)

    }
    
    @IBAction func actnBtnPlayers(_ sender: UIButton) {
    }
    
    @IBAction func shareBtnAction(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        let model = item
        if  !(^model?.isPrivate) || ^model?.isCreator == 1  || self.gametype == "My Games" {
          delegateShare?.shareGame(indexPath, type: DeeplinkType.gameShared, id: item?._id, gameDate: item?.date, time: item?.time, title: item?.title)
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "cannotSharePrivateGame".localized, type: .info)
        }
        
    }
    
}
