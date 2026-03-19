//
//  RedeemCodeVC.swift
//  Grintafy
//
//  Created by admin on 26/11/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class RedeemCodeVC: UIViewController {
    
    @IBOutlet weak var viewInner: UIView!
    @IBOutlet weak var lblRedeemTxt: UILabel!
    @IBOutlet weak var lblCode: UILabel!
    @IBOutlet weak var lblPinTxt: UILabel!
    @IBOutlet weak var lblPinCode: UILabel!
    @IBOutlet weak var viewPinCode: UIView!
    @IBOutlet weak var btnCopyCode: UIButton!
    @IBOutlet weak var viewInnerHeightConstraint: NSLayoutConstraint! //431
    @IBOutlet weak var btnCopyHeightConstraint: NSLayoutConstraint! //50
    @IBOutlet weak var copyImgView: UIImageViewCustom!
    @IBOutlet weak var copyImageViewTrailingConstraint: NSLayoutConstraint! //16
    @IBOutlet weak var copyImgViewWidthConstraint: NSLayoutConstraint!//24
    
    var code:String?
    var pinCode:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [self] in
            self.viewInner.roundCorners([.topLeft,.topRight], radius: 17)
          // let result = String(code?.prefix(10) ?? "")
            lblCode.text = code
        }
        lblRedeemTxt.text = "Your Redeem code".localized
        btnCopyCode.setTitle("Copy Code".localized, for: .normal)
        lblPinTxt.text = "Your Pin code".localized

        if pinCode == nil || pinCode == ""{
            copyImgView?.isHidden = true
            viewInnerHeightConstraint?.constant = 350
            btnCopyHeightConstraint.constant = 50
            btnCopyCode.isHidden = false
            viewPinCode.isHidden = true
            copyImageViewTrailingConstraint.constant = 0
            copyImgViewWidthConstraint.constant = 0
        }else{
            viewInnerHeightConstraint?.constant = 420
            lblPinCode.text = pinCode
        }
    }
    
    @IBAction func crossClicked(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    @IBAction func clickCopyCode(_ sender: UIButton) {
        UIPasteboard.general.string = code//self.lblCode.text
        Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Redeem code copied".localized, type: .info)
    }
    
    @IBAction func pinCodeClicked(_ sender: UIButton) {
        UIPasteboard.general.string = pinCode//self.lblCode.text
        Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Pin code copied".localized, type: .info)
    }
}
