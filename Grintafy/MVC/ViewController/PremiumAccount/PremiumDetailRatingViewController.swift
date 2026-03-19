//
//  PremiumDetailRatingViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 27/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit


enum ENUM_ORGANIZER_PREMIUM_RATE_TYPE:Int{
    case gameQuailty = 1
    case attitude
    case commitment
    case cooperativeness
    case punctuality
}


class PremiumDetailRatingViewController: BaseViewController {

    @IBOutlet weak var sliderPunctuality: RangeSeekSlider!
    @IBOutlet weak var sliderCooperativeness: RangeSeekSlider!
    @IBOutlet weak var sliderAttitude: RangeSeekSlider!
    @IBOutlet weak var sliderCommitment: RangeSeekSlider!
    @IBOutlet weak var sliderGameQualit: RangeSeekSlider!
    
    @IBOutlet weak var ratingView: FixedCosmosView!
    
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblPosition: UILabel!
    
    @IBOutlet weak var lblPlayerName: UILabel!
    @IBOutlet weak var imageViewPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var btnRateWithDetails: UIButton!
    @IBOutlet weak var stackViewRatings: UIStackView!
    
    @IBOutlet weak var lblRatePlayersText: UILabel!
    @IBOutlet weak var lblRateDetailsText: UILabel!
    @IBOutlet weak var btnFinishRate: UIButton!
    
    @IBOutlet weak var lblGameQual: UILabel!
    @IBOutlet weak var lblCommittment: UILabel!
    @IBOutlet weak var lblAttitude: UILabel!
    @IBOutlet weak var lblCooperativeness: UILabel!
    @IBOutlet weak var lblPunctuality: UILabel!
    
    var gameDetailModel:GameDetailModel?
    var playerRated: ((_ success: Bool) -> Void)?
    
    var quality = "0.0"
    var attitude = "0.0"
    var commitment = "0.0"
    var cooperative = "0.0"
    var punctuality = "0.0"

    override func viewDidLoad() {
        super.viewDidLoad()

        resetRatingValues()
        setupSliderViews()
        setRatingView()
        setData()
        
    }
    
    func resetRatingValues(){
        ratingView.rating = 0.0
        
        sliderPunctuality.selectedMaxValue = 0
        sliderCooperativeness.selectedMaxValue = 0
        sliderAttitude.selectedMaxValue = 0
        sliderCommitment.selectedMaxValue = 0
        sliderGameQualit.selectedMaxValue = 0
        
        quality = "0.0"
        attitude = "0.0"
        commitment = "0.0"
        cooperative = "0.0"
        punctuality = "0.0"
    }
    
    func setupSliderViews(){
        
        sliderGameQualit.tag = 1
        sliderAttitude.tag = 2
        sliderCommitment.tag = 3
        sliderCooperativeness.tag = 4
        sliderPunctuality.tag = 5
        
        sliderPunctuality.delegate = self
        sliderCooperativeness.delegate = self
        sliderAttitude.delegate = self
        sliderCommitment.delegate = self
        sliderGameQualit.delegate = self
    }
    
    func setRatingView(){
        
        ratingView.parentView = ratingView
        ratingView.emptyColor = UIColor.lightGray
        ratingView.emptyBorderColor = UIColor.clear
        ratingView.filledBorderColor = UIColor.clear
        ratingView.filledColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        ratingView.didTouchCosmos = didTouchCosmos
        ratingView.didFinishTouchingCosmos = didFinishTouchingCosmos
        ratingView.settings.disablePanGestures = false
        
    }
   
    func setData(){
        
        let playerData = gameDetailModel?.data?.createdBy
        
        lblPlayerName.text = playerData?.userName
        lblPosition.text = L102Language.isRTL ? playerData?.position?.primary?.codeAr : playerData?.position?.primary?.codeEn
        
        imageViewPlayer.data = playerData
        imageViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imageViewPlayer.updateProfileImage(playerData?.profilePicURL?.original)
        imageViewPlayer?.shield = ^playerData?.shield
        imageViewPlayer?.isFemale = ^playerData?.isFemale
        lblRating.text = "\(String(format: "%.0f", ((^playerData?.avgRating?.toFloat()) * 20)))"
        
        lblRatePlayersText?.text = "Rate PlayersNew".localized
        lblRateDetailsText?.text = "Rate with details".localized
        btnFinishRate?.setTitle("Finish Rating".localized, for: .normal)
        
        lblGameQual?.text = "Game Quality".localized
        lblCommittment?.text = "Commitment".localized
        lblAttitude?.text = "Attitude".localized
        lblCooperativeness?.text = "Cooperativeness".localized
        lblPunctuality?.text = "Punctuality".localized
    }
    
    
    @IBAction func didTapRateWithDetails(_ sender: Any) {
        resetRatingValues()
        stackViewRatings.isHidden = !stackViewRatings.isHidden
        ratingView.isUserInteractionEnabled = stackViewRatings.isHidden
                
    }
    
    @IBAction func didTapFinishRating(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        postOrganiserRatingAPIRequest()
    }
    
    func postOrganiserRatingAPIRequest(){
        
        var commentString : String? = nil//^textViewReview.text.trimmed() == "" ? nil : ^textViewReview.text.trimmed()
        let skillCommonRating = String(format: "%.1f", ^ratingView?.rating)
                
        let totalRating = ^quality.toDouble() + ^commitment.toDouble() + ^attitude.toDouble() + ^cooperative.toDouble() + ^punctuality.toDouble()
        
        let averageRating = String(format: "%.1f", totalRating/5.0)

        APIManager.shared.request(with: GameEndPoint.giveOrganiserRating(stars: ratingView.isUserInteractionEnabled ? ^skillCommonRating.toDouble() : ^averageRating.toDouble(), ratedTo: gameDetailModel?.data?.createdBy?._id, review: commentString, gameId: gameDetailModel?.data?._id,quality: ratingView.isUserInteractionEnabled ? skillCommonRating : quality ,commitment: ratingView.isUserInteractionEnabled ? skillCommonRating : commitment,attitude: ratingView.isUserInteractionEnabled ? skillCommonRating : attitude,cooperative: ratingView.isUserInteractionEnabled ? skillCommonRating : cooperative,punctuality:ratingView.isUserInteractionEnabled ? skillCommonRating : punctuality), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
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

//Rating view delegates
extension PremiumDetailRatingViewController{
    
    private func didFinishTouchingCosmos(_ rating: Double) {
    
    }
    
    private func didTouchCosmos(_ rating: Double,_ view:FixedCosmosView?) {
        
        if let ratingView = view{
            ratingView.rating = rating
        }
        
    }
    
}


// MARK: - RangeSeekSliderDelegate
extension PremiumDetailRatingViewController: RangeSeekSliderDelegate {
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        switch ENUM_ORGANIZER_PREMIUM_RATE_TYPE(rawValue: slider.tag){
            
        case .attitude:
            
            var value = String((maxValue/100.0 * 5.0))
            attitude = value
            
            break
        case .commitment:
            
            var value = String((maxValue/100.0 * 5.0))
            commitment = value
            
            break
        case .cooperativeness:
            
            var value = String((maxValue/100.0 * 5.0))
            cooperative = value
            
            break
        case .gameQuailty:
            
            var value = String((maxValue/100.0 * 5.0))
            quality = value
            
            break
        case .punctuality:
            
            var value = String((maxValue/100.0 * 5.0))
            punctuality = value
            
            break
           
        default:break
        }
        
    }
}
