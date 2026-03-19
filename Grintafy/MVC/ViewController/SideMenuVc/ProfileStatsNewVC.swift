//
//  ProfileStatsNewVC.swift
//  Grintafy
//
//  Created by admin on 10/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import Charts
import EZSwiftExtensions
import DropDown
import SideMenu

class ProfileStatsNewVC: UIViewController {
    
    @IBOutlet weak var scrollViewStats: UIScrollView!
    @IBOutlet weak var lblManoftheMatch: UILabel!
    @IBOutlet weak var lblTeamOfTheWeek: UILabel!
    @IBOutlet weak var lblTeamOfTheMonth: UILabel!
    @IBOutlet weak var lblBestList: UILabel!
    @IBOutlet weak var lblGames: UILabel!
    @IBOutlet weak var lblNoShow: UILabel!
    @IBOutlet weak var viewPrimary: UIView!
    @IBOutlet weak var viewSecondary: UIView!
    @IBOutlet weak var lblPrinary: UILabel!
    @IBOutlet weak var lblSecondary: UILabel!
    @IBOutlet weak var lblOrganised: UILabel!
    @IBOutlet weak var lblUpcoming: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var viewSkills: UIView!
  //  @IBOutlet var stackViewSliders: UIStackView!
    @IBOutlet var rangeSeekSliderCollection: [CustomUISlider]!
    @IBOutlet var liveRangeSeekSliderCollection: [CustomUISlider]!
    @IBOutlet var collectionPlayerRatingLabels: [UILabel]!
    @IBOutlet var collectionLiveRatingLabels: [UILabel]!
    @IBOutlet var chartView: RadarChartView!
    @IBOutlet weak var stackViewStatsPremium: UIStackView!
    @IBOutlet var rangeSeekCollectionPremium: [CustomUISlider]!
    @IBOutlet var lblCollectionPremium: [UILabel]!
    @IBOutlet weak var spiderChartViewPremium: RadarChartView!
    @IBOutlet weak var viewDropPosition: UIView!
 //   @IBOutlet weak var stackViewGrinataOrPlayerSkills: UIStackView!
    @IBOutlet weak var viewManOfTheMatch: UIView!
    
    @IBOutlet weak var viewTeamOfTheWeek: UIView!
    @IBOutlet weak var viewTeamOfTheMonth: UIView!
    @IBOutlet weak var viewBestLists: UIView!
    @IBOutlet weak var viewSoccerss: UIView!
    @IBOutlet weak var viewNoShow: UIView!
    @IBOutlet weak var btnPlayerss: UIButton!
    
    @IBOutlet weak var lblPlayerStatsText: UILabel!
    @IBOutlet weak var lblManOfTheMatchText: UILabel!
    @IBOutlet weak var lblTeamOfTheWeelText: UILabel!
    @IBOutlet weak var lblTeamOfTheMonthText: UILabel!
    @IBOutlet weak var lblBestListText: UILabel!
    @IBOutlet weak var lblGamesTxtt: UILabel!
    @IBOutlet weak var lblNoShowwTxt: UILabel!
    @IBOutlet weak var lblPositionTxtt: UILabel!
    @IBOutlet weak var lblPrimaryPositiontxtt: UILabel!
    @IBOutlet weak var lblSecondaryTxtt: UILabel!
    @IBOutlet weak var lblOrganiserStatsText: UILabel!
    @IBOutlet weak var lblOrganiseTxtt: UILabel!
    @IBOutlet weak var lblUpcomingTxtt: UILabel!
    @IBOutlet weak var lblRatingTxtt: UILabel!
    @IBOutlet weak var lblSkillsTexxtt: UILabel!
    @IBOutlet weak var viewGameShow: UIView!
    @IBOutlet weak var viewOrganiser: UIView!
    @IBOutlet weak var viewPosition: UIView!
    @IBOutlet weak var viewMainManOfTheMatch: UIView!
    @IBOutlet weak var viewPerformance: UIView!
    @IBOutlet weak var btnEditSkill: UIButton!
    @IBOutlet weak var btnEditSkillWidthConstraint: NSLayoutConstraint! //34
    @IBOutlet weak var lblCompleteProfileTxt: UILabel!
    
    @IBOutlet weak var lblAddWhichPositionTxt: UILabel!
    
    @IBOutlet weak var btnAddPositionPerformance: UIButton!
    
    @IBOutlet weak var viewRating1: UIView!
    
    var isOrganizerSkillsSelected = false
    var clouserScroll:(()->())?
    var clouserUpdateRating:((Float)->())?
    var clouserChangeTitle:(()->())?
    var clouserChangePostion:((Position?)->())?
    var isLiveChartEnabled: Bool = false {
        didSet {
         //   gliveWrapperView?.backgroundColor = .clear //isLiveChartEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0)
            
//            if stackViewGLiveLegend.isHidden{
//                playerWrapperView?.backgroundColor = isLiveChartEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9)
//                imgPlayerCheck.isHidden = true
//                viewRedPlayeer.isHidden = false
//                constraintRedHeight.constant = 8
//                constraintRedWidth.constant = 8
//            }else{
//                imgPlayerCheck.isHidden = false
//                viewRedPlayeer.isHidden = true
//                   playerWrapperView?.backgroundColor = .clear//isLiveChartEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9)
//            }
         
            
//            imgLiveCheck?.image = self.gliveSelected ? #imageLiteral(resourceName: "ic_check_1_wt.png") : #imageLiteral(resourceName: "ic_check_0_wt.png")
//            imgPlayerCheck?.image = self.playerSelected ? #imageLiteral(resourceName: "ic_check_1_wt.png") : #imageLiteral(resourceName: "ic_check_0_wt.png")
            setChartData()
            setPremiumOrganizerChartData()
        }
    }
    
    var profileModel : Profilemodel?{
        didSet{
            
            
            if let model = profileModel?.data?.stats?.gameStats {
                lblGames?.text = ^model.totalgame?.toString
                self.lblOrganised?.text = "\(^model.createdgame)"

            }
            
            self.lblUpcoming?.text = "\(^profileModel?.data?.stats?.upcoming)"
            self.lblRating?.text = "\(Int(^profileModel?.data?.stats?.orgAvgRating * 20)) " + "(\(^profileModel?.data?.stats?.orgRatedBy))"
            
            lblManoftheMatch?.text = ^profileModel?.data?.totalManOfTheMatch?.toString
            lblTeamOfTheWeek?.text = ^profileModel?.data?.totalTeamOfTheWeeks?.toString
            lblTeamOfTheMonth?.text = ^profileModel?.data?.totalTeamOfTheMonths?.toString
            lblBestList?.text = ^profileModel?.data?.totalBestLists?.toString
            let noShowTitle = ^profileModel?.data?.noShowCount?.toString
            lblNoShow?.text = noShowTitle
            
            if let position = profileModel?.data?.position {
                lblPrinary?.text   = L102Language.isRTL ? position.primary?.codeAr : position.primary?.codeEn
                lblSecondary?.text = L102Language.isRTL ? position.secondary?.codeAr : position.secondary?.codeEn
            }
            
            if (^profileModel?.data?.stats?.orgAvgRating == 0){
                
              //  viewOrganizerAndPlayerChartParent.isHidden = true
                
            }else{

//                let isGrintafyPlusOrganizer = ^profileModel?.data?.stats?.orgAvgRating != 0 && profileModel?.data?.packageEnum == .organizer && ^profileModel?.data?.grintafyPlus
             //   viewOrganizerAndPlayerChartParent.isHidden = false//isGrintafyPlusOrganizer == false
                
            }

            
//            viewTotalPlayers.isHidden = profileModel?.data?.clubAccount == false
        }
    }
    
    
    var isDefenceHidden: Bool {
        let primaryPositionCode = ^profileModel?.data?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileModel?.data?.position?.secondary?.codeEn
        
        return !(primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
    }
    
    var isGKHidden: Bool {
        let primaryPositionCode = ^profileModel?.data?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileModel?.data?.position?.secondary?.codeEn
        
        return !(primaryPositionCode == "GK" || secondaryPositionCode == "GK")
    }
    
    var activities: [String] {
        var arr = ["Speed".localized, "Shooting".localized, "Dribbling".localized, "Passing".localized, "Stamina".localized, "Grinta".localized]
        if !isDefenceHidden {
            arr.append("Defense".localized)
        }
        if !isGKHidden {
            arr.append("Goal Keeping".localized)
        }
        return arr
    }
    
    var organzierActivities: [String] {
        var arr = ["Game Quality".localized, "Commitment".localized, "Attitude".localized, "Cooperativeness".localized, "Punctuality".localized]

        return arr
    }
    
    var playerSelected = true
    var gliveSelected = false
    var bothSelected = false

    override func viewDidLoad() {
        super.viewDidLoad()
       // stackViewSliders.isHidden = true
        chartView.isHidden = false
       // stackViewStatsPremium.isHidden = true
        
        if UserSingleton.shared.menuModal?.packageEnum == .organizer || UserSingleton.shared.menuModal?.packageEnum == .goat{
            // if (UserSingleton.shared.isGrintafyPlus){
            if UserSingleton.shared.menuModal?.gplus?.grintafyPlus == true{
                spiderChartViewPremium.isHidden = false
                chartView.isHidden = true
                btnPlayerss.setTitle("Organizer_Stats".localized, for: .normal)
            }
        }else{
            spiderChartViewPremium.isHidden = true
            chartView.isHidden = false
            btnPlayerss.setTitle("player".localized, for: .normal)
        }
        
   
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        
//        collectionLiveRatingLabels.forEach({$0.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) })
//        liveRangeSeekSliderCollection.forEach({$0.minimumTrackTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)})
        
        
        
        
        lblPlayerStatsText.text = "Player Stats".localized
        lblManOfTheMatchText.text = "man_of_the_match".localized
        lblTeamOfTheWeelText.text = "Team of the week".localized
        lblTeamOfTheMonthText.text = "Team of the month".localized
        lblBestListText.text = "The best list".localized
        lblGamesTxtt.text = "Games".localized
        lblNoShowwTxt.text = "No Show".localized
        lblPositionTxtt.text = "Position".localized
        lblPrimaryPositiontxtt.text = "Primary Position".localized
        lblSecondaryTxtt.text = "Secondary Position".localized
        lblOrganiserStatsText.text = "Organiser Stats".localized
        lblOrganiseTxtt.text = "Organised".localized
        lblUpcomingTxtt.text = "Upcoming".localized
        lblRatingTxtt.text = "Rating".localized
        lblSkillsTexxtt.text = "Skills".localized
        lblCompleteProfileTxt.text = "Complete your profile".localized
        lblAddWhichPositionTxt.text = "Add which position you play and your skills to enjoy Grintafy even more".localized
        btnAddPositionPerformance.setTitle("Add Position and Attributes".localized, for: .normal)
        
        // Do any additional setup after loading the view.
//        profileModel?.data?.ratedBy
        if let model = profileModel?.data?.stats?.gameStats {
            lblGames?.text = ^model.totalgame?.toString
            self.lblOrganised?.text = "\(^model.createdgame)"
        }
        
        let isMe = ^profileModel?.data?._id == ^UserSingleton.shared.loggedInUser?.data?._id
        if isMe == true{
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                viewMainManOfTheMatch.isHidden = true
                viewSkills.isHidden = true
                viewPosition.isHidden = true
                viewOrganiser.isHidden = true
                viewPerformance.isHidden = false
                
            }else{
                viewMainManOfTheMatch.isHidden = false
                viewSkills.isHidden = false
                viewPosition.isHidden = false
                viewOrganiser.isHidden = false
                viewPerformance.isHidden = true
            }
        }else{
            viewPerformance.isHidden = true
        }
        
        self.lblUpcoming?.text = "\(^profileModel?.data?.stats?.upcoming)"
        self.lblRating?.text = "\(Int(^profileModel?.data?.stats?.orgAvgRating * 20)) " + "(\(^profileModel?.data?.stats?.orgRatedBy))"
        
        lblManoftheMatch?.text = ^profileModel?.data?.totalManOfTheMatch?.toString
        lblTeamOfTheWeek?.text = ^profileModel?.data?.totalTeamOfTheWeeks?.toString
        lblTeamOfTheMonth?.text = ^profileModel?.data?.totalTeamOfTheMonths?.toString
        lblBestList?.text = ^profileModel?.data?.totalBestLists?.toString
        let noShowTitle = ^profileModel?.data?.noShowCount?.toString
        lblNoShow?.text = noShowTitle
        
        viewManOfTheMatch?.isHidden = ^profileModel?.data?.totalManOfTheMatch <= 0
        viewTeamOfTheWeek?.isHidden = ^profileModel?.data?.totalTeamOfTheWeeks <= 0
        viewTeamOfTheMonth?.isHidden = ^profileModel?.data?.totalTeamOfTheMonths <= 0
        viewBestLists?.isHidden = ^profileModel?.data?.totalBestLists <= 0
        
        if ^profileModel?.data?.stats?.gameStats?.totalgame <= 0 && ^profileModel?.data?.noShowCount <= 0{
          //  viewGameShow?.isHidden = true
        }
        
       // viewSoccerss?.isHidden = ^profileModel?.data?.stats?.gameStats?.totalgame <= 0
       // viewNoShow?.isHidden = ^profileModel?.data?.noShowCount <= 0
        
        
        if let stats = profileModel?.data?.stats {
 
//            setStatsValue(rangeSlider: rangeSeekCollectionPremium[0], value: Float((^stats.orgQuality)))
//            setStatsValue(rangeSlider: rangeSeekCollectionPremium[1], value: Float((^stats.orgCommitment)))
//            setStatsValue(rangeSlider: rangeSeekCollectionPremium[2], value: Float((^stats.orgAttitude)))
//            setStatsValue(rangeSlider: rangeSeekCollectionPremium[3], value: Float((^stats.orgCooperative)))
//            setStatsValue(rangeSlider: rangeSeekCollectionPremium[4], value: Float((^stats.orgPunctuality)))
//            
//            lblCollectionPremium[0].text = ((stats.orgQuality) ?? 0.0).ratingMultiplyTwenty
//            lblCollectionPremium[1].text = ((stats.orgCommitment) ?? 0.0).ratingMultiplyTwenty
//            lblCollectionPremium[2].text = ((stats.orgAttitude) ?? 0.0).ratingMultiplyTwenty
//            lblCollectionPremium[3].text = ((stats.orgCooperative) ?? 0.0).ratingMultiplyTwenty
//            lblCollectionPremium[4].text = ((stats.orgPunctuality) ?? 0.0).ratingMultiplyTwenty
            
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[0], value: (^stats.speed as NSString).floatValue)
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[1], value: (^stats.shooting as NSString).floatValue)
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[2], value: (^stats.dribbling as NSString).floatValue)
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[3], value: (^stats.passing as NSString).floatValue)
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[4], value: (^stats.stamina as NSString).floatValue)
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[5], value: (^stats.attitude as NSString).floatValue)
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[6], value: (^stats.defence as NSString).floatValue)
//            setStatsValue(rangeSlider: rangeSeekSliderCollection[7], value: (^stats.goalKeeping as NSString).floatValue)
//            
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[0], value: (^stats.liveSpeed as NSString).floatValue)
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[1], value: (^stats.liveShooting as NSString).floatValue)
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[2], value: (^stats.liveDribbling as NSString).floatValue)
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[3], value: (^stats.livePassing as NSString).floatValue)
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[4], value: (^stats.liveStamina as NSString).floatValue)
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[5], value: (^stats.liveAttitude as NSString).floatValue)
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[6], value: (^stats.liveDefense as NSString).floatValue)
//            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[7], value: (^stats.liveGoalKeeping as NSString).floatValue)
            
//            collectionPlayerRatingLabels[0].text = (Double(stats.speed ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionPlayerRatingLabels[1].text = (Double(stats.shooting ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionPlayerRatingLabels[2].text = (Double(stats.dribbling ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionPlayerRatingLabels[3].text = (Double(stats.passing ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionPlayerRatingLabels[4].text = (Double(stats.stamina ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionPlayerRatingLabels[5].text = (Double(stats.attitude ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionPlayerRatingLabels[6].text = (Double(stats.defence ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionPlayerRatingLabels[7].text = (Double(stats.goalKeeping ?? "0") ?? 0.0).ratingMultiplyTwenty
//            
//            collectionLiveRatingLabels[0].text = (Double(stats.liveSpeed ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionLiveRatingLabels[1].text = (Double(stats.liveShooting ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionLiveRatingLabels[2].text = (Double(stats.liveDribbling ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionLiveRatingLabels[3].text = (Double(stats.livePassing ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionLiveRatingLabels[4].text = (Double(stats.liveStamina ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionLiveRatingLabels[5].text = (Double(stats.liveAttitude ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionLiveRatingLabels[6].text = (Double(stats.liveDefense ?? "0") ?? 0.0).ratingMultiplyTwenty
//            collectionLiveRatingLabels[7].text = (Double(stats.liveGoalKeeping ?? "0") ?? 0.0).ratingMultiplyTwenty
            
            let stringIsOrg = stats.grintaVerified ? "stats.verifiedOrganiser".localized : "stats.Organiser".localized
          //  lblVerifiedText.text = stringIsOrg
        //    imgVerifiedTick.isHidden = !(stats.grintaVerified)
            
            let stringIsOrg2 = stats.grintaVerified ? "stats.verifiedOrganiser".localized : "stats.Organiser".localized
           // lblTryoutOrganizerStatus.text = stringIsOrg2
           // imageViewTickVerifiedTryoutOrganizer.isHidden = !(stats.grintaVerified)
            
           // self.lblRating.text = "\(Int(^stats.orgAvgRating * 20))"
            
            
           // self.lblRating.isHidden = stats.orgAvgRating == 0 ? true : false
         
//            self.lblUpcoming.textColor = stats.upcoming == 0 ?    UIColor.init(hexString: "FFFFFF", alpha: 0.7) : self.lblUpcoming.textColor
//            
//            self.lblUpcoming.text = "\(^stats.upcoming)"
            
            if ^stats.upcoming == 0{
                
            }
            
           // self.lblRatingCount.text = "(\(^stats.orgRatedBy))"
            
            if stats.orgRatedBy == 0 ||  stats.orgRatedBy == nil{
                self.viewRating1?.isHidden = true
            }
            
            
        }
        
        if let position = profileModel?.data?.position {
            lblPrinary?.text   = L102Language.isRTL ? position.primary?.codeAr : position.primary?.codeEn
            lblSecondary?.text = L102Language.isRTL ? position.secondary?.codeAr : position.secondary?.codeEn
        }
        
        let ratedBy = profileModel?.data?.ratedBy
        if ratedBy == 0 && isMe && UserSingleton.shared.isGrintafyPlus && UserSingleton.shared.menuModal?.packageEnum != .organizer   {
            self.btnEditSkill?.isHidden = false
            self.btnEditSkillWidthConstraint?.constant = 34
        }else{
            self.btnEditSkill?.isHidden = true
            self.btnEditSkillWidthConstraint?.constant = 0
        }
        
        spiderChartViewPremium.data = nil
        chartView.data = nil
        configureChartView()
        configurePremiumChartView()
    }
    
    func showPlayerStatOnly(){
     /*   for slider in rangeSeekSliderCollection{
            slider.isHidden = false
        }
        
        for lbl in collectionPlayerRatingLabels{
            lbl.isHidden = false
        }
        
        for slider in liveRangeSeekSliderCollection{
            slider.isHidden = true
        }
        
        for lbl in collectionLiveRatingLabels{
            lbl.isHidden = true
        }*/
    }
    
    func setPlayerSkillAndPosition() {
        
        if let model = profileModel?.data?.stats?.gameStats {
            lblGames?.text = ^model.totalgame?.toString
            self.lblOrganised?.text = "\(^model.createdgame)"

        }
        
        self.lblUpcoming?.text = "\(^profileModel?.data?.stats?.upcoming)"
        self.lblRating?.text = "\(Int(^profileModel?.data?.stats?.orgAvgRating * 20)) " + "(\(^profileModel?.data?.stats?.orgRatedBy))"
        
        lblManoftheMatch?.text = ^profileModel?.data?.totalManOfTheMatch?.toString
        lblTeamOfTheWeek?.text = ^profileModel?.data?.totalTeamOfTheWeeks?.toString
        lblTeamOfTheMonth?.text = ^profileModel?.data?.totalTeamOfTheMonths?.toString
        lblBestList?.text = ^profileModel?.data?.totalBestLists?.toString
        let noShowTitle = ^profileModel?.data?.noShowCount?.toString
        lblNoShow?.text = noShowTitle
        
        if let position = profileModel?.data?.position {
            lblPrinary?.text   = L102Language.isRTL ? position.primary?.ar : position.primary?.en
            lblSecondary?.text = L102Language.isRTL ? position.secondary?.ar : position.secondary?.en
        }
    }
    
    @IBAction func clickAddPosition(_ sender: UIButton) {
        if !(^UserSingleton.shared.menuModal?.dataEnter){
            
            // Add your desired action here
            let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
            vc.position = profileModel?.data?.position
            vc.stats = profileModel?.data?.stats
            vc.comeFrom = "Postion"
            vc.updateRating = {[weak self]rating in
                self?.clouserUpdateRating?(rating)
            }
            vc.block = { [weak self] in
//                let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
//                ez.topMostVC?.pushVC(vc)
                self?.viewMainManOfTheMatch.isHidden = false
                self?.viewSkills.isHidden = false
                self?.viewPosition.isHidden = false
                self?.viewOrganiser.isHidden = false
                self?.viewPerformance.isHidden = true
                self?.clouserChangeTitle?()
                self?.popVC()
            }
            
            vc.clouserUpdatePosition = {[weak self] position in
                self?.clouserChangePostion?(position)
            }
            
            ez.topMostVC?.pushVC(vc)
            
        }
    }
    
    @IBAction func editSkillClicked(_ sender: UIButton) {
        let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
        vc.currentPage = .skills
        vc.comeFrom = "Profile"
        vc.stats = profileModel?.data?.stats
        vc.position = profileModel?.data?.position
        vc.updateRating = {[weak self]rating in
            self?.clouserUpdateRating?(rating)
        }
        vc.block = { [weak self] in
            self?.popVC()
        }
        ez.topMostVC?.pushVC(vc)
    }

    @IBAction func actionUpcomingGamesTapped(_ sender: Any) {
        
        if ^profileModel?.data?.stats?.upcoming == 0{
            return
        }
        
        let vc  = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        vc.titleVC = "Upcoming".localized
        
        let isMe = (^profileModel?.data?._id == UserSingleton.shared.loggedInUser?.data?._id)

//        if isMe{
            vc.gameSectionType = GameSectionType.Upcoming
//        }
//        else{
//            vc.gameSectionType = GameSectionType.SendRequest
//        }
        vc.isFromProfile = true
        if isMe == true{
            vc.playerId = UserSingleton.shared.loggedInUser?.data?._id ?? ""
        }else{
            vc.playerId = ^profileModel?.data?._id
        }
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func actionRatingTapped(_ sender: Any) {
        
        let vc = StoryboardScene.SideMenu.ratingByPeopleViewController.instantiate()
        vc.isFromStats = true
        vc.playerId = ^profileModel?.data?._id
        ez.topMostVC?.pushVC(vc)
    }
    
    
    @IBAction func didTapPlayer(_ sender: UIButton) {
        
        let dropDown = DropDown()
        if L102Language.isRTL{
            dropDown.semanticContentAttribute = .forceLeftToRight
        }
        dropDown.anchorView = viewDropPosition//sender.plainView
        dropDown.dataSource = ["player".localized,"Organizer_Stats".localized]
       // dropDown.anchorView = buttonChangeLanguage
        dropDown.show()
        dropDown.selectionAction = {
            [unowned self](index:Int,item:String) in
            
            if index == 1 {
                if UserSingleton.shared.menuModal?.packageEnum == .organizer || UserSingleton.shared.menuModal?.packageEnum == .goat{
              //  if (UserSingleton.shared.isGrintafyPlus){
                    if UserSingleton.shared.menuModal?.gplus?.grintafyPlus == true{
                        self.btnPlayerss.setTitle("Organizer_Stats".localized, for: .normal)
                        chartView.isHidden = true
                        spiderChartViewPremium.isHidden = false
                    }
                }else{
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.profile_visit
                    ez.topMostVC?.present(vc, animated: false)
                }
            }else{
                self.btnPlayerss.setTitle("player".localized, for: .normal)
                chartView.isHidden = false
                spiderChartViewPremium.isHidden = true
            }
        }
        
    }
    
    //MARK: -  Player Skills Stats Function
    func setStatsValue(rangeSlider : CustomUISlider? , value : Float){
        rangeSlider?.value =  value.isNaN ? 0.0 : value
    }
    
    //MARK: Charts
    func configureChartView() {
        chartView.isUserInteractionEnabled = false
        chartView.innerWebLineWidth = 1.0
        chartView.webLineWidth = 1.0
        chartView.webColor = UIColor(hexString: "B3B3B3")//#colorLiteral(red: 0.7411764706, green: 0.8, blue: 0.6901960784, alpha: 1)
        chartView.legend.enabled = false
        chartView.chartDescription.enabled = false
        
        //x axis
        chartView.xAxis.valueFormatter = self
        chartView.xAxis.labelFont = UIFont(name: AppFontName.bold.get(), size: 12.0)!
        chartView.xAxis.axisLineColor = Constants.greenColor
        chartView.xAxis.labelTextColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        
        //y axis
        chartView.yAxis.drawLabelsEnabled = false
        chartView.yAxis.axisMinimum = 0.0
        chartView.yAxis.axisMaximum = 5.0
        chartView.yAxis.setLabelCount(6, force: true)
        
        //Design chart as per selection
        isLiveChartEnabled = false
        //        gliveWrapperView?.isHidden = (/profileModel?.data?.liveRating?.toDouble() == 0)
    }
    
    func configurePremiumChartView() {
        spiderChartViewPremium.isUserInteractionEnabled = false
        spiderChartViewPremium.setExtraOffsets(left: 60, top: 0, right: 60, bottom: 0)

        spiderChartViewPremium.innerWebLineWidth = 0.5
        spiderChartViewPremium.webLineWidth = 0.5
        spiderChartViewPremium.webColor = #colorLiteral(red: 0.7411764706, green: 0.8, blue: 0.6901960784, alpha: 1)
        spiderChartViewPremium.legend.enabled = false
        spiderChartViewPremium.chartDescription.enabled = false
        spiderChartViewPremium.clipsToBounds = false
        
        //x axis
        spiderChartViewPremium.xAxis.valueFormatter = self
        spiderChartViewPremium.xAxis.labelFont = UIFont(name: AppFontName.bold.get(), size: 8)!
        spiderChartViewPremium.xAxis.axisLineColor = Constants.greenColor
        spiderChartViewPremium.xAxis.drawLabelsEnabled = true
        spiderChartViewPremium.xAxis.labelTextColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        
        //y axis
        spiderChartViewPremium.yAxis.drawLabelsEnabled = false
        spiderChartViewPremium.yAxis.axisMinimum = 0.0
        spiderChartViewPremium.yAxis.axisMaximum = 5.0
        spiderChartViewPremium.yAxis.setLabelCount(5, force: true)
        isLiveChartEnabled = false

        //Design chart as per selection
        //        gliveWrapperView?.isHidden = (/profileModel?.data?.liveRating?.toDouble() == 0)
    }
    
    func setChartData() {
        
        var cnt = 6
        if !isDefenceHidden {
            cnt += 1
        }
        if !isGKHidden {
            cnt += 1
        }
        
        let blockPlayer: (Int) -> RadarChartDataEntry = { [weak self] index in
            
            guard let stats = self?.profileModel?.data?.stats else { return RadarChartDataEntry(value: 0.0) }
            
            switch index {
            case 0:
                return RadarChartDataEntry(value: (^stats.speed as NSString).doubleValue)
                
            case 1:
                return RadarChartDataEntry(value: (^stats.shooting as NSString).doubleValue)
                
            case 2:
                return RadarChartDataEntry(value: (^stats.dribbling as NSString).doubleValue)
                
            case 3:
                return RadarChartDataEntry(value: (^stats.passing as NSString).doubleValue)
                
            case 4:
                return RadarChartDataEntry(value: (^stats.stamina as NSString).doubleValue)
                
            case 5:
                return RadarChartDataEntry(value: (^stats.attitude as NSString).doubleValue)
                
            case 6:
                return !(^self?.isDefenceHidden) ? RadarChartDataEntry(value: (^stats.defence as NSString).doubleValue) : RadarChartDataEntry(value: (^stats.goalKeeping as NSString).doubleValue)
                
            case 7:
                return RadarChartDataEntry(value: (^stats.goalKeeping as NSString).doubleValue)
                
            default:
                return RadarChartDataEntry(value: 0.0)
            }
        }
        
        let blockLive: (Int) -> RadarChartDataEntry = { [weak self] index in
            guard let stats = self?.profileModel?.data?.stats else { return RadarChartDataEntry(value: 0.0) }
            
            switch index {
            case 0:
                return RadarChartDataEntry(value: (^stats.liveSpeed as NSString).doubleValue)
                
            case 1:
                return RadarChartDataEntry(value: (^stats.liveShooting as NSString).doubleValue)
                
            case 2:
                return RadarChartDataEntry(value: (^stats.liveDribbling as NSString).doubleValue)
                
            case 3:
                return RadarChartDataEntry(value: (^stats.livePassing as NSString).doubleValue)
                
            case 4:
                return RadarChartDataEntry(value: (^stats.liveStamina as NSString).doubleValue)
                
            case 5:
                return RadarChartDataEntry(value: (^stats.liveAttitude as NSString).doubleValue)
                
            case 6:
                return !(/self?.isDefenceHidden) ? RadarChartDataEntry(value: (/stats.liveDefense as NSString).doubleValue) : RadarChartDataEntry(value: (/stats.liveGoalKeeping as NSString).doubleValue)
                
            case 7:
                return RadarChartDataEntry(value: (/stats.liveGoalKeeping as NSString).doubleValue)
                
            default:
                return RadarChartDataEntry(value: 0.0)
            }
        }
        
        let entries1 = (0..<cnt).map(blockPlayer)
        let entries2 = (0..<cnt).map(blockLive)
        
        let set1 = RadarChartDataSet(entries: entries1, label: "")
        set1.setColor(UIColor(hexString: "D9F3DE"))
        set1.valueTextColor = UIColor(hexString: "42C55A")
        set1.fillColor = UIColor(hexString: "D9F3DE")
//        set1.setColor(Constants.redColor)
//        set1.valueTextColor = Constants.redColor
//        set1.fillColor = Constants.redColor
        set1.drawFilledEnabled = true
        set1.fillAlpha = 0.8//0.3
        set1.lineWidth = 1
        set1.drawHighlightCircleEnabled = true
        set1.setDrawHighlightIndicators(false)
        
        let set2 = RadarChartDataSet(entries: entries2, label: "")
        
        set2.setColor(UIColor(hexString: "D9F3DE"))
        set2.valueTextColor = UIColor(hexString: "42C55A")
        set2.fillColor = UIColor(hexString: "D9F3DE")
        
//        set2.setColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
//        set2.valueTextColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
//        set2.fillColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        set2.drawFilledEnabled = true
        set2.fillAlpha = 0.8
        set2.lineWidth = 1
        set2.drawHighlightCircleEnabled = true
        set2.setDrawHighlightIndicators(false)
        
       // let activeChart = isLiveChartEnabled ? set2: set1
       // var data = RadarChartData(dataSets: [activeChart])
        var data = self.bothSelected ? RadarChartData(dataSets: [set1,set2]) : self.gliveSelected ? RadarChartData(dataSets: [set2]) : RadarChartData(dataSets: [set1])
        if !GLiveConstants.isGliveEnabled {
            data = RadarChartData(dataSets: [set1])
        }
        
        data.setValueFont(UIFont(name: AppFontName.bold.get(), size: 8.0)!)
        data.setDrawValues(true)
        data.setValueFormatter(self)
        chartView.data = data
        
        chartView.animate(xAxisDuration: 1.4, yAxisDuration: 1.4, easingOption: .linear)
    }
    
    func setPremiumOrganizerChartData() {
        

        let block: (Int) -> RadarChartDataEntry = { [weak self] index in
            
            guard let stats = self?.profileModel?.data?.stats else { return RadarChartDataEntry(value: 0.0) }
            
            switch index {
            case 0:
                return RadarChartDataEntry(value: ^stats.orgQuality)


            case 1:
                return RadarChartDataEntry(value: ^stats.orgCommitment)


            case 2:
                return RadarChartDataEntry(value: ^stats.orgAttitude)


            case 3:
                return RadarChartDataEntry(value: ^stats.orgCooperative)

                
            case 4:
                return RadarChartDataEntry(value: ^stats.orgPunctuality)

  
            default:
                return RadarChartDataEntry(value: 0.0)
            }
        }
        
        
        
        let entries1 = (0..<5).map(block)
        
        let set1 = RadarChartDataSet(entries: entries1, label: "")
        set1.setColor(UIColor.colorGrintafyPlusYellow)
        set1.valueTextColor = UIColor.colorGrintafyPlusYellow
        set1.fillColor = UIColor.colorGrintafyPlusYellow
        set1.drawFilledEnabled = true
        set1.fillAlpha = 0.3
        set1.lineWidth = 1
        set1.drawHighlightCircleEnabled = true
        set1.setDrawHighlightIndicators(false)
        
       
        
       // let activeChart = isLiveChartEnabled ? set2: set1
       // var data = RadarChartData(dataSets: [activeChart])

        let data = RadarChartData(dataSets: [set1])
        data.setValueFont(UIFont(name: AppFontName.bold.get(), size: 8.0)!)
        data.setDrawValues(true)
        data.setValueFormatter(self)
        spiderChartViewPremium.data = data
        
        spiderChartViewPremium.animate(xAxisDuration: 1.4, yAxisDuration: 1.4, easingOption: .easeOutBack)
    }
    
    @IBAction func toggleSkillsView(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        
        if (isOrganizerSkillsSelected){
            
         //   stackViewStatsPremium?.isHidden = sender.isSelected
           // spiderChartViewPremium?.isHidden = sender.isSelected == false
            
        }else{
            
          //  stackViewSliders?.isHidden = sender.isSelected
           // chartView?.isHidden = sender.isSelected == false
            
        }
        
        
    }
    
}

extension ProfileStatsNewVC: AxisValueFormatter, ValueFormatter {
    
    func stringForValue(_ value: Double, axis: AxisBase?) -> String {
        
        if isOrganizerSkillsSelected{
            return organzierActivities[Int(value) % organzierActivities.count]

        }else{
            return activities[Int(value) % activities.count]

        }
        
    }
   
    func stringForValue(_ value: Double, entry: Charts.ChartDataEntry, dataSetIndex: Int, viewPortHandler: Charts.ViewPortHandler?) -> String {
        return value.ratingMultiplyTwenty

    }
    
}


//MARK: - Scroll View Delegates -

extension ProfileStatsNewVC:UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if  scrollView == scrollViewStats {
            print("scrollview content y",scrollView.contentOffset.y)
         //   print("topButtonView content y",self.topButtonView.frame.origin.y)
         //   print("bannerView content y",self.bannerView.frame.origin.y)
            if scrollView.contentOffset.y < 0{
                scrollViewStats.isScrollEnabled = false
                clouserScroll?()
            }else{
                scrollViewStats.isScrollEnabled = true
            }
        }
    }
}
