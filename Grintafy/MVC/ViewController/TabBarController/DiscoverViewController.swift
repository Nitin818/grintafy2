//
//  DiscoverViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class DiscoverViewController: BaseTabViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func btnActionShowChat(_ sender: Any) {
        
//        let vc = R.storyboard.chat.discoverTabViewController()
//        self.pushVC(vc)
        showChatVC()
    }
    
    @IBAction func btnActionGames(_ sender: UIButton) {
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        if UserSingleton.shared.isWorkOutEnabled{
            vc.selectedIndex = 1
        }else{
            vc.selectedIndex = 0
            
        }
//        vc.selectedIndex = 0
        pushVC(vc)
    }

    @IBAction func btnActionFields(_ sender: UIButton) {
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
//        vc.selectedIndex = 1
        if UserSingleton.shared.isWorkOutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else if UserSingleton.shared.isWorkOutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
        pushVC(vc)
    }
    
    @IBAction func btnActionPlayer(_ sender: UIButton) {
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
//        vc.selectedIndex = 2
        if UserSingleton.shared.isWorkOutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 4
        }else if UserSingleton.shared.isWorkOutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else{
            vc.selectedIndex = 2
        }
        pushVC(vc)
    }

}
