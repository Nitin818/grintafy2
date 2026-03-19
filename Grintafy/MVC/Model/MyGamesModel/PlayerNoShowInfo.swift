//
//  PlayerNoShowInfo.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/18/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper
import EZSwiftExtensions

class PlayerNoShowInfo: Mappable {
    var playerId : PlayerIdData?
    var noShow: Bool? = false
    var voted:Bool?
    var rated:Bool?
    var isSelect = false

    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        playerId <- map["playerId"]
        noShow <- map["noShow"]
        voted <- map["voted"]
        rated <- map["rated"]
    }
    
    func openOtherUserProfile(){
        guard let id = playerId?._id else {return}
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        let navigationController = UINavigationController(rootViewController: vc)
        navigationController.isNavigationBarHidden = true
        vc.modalPresentationStyle = .overFullScreen
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)
    }
}
