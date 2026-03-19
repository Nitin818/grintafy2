//
//  SurvayDescription.swift
//  Grintafy
//
//  Created by Manpreet Sains on 10/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import Foundation
import UIKit
import IBAnimatable

class SurvayDescription: UIView,UITextViewDelegate {
    
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var btnSkip: UIbuttonGreenText!
    @IBOutlet weak var lblDescription: GrowingTextView!
    @IBOutlet weak var lblQuestion: LabelRadioTitle!
    
    var question:SurveyQuestion?{
        didSet{
            setUI()
        }
    }
    var delegate:SurveyDelegates?
    
    override func awakeFromNib () {
        
        lblDescription.delegate = self
        btnSkip.addTarget(self, action: #selector(self.didTapSkip(sender:)), for: .touchUpInside)
        btnNext.addTarget(self, action: #selector(self.didTapNext(sender:)), for: .touchUpInside)
        setNextEnable(enable: false)

        lblDescription.textAlignment = L102Language.isRTL ? .right : .left
        lblDescription.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        if L102Language.isRTL{
            btnNext.transform = CGAffineTransform(scaleX: -1, y: 1)
            
        }
        lblDescription.placeholder = "Answer here".localized
    }
    
    func setUI(){
        
        
        lblQuestion.text = ^question?.name
    }
    
    @objc func didTapSkip(sender:UIButton){
        
        question?.isSkip = true
        delegate?.didTapSkip(question: question, view: self)
    }
    
    @objc func didTapNext(sender:UIButton){
        
        question?.isSkip = false
        question?.userAnswer = lblDescription.text
        delegate?.didTapNext(question: question, view: self)
    }
    
    func setNextEnable(enable:Bool = true){
        btnNext.alpha = enable ? 1 : 0.5
        btnNext.isUserInteractionEnabled = enable
        btnNext.superview?.alpha = enable ? 1 : 0.5
    }
    
    class func instanceFromNib() -> SurvayDescription {
        return UINib(nibName: "SurvayDescription", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! SurvayDescription
    }
    
    func textViewDidChange(_ textView: UITextView) {
                
        setNextEnable(enable: textView.text.isEmpty == false)
        
    }
    
}


