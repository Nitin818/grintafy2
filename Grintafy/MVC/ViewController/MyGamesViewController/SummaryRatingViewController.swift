//
//  SummaryRatingViewController.swift
//  Grintafy
//
//  Created by admin on 29/05/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class SummaryRatingViewController: PlayerRatingViewController {

    @IBOutlet weak var textViewReview: AnimatableTextView!
    @IBOutlet weak var viewRating: FixedCosmosView!
    @IBOutlet weak var lblPercentageTotal: UILabel!
    @IBOutlet weak var imageViewPlayerImage: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblPosition: UILabel!
    
    override func setUpTheme() {
        
        textViewCommentBorderView.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1568627451, green: 0.1568627451, blue: 0.1568627451, alpha: 1) : #colorLiteral(red: 0.6666666865, green: 0.6666666865, blue: 0.6666666865, alpha: 1)
        textViewReview.placeholderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.8784313725, green: 0.8784313725, blue: 0.8784313725, alpha: 0.54) : UIColor.lightGray
        textViewReview.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.1568627451, green: 0.1568627451, blue: 0.1568627451, alpha: 1)
        textViewReview.placeholderText = "Enter text here...".localized
        textViewReview.textAlignment = L102Language.isRTL ? .right : .left
        
        viewRating.tintColor = starColor.colour
        lblPercentageTotal.textColor = starColor.colour
        lblPercentageTotal.borderColor = starColor.colour
        
        viewRating.parentView = viewRating
        viewRating.emptyColor = UIColor.lightGray
        viewRating.emptyBorderColor = UIColor.clear
        viewRating.filledBorderColor = UIColor.clear
        viewRating.filledColor = starColor.colour
        viewRating.didTouchCosmos = didTouchCosmos
        viewRating.didFinishTouchingCosmos = didFinishTouchingCosmos
        viewRating.settings.disablePanGestures = false

    }
    
    override func viewDidLoad() {
        setUpTheme()
        
        if isFromLive{
            self.btnBack.setImage(#imageLiteral(resourceName: "ic_cross.png"), for: .normal)
        }
        
        
        if L102Language.currentAppleLanguage() == "ar" {
            
            if let btn = btnBack {
                btn.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        viewRating.rating = 0.0
        lblPlayerName.textAlignment = L102Language.isRTL ? .right : .left
        lblPosition.textAlignment = L102Language.isRTL ? .right : .left

        lblPlayerName.text = playerData?.userName
        lblPosition.text = L102Language.isRTL ? playerData?.position?.primary?.codeAr : playerData?.position?.primary?.codeEn
   
        imageViewPlayerImage.data = playerData
        imageViewPlayerImage.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imageViewPlayerImage.updateProfileImage(playerData?.profilePicURL?.original)
        imageViewPlayerImage?.shield = ^playerData?.shield
        imageViewPlayerImage?.isFemale = ^playerData?.isFemale
        lblPercentageTotal.text = (0.0).toInt.toString.withPercentage

        // Do any additional setup after loading the view.
    }

    @IBAction func didTapSubmit(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        let router = self.getRatingRouter()
        self.apiPlayerRating(router: router)
        
    }
    
    private class func formatValue(_ value: Double) -> String {
      return String(format: "%.2f", value)
    }
    
    
    
    private func didTouchCosmos(_ rating: Double,_ view:FixedCosmosView?) {
        
        if let ratingView = view{
            viewRating.rating = rating
            lblPercentageTotal.text = String(describing: Int(round((rating/5.0) * 100.0))).withPercentage
        }
        
    }
    
    private func didFinishTouchingCosmos(_ rating: Double) {
    
    }
    
    @IBAction func ratingValueChanged(_ sender: Any) {
        
//        lblPercentageTotal.text = String(describing: (viewRating.value/5.0) * 100.0).withPercentage
        
    }
    
    override func getRatingRouter() -> Router {
        
        var index = 0
        
        for _ in 0...7 {
            
            setPlayerSkillValue(index : index  , ratingView : viewRating)
            index += 1
        }
        
        
        let primaryPositionCode = playerData?.position?.primary?.codeEn
        let secondaryPositionCode = playerData?.position?.secondary?.codeEn
        
        let defenceHidden = !(primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let goalKeepingHidden = !(primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if starColor == .red {
            
            return GameEndPoint.ratePlayers(playerId: playerData?._id, speed: speed, shooting: shooting, dribbling: dribbling, passing: passing, stamina: stamina, attitude: attitude , gameId:  gameId, defense: defenceHidden ? nil : defense, goalKeeping: goalKeepingHidden ? nil : goalKeeping, note: ^textViewReview.text.trimmed() == "" ? nil : ^textViewReview.text.trimmed())
            
        } else {
            
            return GLiveEndPoint.ratePlayer(playerId: playerData?._id, speed: speed, shooting: shooting, dribbling: dribbling, passing: passing, stamina: stamina, attitude: attitude , gameId:  gameId, defense: defenceHidden ? nil : defense, goalKeeping: goalKeepingHidden ? nil : goalKeeping, note: ^textViewReview.text.trimmed() == "" ? nil : ^textViewReview.text.trimmed())
            
        }
        
    }
    
    override func apiPlayerRating(router: Router) {
        
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            
            switch response {
            
            case .success(_) :
                
                self?.playerRated?(true)
                
                if ^self?.navigationController?.viewControllers.contains(where: {$0.isKind(of: RatingSelectionViewController.self)}){
                    
                    let index = (^self?.navigationController?.viewControllers.count - 3)
                    
                    if (index >= 0){
                        
                        self?.navigationController?.popToViewController((self?.navigationController?.viewControllers[index])!, animated: true)
                        
                    }
                    
                }else{
                    self?.popVC()
                }
     
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
}
