//
//  ProfileStatsSegmentedVC.swift
//  Grintafy
//
//  Created by admin on 10/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions
import SideMenu

class ProfileStatsSegmentedVC: BaseViewController {
    
    //MARK: - Properties
    var segmentedViewController = SJSegmentedViewController()
    var profileStatsVC : ProfileStatsNewVC?
    var profilePostVC  : AllClubPostVc?//ProfilePostsViewController?
    var profileDashboardVC   : ProfileDashboardVC?
    var selectedSegment: SJSegmentTab?
    var profileData : ProfileData?
    var otherUserId1 = ""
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
    
    var clouserMainScroll:(()->())?
    var clouserUpdateSegment:((Int)->())?
    var clouserUpdateRating:((Float)->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        setupChilds()
        setupUI()
        ez.runThisAfterDelay(seconds: 0.1, after: {
            let vc = self.segmentedViewController.segmentControllers[0]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:0)
            self.segmentedViewController.setSelectedSegmentAt(0, animated: true)
        })
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    
        
//        apiGetPeopleInGame()
//        self.handleResponse(invitedList: gameDetails?.invited ?? [], joinedList: gameDetails?.joinedPositionNew ?? [], requestedList: gameDetails?.requested ?? [], paymentPending: gameDetails?.paymentPending ?? [], standBy: gameDetails?.standBy ?? [])
    }
    
    //MARK:- Setup SJSegmentedScrollView
    func setupUI() {
        addChild(segmentedViewController)
        self.view.addSubview(segmentedViewController.view)
        // Constrain the child view controller's view to fill the parent view controller's view
        segmentedViewController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            segmentedViewController.view.topAnchor.constraint(equalTo: view.topAnchor),
            segmentedViewController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            segmentedViewController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            segmentedViewController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        segmentedViewController.didMove(toParent: self)
    }
    
    // MARK:- set up childs
    func setupChilds() {

        profileStatsVC =  StoryboardScene.SideMenu.profileStatsNewViewController.instantiate()
        
        let isMe = ^profileModel?.data?._id == ^UserSingleton.shared.loggedInUser?.data?._id
        if isMe == true {
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                profileStatsVC?.title = "Performance".localized
            }else{
                profileStatsVC?.title = "Stats".localized
            }
        }else{
            profileStatsVC?.title = "StatsOther".localized
        }
        profileStatsVC?.clouserChangeTitle = { [self] in
            self.clouserUpdateSegment?(0)
            self.setUpPagination()
//            if let position = profileModel?.data?.position {
//                profileStatsVC?.lblPrinary?.text   = L102Language.isRTL ? position.primary?.codeAr : position.primary?.codeEn
//                profileStatsVC?.lblSecondary?.text = L102Language.isRTL ? position.secondary?.codeAr : position.secondary?.codeEn
//            }
            //self.profileStatsVC?.title = "Stats".localized
        }
        profileStatsVC?.clouserChangePostion = { [self] position in
            profileStatsVC?.lblPrinary?.text   = L102Language.isRTL ? position?.primary?.codeAr : position?.primary?.codeEn
            profileStatsVC?.lblSecondary?.text = L102Language.isRTL ? position?.secondary?.codeAr : position?.secondary?.codeEn
        }
        profileStatsVC?.clouserScroll = { [self] in
            clouserMainScroll?()
        }
        
        profileStatsVC?.clouserUpdateRating = { [self] rating in
            
            self.clouserUpdateRating?(rating)
            
        }
        
        profileStatsVC?.profileModel = profileModel
       // profileStatsVC?.setPlayerSkillAndPosition()
        
        profilePostVC  = StoryboardScene.ClubV2.allClubPostVc.instantiate()
        profilePostVC?.profileScreen = true
        if isMe == true {
            profilePostVC?.title = "PostsProfileMe".localized
        }else{
            profilePostVC?.title = "PostsProfileOther".localized
        }
        profilePostVC?.comeFrom = .profileSection
        profilePostVC?.userId = profileModel?.data?._id ?? ""
        profilePostVC?.pageNo = 1
        if isMe == true {
            profilePostVC?.getProfilePosts(isLoader: false)
        }else{
            profilePostVC?.getProfilePosts(isLoader: true)
        }
        profilePostVC?.clouserScroll = { [self] in
            clouserMainScroll?()
        }
        
        profileDashboardVC  = StoryboardScene.SideMenu.profileDashboardVC.instantiate()
        if isMe == true {
            profileDashboardVC?.title = "Dashboard".localized
        }else{
            profileDashboardVC?.title = "DashboardOther".localized
        }
        profileDashboardVC?.clouserScroll = { [self] in
            clouserMainScroll?()
        }
        profileDashboardVC?.profileModel = profileModel

        setUpPagination()
    }
    
    //MARK:- setup Pagination
    func setUpPagination() {
        
        segmentedViewController.headerViewHeight = 0.0
        
        let isMe = (otherUserId1 == UserSingleton.shared.loggedInUser?.data?._id)
        
        
        
        guard let stats = profileStatsVC , let post = profilePostVC , let dashboard = profileDashboardVC else {return}
        
        if isMe == true{
            segmentedViewController.segmentControllers = [stats,post,dashboard]
        }else{
            segmentedViewController.segmentControllers = [stats,post,dashboard]
        }
        segmentedViewController.headerViewOffsetHeight =  0 //UIScreen.main.bounds.height >= 812 ? 124.0 :
        
        
        segmentedViewController.selectedSegmentViewHeight = 1.0
        guard let font = UIFont(name: HelperNames.fontName.get(), size: 14) else {return}
        segmentedViewController.segmentTitleFont = font
        segmentedViewController.segmentViewHeight = 44.0
        segmentedViewController.selectedSegmentViewColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)  //.white
        segmentedViewController.segmentBackgroundColor = UIColor(hexString: "041607")//UIColor.black
       // segmentedViewController.segmentBackgroundColor = UIColor(r: 26, g: 26, b: 26, a: 1)
//        segmentedViewController.segmentViewOffsetWidth = 16.0//todo sj
        segmentedViewController.view.backgroundColor = UIColor.clear//AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        if let segmentedScrollView = segmentedViewController.view.subviews.first(where: { $0 is SJSegmentedScrollView }) as? SJSegmentedScrollView {
            segmentedScrollView.backgroundColor = UIColor.clear //AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        }

        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 1, height: 1), color: UIColor(hexString: "#333333"), radius: 0.5, opacity: 1)
        
        segmentedViewController.showsHorizontalScrollIndicator = false
        segmentedViewController.showsVerticalScrollIndicator   = false
        segmentedViewController.delegate = self
        
        segmentedViewController.segmentSelectedTitleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        segmentedViewController.segmentTitleColor = UIColor(hexString: "#CCCCCC")
        if isMe == true{
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                segmentedViewController.segments[0].setTitle("Performance".localized)
            }else{
                segmentedViewController.segments[0].setTitle("Stats".localized)
            }
            segmentedViewController.segments[1].setTitle("PostsProfileMe".localized)
            segmentedViewController.segments[2].setTitle("Dashboard".localized)
        }else{
            segmentedViewController.segments[0].setTitle("StatsOther".localized)
            segmentedViewController.segments[1].setTitle("PostsProfileOther".localized)
            segmentedViewController.segments[2].setTitle("DashboardOther".localized)
        }
       
      //  if isMe == true{
            
       // }
    }
}

//MARK:-  SJSegmented ViewController Delegate
extension ProfileStatsSegmentedVC: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        if selectedSegment != nil {
            selectedSegment?.titleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315))
        }
        
        if segmentedViewController.segments.count > 0 {
            selectedSegment = segmentedViewController.segments[index]
            selectedSegment?.titleColor(.white)
        }
        
        clouserUpdateSegment?(index)
        
        switch index {
        case 0:
            UserDefaults.standard.set(false, forKey: "DashScreen")
            UserDefaults.standard.synchronize()
        case 1:
            UserDefaults.standard.set(false, forKey: "DashScreen")
            UserDefaults.standard.synchronize()
        case 2:
            UserDefaults.standard.set(true, forKey: "DashScreen")
            UserDefaults.standard.synchronize()
            profileDashboardVC?.updateEditInfo()
        case 3:
            break
        default:
            break
        }
    }
}

