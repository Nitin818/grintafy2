//
//  InviteRejectPopupViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/8/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

protocol InvitationRejectPopupDelegate: class {
    func rejectInvitation(gameId: String?, indexPath: IndexPath?, type: String?, remark: String?, senderId: String?)
}

class InviteRejectPopupViewController: BaseViewController, UITextViewDelegate {

    @IBOutlet var lblDoYouWantToWrite: UILabel!
    @IBOutlet var btnNoDecline: UIButton!
    @IBOutlet var btnYes: UIButton!
    @IBOutlet var subViewReason: UIView!
    @IBOutlet var subViewOptions: UIView!
    @IBOutlet var textView: AnimatableTextView!
    @IBOutlet var btnSubmit: UIButton!

    weak var delegate: InvitationRejectPopupDelegate?
    var gameId: String?
    var indexPath: IndexPath?
    var type: String?
    var senderId: String?
    var isForWithdraw = false
    var isStcPay = false
    var tryout:Bool?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        btnYes.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        btnSubmit.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        
        if isForWithdraw {
            
            if ^tryout{
                
                textView.setPlaceholder(str: "writeWithdrawReason".localized, fontSize: 14.0)
                lblDoYouWantToWrite.text = "Do you want to provide a reason while you are leaving the Tryout?".localized
                btnNoDecline.setTitle("justWithdraw".localized, for: .normal)
                
            }else{
                
                textView.setPlaceholder(str: "writeWithdrawReason".localized, fontSize: 14.0)
                lblDoYouWantToWrite.text = "withdrawReason".localized
                btnNoDecline.setTitle("justWithdraw".localized, for: .normal)
                
            }
            
        } else {
            textView.setPlaceholder(str: "declineReason".localized, fontSize: 14.0)
        }
        
        if L102Language.isRTL {
            textView.textAlignment = .right
            textView.semanticContentAttribute = .forceRightToLeft
        }
        
        subViewReason.isHidden = true
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        textView.updatePlaceholderFrame()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        let touch: UITouch? = touches.first
        
        if touch?.view == self.view {
            
            self.dismiss(animated: false, completion: nil)
            
        }
    }
    
    @IBAction func yesBtnAction(_ sender: Any) {
        subViewOptions.isHidden = true
        subViewReason.isHidden = false
    }
    
    @IBAction func noBtnAction(_ sender: Any) {
        delegate?.rejectInvitation(gameId: gameId, indexPath: indexPath, type: type, remark: nil, senderId: senderId)
        self.dismiss(animated: false, completion: nil)
    }
    
    @IBAction func dismissBtnAction(_ sender: Any) {
        self.dismiss(animated: false, completion: nil)
    }
    
    @IBAction func submitBtnAction(_ sender: Any) {
        let remark = textView.text.trimmed()
        
        guard !remark.isEmpty  else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please enter remark.".localized, type: .info)
            return
        }
        
        delegate?.rejectInvitation(gameId: gameId, indexPath: indexPath, type: type, remark: remark, senderId: senderId)
        self.dismiss(animated: false, completion: nil)
    }
    
    func textViewDidChange(_ textView: UITextView) {
        textView.checkPlaceholder()
    }
}
