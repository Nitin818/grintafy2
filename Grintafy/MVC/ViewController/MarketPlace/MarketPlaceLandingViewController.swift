//
//  MarketPlaceLandingViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 25/08/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import AVKit

class MarketPlaceLandingViewController: BaseViewController {

    enum ENUM_ACTION_TYPE:Int {
        case merchandise = 1
        case summerCamp = 2
        case trials = 3
        case scholarshipProgram = 4
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

//        let vc = StoryboardScene.MarketPlace.marketPlaceTutorialVideoViewController.instantiate()
//        vc.modalPresentationStyle = .overFullScreen
//        ez.topMostVC?.present(vc, animated: false)
        
    }
   
    @IBAction func didTapAction(sender:UIButton){
        
        let type = ENUM_ACTION_TYPE(rawValue: sender.tag)
        
        switch type {
            
        case .merchandise:
            break
            
        case .summerCamp:
            
            EventsManager.logEvent(withNameString: "marketplace_camps", infoDictionary: nil)
            
//            if /UserSingleton.shared.isSummerCampSampleOpened == false{
//
//                UserSingleton.shared.isSummerCampSampleOpened = true
//                play(identifier: /UserSingleton.shared.sampleSummarCampVideo)
//
//            }
            let vc = StoryboardScene.MarketPlace.marketPlaceSummerCampViewController.instantiate()
            ez.topMostVC?.pushVC(vc)
            
            break
        case .trials:
            break
        case .scholarshipProgram:
            break
        default:
            break
        }
        
    }
    
    func play(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        let videoURL = URL(string: identifier)
        let player = AVPlayer(url: videoURL!)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
        
    }
}
