//
//  SelectedChallengeFeedViewController.swift
//  Grintafy
//
//  Created by admin on 23/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

class SelectedChallengeFeedViewController: ItemsViewController {

    //MARK:- OUTLETS
    @IBOutlet weak var btnCreateChallenge: UIButton!

    @IBOutlet weak var lblSampleDescription: LabelRadioTitle!
    @IBOutlet weak var stackViewSampleToggle: UIStackView!
    @IBOutlet weak var lblSampleButtonText: UILabel!
    @IBOutlet weak var viewExtraPadding1: ViewMainHeaderBackground!
    @IBOutlet weak var viewExtraPadding2: ViewMainHeaderBackground!
    @IBOutlet weak var imageViewArrow: UIImageView!
    @IBOutlet weak var heighConstraintViewSampleVideo: NSLayoutConstraint!
    @IBOutlet weak var viewSampleVideo: ViewMainHeaderBackground!
    @IBOutlet weak var lblChallenge: UILabel!
    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var imageViewSampleVideoThumb: UIImageView!
    
    //MARK:- PROPERTIES
    
    var isSampleToggleOn = true
    
    //MARK:- VIEW CONTROLLER LIFECYCLE
    
    override func viewDidLoad() {
        super.viewDidLoad()

        NotificationCenter.default.addObserver(self, selector: #selector(didRecieveApiData(notification:)), name: NSNotification.Name(rawValue: "CHALLENGE_FILTERS"), object: nil)
        
        initialSetup()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        
    }

    
    @objc func didRecieveApiData(notification:Notification){
        
        if let userInfo = notification.userInfo as? [String:Any?]{
            
            self.weekChallengeCategory = userInfo["category"] as? FeedCategories
            self.challenge = userInfo["challenge"] as? Challenge
            
            imageViewChallengeLogo?.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo,placeHolderImage: nil)

            imageViewSampleVideoThumb?.setImage(^weekChallengeCategory?.image,placeHolderImage: nil)
        }
        
    }
    
    //MARK:- CONTROLLER INITIAL DATA SETUP
    func initialSetup(){
        
        btnCreateChallenge.isHidden = challenge?.submissions == false
        
        lblSampleDescription.textAlignment = L102Language.isRTL ? .right : .left
        imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo,placeHolderImage: nil)
        imageViewSampleVideoThumb.setImage(^weekChallengeCategory?.image,placeHolderImage: nil)
        
        ez.runThisAfterDelay(seconds: 0.5) { [weak self] in
            
            self?.toggleSample(isOpen: true)
            
        }
        
    }
    
    //MARK:- BUTTON ACTIONS
    
    @IBAction func didTapCreatePost(_ sender: UIButton) {
        
        
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if validatePlayer() == false && ^challenge?.type == "saff"{
            return
        }
        
        let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
        vc.isFromFav = true
        vc.isFromPostChallenge = true
        vc.maxNumberOfSelection = 1
        vc.challengeData = self.challenge
        vc.weekChallengeCategory = self.weekChallengeCategory
        pushVC(vc)
        
    }
    
    @IBAction func didTapToggleSampleVideo(_ sender: UIButton) {
        
        
        toggleSample(isOpen: !self.isSampleToggleOn)
    }
    
    @IBAction func didTapPlaySampleVideo(_ sender: Any) {
        
        play(identifier: ^self.weekChallengeCategory?.video)
        
    }
    
    //MARK:- COMMON FUNCTIONS
    
    func toggleSample(isOpen:Bool){
        
        self.isSampleToggleOn = isOpen
        
        self.viewSampleVideo.alpha = isOpen ? 1 : 0
        self.viewSampleVideo.isHidden = isOpen ? false : true
        self.viewExtraPadding1?.isHidden = isOpen ? false : true
        self.viewExtraPadding2?.isHidden = isOpen ? false : true
        
        UIView.animate(withDuration: 0.3) {
            
//            self.heighConstraintViewSampleVideo.constant = isOpen ? 200 : 0
            self.view.layoutIfNeeded()
        }
        
        self.lblSampleButtonText.text = isOpen ? "Hide Sample".localized : "Show Sample".localized
        self.imageViewArrow.image = isOpen ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_up") : #imageLiteral(resourceName: "ic_up")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_drop_down") : #imageLiteral(resourceName: "ic_drop_down_white"))
        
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
    
    func validatePlayer() -> Bool{
       
        
        let profileData = UserSingleton.shared.loggedInUser?.data
        
        let dob = profileData?.dob?.stringToFullDateFormat()
        let myAge = ^dob?.yearDifference
        
        let selectedChallengeData = FeedFetcher3.currentSelectedChallengeData
        let arrayValidAgeToPost = FeedFetcher3.currentSelectedChallengeData?.ages ?? [] //["12","13","14","15"]
        
        if (!arrayValidAgeToPost.contains(myAge) && arrayValidAgeToPost.isEmpty == false){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot apply for this challenge.This competition is for players from \(^selectedChallengeData?.ages?.first) to \(^selectedChallengeData?.ages?.last) years old..".localized, type: .info)
            return false
        }
        

        if (profileData?.nationalityCC != ^FeedFetcher3.currentSelectedChallengeData?.nationality && selectedChallengeData?.nationality != nil){
            
            let c = Country.countryBy(countryCode: ^selectedChallengeData?.nationality)

            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot apply for this challenge. This competition is open for players with \(^c.name) Nationality".localized, type: .info)
            return false
        }
        
        return true
    }
}
