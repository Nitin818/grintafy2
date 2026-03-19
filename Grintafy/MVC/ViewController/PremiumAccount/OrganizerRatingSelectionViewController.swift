//
//  OrganizerRatingSelectionViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 29/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class OrganizerRatingSelectionViewController: RatingSelectionViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction override func didTapSummaryRating(_ sender: Any) {
        
        /*
        let vc = StoryboardScene.PremiumAccount.quickOrganizerRatingViewController.instantiate()
        vc.starColor = .yellow
        vc.playerData = playerData
//        vc.gameId = gameId
        vc.gameDetailModel = gameDetailModel
        vc.playerRated = playerRated
//        vc.playerPreFillData = playerPreFillData
//        vc.isFromRatePlayer = self.isFromRatePlayer

        self.pushVC(vc)
        */
        
    }
    
    @IBAction override func didTapDetailedRating(_ sender: Any) {
        
        self.rateOtherPlayer()
        
    }
    
    override func rateOtherPlayer() {
        
        let vc = StoryboardScene.PremiumAccount.organizerRatingViewController.instantiate()
        vc.starColor = .yellow
        vc.playerData = playerData
//        vc.gameId = gameId
        vc.gameDetailModel = gameDetailModel
        vc.playerRated = playerRated
        
//        vc.playerPreFillData = playerPreFillData
//        vc.isFromRatePlayer = self.isFromRatePlayer
        
        pushVC(vc)
        
    }

}
