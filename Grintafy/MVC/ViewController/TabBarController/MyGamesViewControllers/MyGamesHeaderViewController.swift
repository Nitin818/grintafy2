//
//  MyGamesHeaderViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 06/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class MyGamesHeaderViewController: BaseTabViewController {

    @IBOutlet weak var lcConstraintsHeaderTop: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    //MARK: - Btn Action of PlaceHolderView
    @IBAction func actionChat(_ sender: UIButton) {
        showChatVC()
        
        
    }
 
}
