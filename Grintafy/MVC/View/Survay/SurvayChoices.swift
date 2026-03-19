//
//  SurvayChoices.swift
//  Grintafy
//
//  Created by Manpreet Sains on 10/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import Foundation
import UIKit

protocol SurveyDelegates:class{
    
    func didTapSkip(question:SurveyQuestion?,view:UIView)
    func didTapNext(question:SurveyQuestion?,view:UIView)
    
}

class SurvayChoices: UIView {
    
    @IBOutlet weak var stackViewButtons: UIStackView!
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var btnSkip: UIbuttonGreenText!
    @IBOutlet weak var lblQuestion: LabelRadioTitle!
    
    var question:SurveyQuestion?{
        didSet{
            
            self.setUI()
            
        }
    }
    var answerButtons:[SurvayAnswerButton] = []
    var delegate:SurveyDelegates?
    
    override func awakeFromNib() {
        
        btnSkip.addTarget(self, action: #selector(self.didTapSkip(sender:)), for: .touchUpInside)
        btnNext.addTarget(self, action: #selector(self.didTapNext(sender:)), for: .touchUpInside)
        setNextEnable(enable: false)
        
        if L102Language.isRTL{
            btnNext.transform = CGAffineTransform(scaleX: -1, y: 1)
        }

    }
    
    func setUI(){
        
        lblQuestion.text = ^question?.name
        
        question?.answers?.forEach({ answer in
            
            let answerButton = SurvayAnswerButton.instanceFromNib()
            answerButton.selectedState(isSelected: false)
            answerButton.btnAnswer.setTitle(answer.name, for: .normal)
            answerButton.btnAnswer.addTarget(self, action: #selector(self.didTapButton(sender:)), for: .touchUpInside)
            answerButton.answer = answer
            answerButtons.append(answerButton)
            stackViewButtons.addArrangedSubview(answerButton)
            
        })
        
    }
    
    @objc func didTapButton(sender:UIButton){
        
        answerButtons.forEach { answerButton in
            
            if (answerButton.btnAnswer == sender){
                
                answerButton.selectedState(isSelected: true)
                
            }else{
                
                answerButton.selectedState(isSelected: false)
                
            }
            
        }
        
        setNextEnable(enable: true)
        
    }
    
    @objc func didTapSkip(sender:UIButton){
        
        question?.userAnswer = nil
        question?.isSkip = true
        delegate?.didTapSkip(question: question, view: self)
        
    }
    
    @objc func didTapNext(sender:UIButton){
        
        question?.isSkip = false
        question?.userAnswer = answerButtons.first(where: {$0.isSelected})?.answer?._id
        delegate?.didTapNext(question: question, view: self)
        
    }
    
    func setNextEnable(enable:Bool = true){
        btnNext.alpha = enable ? 1 : 0.5
        btnNext.isUserInteractionEnabled = enable
        btnNext.superview?.alpha = enable ? 1 : 0.5
    }
    
    class func instanceFromNib() -> SurvayChoices {
        return UINib(nibName: "SurvayChoices", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! SurvayChoices
    }
    
}
