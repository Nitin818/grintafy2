//
//  ReasonsTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 21/06/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class ReasonsTableViewCell: UITableViewCell {

    @IBOutlet weak var lblReason: LabelRadioTitle!
    @IBOutlet weak var btnRadio: UIButton!
    
    var data:LanguageHandlerString?{
        didSet{
            configureCell()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    private func configureCell(){
        
        lblReason.text = L102Language.isRTL ? ^data?.ar : ^data?.en
        btnRadio.isSelected = ^data?.isSelected
    }
    
}
