//
//  RatePlayersFSPagerViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 27/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class RatePlayersFSPagerViewCell: FSPagerViewCell {

    @IBOutlet var skillSliders: [RangeSeekSlider]!
    @IBOutlet weak var ratingView: FixedCosmosView!
    
    @IBOutlet weak var lblRatingStar: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblPosition: UILabel!
    
    @IBOutlet weak var lblPlayerName: UILabel!
    @IBOutlet weak var imageViewPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var btnRateWithDetails: UIButton!
    @IBOutlet weak var stackViewRatings: UIStackView!
    @IBOutlet weak var lblRateDetailTxtt: UILabel!
    
    @IBOutlet weak var lblSpeedtxt: UILabel!
    @IBOutlet weak var lblShootingTxt: UILabel!
    @IBOutlet weak var lblDribblingTxt: UILabel!
    @IBOutlet weak var lblPassingTxt: UILabel!
    @IBOutlet weak var lblStaminaTxt: UILabel!
    @IBOutlet weak var lblGrintaTxt: UILabel!
    @IBOutlet weak var lblDefenceTxtt: UILabel!
    @IBOutlet weak var lblGoalKeepingTxt: UILabel!
    
    
    var data:PlayerIdData?
        
    override func awakeFromNib() {
        super.awakeFromNib()
        setRatingView()
        resetRatingValues()
    }
    
    
    func resetRatingValues(){
        
        ratingView.rating = 0.0
        
        skillSliders.forEach { slider in
            slider.delegate = self
            slider.selectedMaxValue = 0
        }

    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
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
   
    func setData(data:PlayerIdData?){
        
        self.data = data

        let playerData = data
        
        lblPlayerName.text = playerData?.userName
        lblPosition.text = L102Language.isRTL ? playerData?.position?.primary?.codeAr : playerData?.position?.primary?.codeEn
        lblRateDetailTxtt?.text = "Rate with details".localized
        lblSpeedtxt?.text = "Speed".localized
        lblShootingTxt?.text = "Shooting".localized
        lblDribblingTxt?.text = "Dribbling".localized
        lblPassingTxt?.text = "Passing".localized
        lblStaminaTxt?.text = "Stamina".localized
        lblGrintaTxt?.text = "Grinta".localized
        lblDefenceTxtt?.text = "Defense".localized
        lblGoalKeepingTxt?.text = "Goal Keeping".localized
        imageViewPlayer.data = playerData
        imageViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imageViewPlayer.updateProfileImage(playerData?.profilePicURL?.original)
        imageViewPlayer?.shield = ^playerData?.shield
        imageViewPlayer?.isFemale = ^playerData?.isFemale
        lblRating.text = "\(String(format: "%.0f", ((^playerData?.avgRating?.toFloat()) * 20)))"

        stackViewRatings.isHidden = !(^data?.isSeeMoreDetailOn)
        ratingView.isUserInteractionEnabled = stackViewRatings.isHidden
        ratingView.alpha = ratingView.isUserInteractionEnabled ? 1 : 0.5
        if (stackViewRatings.isHidden == false){
            ratingView.rating = 0.0
        }else{
            ratingView.rating = ^data?.quickRatingStar
        }
        
        if L102Language.isRTL {
            self.lblRatingStar?.text = "\(String(format: "%.0f", (^(^data?.quickRatingStar) * 20)))"
        } else {
            self.lblRatingStar?.text = "\(String(format: "%.0f", (^(^data?.quickRatingStar) * 20)))"
        }
        
        var primaryPositionCode = ^data?.position?.primary?.codeEn
        var secondaryPositionCode = ^data?.position?.secondary?.codeEn
        
        self.skillSliders.first(where: {$0.tag == 6})?.superview?.superview?.isHidden = !(primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
                
        self.skillSliders.first(where: {$0.tag == 7})?.superview?.superview?.isHidden = !(primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if (^data?.isSeeMoreDetailOn){
            
            skillSliders.first(where: {$0.tag == 0})?.selectedMaxValue = ^data?.speed * 20
            skillSliders.first(where: {$0.tag == 1})?.selectedMaxValue = ^data?.shooting * 20
            skillSliders.first(where: {$0.tag == 2})?.selectedMaxValue = ^data?.dribbling * 20
            skillSliders.first(where: {$0.tag == 3})?.selectedMaxValue = ^data?.passing * 20
            skillSliders.first(where: {$0.tag == 4})?.selectedMaxValue = ^data?.stamina * 20
            skillSliders.first(where: {$0.tag == 5})?.selectedMaxValue = ^data?.attitude * 20
            skillSliders.first(where: {$0.tag == 6})?.selectedMaxValue = ^data?.defence * 20
            skillSliders.first(where: {$0.tag == 7})?.selectedMaxValue = ^data?.goalKeeping * 20
        }
        
    }
    

    @IBAction func didTapRateWithDetails(_ sender: Any) {
        
        self.data?.isSeeMoreDetailOn = !(^self.data?.isSeeMoreDetailOn)
        stackViewRatings.isHidden = !stackViewRatings.isHidden
        ratingView.isUserInteractionEnabled = stackViewRatings.isHidden
        ratingView.alpha = ratingView.isUserInteractionEnabled ? 1 : 0.5
        
        ratingView.rating = 0.0
        
        self.data?.speed    =  0
        self.data?.shooting  =  0
        self.data?.dribbling =  0
        self.data?.passing   =  0
        self.data?.stamina   =  0
        self.data?.attitude  =  0
        self.data?.defence   =  0
        self.data?.goalKeeping  = 0
        self.data?.quickRatingStar = 0
        
        
        self.skillSliders.forEach { slider in
            slider.selectedMaxValue = 0
        }
    }
    
}

//Rating view delegates
extension RatePlayersFSPagerViewCell{
    
    private func didFinishTouchingCosmos(_ rating: Double) {
    
    }
    
    private func didTouchCosmos(_ rating: Double,_ view:FixedCosmosView?) {
        
        if let ratingView = view{
            ratingView.rating = rating
            self.data?.quickRatingStar = rating
            if L102Language.isRTL {
                self.lblRatingStar?.text = "\(String(format: "%.0f", (^(rating) * 20)))"
            } else {
                self.lblRatingStar?.text = "\(String(format: "%.0f", (^(rating) * 20)))"
            }
        }
        
    }
    
}


// MARK: - RangeSeekSliderDelegate
extension RatePlayersFSPagerViewCell: RangeSeekSliderDelegate {
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        let value = slider.tag
        
        switch value {
        case 0 : self.data?.speed    =  Double(maxValue)/20
        case 1 : self.data?.shooting  =  Double(maxValue)/20
        case 2 : self.data?.dribbling =  Double(maxValue)/20
        case 3 : self.data?.passing   =  Double(maxValue)/20
        case 4 : self.data?.stamina   =  Double(maxValue)/20
        case 5 : self.data?.attitude  =  Double(maxValue)/20
        case 6 : self.data?.defence   =  Double(maxValue)/20
        case 7 : self.data?.goalKeeping  = Double(maxValue)/20
            
        default :break
        }
//        var total = 0
//        for slider in skillSliders{
//            total += Int(Double(slider.selectedMaxValue))
//        }
//        var count = 0
//        for stack in skillSliders ?? []{
//            if ^stack.superview?.superview?.isHidden{
//                count += 1
//            }
//        }
//        labelAverage?.text = "\("Overall Rating".localized) - \(Int(total - (60 * count))/(sliderTechSkills.count - count))"
//        avgRating = Double((Int(total - (60 * count))/(sliderTechSkills.count - count))/20)

        
    }
}

