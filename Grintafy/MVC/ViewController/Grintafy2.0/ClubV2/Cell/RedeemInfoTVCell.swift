//
//  RedeemInfoTVCell.swift
//  Grintafy
//
//  Created by admin on 25/11/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class RedeemInfoTVCell: UITableViewCell {

    @IBOutlet weak var imgViewPromotion: UIImageView!
    @IBOutlet weak var lblOff: UILabel!
    @IBOutlet weak var lblCodeExpire: LabelTitle!
    @IBOutlet weak var lblCode: UILabel!
    @IBOutlet weak var lblCodeSubtitle: LabelTitle!
    @IBOutlet weak var imgViewCopy: UIImageViewCustom!
    @IBOutlet weak var lblCodeTxt: UILabel!
    @IBOutlet weak var lblPinTxt: UILabel!
    @IBOutlet weak var lblPinCode: UILabel!
    
    @IBOutlet weak var pinLineRedeem: UIImageView!
    @IBOutlet weak var pinStackView: UIStackView!
    @IBOutlet weak var pinImgViewCopy: UIImageViewCustom!
    
    @IBOutlet weak var pinCodeStackViewHeightConstraint: NSLayoutConstraint! //47
    @IBOutlet weak var pinStackViewTopConstraint: NSLayoutConstraint! //8
    @IBOutlet weak var lineTopConstraint: NSLayoutConstraint! //10
    
    var codeListData:CodeListDataModel?{
        didSet{
            imgViewPromotion.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
            lblCode.text = codeListData?.name
            lblOff.text = codeListData?.type
            lblPinTxt.text = "Pin Code".localized
            lblCodeTxt.text = "Redeem Code".localized
            let dateAndTime = codeListData?.expire?.stringToFullDateFormatForChat().toString(format: "dd MMM YYYY",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            lblCodeExpire.text = "Your code will expire on".localized + " " + (dateAndTime ?? "")
            lblCodeSubtitle.text = (codeListData?.coins?.roundedWithAbbreviations ?? "") + " " + "Coins".localized//"Price".localized + " " + (codeListData?.value ?? "") + " - " + "\(codeListData?.coins ?? 0) " + "Coins".localized
            imgViewCopy.addTapGesture { [weak self] _ in
                 
                 guard let self = self else {return}
                 
                UIPasteboard.general.string = codeListData?.name
                 Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Redeem code copied".localized, type: .info)
                 
             }
            
            if codeListData?.pin == nil || codeListData?.pin == ""{
                pinLineRedeem.isHidden = true
                pinStackView.isHidden = true
                pinImgViewCopy.isHidden = true
                pinCodeStackViewHeightConstraint.constant = 0
                lineTopConstraint.constant = 0
                pinStackViewTopConstraint.constant = 0
            }else{
                pinLineRedeem.isHidden = false
                pinStackView.isHidden = false
                pinImgViewCopy.isHidden = false
                pinCodeStackViewHeightConstraint.constant = 47
                lineTopConstraint.constant = 10
                pinStackViewTopConstraint.constant = 8
            }
            
            pinImgViewCopy.addTapGesture { [weak self] _ in
                 
                 guard let self = self else {return}
                 
                UIPasteboard.general.string = codeListData?.pin
                 Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Pin code copied".localized, type: .info)
                 
             }
            
            lblOff.transform = CGAffineTransform(rotationAngle: -CGFloat.pi / 2)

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
    
}
