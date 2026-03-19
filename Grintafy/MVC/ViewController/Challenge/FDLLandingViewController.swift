//
//  FDLLandingViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 18/07/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class FDLLandingViewController: GrintafyChallengeLandingViewController {

    @IBOutlet var lblSubtitles: [LabelSubTitle]!
    enum FDL_LIST_TYPE:Int {
        case tryouts = 0,clubs,academies,successStories
        
    }
    
    override func viewDidLoad() {
//        super.viewDidLoad()
        if let btn = btnBack {
            btn.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        }
        apiGetFDLChallengeStats()
    }
    
    override func setTitles() {
        
        lblSubtitles.forEachEnumerated { offset, element in
            element.textColor = UIColor(hexString: "#FDC75C")
        }
        
    }
  
    
    override func didTapListTypes(_ sender: UIButton) {
        
        switch FDL_LIST_TYPE.init(rawValue: sender.tag) ?? .tryouts {
            
        case .tryouts:
            
            let vc = StoryboardScene.DiscoverGamesFields.fdlListMainViewController.instantiate()
            vc.isOpenFDLTryout = true

            ez.topMostVC?.pushVC(vc)
            
            break
            
        case .clubs:
            
            let vc = StoryboardScene.Challenge.fdlClubsViewController.instantiate()

            self.pushVC(vc)
            
            break
            
        case .academies:
            
            let vc = StoryboardScene.DiscoverGamesFields.fdlListMainViewController.instantiate()
            vc.isOpenFDLAcademies = true

            ez.topMostVC?.pushVC(vc)
            
            
            
            break
 
        case .successStories:
            
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = PopType.commonPopup
            vc.titleCommonPopup = "Coming Soon".localized
            vc.subtitlCommonPopup = "Player's success stories  will be announced after the end of the tryouts".localized
            vc.imageIconCommonPopup = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_success_stories") : #imageLiteral(resourceName: "ic_success_stories")
            presentVC(vc)
            
            break
        }
        
    }
    
    func apiGetFDLChallengeStats(){
        
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.fdlStats, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ChallengeLandingData else {
                    return
                }
                
//                self?.challengeLandingData = responses
                self?.challenge = responses.challenge
//                self?.showSponsors(arr: responses.challenge?.sponsors ?? [])
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }

    
}
