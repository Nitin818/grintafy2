//
//  ChallengeLandingViewController.swift
//  Grintafy
//
//  Created by admin on 20/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ChallengeLandingViewController: BaseViewController {
    
    enum LIST_TYPE:Int {
        case challenges = 0,submissions,votes,winners,qualified,successStories
        
    }
    
    @IBOutlet weak var viewQualified: ViewMainBackground!
    @IBOutlet weak var lblQualifiedSubtitle: LabelTitleGreen!
    @IBOutlet weak var lblQualifiedTitle: LabelRadioTitle!
    @IBOutlet weak var sponsorContainer: UIView!
    @IBOutlet weak var stackView: UIStackView!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var imageViewLogo: UIImageView!
    
    var challenge:Challenge?{
        didSet{
            imageViewLogo?.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo,placeHolderImage: nil)
        }
    }
    var challengeLandingData:ChallengeLandingData?{
        didSet{
            setTitles()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        apiGetChallengeStats()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
    }
    
    func setTitles(){
        
        lblQualifiedTitle.text = ^challengeLandingData?.qualified?.title
        lblQualifiedSubtitle.text = ^challengeLandingData?.qualified?.subTitle
        
        viewQualified.alpha = ^challengeLandingData?.stats?.qualified > 0 ? 1 : 0.5
    }
    
    func showSponsors(arr:[ImageModeOf]){
        
        arr.forEach { (url) in
            
            let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 36, height: 36))
            imageView.contentMode = .scaleAspectFit
            imageView.widthAnchor.constraint(equalToConstant: 46).isActive = true
            imageView.setImage(AppMode.isDarkMode ? ^url.darkMode : ^url.lightMode, completed: nil, placeHolderImage: nil)
            stackView.addArrangedSubview(imageView)
            
        }
        
    }
    
    @IBAction func actionSaffInfo(_ sender: UIButton) {
        DispatchQueue.main.async{
            let vc = StoryboardScene.SideMenu.achievmentJourneyInfoShieldPopupVC.instantiate()
            //            vc.arrJourneyData = self.achievementData?.journey
            vc.isFromSAFF = true
            vc.isModalInPresentation = true
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.present(vc, animated: false, completion: nil)
        }
    }
    
    @IBAction func didTapListTypes(_ sender: UIButton) {
        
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
            
            let vc = StoryboardScene.Challenge.votesChallengeListViewController.instantiate()
            vc.challenge = challenge
            vc.isFromVotingList = true
            self.pushVC(vc)
            
            break
            
        case .winners:
            
            let vc = StoryboardScene.Challenge.challengeWinnersViewController.instantiate()
            vc.challengeId = self.challenge?._id
            self.pushVC(vc)
            
            //            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            //            vc.popUpType = PopType.commonPopup
            //            vc.titleCommonPopup = "Coming Soon".localized
            //            vc.subtitlCommonPopup = "The winners will be announced after voting".localized
            //            vc.imageIconCommonPopup = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_winners") : #imageLiteral(resourceName: "ic_winners_white")
            //            presentVC(vc)
            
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
    
    func apiGetChallengeStats(){
        
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getChallengeStats(challengeId: challenge?._id), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ChallengeLandingData else {
                    return
                }
                
                self?.challengeLandingData = responses
                self?.challenge = responses.challenge
                self?.showSponsors(arr: responses.challenge?.sponsors ?? [])
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
}
