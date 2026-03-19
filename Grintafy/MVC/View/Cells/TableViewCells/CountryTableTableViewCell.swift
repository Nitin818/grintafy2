//
//  CountryTableTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 17/01/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

extension UITableViewCell {
    var selectionColor: UIColor {
        set {
            let view = UIView()
            view.backgroundColor = newValue
            self.selectedBackgroundView = view
        }
        get {
            return self.selectedBackgroundView?.backgroundColor ?? UIColor.clear
        }
    }
}

class CountryTableTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblEmoji: LabelRadioTitle! //emoji flag
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCell(model:LanguageHandlerString?){
        
        if (^model?.emoji != ""){
                 
            lblEmoji.text = ^model?.emoji
            lblEmoji.isHidden = false
            
            lblTitle.text = L102Language.isRTL ? (^model?.ar) : (^model?.en)
            
        }else{
            
            lblEmoji.isHidden = true
            lblTitle.text = L102Language.isRTL ? ^model?.ar : ^model?.en
            
        }
        
    }
    
}
