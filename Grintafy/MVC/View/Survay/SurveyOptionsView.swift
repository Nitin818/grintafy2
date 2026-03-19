//
//  SurveyOptionsView.swift
//  Grintafy
//
//  Created by CBL-MacMini on 26/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class SurveyOptionsView: UIView {
     
    // MARK: - Outlets
    @IBOutlet weak var viewOption: UIView!
    @IBOutlet weak var buttonOption: UIButton!
    @IBOutlet weak var imageViewTickCros: UIImageView!
    
    // MARK: - Properties
    var selectOption: ((Int)->Void)?

    // MARK: - View Life Cycle
    override func awakeFromNib () {
        
    }
    
    class func instanceFromNib() -> SurveyOptionsView {
        guard let view = UINib(nibName: "SurveyOptionsView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as? SurveyOptionsView else {return SurveyOptionsView()}
        return view
    }
}

// MARK: - Action
extension SurveyOptionsView {
    
    @IBAction func actionOption(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        selectOption?(self.tag)
    }
}

// MARK: - Custom Method
extension SurveyOptionsView {
    
    
}
