//
//  VoteForGameHeaderView.swift
//  Grintafy
//
//  Created by Apple on 12/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class VoteForGameHeaderView: UICollectionReusableView {

    @IBOutlet weak var lblGameType: UILabel!
    @IBOutlet weak var imageViewStcPay: UIImageView!
    @IBOutlet weak var gameImgView: UIImageView?
    @IBOutlet weak var lblWeekday: UILabel?
    @IBOutlet weak var lblGameName: UILabel?
    @IBOutlet weak var lblGameDay: UILabel?
    @IBOutlet weak var lblDistance: UILabel?
    @IBOutlet weak var lblCity: UILabel?
    @IBOutlet weak var lblVoteForMOMHeader: UILabel!
    
    var playersData: GameForVoters? {
        didSet {
            updateGameInfo()
        }
    }
    
    func updateGameInfo() {
        
        lblVoteForMOMHeader.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)

        lblVoteForMOMHeader.text = "voteMOMHeader".localized
        
        let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
        let distance = (^playersData?.distance / 1000).oneDecimalPlace
        let date = playersData?.date?.dateFromMiliseconds()
        lblGameName?.text = playersData?.title
        lblDistance?.text = [distance, strKmAway].joined(separator: " · ")
        lblCity?.text = nil //=> Not need to show as discussed with client
        
        lblGameName?.textAlignment = L102Language.isRTL ? .right : .left
        
        lblGameDay?.text = ["Date".localized, ^date?.string("dd MMM")].joined(separator: ": ")
        lblWeekday?.text = [^date?.string("EEEE"), " · " + "\u{200E}", ^playersData?.time].joined()
        gameImgView?.loadImageWithUrl(with: playersData?.coverPic?.original?.url, placeholderImage: #imageLiteral(resourceName: "gameBg"), options: .highPriority, completed: nil)
        
        let gameType = ^playersData?.tryOut ? "Tryout" : "Game"
        lblGameType.text = getPaymentTypeText(paymentType: ^playersData?.paymentType, isTryout: ^playersData?.tryOut)
        imageViewStcPay.image = (^playersData?.paymentType != "stcPay") ? #imageLiteral(resourceName: "ic_cash_card_black") : #imageLiteral(resourceName: "ic_online_card_black")
        lblGameType.textColor = UIColor.black
    }
}
