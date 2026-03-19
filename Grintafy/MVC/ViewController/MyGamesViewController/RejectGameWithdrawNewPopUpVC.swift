//
//  RejectGameWithdrawNewPopUpVC.swift
//  Grintafy
//
//  Created by admin on 21/08/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class RejectGameWithdrawNewPopUpVC: UIViewController {
    
    @IBOutlet weak var lblReasontext: UILabel!
    @IBOutlet weak var btnWithdraw: UIButton!
    @IBOutlet weak var btnKeepJoin: UIButton!
    @IBOutlet weak var viewBg: UIView!
    
    weak var delegate: InvitationRejectPopupDelegate?
    var gameId: String?
    var indexPath: IndexPath?
    var type: String?
    var senderId: String?
    var isForWithdraw = false
    var isStcPay = false
    var tryout:Bool?
    var textReject = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        if isForWithdraw == false{
            btnWithdraw.setTitle("decline".localized, for: .normal)
            lblReasontext.text = "Do you want to write the reason for declining request.".localized
        }
        btnKeepJoin?.backgroundColor = UIColor(hexString: "42C55A")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {[self] in
            viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        }
        btnKeepJoin?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 18)
        btnWithdraw?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 18)
    }
    
    @IBAction func closeClicked(_ sender: UIButton) {
        viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.dismiss(animated: true)
    }
    
    @IBAction func keepJoinClicked(_ sender: UIButton) {
        viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.dismiss(animated: true)
    }
    
    @IBAction func withdrawClicked(_ sender: UIButton) {
        //  self.dismiss(animated: false) {
        
       /* if isForWithdraw == false{
            delegate?.rejectInvitation(gameId: gameId, indexPath: indexPath, type: type, remark: nil, senderId: senderId)
            self.dismiss(animated: true)
            return
        }*/
        viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        let vc = WithdrawReasonPopUpVC()
        vc.modalPresentationStyle = .overFullScreen
        vc.isForWithdraw = isForWithdraw
        vc.clouserWithdraw = { [self] remark in
                delegate?.rejectInvitation(gameId: gameId, indexPath: indexPath, type: type, remark: remark, senderId: senderId)
        }
        ez.topMostVC?.present(vc, animated: false)
        //self.present(vc, animated: false, completion: nil)
        //  }
    }
}
