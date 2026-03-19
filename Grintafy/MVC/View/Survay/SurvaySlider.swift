//
//  SurvaySlider.swift
//  Grintafy
//
//  Created by Manpreet Sains on 10/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import Foundation

class SurvaySlider: UIView,RangeSeekSliderDelegate {
    
    @IBOutlet weak var lblCurrentValue: LabelTitle!
    @IBOutlet weak var lblMaxValue: LabelTitle!
    @IBOutlet weak var lblMinValue: LabelTitle!
    @IBOutlet weak var rangeSeekSlider: RangeSeekSlider!
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var btnSkip: UIbuttonGreenText!
    @IBOutlet weak var lblQuestion: LabelRadioTitle!
    
    var question:SurveyQuestion?{
        didSet{
            setUI()
        }
    }
    var delegate:SurveyDelegates?
    
    override func awakeFromNib () {
        
        btnSkip.addTarget(self, action: #selector(self.didTapSkip(sender:)), for: .touchUpInside)
        btnNext.addTarget(self, action: #selector(self.didTapNext(sender:)), for: .touchUpInside)
        
        rangeSeekSlider.delegate = self
        if L102Language.isRTL {
            rangeSeekSlider?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        if L102Language.isRTL{
            btnNext.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func setUI() {
        
        lblQuestion.text = ^question?.name
        rangeSeekSlider.selectedMaxValue = 0
        valueChangedTo(rangeSeekSlider)
    }
    
    @objc func didTapSkip(sender:UIButton){
        
        question?.isSkip = true
        delegate?.didTapSkip(question: self.question, view: self)
    }
    
    @objc func didTapNext(sender:UIButton){
        
        question?.isSkip = false
        delegate?.didTapNext(question: self.question, view: self)
    }
    
    func setNextEnable(enable:Bool = true){
        btnNext.alpha = enable ? 1 : 0.5
        btnNext.isUserInteractionEnabled = enable
        btnNext.superview?.alpha = enable ? 1 : 0.5
    }
    
    class func instanceFromNib() -> SurvaySlider {
        return UINib(nibName: "SurvaySlider", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! SurvaySlider
    }
    
    func valueChangedTo(_ slider: RangeSeekSlider) {
        question?.userAnswer = Int(slider.selectedMaxValue).toString
        lblCurrentValue.text = ^question?.userAnswer
    }

    func didEndTouches(in slider: RangeSeekSlider) {
        valueChangedTo(slider)
    }
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        valueChangedTo(slider)
    }
    
}
