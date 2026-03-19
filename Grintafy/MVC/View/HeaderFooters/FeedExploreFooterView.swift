//
//  FeedExploreFooterView.swift
//  Grintafy
//
//  Created by Apple on 03/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class FeedExploreFooterView: UICollectionReusableView {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    @IBAction func btnFieldsAction() {
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
//        vc.selectedIndex = 1
        vc.isFromFeeds = true
        if UserSingleton.shared.isWorkOutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else if UserSingleton.shared.isWorkOutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
        
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func btnGamesAction() {
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.selectedIndex = 0
//        vc.isWorkoutEnabled = self.isWorkoutEnabled
        if UserSingleton.shared.isWorkOutEnabled{
            vc.selectedIndex = 1
        }else{
            vc.selectedIndex = 0
            
        }
        vc.isFromFeeds = true
        ez.topMostVC?.pushVC(vc)
    }
    
}
