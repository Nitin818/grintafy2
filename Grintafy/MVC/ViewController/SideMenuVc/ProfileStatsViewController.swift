//
//  ProfileStatsViewController.swift
//  Grintafy
//
//  Created by NAVEEN on 21/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import RangeSeekSlider
import Charts
import EZSwiftExtensions

enum ENUM_MEMBER_AGE:Int{
    case u13 = 21,u14,u15,u16,u17,u18,u19,u20,ugroup,plus24
    
//    var view:UIView?{
//        return self.view?.viewWithTag(self.rawValue)
//    }
}

class ProfileStatsViewController: BaseViewController {
    
    //MAR:- Outlets
    @IBOutlet weak var viewOrganizerAndPlayerChartParent: UIView!
    @IBOutlet weak var btnPlayersSkills: UIButton!
    @IBOutlet weak var btnOrganizer: UIButton!
    @IBOutlet weak var stackViewGrinataOrPlayerSkills: UIStackView!
    @IBOutlet var lblCollectionPremium: [UILabel]!
    @IBOutlet var rangeSeekCollectionPremium: [CustomUISlider]!
    @IBOutlet weak var spiderChartViewPremium: RadarChartView!
    @IBOutlet weak var stackViewStatsPremium: UIStackView!
    @IBOutlet weak var lblTitleUpcoming: UILabel!
    @IBOutlet weak var verifiedTryoutOrganizerWidth: NSLayoutConstraint!
    @IBOutlet weak var lblGroup20to24: UILabel!
    @IBOutlet weak var lblU19: UILabel!
    @IBOutlet weak var lblU16: UILabel!
    @IBOutlet weak var lblU14: UILabel!
    @IBOutlet weak var lbl24Plus: UILabel!
    @IBOutlet weak var lU24: UILabel!
    @IBOutlet weak var lblU20: UILabel!
    @IBOutlet weak var lblU18: UILabel!
    @IBOutlet weak var lblU17: UILabel!
    @IBOutlet weak var lblU15: UILabel!
    @IBOutlet weak var lblUnder13: UILabel!
    @IBOutlet weak var lblTryoutUpcoming: UILabel!
    @IBOutlet weak var lblTryoutOrganized: UILabel!
    @IBOutlet weak var lblTryouts: UILabel!
    @IBOutlet weak var lblTryoutOrganizerStatus: UILabel!
    @IBOutlet weak var imageViewTickVerifiedTryoutOrganizer: UIImageView!
    @IBOutlet weak var lblTotalTryoutPlayers: UILabel!
    @IBOutlet weak var viewPosition: UIView!
    @IBOutlet weak var viewSkills: UIView!
    @IBOutlet weak var viewTryouts: UIView!
    @IBOutlet weak var viewTotalPlayers: UIView!
    @IBOutlet weak var viewTotalGames: UIView!
    @IBOutlet weak var viewManOfTheMatch: UIView!
    @IBOutlet weak var lblGrinta: UILabel!
    @IBOutlet weak var imgPlayerCheck: UIImageView!
    @IBOutlet weak var imgLiveCheck: UIImageView!
    @IBOutlet weak var lblGamesTotal   : UILabel!
    @IBOutlet weak var lblGoalTotal    : UILabel!
    @IBOutlet weak var lblAssistsTotal : UILabel!
    @IBOutlet weak var lblNutmegsTotal : UILabel!
    @IBOutlet weak var lblTotalManOfMatch: UILabel!
    @IBOutlet var rangeSeekSliderCollection: [CustomUISlider]!
    @IBOutlet var liveRangeSeekSliderCollection: [CustomUISlider]!
    @IBOutlet weak var btnPrimaryPositionCode: UIButton!
    @IBOutlet weak var btnSecondaryPositionCode: UIButton!
    @IBOutlet weak var lblPlayerPrimaryPosition: UILabel!
    @IBOutlet weak var lblPlayerSecondaryPosition: UILabel!
    @IBOutlet var chartView: RadarChartView!
    @IBOutlet var stackViewSliders: UIStackView!
    @IBOutlet var stackViewGoalKeeping: UIStackView!
    @IBOutlet var stackViewdefence: UIStackView!
    @IBOutlet var subViewManOfTheMatch: UIView!
    @IBOutlet var separatorManOfTheMatch: UIView!
    @IBOutlet var subViewTeamOfTheWeek: UIView!
    @IBOutlet var separatorTeamOfTheWeek: UIView!
    @IBOutlet var subViewTeamOfTheMonth: UIView!
    @IBOutlet var separatorTeamOfTheMonth: UIView!
    @IBOutlet var subViewTheBestList: UIView!
    @IBOutlet var gliveWrapperView: UIView?
    @IBOutlet var playerWrapperView: UIView?
    @IBOutlet var lblTotalTeamOfTheWeek: UILabel!
    @IBOutlet var lblTotalTeamOfTheMonth: UILabel!
    @IBOutlet var lblTotalBestList: UILabel!
    @IBOutlet var collectionPlayerRatingLabels: [UILabel]!
    @IBOutlet var collectionLiveRatingLabels: [UILabel]!
    @IBOutlet var btnGameOrganizedCount: UIButton!
    @IBOutlet var btnNoShowCount: UIButton?
    @IBOutlet var stackViewGLiveLegend: UIStackView!
    @IBOutlet weak var lblTotalOrganised: UILabel!
    @IBOutlet weak var lblUpcoming: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblRatingCount: UILabel!
    
    @IBOutlet weak var verifiedView: UIView!
    @IBOutlet weak var viewOrganiserStats: UIStackView!
    
    @IBOutlet weak var heightTotalView: NSLayoutConstraint!
    @IBOutlet weak var imgVerifiedTick: UIImageView!
    
    @IBOutlet weak var lblVerifiedText: UILabel!
    @IBOutlet weak var viewRating: UIView!
    
    @IBOutlet weak var verifiedOrganiserWidth: NSLayoutConstraint!
    
    
    @IBOutlet weak var constraintRedWidth: NSLayoutConstraint!
    @IBOutlet weak var constraintRedHeight: NSLayoutConstraint!
    
    @IBOutlet weak var viewRedPlayeer: UIView!
    
    var isOrganizerSkillsSelected = false
    
    var profileModel : Profilemodel?{
        didSet{
            
            if (^profileModel?.data?.stats?.orgAvgRating == 0){
                
              //  viewOrganizerAndPlayerChartParent.isHidden = true
                
            }else{

//                let isGrintafyPlusOrganizer = ^profileModel?.data?.stats?.orgAvgRating != 0 && profileModel?.data?.packageEnum == .organizer && ^profileModel?.data?.grintafyPlus
             //   viewOrganizerAndPlayerChartParent.isHidden = false//isGrintafyPlusOrganizer == false
                
            }

            
//            viewTotalPlayers.isHidden = profileModel?.data?.clubAccount == false
        }
    }
    var isLiveChartEnabled: Bool = false {
        didSet {
            gliveWrapperView?.backgroundColor = .clear //isLiveChartEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0)
            
            if stackViewGLiveLegend.isHidden{
                playerWrapperView?.backgroundColor = isLiveChartEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9)
                imgPlayerCheck.isHidden = true
                viewRedPlayeer.isHidden = false
                constraintRedHeight.constant = 8
                constraintRedWidth.constant = 8
            }else{
                imgPlayerCheck.isHidden = false
                viewRedPlayeer.isHidden = true
                   playerWrapperView?.backgroundColor = .clear//isLiveChartEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9)
            }
         
            
            imgLiveCheck?.image = self.gliveSelected ? #imageLiteral(resourceName: "ic_check_1_wt.png") : #imageLiteral(resourceName: "ic_check_0_wt.png")
            imgPlayerCheck?.image = self.playerSelected ? #imageLiteral(resourceName: "ic_check_1_wt.png") : #imageLiteral(resourceName: "ic_check_0_wt.png")
            setChartData()
            setPremiumOrganizerChartData()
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

    deinit {
        debugPrint("Deinit ", self.className)
        NotificationCenter.default.removeObserver(self)
    }
    //MARK: - ViewController LifeCycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        gliveEnabbled()
        stackViewSliders.isHidden = true
        chartView.isHidden = false
        stackViewStatsPremium.isHidden = true
        spiderChartViewPremium.isHidden = true
        setSkillsButtonColor()
//        if AppMode.isDarkMode{
//
//
//        }
        
        lblGrinta.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        collectionLiveRatingLabels.forEach({$0.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) })
        liveRangeSeekSliderCollection.forEach({$0.minimumTrackTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)})
        
        gliveWrapperView?.addTapGesture(action: { (_) in
            self.gliveSelected = !self.gliveSelected
            if self.playerSelected && self.gliveSelected{
                self.bothSelected = true
                self.isLiveChartEnabled = true
                self.showBothStats()
            }else if !self.playerSelected && self.gliveSelected{
                self.bothSelected = false
                self.isLiveChartEnabled = true
                self.showLiveStatsOnly()
            }else if !self.playerSelected && !self.gliveSelected{
                self.bothSelected = false
                self.gliveSelected = true
                self.isLiveChartEnabled = true
            }else if self.playerSelected && !self.gliveSelected{
                self.bothSelected = false
                self.isLiveChartEnabled = false
                self.showPlayerStatOnly()
            }
        })
        
        playerWrapperView?.addTapGesture(action: { (_) in
            
            self.playerSelected = !self.playerSelected
            if self.playerSelected && self.gliveSelected{
                self.bothSelected = true
                self.showBothStats()
                self.isLiveChartEnabled = true
            }else if !self.playerSelected && self.gliveSelected{
                self.bothSelected = false
                self.isLiveChartEnabled = true
                self.showLiveStatsOnly()
            }else if !self.playerSelected && !self.gliveSelected{
                self.bothSelected = false
                self.playerSelected = true
                self.isLiveChartEnabled = false
                self.showPlayerStatOnly()
            }else if self.playerSelected && !self.gliveSelected{
                self.bothSelected = false
                self.isLiveChartEnabled = false
                self.showPlayerStatOnly()
            }
            
//            self.playerSelected = true
//            self.isLiveChartEnabled = false
//            self.showPlayerStatOnly()
        })
        
        if L102Language.isRTL{
            verifiedTryoutOrganizerWidth.constant = 120.0
            verifiedOrganiserWidth.constant = 120.0
        }else{
            verifiedTryoutOrganizerWidth.constant = 150.0
            verifiedOrganiserWidth.constant = 150.0
        }
        
    
    }
    
    //MARK: - SetUp Player Skills Stats
    func gliveEnabbled() {
        let gliveRatingNotAvailable = profileModel?.data?.liveRating == "0" ||  profileModel?.data?.liveRating == nil
        let isNeedToHide = !GLiveConstants.isGliveEnabled || gliveRatingNotAvailable
        stackViewGLiveLegend.isHidden = isNeedToHide
        if stackViewGLiveLegend.isHidden{
            
        }
        liveRangeSeekSliderCollection.forEach() { $0.isHidden = isNeedToHide }
        collectionLiveRatingLabels.forEach() { $0.isHidden = isNeedToHide }
        gliveWrapperView?.isUserInteractionEnabled = !isNeedToHide
    }
    
    func showPlayerStatOnly(){
        for slider in rangeSeekSliderCollection{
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
        }
    }
    
    func showLiveStatsOnly(){
        for slider in rangeSeekSliderCollection{
            slider.isHidden = true
        }
        
        for lbl in collectionPlayerRatingLabels{
            lbl.isHidden = true
        }
        
        for slider in liveRangeSeekSliderCollection{
            slider.isHidden = false
        }
        
        for lbl in collectionLiveRatingLabels{
            lbl.isHidden = false
        }
    }
    
    func showBothStats(){
        for slider in rangeSeekSliderCollection{
            slider.isHidden = false
        }
        
        for lbl in collectionPlayerRatingLabels{
            lbl.isHidden = false
        }
        
        for slider in liveRangeSeekSliderCollection{
            slider.isHidden = false
        }
        
        for lbl in collectionLiveRatingLabels{
            lbl.isHidden = false
        }
    }
    
    func setTotalTryoutPlayers(){
        
        let under13 = self.profileModel?.data?.membersAge?.u13
        let under14 = self.profileModel?.data?.membersAge?.u14
        let under15 = self.profileModel?.data?.membersAge?.u15
        let under16 = self.profileModel?.data?.membersAge?.u16
        let under17 = self.profileModel?.data?.membersAge?.u17
        let under18 = self.profileModel?.data?.membersAge?.u18
        let under19 = self.profileModel?.data?.membersAge?.u19
        let under20 = self.profileModel?.data?.membersAge?.u20
        let group20to24 = self.profileModel?.data?.membersAge?.group20to24
        let plus24 = self.profileModel?.data?.membersAge?.plus24
        
//        let clubMembers = self.profileModel?.data.mem
        
        lblUnder13?.text = (under13 ?? 0).toString
        lblU14?.text = (under14 ?? 0).toString
        lblU15?.text = (under15 ?? 0).toString
        lblU16?.text = (under16 ?? 0).toString
        lblU17?.text = (under17 ?? 0).toString
        lblU18?.text = (under18 ?? 0).toString
        lblU19?.text = (under19 ?? 0).toString
        lblU20?.text = (under20 ?? 0).toString
        lblGroup20to24?.text = (group20to24 ?? 0).toString
        lbl24Plus?.text = (plus24 ?? 0).toString
        
        debugPrint(^ENUM_MEMBER_AGE.u13.rawValue)
//        debugPrint(ENUM_MEMBER_AGE.u13.view!)
        
//        ENUM_MEMBER_AGE.u13.view?.isHidden = /under13 == 0
//        ENUM_MEMBER_AGE.u14.view?.isHidden = /under14 == 0
//        ENUM_MEMBER_AGE.u15.view?.isHidden = /under15 == 0
//        ENUM_MEMBER_AGE.u16.view?.isHidden = /under16 == 0
//        ENUM_MEMBER_AGE.u17.view?.isHidden = /under17 == 0
//        ENUM_MEMBER_AGE.u18.view?.isHidden = /under18 == 0
//        ENUM_MEMBER_AGE.u19.view?.isHidden = /under19 == 0
//        ENUM_MEMBER_AGE.u20.view?.isHidden = /under20 == 0
//        ENUM_MEMBER_AGE.ugroup.view?.isHidden = /group20to24 == 0
//        ENUM_MEMBER_AGE.plus24.view?.isHidden = /plus24 == 0
        
        lblTotalTryoutPlayers?.text = "Total players".localized + " · " + "\(^self.profileModel?.data?.clubMembers)"
        
    }
    
    func setTotalTryoutOrganzi(){
        
        let organized = self.profileModel?.data?.stats?.gameStats?.createdgame
        let upcoming = self.profileModel?.data?.stats?.upcoming
        lblTryoutOrganized?.text = ^organized?.toString
        lblTryoutUpcoming?.text = ^upcoming?.toString
        lblTryouts?.text = "Tryouts".localized + " · " + "\(^organized + ^upcoming)"
        
    }
    
    func setPlayerSkillAndPosition() {
        
        
        // set Total Number
        setTotalTryoutOrganzi()
        setTotalTryoutPlayers()
        
        viewPosition.isHidden = UserSingleton.shared.menuModal?.position?.primary == nil
        
        if ^profileModel?.data?.clubAccount{
            
            viewTryouts?.isHidden = false
            viewTotalPlayers?.isHidden = false
            viewSkills?.isHidden = true
            viewTotalGames?.isHidden = true
            viewPosition?.isHidden = true
            viewManOfTheMatch?.isHidden = true
            
        }
        
        if (L102Language.isRTL){
            
            if (^profileModel?.data?.clubAccount){
                
                lblTitleUpcoming?.text = "تجارب أداء قادمة"

            }else{
                lblTitleUpcoming?.text = "التمارين القادمة"

            }
            
        }
        
        gliveEnabbled()
        
        if self.playerSelected && self.gliveSelected{
            self.bothSelected = true
            self.showBothStats()
        }else if !self.playerSelected && self.gliveSelected{
            self.bothSelected = false
            self.isLiveChartEnabled = true
            self.showLiveStatsOnly()
        }else if !self.playerSelected && !self.gliveSelected{
            self.bothSelected = false
            self.gliveSelected = true
        }else if self.playerSelected && !self.gliveSelected{
            self.bothSelected = false
            self.isLiveChartEnabled = false
            self.showPlayerStatOnly()
        }
        
        if let model = profileModel?.data?.stats?.gameStats {
            
            lblGoalTotal?.text = ^model.goals?.toString
            lblGamesTotal?.text = ^model.totalgame?.toString
            lblAssistsTotal?.text = ^model.assists?.toString
            lblNutmegsTotal?.text = ^model.nutmegs?.toString
            
            let titleStr = ^model.createdgame == 1 ? ("\(^model.createdgame)" + " " + "Game Organised".localized) : ("\(^model.createdgame)" + " " + "Games Organised".localized)
            
            //            btnGameOrganizedCount.setTitle(titleStr, for: .normal)
            
//            if model.createdgame == 0{
//                verifiedView.isHidden = true
//                viewOrganiserStats.isHidden = true
//                heightTotalView.constant = 130.0
//            }
            
            self.lblTotalOrganised?.text = "\(^model.createdgame)"
            let noShowTitle = [^profileModel?.data?.noShowCount?.toString, "No Show".localized].joined(separator: " ")
            btnNoShowCount?.setTitle(noShowTitle, for: .normal)
        }
        
        stackViewdefence?.isHidden = isDefenceHidden
        stackViewGoalKeeping?.isHidden = isGKHidden
        
        lblTotalManOfMatch?.text = ^profileModel?.data?.totalManOfTheMatch?.toString
        lblTotalTeamOfTheWeek?.text = ^profileModel?.data?.totalTeamOfTheWeeks?.toString
        lblTotalTeamOfTheMonth?.text = ^profileModel?.data?.totalTeamOfTheMonths?.toString
        lblTotalBestList?.text = ^profileModel?.data?.totalBestLists?.toString
        
        subViewManOfTheMatch?.isHidden = ^profileModel?.data?.totalManOfTheMatch <= 0
        separatorManOfTheMatch?.isHidden = ^profileModel?.data?.totalManOfTheMatch <= 0
        subViewTeamOfTheWeek?.isHidden = ^profileModel?.data?.totalTeamOfTheWeeks <= 0
        separatorTeamOfTheWeek?.isHidden = ^profileModel?.data?.totalTeamOfTheWeeks <= 0
        subViewTeamOfTheMonth?.isHidden = ^profileModel?.data?.totalTeamOfTheMonths <= 0
        separatorTeamOfTheMonth?.isHidden = ^profileModel?.data?.totalTeamOfTheMonths <= 0
        subViewTheBestList?.isHidden = ^profileModel?.data?.totalBestLists <= 0
        
        if let stats = profileModel?.data?.stats {
 
            setStatsValue(rangeSlider: rangeSeekCollectionPremium[0], value: Float((^stats.orgQuality)))
            setStatsValue(rangeSlider: rangeSeekCollectionPremium[1], value: Float((^stats.orgCommitment)))
            setStatsValue(rangeSlider: rangeSeekCollectionPremium[2], value: Float((^stats.orgAttitude)))
            setStatsValue(rangeSlider: rangeSeekCollectionPremium[3], value: Float((^stats.orgCooperative)))
            setStatsValue(rangeSlider: rangeSeekCollectionPremium[4], value: Float((^stats.orgPunctuality)))
            
            lblCollectionPremium[0].text = ((stats.orgQuality) ?? 0.0).ratingMultiplyTwenty
            lblCollectionPremium[1].text = ((stats.orgCommitment) ?? 0.0).ratingMultiplyTwenty
            lblCollectionPremium[2].text = ((stats.orgAttitude) ?? 0.0).ratingMultiplyTwenty
            lblCollectionPremium[3].text = ((stats.orgCooperative) ?? 0.0).ratingMultiplyTwenty
            lblCollectionPremium[4].text = ((stats.orgPunctuality) ?? 0.0).ratingMultiplyTwenty
            
            setStatsValue(rangeSlider: rangeSeekSliderCollection[0], value: (^stats.speed as NSString).floatValue)
            setStatsValue(rangeSlider: rangeSeekSliderCollection[1], value: (^stats.shooting as NSString).floatValue)
            setStatsValue(rangeSlider: rangeSeekSliderCollection[2], value: (^stats.dribbling as NSString).floatValue)
            setStatsValue(rangeSlider: rangeSeekSliderCollection[3], value: (^stats.passing as NSString).floatValue)
            setStatsValue(rangeSlider: rangeSeekSliderCollection[4], value: (^stats.stamina as NSString).floatValue)
            setStatsValue(rangeSlider: rangeSeekSliderCollection[5], value: (^stats.attitude as NSString).floatValue)
            setStatsValue(rangeSlider: rangeSeekSliderCollection[6], value: (^stats.defence as NSString).floatValue)
            setStatsValue(rangeSlider: rangeSeekSliderCollection[7], value: (^stats.goalKeeping as NSString).floatValue)
            
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[0], value: (^stats.liveSpeed as NSString).floatValue)
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[1], value: (^stats.liveShooting as NSString).floatValue)
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[2], value: (^stats.liveDribbling as NSString).floatValue)
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[3], value: (^stats.livePassing as NSString).floatValue)
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[4], value: (^stats.liveStamina as NSString).floatValue)
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[5], value: (^stats.liveAttitude as NSString).floatValue)
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[6], value: (^stats.liveDefense as NSString).floatValue)
            setStatsValue(rangeSlider: liveRangeSeekSliderCollection[7], value: (^stats.liveGoalKeeping as NSString).floatValue)
            
            collectionPlayerRatingLabels[0].text = (Double(stats.speed ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionPlayerRatingLabels[1].text = (Double(stats.shooting ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionPlayerRatingLabels[2].text = (Double(stats.dribbling ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionPlayerRatingLabels[3].text = (Double(stats.passing ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionPlayerRatingLabels[4].text = (Double(stats.stamina ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionPlayerRatingLabels[5].text = (Double(stats.attitude ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionPlayerRatingLabels[6].text = (Double(stats.defence ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionPlayerRatingLabels[7].text = (Double(stats.goalKeeping ?? "0") ?? 0.0).ratingMultiplyTwenty
            
            collectionLiveRatingLabels[0].text = (Double(stats.liveSpeed ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionLiveRatingLabels[1].text = (Double(stats.liveShooting ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionLiveRatingLabels[2].text = (Double(stats.liveDribbling ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionLiveRatingLabels[3].text = (Double(stats.livePassing ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionLiveRatingLabels[4].text = (Double(stats.liveStamina ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionLiveRatingLabels[5].text = (Double(stats.liveAttitude ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionLiveRatingLabels[6].text = (Double(stats.liveDefense ?? "0") ?? 0.0).ratingMultiplyTwenty
            collectionLiveRatingLabels[7].text = (Double(stats.liveGoalKeeping ?? "0") ?? 0.0).ratingMultiplyTwenty         
            
            let stringIsOrg = stats.grintaVerified ? "stats.verifiedOrganiser".localized : "stats.Organiser".localized
            lblVerifiedText.text = stringIsOrg
            imgVerifiedTick.isHidden = !(stats.grintaVerified)
            
            let stringIsOrg2 = stats.grintaVerified ? "stats.verifiedOrganiser".localized : "stats.Organiser".localized
            lblTryoutOrganizerStatus.text = stringIsOrg2
            imageViewTickVerifiedTryoutOrganizer.isHidden = !(stats.grintaVerified)
            
            self.lblRating.text = "\(Int(^stats.orgAvgRating * 20))"
            
            
           // self.lblRating.isHidden = stats.orgAvgRating == 0 ? true : false
         
            self.lblUpcoming.textColor = stats.upcoming == 0 ?    UIColor.init(hexString: "FFFFFF", alpha: 0.7) : self.lblUpcoming.textColor
            
            self.lblUpcoming.text = "\(^stats.upcoming)"
            
            if ^stats.upcoming == 0{
                
            }
            
            self.lblRatingCount.text = "(\(^stats.orgRatedBy))"
            
            if stats.orgRatedBy == 0 ||  stats.orgRatedBy == nil{
                self.viewRating.isHidden = true
            }
            
        }
        
        // Set Player Primary & Secondary Position
        
        if let position = profileModel?.data?.position {
            
            lblPlayerPrimaryPosition.text   = L102Language.isRTL ? position.primary?.ar : position.primary?.en
            lblPlayerSecondaryPosition.text = L102Language.isRTL ? position.secondary?.ar : position.secondary?.en
            
            btnPrimaryPositionCode.setTitle(L102Language.isRTL ? position.primary?.codeAr : position.primary?.codeEn , for: .normal)
            btnSecondaryPositionCode.setTitle( L102Language.isRTL ? position.secondary?.codeAr : position.secondary?.codeEn , for: .normal)
        }
        
        spiderChartViewPremium.data = nil
        chartView.data = nil
        configureChartView()
        configurePremiumChartView()

    }
    
    //MARK: -  Button Action
    
    func setSkillsButtonColor(){
        
        if (isOrganizerSkillsSelected){
            
            btnOrganizer.setGrintafyPlusGradient()
            btnPlayersSkills.backgroundColor = UIColor.clear
            btnPlayersSkills.setTitleColor(UIColor(hexString: "979797"), for: .normal)
            btnOrganizer.setTitleColor(UIColor.black, for: .normal)
            
        }else{
            
            btnOrganizer.backgroundColor = UIColor.clear
            btnPlayersSkills.backgroundColor = Color.red
            btnPlayersSkills.setTitleColor(UIColor.white, for: .normal)
            btnOrganizer.setTitleColor(UIColor(hexString: "979797"), for: .normal)
        }
        
    }
    
    @IBAction func didTapPlayerSkills(_ sender: Any) {
        
        if (isOrganizerSkillsSelected == false){
            return
        }
        
        isOrganizerSkillsSelected = false
        
        stackViewSliders.isHidden = stackViewStatsPremium.isHidden
        chartView.isHidden = spiderChartViewPremium.isHidden
        
        stackViewStatsPremium.isHidden = true
        spiderChartViewPremium.isHidden = true
        chartView.animate(xAxisDuration: 1.4, yAxisDuration: 1.4, easingOption: .easeOutBack)

        setSkillsButtonColor()
    }
    
    @IBAction func didTapOrganizerSkills(_ sender: Any) {
                
        if ((UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .dreamer) && UserSingleton.shared.isGrintafyPlusAvail){
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.statsOrganizerRating
            ez.topMostVC?.present(vc, animated: false)
            return
        }
        
        if (isOrganizerSkillsSelected){
            return
        }
        
        isOrganizerSkillsSelected = true
        
        stackViewStatsPremium.isHidden = stackViewSliders.isHidden
        spiderChartViewPremium.isHidden = chartView.isHidden
  
        chartView.isHidden = true
        stackViewSliders.isHidden = true
        spiderChartViewPremium.animate(xAxisDuration: 1.4, yAxisDuration: 1.4, easingOption: .linear)
        setSkillsButtonColor()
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
        vc.playerId = ^profileModel?.data?._id
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func actionRatingTapped(_ sender: Any) {
        
        let vc = StoryboardScene.SideMenu.ratingByPeopleViewController.instantiate()
        vc.isFromStats = true
        vc.playerId = ^profileModel?.data?._id
        ez.topMostVC?.pushVC(vc)
    }
    
    
    //MARK: -  Player Skills Stats Function
    func setStatsValue(rangeSlider : CustomUISlider? , value : Float){
        rangeSlider?.value =  value.isNaN ? 0.0 : value
    }
    
    @IBAction func toggleSkillsView(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        
        if (isOrganizerSkillsSelected){
            
            stackViewStatsPremium?.isHidden = sender.isSelected
            spiderChartViewPremium?.isHidden = sender.isSelected == false
            
        }else{
            
            stackViewSliders?.isHidden = sender.isSelected
            chartView?.isHidden = sender.isSelected == false
            
        }
        
        
    }
    
    //MARK: Charts
    func configureChartView() {
        chartView.innerWebLineWidth = 1.0
        chartView.webLineWidth = 1.0
        chartView.webColor = #colorLiteral(red: 0.7411764706, green: 0.8, blue: 0.6901960784, alpha: 1)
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
        set1.setColor(Constants.redColor)
        set1.valueTextColor = Constants.redColor
        set1.fillColor = Constants.redColor
        set1.drawFilledEnabled = true
        set1.fillAlpha = 0.3
        set1.lineWidth = 1
        set1.drawHighlightCircleEnabled = true
        set1.setDrawHighlightIndicators(false)
        
        let set2 = RadarChartDataSet(entries: entries2, label: "")
        set2.setColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        set2.valueTextColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        set2.fillColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        set2.drawFilledEnabled = true
        set2.fillAlpha = 0.3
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
}

extension ProfileStatsViewController: AxisValueFormatter, ValueFormatter {
    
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
