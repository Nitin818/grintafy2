//
//  SurvayAnswerButton.swift
//  Grintafy
//
//  Created by Manpreet Sains on 10/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import Foundation
import IBAnimatable
import UIKit

class SurvayAnswerButton: UIView {
    
    @IBOutlet weak var btnAnswer: UIButton!
    var isSelected:Bool = false
    var answer:SurveyAnswers?
    
    override func awakeFromNib () {
        
    }
    
    class func instanceFromNib() -> SurvayAnswerButton {
        return UINib(nibName: "SurvayAnswerButton", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! SurvayAnswerButton
    }
    
    func selectedState(isSelected:Bool){
        
        let notSelectedcolor  = AppMode.isDarkMode ? UIColor.white : UIColor(hexString: "#686868")
        let selectedColor = UIColor.white
        
        let selectedBackgroundColor = UIColor.colorRed
        let notSelectedBackgroundColor = UIColor.clear
        
        btnAnswer.setTitleColor(isSelected ? selectedColor : notSelectedcolor, for: .normal)
        btnAnswer.backgroundColor = isSelected ? selectedBackgroundColor : notSelectedBackgroundColor
        
        btnAnswer.borderColor = isSelected ? UIColor.colorRed : UIColor(hexString: "#979797")
        self.isSelected = isSelected
    }
    
    
}
