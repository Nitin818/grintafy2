//
//  ChangeLanguageTableCell.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 14/05/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

protocol ChangeLanguageTableCellDelegate: class {
    func btnTogglePressed()
}

class ChangeLanguageTableCell: UITableViewCell {

    @IBOutlet weak var lblText: UILabel!
    @IBOutlet weak var imgVwRadioOnOff: UIImageView!
    @IBOutlet var btnSwitchGameNotification: UISwitch!

    weak var delegate: ChangeLanguageTableCellDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnSwitchGameNotification.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

    func configurCell(title: String?, isComingFromVC: Int?, index: IndexPath?, idxTapped: Int?, nearByGameValue: Bool?) {
        
        
        lblText?.text = title
        imgVwRadioOnOff.isHidden = isComingFromVC == IsComingFrom.changeLanguageVC || isComingFromVC == IsComingFrom.changeAppMode ? false : true
        btnSwitchGameNotification.isHidden = isComingFromVC == IsComingFrom.changeLanguageVC || isComingFromVC == IsComingFrom.changeAppMode ? true : false
         
        if isComingFromVC == IsComingFrom.changeLanguageVC {
            
            let onImage = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_green_radio_on_dark") : #imageLiteral(resourceName: "ic_green_radio_on")
            let offImage = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_green_radio_off_dark") : #imageLiteral(resourceName: "ic_green_radio_off")
            
            if idxTapped == -1{
                
                imgVwRadioOnOff.image = ((L102Language.isRTL && index?.row == 1) ? onImage : (L102Language.isSpanish && index?.row == 2) ? onImage : (L102Language.isEnglish && index?.row == 0) ? onImage : offImage)
            }else{
                
               imgVwRadioOnOff.image = (idxTapped == 0 && index?.row == 0) ? onImage : (idxTapped == 1 && index?.row == 1) ? onImage : (idxTapped == 2 && index?.row == 2) ?  onImage :  offImage
                
            }
            
        } else if isComingFromVC == IsComingFrom.changeAppMode {
            
            if AppMode.isDarkMode {
                imgVwRadioOnOff.image = idxTapped == -1 ? (AppMode.isDarkMode && index?.row == 1) ? #imageLiteral(resourceName: "ic_green_radio_on_dark") : (!AppMode.isDarkMode && index?.row == 0) ? #imageLiteral(resourceName: "ic_green_radio_on_dark") : #imageLiteral(resourceName: "ic_green_radio_off_dark") : (idxTapped == 0 && index?.row == 0) ? #imageLiteral(resourceName: "ic_green_radio_on_dark") : (idxTapped == 1 && index?.row == 1) ? #imageLiteral(resourceName: "ic_green_radio_on_dark") : #imageLiteral(resourceName: "ic_green_radio_off_dark")
            } else {
                imgVwRadioOnOff.image = idxTapped == -1 ? (AppMode.isDarkMode && index?.row == 1) ? #imageLiteral(resourceName: "ic_green_radio_on") : (!AppMode.isDarkMode && index?.row == 0) ? #imageLiteral(resourceName: "ic_green_radio_on") : #imageLiteral(resourceName: "ic_green_radio_off") : (idxTapped == 0 && index?.row == 0) ? #imageLiteral(resourceName: "ic_green_radio_on") : (idxTapped == 1 && index?.row == 1) ? #imageLiteral(resourceName: "ic_green_radio_on") : #imageLiteral(resourceName: "ic_green_radio_off")
            }
        } else{
            btnSwitchGameNotification.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
            btnSwitchGameNotification.setOn(nearByGameValue ?? false, animated: true)
        }

    }
    
    
//    func configurBimetricCell(index: IndexPath?) {
//        
//        
//    }
    
    @IBAction func actionSwitchStateChanged(_ sender: UISwitch) {

        delegate?.btnTogglePressed()
    }

}
