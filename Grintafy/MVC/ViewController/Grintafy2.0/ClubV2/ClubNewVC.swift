//
//  ClubNewVC.swift
//  Grintafy
//
//  Created by admin on 17/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh
import AVKit
import RxTheme

class ClubNewVC: BaseTabViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var textFieldSearch: UITextField!
    @IBOutlet weak var viewContainerMenuClub: UIView!
    
    @IBOutlet weak var viewsegmentedContainer: UIView!
    // MARK: - Properties
  //  let clubCellIdentifier = "ClubCVC"

   // let clubChallengeNewIdentifier = "ClubChallengeNewCVCell"
    
    //MARK: - Properties
    var segmentedViewController = SJSegmentedViewController()
    var clubChallengeVC : ClubVc?
    var tryoutClubVC   : ClubTryoutNewVC?
    var selectedSegment: SJSegmentTab?
    var marketPlaceVC  :  ClubMarketPlaceVC?
    var challengeVC  :  ClubChallengesNewVC?
    var tryoutFirstTime = true
    var currentSelectedIndex: Int = 0
    var checkFirstMenuClubTab = true
    var childVCClub = StoryboardScene.Play.newtabMiddleViewController.instantiate()

    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
//        if Utility.shared.guestLogin() {
//            return
//        }
        localizationSetup()
        setTabBarIcon()
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        setupChilds()
        // Do any additional setup after loading the view.
    }

    override func viewWillAppear(_ animated: Bool) {
        self.tabBarItem.title = "Clubs".localized
        
        let vc = self.segmentedViewController.segmentControllers[currentSelectedIndex]
        self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:currentSelectedIndex)
        self.segmentedViewController.setSelectedSegmentAt(currentSelectedIndex, animated: true)
        
        
        let pushtotryout = UserDefaults.standard.value(forKey: "pushtotryout") as? Bool
        if pushtotryout == true{
            UserDefaults.standard.removeObject(forKey: "pushtotryout")
            UserDefaults.standard.synchronize()
            let vc = self.segmentedViewController.segmentControllers[1]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
            self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
        }
        
        let pushtoChallenge = UserDefaults.standard.value(forKey: "pushtoChallenge") as? Bool
        if pushtoChallenge == true{
            UserDefaults.standard.removeObject(forKey: "pushtoChallenge")
            UserDefaults.standard.synchronize()
            let vc = self.segmentedViewController.segmentControllers[2]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:2)
            self.segmentedViewController.setSelectedSegmentAt(2, animated: true)
        }
        
       }

    override func viewWillDisappear(_ animated: Bool) {
     //   self.tabBarItem.title = ""
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setTabBarIcon()
    }
    
    func selectedPreviousIndex(index:Int){
        self.tabBarController?.selectedIndex = index
    }

    // MARK: set up childs
    func setupChilds() {

        clubChallengeVC = StoryboardScene.ClubV2.clubVc.instantiate()
        clubChallengeVC?.title = "Clubs".localized
        clubChallengeVC?.clouserMoveTryout = {
            let vc = self.segmentedViewController.segmentControllers[1]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
            self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
        }
        
        clubChallengeVC?.clouserMoveChallenge = {
            let vc = self.segmentedViewController.segmentControllers[2]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:2)
            self.segmentedViewController.setSelectedSegmentAt(2, animated: true)
        }
        
        clubChallengeVC?.clouserMoveMarket = {
            let vc = self.segmentedViewController.segmentControllers[3]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:3)
            self.segmentedViewController.setSelectedSegmentAt(3, animated: true)
        }
        
        tryoutClubVC  = StoryboardScene.ClubV2.clubTryoutNewVC.instantiate()
        tryoutClubVC?.title = "TryoutsClub".localized
        tryoutClubVC?.clouserTryoutPush = {[weak self] value in
            //let vc = R.storyboard.play.gameDetailPlayerViewController()!
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
              vc.controllerTypee = "NewSearchResultsVC"
              vc.titleText = "Tryout Detail".localized
              vc.gameId = value
             self?.pushVC(vc)
        }
        
        marketPlaceVC  = StoryboardScene.ClubV2.clubMarketPlaceVC.instantiate()
        marketPlaceVC?.title = "Market Place".localized
   
        challengeVC  = StoryboardScene.ClubV2.clubChallengesNewVC.instantiate()
        challengeVC?.title = "club.challenges".localized
        setUpPagination()

    }
    
    //MARK:- setup Pagination
    func setUpPagination() {
        
        segmentedViewController.headerViewHeight = 0.0
        guard let clubVc = clubChallengeVC , let tryouts = tryoutClubVC , let marketVC = marketPlaceVC , let challengeNewVC = challengeVC  else {return}
        
        segmentedViewController.segmentControllers = [clubVc,tryouts,challengeNewVC,marketVC]
      
        segmentedViewController.headerViewOffsetHeight =  0 //UIScreen.main.bounds.height >= 812 ? 124.0 :
        
        segmentedViewController.selectedSegmentViewHeight = 1.0
        guard let font = UIFont(name: HelperNames.fontName.get(), size: 15) else {return}
        segmentedViewController.segmentTitleFont = font
        segmentedViewController.segmentViewHeight = 54.0
        segmentedViewController.selectedSegmentViewColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)  //.white
      //  segmentedViewController.segmentBackgroundColor = UIColor.black
        segmentedViewController.segmentBackgroundColor = UIColor(hexString: "#1A1C1A")//UIColor(r: 26, g: 26, b: 26, a: 1)
//        segmentedViewController.segmentViewOffsetWidth = 16.0//todo sj
        
        segmentedViewController.view.backgroundColor = UIColor.clear//AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
//        if let segmentedScrollView = segmentedViewController.view.subviews.first(where: { $0 is SJSegmentedScrollView }) as? SJSegmentedScrollView {
//            segmentedScrollView.backgroundColor = UIColor.clear //AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
//        }
        
        segmentedViewController.segmentedScrollView.backgroundColor = UIColor.clear

        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 1, height: 0.5), color: UIColor(hexString: "#333333"), radius: 0.2, opacity: 0.2)
        
//        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 1, height: 1), color: UIColor.clear, radius: 0.5, opacity: 1)
        
        segmentedViewController.showsHorizontalScrollIndicator = false
        segmentedViewController.showsVerticalScrollIndicator   = false
        segmentedViewController.delegate = self
        
        segmentedViewController.segmentSelectedTitleColor = UIColor.white//AppMode.isDarkMode ? UIColor.white : UIColor.black
        segmentedViewController.segmentTitleColor = #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315)//UIColor(hexString: "#CCCCCC")
        
        viewsegmentedContainer.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = viewsegmentedContainer.bounds
        
    }

}

// MARK: - Custom Methods
extension ClubNewVC {
    
    func localizationSetup() {
        textFieldSearch.textAlignment = L102Language.isRTL ? .right : .left
        textFieldSearch.placeholder = "club_searchclubs".localized
    }
    
    func setTabBarIcon() {
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "TShirtClub".localized
        let darkImageName = "ClubSelectedNewIcons".localized
        let lightImageName = "ClubSelectedNewIcons".localized
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.setTitleTextAttributes([.foregroundColor: UIColor.white, .font: UIFont(name: "CircularStd-Book", size: 10) as Any], for: .normal)
        self.tabBarItem.title = "Clubs".localized

    }
}

// MARK: - Action
extension ClubNewVC {
    @IBAction func actionClubSearch(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.ClubV2.allClubVc.instantiate()
        vc.comeFrom = .clubSearchVc
        self.pushVC(vc)
    }
}

//MARK:-  SJSegmented ViewController Delegate
extension ClubNewVC: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        currentSelectedIndex = index
        if selectedSegment != nil {
            selectedSegment?.titleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315))
        }
        
        if segmentedViewController.segments.count > 0 {
            selectedSegment = segmentedViewController.segments[index]
            selectedSegment?.titleColor(.white)
        }
        
        switch index {
        case 0: break
            
        case 1:
            if tryoutFirstTime == true{
                tryoutFirstTime = false
              //  tryoutClubVC?.configureTryoutTableView()
                tryoutClubVC?.indexTryoutClick = true
               // tryoutClubVC?.getAllTryouts(isLoader: true,tryOutType: "upcoming")
            }else{
                tryoutClubVC?.indexTryoutClick = false
            }
            
        case 2: break
            
        default:
            break
        }
    }
}
