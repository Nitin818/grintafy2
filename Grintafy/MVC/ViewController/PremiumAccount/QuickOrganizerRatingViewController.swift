//
//  QuickOrganizerRatingViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 29/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class QuickOrganizerRatingViewController: BaseViewController {

    @IBOutlet weak var textViewReview: AnimatableTextView!
    @IBOutlet weak var viewRating: FixedCosmosView!
    @IBOutlet weak var imageViewPlayerImage: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var lblDay: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblWriteYourReview: UILabel!
    @IBOutlet weak var btnVotee: UIButton!
    
    var gameDetailModel:GameDetailModel?
    var playerRated: ((_ success: Bool) -> Void)?
    var quality = "0.0"
    var commitment = "0.0"
    var cooperative = "0.0"
    var punctuality = "0.0"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)

       setData()
       setRatingView()
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if self.view.frame.origin.y == 0 {
            if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
                self.view.frame.origin.y -= keyboardSize.height / 2 // Or fixed value
            }
        }
    }

    @objc func keyboardWillHide(_ notification: Notification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
    }
    
    func setRatingView(){
        
        viewRating.parentView = viewRating
        viewRating.emptyColor = UIColor.lightGray
        viewRating.emptyBorderColor = UIColor.clear
        viewRating.filledBorderColor = UIColor.clear
        viewRating.filledColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewRating.didTouchCosmos = didTouchCosmos
        viewRating.didFinishTouchingCosmos = didFinishTouchingCosmos
        viewRating.settings.disablePanGestures = false
        
    }
    
    private func didFinishTouchingCosmos(_ rating: Double) {
    
    }
    
    private func didTouchCosmos(_ rating: Double,_ view:FixedCosmosView?) {
        
        if let ratingView = view{
            viewRating.rating = rating
//            lblPercentageTotal.text = String(describing: Int(round((rating/5.0) * 100.0))).withPercentage
        }
        
    }
    
    func setData(){
        
        viewRating.rating = 0.0

        lblWriteYourReview?.text = "Write your review".localized
        lblWriteYourReview?.textAlignment = L102Language.isRTL ? .right : .left
        btnVotee?.setTitle("VoteRate".localized, for: .normal)
        
        let playerData = gameDetailModel?.data?.createdBy
        
        lblName.text = playerData?.userName
        lblPosition.text = L102Language.isRTL ? playerData?.position?.primary?.codeAr : playerData?.position?.primary?.codeEn
   
        imageViewPlayerImage.data = playerData
        imageViewPlayerImage.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imageViewPlayerImage.updateProfileImage(playerData?.profilePicURL?.original)
        imageViewPlayerImage?.shield = ^playerData?.shield
        imageViewPlayerImage?.isFemale = ^playerData?.isFemale
        lblRating.text = "\(String(format: "%.0f", ((^playerData?.avgRating?.toFloat()) * 20)))"

        setGameData(date: gameDetailModel?.data?.date)
    }
    
    func setGameData(date: String?) {
        
        let date1 = date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let dayName = date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        let time = date?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        lblDate.text = date1
        lblDay.text = dayName
        lblTime.text = time
        
    }
    
   
    @IBAction func didTapSubmite(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        postOrganiserRatingAPIRequest()
        
    }

    func postOrganiserRatingAPIRequest(){
        
        var commentString : String? = ^textViewReview.text.trimmed() == "" ? nil : ^textViewReview.text.trimmed()
        let skillCommonRating = String(format: "%.1f", ^viewRating?.rating)
        
        APIManager.shared.request(with: GameEndPoint.giveOrganiserRating(stars: skillCommonRating.toDouble(), ratedTo: gameDetailModel?.data?.createdBy?._id, review: commentString, gameId: gameDetailModel?.data?._id,quality: skillCommonRating,commitment: skillCommonRating,attitude: skillCommonRating,cooperative: skillCommonRating,punctuality:skillCommonRating), completion: { [weak self] (response) in
            switch response{
            case .success(let responseValue) :
                
                if let self = self{
                    
                    self.playerRated?(true)
                    
                    self.popVC()
                }
                
            case .failure(let str, _) :

                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)

                
            }
        }, loader: true)
    }
}
