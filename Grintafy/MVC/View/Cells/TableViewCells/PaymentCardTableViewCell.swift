//
//  PaymentCardTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 21/12/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class PaymentCardTableViewCell: UITableViewCell {

    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var btnDelete: UIButton!
    @IBOutlet weak var lblCardStatus: LabelRadioTitle!
    @IBOutlet weak var lblName: LabelRadioTitle!
    @IBOutlet weak var lblCardNo: LabelSubTitle!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        containerView.layer.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.1).cgColor : UIColor.lightGray.withAlphaComponent(1).cgColor
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCell(data:PaymentCardData?){
        
        lblCardStatus.text = ^data?.expired ? "Expired".localized : "Active".localized
        lblCardStatus.textColor = ^data?.expired ? UIColor.colorRed : ( AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        
        lblName.text = ^data?.name
        lblCardNo.text = "xxxx xxxx xxxx " + ^data?.last4Digits
        
        
    }
    
}
