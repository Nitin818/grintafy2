//
//  OwnSideMenuNavigationController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 02/12/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import SideMenu

class OwnSideMenuNavigationController: SideMenuNavigationController {


    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)

    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        NotificationCenter.default.post(name: Notification.Name("StopVideo"), object: nil,userInfo: ["isResume":true])
        

    }
}
