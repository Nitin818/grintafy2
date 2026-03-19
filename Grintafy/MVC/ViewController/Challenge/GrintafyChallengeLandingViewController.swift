//
//  GrintafyChallengeLandingViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 06/07/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class GrintafyChallengeLandingViewController: ChallengeLandingViewController {
    
    @IBOutlet weak var lblVotesSubtitle: LabelTitleGreen!
    @IBOutlet weak var lblVotesTitle: LabelRadioTitle!
    @IBOutlet weak var lblWinnersSubtitle: LabelTitleGreen!
    @IBOutlet weak var lblWinnerTitle: LabelRadioTitle!
    @IBOutlet weak var viewSponsors: UIView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func showSponsors(arr: [ImageModeOf]) {
        
        if (arr.isEmpty){
            viewSponsors.isHidden = true
            return
        }
        
        super.showSponsors(arr: arr)
        
    }

    override func setTitles() {
        
        lblVotesTitle.text = ^challengeLandingData?.votes?.title
        lblVotesSubtitle.text = ^challengeLandingData?.votes?.subTitle
        
        lblVotesTitle.superview?.superview?.alpha = ^challengeLandingData?.stats?.votes > 0 ? 1 : 0.5
        
        lblWinnerTitle.text = ^challengeLandingData?.winners?.title
        lblWinnersSubtitle.text = ^challengeLandingData?.winners?.subTitle
        
        lblWinnerTitle.superview?.superview?.alpha = ^challengeLandingData?.stats?.winners > 0 ? 1 : 0.5
    }

    override func didTapListTypes(_ sender: UIButton) {
        
        switch LIST_TYPE.init(rawValue: sender.tag) ?? .challenges {
            
        case .challenges:
            
            let vc = StoryboardScene.Challenge.challengeListViewController.instantiate()
            vc.challenge = challenge
            self.pushVC(vc)
            
            break
            
        case .submissions:
            
            let vc = StoryboardScene.Challenge.challengesMainFeedViewController.instantiate()
            vc.challenge = challenge
            vc.isComingFromVC = IsComingFrom.challengeMainFeed
            vc.challengeLandingData = self.challengeLandingData
            self.pushVC(vc)
            
            break
            
        case .votes:
            
            if (^self.challengeLandingData?.stats?.votes > 0){
                let vc = StoryboardScene.Challenge.votesChallengeListViewController.instantiate()
                vc.challenge = challenge
                vc.isFromVotingList = true
                self.pushVC(vc)
            }else{
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.commonPopup
                vc.titleCommonPopup = "Coming Soon".localized
                vc.subtitlCommonPopup = "Voting stage will open soon".localized
                vc.imageIconCommonPopup = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_votes") : #imageLiteral(resourceName: "ic_votes")
                presentVC(vc)
            }
            
            
            
            break
            
        case .winners:
            
            if (^self.challengeLandingData?.stats?.winners > 0){
                let vc = StoryboardScene.Challenge.challengeWinnersViewController.instantiate()
                vc.challengeId = self.challenge?._id
                vc.challenge = self.challenge
                self.pushVC(vc)
            }else{
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.commonPopup
                vc.titleCommonPopup = "Coming Soon".localized
                vc.subtitlCommonPopup = "The winners will be announced after the end of the vote.".localized
                vc.imageIconCommonPopup = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_winners") : #imageLiteral(resourceName: "ic_winners")
                
                ez.topMostVC?.present(vc, animated: false, completion: nil)
            }
            
      
            break
            
        case .qualified:
            
            
            if (^self.challengeLandingData?.stats?.qualified > 0){
                let vc = StoryboardScene.Challenge.challengeQualifiedViewController.instantiate()
                vc.challenge = self.challenge
                self.pushVC(vc)
            }else{
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.commonPopup
                vc.titleCommonPopup = "Coming Soon".localized
                vc.subtitlCommonPopup = "Qualified players will be announced after the end of the competition".localized
                vc.imageIconCommonPopup = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_qualified") : #imageLiteral(resourceName: "ic_qualified")
                presentVC(vc)
            }
            
            break
        case .successStories:
            
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = PopType.commonPopup
            vc.titleCommonPopup = "Coming Soon".localized
            vc.subtitlCommonPopup = "Player's success stories  will be announced after the end of the tryouts".localized
            vc.imageIconCommonPopup = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_success") : #imageLiteral(resourceName: "ic_success")
            presentVC(vc)
            
            break
        }
        
    }
    
}
