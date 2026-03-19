//
//  GameWithdrawBefore1HourPopUp.swift
//  Grintafy
//
//  Created by admin on 07/08/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class GameWithdrawBefore1HourPopUp: UIViewController {

    @IBOutlet weak var imgCross: UIImageView!
    
    @IBOutlet weak var btnBg: UIButton!
    @IBOutlet weak var btnKeepJoin: UIButton!
    @IBOutlet weak var btnWithdraw: UIButton!
    
    var withdrawClouser:(()->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        btnKeepJoin?.backgroundColor = UIColor(hexString: "42C55A")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {[self] in
            btnBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        }
        btnKeepJoin?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 18)
        btnWithdraw?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 18)
        
        imgCross?.addTapGesture { [weak self] (gesture) in
            self?.dismiss(animated: true)
        }
    }
    
    @IBAction func closeClicked(_ sender: UIButton) {
        btnBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.dismiss(animated: true)
    }
    
    @IBAction func JoinClicked(_ sender: UIButton) {
        btnBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.dismiss(animated: true)
    }
    
    @IBAction func withdrawClicked(_ sender: UIButton) {
        btnBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        withdrawClouser?()
      //  self.dismiss(animated: true)
    }
}
