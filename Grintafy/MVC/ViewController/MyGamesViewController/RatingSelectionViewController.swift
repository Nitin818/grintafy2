//
//  RatingSelectionViewController.swift
//  Grintafy
//
//  Created by admin on 29/05/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class RatingSelectionViewController: BaseViewController {

    @IBOutlet weak var imageViewDetailed: UIImageView!
    @IBOutlet weak var iamgeViewSummary: UIImageView!
    
    var playerPreFillData : RatingByIndividualData?
    var starColor: RatingStarColor? = .red
    var gameId : String?
    var playerData : RatePlayerData?
    var gameDetailModel : GameDetailModel?
    var playerRated: ((_ success: Bool) -> Void)?
    var isFromRatePlayer = false

    override func viewDidLoad() {
        super.viewDidLoad()

        
        iamgeViewSummary.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_summary_dark") : #imageLiteral(resourceName: "ic_summary_dark")
        imageViewDetailed.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_detailed_dark") : #imageLiteral(resourceName: "ic_detailed_dark")
        
    }
    
    @IBAction func didTapSummaryRating(_ sender: Any) {
        
        let vc = StoryboardScene.Games.summaryRatingViewController.instantiate()
        
        vc.starColor = self.starColor ?? .red
        vc.playerData = playerData
        vc.gameId = gameId
        vc.gameDetailModel = gameDetailModel
        vc.playerRated = playerRated
        vc.playerPreFillData = playerPreFillData
        vc.isFromRatePlayer = self.isFromRatePlayer

        self.pushVC(vc)
        
    }
    
    @IBAction func didTapDetailedRating(_ sender: Any) {
        
        self.rateOtherPlayer()
        
    }
    
    func rateOtherPlayer() {
        
        
        
        let vc = StoryboardScene.MyGames.playerRatingViewController.instantiate()
        vc.starColor = self.starColor ?? .red
        vc.playerData = playerData
        vc.gameId = gameId
        vc.gameDetailModel = gameDetailModel
        vc.playerRated = playerRated
        vc.playerPreFillData = playerPreFillData
        vc.isFromRatePlayer = self.isFromRatePlayer
        
        pushVC(vc)
        
    }
}
