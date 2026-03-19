//
//  ChallengesMainFeedViewController.swift
//  Grintafy
//
//  Created by admin on 19/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class ChallengesMainFeedViewController: ItemsViewController {

    @IBOutlet weak var btnCreateChallenge: UIButton!
    @IBOutlet weak var dotFilter: UIImageView!
    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    
    var arrayAges:[Int]?
    var arrayCategories:[FeedCategories]?
    var challengeLandingData:ChallengeLandingData?
    var filterData:FeedFilterData?{
        didSet{
            dotFilter.isHidden = filterData == nil
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "SET_CHALLENGE_FILTERS"), object: nil, userInfo: ["filterData":filterData])
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        btnCreateChallenge.isHidden = challenge?.submissions == false
        
        NotificationCenter.default.addObserver(self, selector: #selector(didRecieveFilters(notification:)), name: NSNotification.Name(rawValue: "CHALLENGE_FILTERS"), object: nil)
        
        imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo,placeHolderImage: nil)
    }

    @IBAction func didTapChallenges(_ sender: Any) {
        
        let vc = StoryboardScene.Challenge.challengeListViewController.instantiate()
        vc.challenge = challenge
        self.pushVC(vc)
    }
    
    @IBAction func didTapVotes(_ sender: Any) {
        
        if (^FeedFetcher3.currentSelectedChallengeData?.votes > 0){
            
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
        
    }
    
    @IBAction func didTapFilter(_ sender: Any) {
        
        let vc = StoryboardScene.New.challengeFeedFilterViewController.instantiate()
        vc.modalPresentationStyle = .overCurrentContext
        vc.filterData = self.filterData
        
        vc.arrayChallengeAges = arrayAges?.map({$0.toString}) ?? []
        vc.arrayChallengeCategories = self.arrayCategories ?? []
        vc.isFromFDL = ^self.challenge?.type == "grintafy"
        vc.callBackFilterUpdate = { (filterData) in
                
            self.filterData = filterData
            
        }
        self.presentVC(vc)
    }
    
    @objc func didRecieveFilters(notification:Notification){
        
        if let userInfo = notification.userInfo as? [String:Any?]{
            
            arrayAges = userInfo["ages"] as? [Int]
            arrayCategories = userInfo["categories"] as? [FeedCategories]
            self.challenge = userInfo["challenge"] as? Challenge
            
            imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo,placeHolderImage: nil)
            
        }
        
    }
    
    @IBAction func didTapCreateChallenge(_ sender: UIButton) {
        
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
        
        let challengeData = Challenge()
        challengeData._id = self.challenge?._id
        challengeData.logo = self.challenge?.logo
        challengeData.title = self.challenge?.title
        challengeData.description = self.challenge?.description
        challengeData.categories = self.arrayCategories
        challengeData.type = self.challenge?.type
        vc.challengeData = challengeData
        pushVC(vc)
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
        

        if (profileData?.nationalityCC != ^selectedChallengeData?.nationality && selectedChallengeData?.nationality != nil){
            
            let c = Country.countryBy(countryCode: ^selectedChallengeData?.nationality)

            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot apply for this challenge. This competition is open for players with \(^c.name) Nationality".localized, type: .info)
            return false
        }
        
        return true
        
    }
}
