//
//  GameDetailFooterView.swift
//  Grintafy
//
//  Created by admin on 24/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class GameDetailFooterView: UIView {

    @IBOutlet weak var viewBottomActionsParent: UIView!
    @IBOutlet weak var viewSendRequest: UIView!
    @IBOutlet weak var btnSendRequest: UIButton!
    @IBOutlet weak var viewCancelRequest: UIView!
    @IBOutlet weak var btnCancelRequest: UIButton!
    @IBOutlet weak var viewRequestAccepted: UIStackView!
    @IBOutlet weak var btnAcceptedRequest: UIButton!
    @IBOutlet weak var viewInviteAcceptReject: UIStackView!
    @IBOutlet weak var btnInviteNewReject: UIButton!
    @IBOutlet weak var btnInviteNewAccept: UIButton!
    @IBOutlet weak var viewPayOnline: UIStackView!
    @IBOutlet weak var btnPayOnline: UIButton!
    @IBOutlet weak var btnDecline: UIButton!
    @IBOutlet weak var viewOnlineGameInviteAcceptReject: UIStackView!
    @IBOutlet weak var btnWithrawElite: UIButton!
    @IBOutlet weak var btnInviteOnlineDecline: UIButton!
    @IBOutlet weak var btnInviteOnlinePay: UIButton!
    @IBOutlet weak var viewWithdraw: UIView!
    @IBOutlet weak var btnSupport: UIButton!
    @IBOutlet weak var btnWithdraw: UIButton!
    @IBOutlet weak var viewAutoJoinNoNeedRequest: UIView!
    @IBOutlet weak var btnSendGameRequest: UIButton!
    @IBOutlet weak var viewInvitePeople: UIView!
    @IBOutlet weak var btnInvitePeople: UIButton!
    @IBOutlet weak var viewCaptainVSCaptainBottomAction: UIView!
    @IBOutlet weak var btnJoinTeamA: UIButton!
    @IBOutlet weak var btnJoinTeamB: UIButton!
    
    @IBOutlet weak var lblTimeLeftTxt: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var payNowViewHeigntConstraint: NSLayoutConstraint! //31
    @IBOutlet weak var viewPayLater: UIView!
    @IBOutlet weak var imgViewInfo: UIImageView!
    @IBOutlet weak var teamSortingStackView: UIStackView!
    @IBOutlet weak var lblJoinedTeamSortingTxt: UILabel!
    @IBOutlet weak var requestAcceptRejectView: UIStackView!
    @IBOutlet weak var btnRequestReject: UIButton!
    @IBOutlet weak var btnRequestAccept: UIButton!
    
    
    var actionSendGameRequest:((UIButton)->())?
    var actionCancelRequest:((UIButton)->())?
    var btnAcceptRejectClick:((UIButton)->())?
    var actionWithDraw:((UIButton)->())?
    var actionEliteWithDraw:((UIButton)->())?
    var actionGameJoinOrDecline:((UIButton)->())?
    var actionAutoJoin:((UIButton)->())?
    var didTapChatSupport:((UIButton)->())?
    var actionInvitePeople:((UIButton)->())?
    var joinTeamClick:((UIButton)->())?
    
    // Load from XIB
      class func loadFromNib() -> GameDetailFooterView {
          let nib = UINib(nibName: "GameDetailFooterView", bundle: nil)
          return nib.instantiate(withOwner: nil, options: nil).first as! GameDetailFooterView
      }
    
    // Send Game Request
    @IBAction func actionSendGameRequest(_ sender: UIButton) {
        actionSendGameRequest?(sender)
    }
    
    @IBAction func actionCancelRequest(_ sender: UIButton) {
        actionCancelRequest?(sender)
    }
    
    @IBAction func btnAcceptRejectClick(_ sender: UIButton) {
        btnAcceptRejectClick?(sender)
    }
    
    @IBAction func actionWithDraw(_ sender: UIButton) {
        actionWithDraw?(sender)
    }
    
    @IBAction func actionEliteWithdraw(_ sender: UIButton) {
        actionEliteWithDraw?(sender)
    }
    
    @IBAction func actionGameJoinOrDecline(_ sender: UIButton) {
        actionGameJoinOrDecline?(sender)
    }
    
    @IBAction func actionAutoJoin(_ sender: UIButton) {
        actionAutoJoin?(sender)
    }
    
    
    @IBAction func didTapChatSupport(_ sender: UIButton) {
        didTapChatSupport?(sender)
    }
    
    @IBAction func actionInvitePeople(_ sender: UIButton) {
        actionInvitePeople?(sender)
    }
    
    @IBAction func joinTeamClick(_ sender: UIButton) {
        joinTeamClick?(sender)
    }
    
    @IBAction func btnRequestRejectClicked(_ sender: UIButton) {
        NotificationCenter.default.post(name: .notifyRejectUpdateNotification, object: nil)
    }
    
    @IBAction func btnRequestAcceptClicked(_ sender: UIButton) {
        NotificationCenter.default.post(name: .notifyAcceptNotification, object: nil)
    }
}
