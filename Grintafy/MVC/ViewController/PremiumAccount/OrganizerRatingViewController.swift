//
//  OrganizerRatingViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 29/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class OrganizerRatingViewController: PlayerRatingViewController {

    var quality = "0.0"
    var commitment = "0.0"
    var cooperative = "0.0"
    var punctuality = "0.0"
    var averageRating = "0.0"
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func setUpTheme() {
        
//        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
//
//        imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        imgRatedBy.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        imgRatedTo.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        lblPlayerPosition.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        lblPositionRatedBy.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        positionRatedTo.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//
//        imgArrow.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_arrow_rating_dark") : #imageLiteral(resourceName: "ic_arrow_rating")
//
//        themeService.rx
//            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerName.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTitle.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameDateAndTime.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTitleBoth.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameDateAndTimeBoth.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblNameRatedBy.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblNameRatedTo.rx.textColor))
//            .disposed(by: self.disposeBag)
//
//        themeService.rx
//            .bind({ $0.myGamesGameRequestTextColor }, to: (lblPlayerPosition.rx.textColor))
//            .bind({ $0.chatSliderColor }, to: (lblPlayerPosition.rx.backgroundColor))
//            .bind({ $0.myGamesGameRequestTextColor }, to: (lblPositionRatedBy.rx.textColor))
//            .bind({ $0.chatSliderColor }, to: (lblPositionRatedBy.rx.backgroundColor))
//            .bind({ $0.myGamesGameRequestTextColor }, to: (positionRatedTo.rx.textColor))
//            .bind({ $0.chatSliderColor }, to: (positionRatedTo.rx.backgroundColor))
//            //                    .bind({ $0.editProfileButtonBackgroundColor }, to: (lblPositionRatedBy.rx.textColor))
//            //                    .bind({ $0.editProfileButtonBackgroundColor }, to: (positionRatedTo.rx.textColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSubmit.rx.backgroundColor))
//
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwStamina.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwSpeed.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwDribbling.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwPassing.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwShooting.rx.backgroundColor))
//            .disposed(by: self.disposeBag)
//
//        themeService.rx
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblReview.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTotal.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[0].rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[1].rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[2].rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[3].rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (titleLabels[4].rx.textColor))
//            .disposed(by: self.disposeBag)
//
//
        
    }
    
    func setOrganizerSkillValue(index : Int , ratingView : FixedCosmosView?) {
        
        
        switch index {
            
        case 0:
            quality     = String(format: "%.1f", ^ratingView?.rating)
            
        case 1:
            commitment   = String(format: "%.1f", ^ratingView?.rating)
            
        case 2:
            attitude =   String(format: "%.1f", ^ratingView?.rating)
            
        case 3:
            cooperative   = String(format: "%.1f", ^ratingView?.rating)
            
        case 4:
            punctuality  = String(format: "%.1f", ^ratingView?.rating)
  
        default:
            break
        }
    }
    
    @IBAction override func actionSubmitRating(_ sender: UIButton) {
        
        var index = 0
        
        var totalRating = 0.0
        for ratingView in ratingViewCollection {
            
            setOrganizerSkillValue(index : index  , ratingView : ratingView)
            index += 1
            totalRating += ratingView.rating
        }
        
        averageRating = String(format: "%.1f", totalRating/5.0)
        
        sender.ownExclusiveTouch()
                
        if quality == "0.0" && commitment == "0.0" && attitude == "0.0" && cooperative == "0.0" && punctuality == "0.0"{
            
        } else {
            
            if !(isRatingPopupShown) {
                if (quality == "0.0" || commitment == "0.0" || attitude == "0.0" || cooperative == "0.0" || punctuality == "0.0") {
                    
                    isRatingPopupShown  = true
                    
                    Alerts.shared.showConfirmationAlertWithActionBlock(title: "NotRatedAllSkills".localized, message: "", actionTitleYes: L102Language.isRTL ? "Yes".localized : "alertTitle.ok".localized, actionTitleNo: L102Language.isRTL ? "No".localized : "alertTitle.cancel".localized, viewController: self, actionYes: {[weak self] in
                        self?.postOrganiserRatingAPIRequest()
                        }, actionNo: {
                            
                    })
                }else {
                    self.postOrganiserRatingAPIRequest()
                }
            }else {
                self.postOrganiserRatingAPIRequest()
            }
            
        }
    }
    
    func postOrganiserRatingAPIRequest(){
        
        
        
        var commentString : String? = ^textViewComment.text.trimmed() == "" ? nil : ^textViewComment.text.trimmed()
        
        APIManager.shared.request(with: GameEndPoint.giveOrganiserRating(stars: averageRating.toDouble(), ratedTo: gameDetailModel?.data?.createdById, review: commentString, gameId: gameDetailModel?.data?._id,quality: quality,commitment: commitment,attitude: attitude,cooperative: cooperative,punctuality:punctuality), completion: { [weak self] (response) in
            switch response{
                
            case .success(let responseValue):
                
                if let self = self{
                    
                    self.playerRated?(true)
                    
                    if ^self.navigationController?.viewControllers.contains(where: {$0.isKind(of: OrganizerRatingSelectionViewController.self)}){
                        
                        let index = (^self.navigationController?.viewControllers.count - 3)
                        
                        if (index >= 0){
                            
                            self.navigationController?.popToViewController((self.navigationController?.viewControllers[index])!, animated: true)
                            
                        }
                        
                    }else{
                        self.popVC()
                    }
                }
                
            case .failure(let str, _) :

                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)

                
            }
        }, loader: true)
    }
}
