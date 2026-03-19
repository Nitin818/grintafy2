//
//  CreatedGameDetailsCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/18/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class CreatedGameDetailsCell: GameDetailsBaseCell {
    
    @IBOutlet weak var imageViewBar: UIImageView!
    @IBOutlet weak var stackViewJoined: UIStackView!
    @IBOutlet weak var stackViewInvites: UIStackView!
    @IBOutlet weak var stackViewPending: UIStackView!
    @IBOutlet weak var lblPendingCount: CircleCountLabel!
    @IBOutlet var lblRequestCount: UILabel?
    @IBOutlet var lblInvitesCount: UILabel?
    @IBOutlet var lblJoinedCount: UILabel?
    
    override func configureCell() {
        super.configureCell()
        
        guard let gameData = self.gameData else {
            return
        }
        
       

        lblRequestCount?.text = ^gameData.requests?.roundedWithAbbreviations
        lblInvitesCount?.text = ^gameData.invites?.roundedWithAbbreviations
//        lblInvitesCount?.text = "4444"

        lblJoinedCount?.text = "\(gameData.joined ?? 0)"
        
        lblPendingCount.text = ^gameData.paymentPending?.roundedWithAbbreviations
        
        stackViewInvites.isHidden = ^gameData.isOnlineGame
        stackViewPending.isHidden = !(^gameData.isOnlineGame)
    }
}
