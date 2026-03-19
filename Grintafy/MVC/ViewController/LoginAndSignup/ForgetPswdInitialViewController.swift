//
//  ForgetPswdInitialViewController.swift
//  Grintafy
//
//  Created by cbl16 on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class ForgetPswdInitialViewController: BaseViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    //MARK:- Button Actions
    
    ///Forget Password via Phone Email
    @IBAction func btnActnViaEmail(_ sender: Any) {
        let vc = StoryboardScene.OtherVC.resetPasswordViewController.instantiate()
        pushVC(vc)
    }
    
    ///Forget Password via Phone
    @IBAction func btnActnViaPhone(_ sender: Any) {
        guard let vc = R.storyboard.loginAndSignup.resetPswdUsingPhoneViewController() else { return }
        pushVC(vc)
    }
    
}
