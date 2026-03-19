//
//  MyGamesNewViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/17/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import Foundation
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import FirebaseAnalytics
import SideMenu

class MyGamesNewViewController: BaseTabViewController {
    
    //MARK:- Outltes
    @IBOutlet weak var bottomConstraintScrollView: NSLayoutConstraint!
    @IBOutlet weak var btnPendingPaymentCount: UIButton!
    @IBOutlet weak var lblPendingPayment: UILabel!
    @IBOutlet weak var viewPendingPayments: UIView!
    @IBOutlet var collectionViewCreated: UICollectionView?
    @IBOutlet var collectionViewUpcoming: UICollectionView?
    @IBOutlet var collectionViewPast: UICollectionView?
    
    @IBOutlet weak var viewCreatedPlaceHolder: UIView?
    @IBOutlet weak var viewUpcomingPlaceHolder: UIView?
    
    @IBOutlet weak var btnUpcomingViewAll: UIButton?
    @IBOutlet weak var btnCreatedViewAll: UIButton?
    @IBOutlet weak var btnPastViewAll: UIButton?
    
    @IBOutlet var btnRequestsCount: UIButton?
    @IBOutlet var btnInvitesCount: UIButton?
    @IBOutlet weak var btnRequest: UIButton?
    @IBOutlet weak var btnInvites: UIButton?
    @IBOutlet weak var btnGliveButton: UIButton?
    
    @IBOutlet weak var viiewPast: UIView?
    @IBOutlet weak var viewUpComing: UIView?
    @IBOutlet weak var viewCreated: UIView?
    @IBOutlet var lblInvite: UILabel?
    @IBOutlet var lblrequest: UILabel?
    
    @IBOutlet weak var scrollViewMyGames: UIScrollView?
    @IBOutlet weak var subViewDownloadGames: UIView!
    
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var vwBg: UIView!
    @IBOutlet weak var vwGameRequestBg: UIView!
    @IBOutlet weak var vwGameInvitesBg: UIView!
    @IBOutlet weak var vwSubVwDownloadGames: UIView!

    @IBOutlet weak var lblCreated: UILabel!
    @IBOutlet weak var lblUpcoming: UILabel!
    @IBOutlet weak var lblPlayed: UILabel!

    @IBOutlet var btnViewAllCreated: UIButton!
    @IBOutlet var btnViewAllPlayed: UIButton!
    @IBOutlet var btnViewAllUpcoming: UIButton!

    @IBOutlet var btnCreateGames: UIButton!
    @IBOutlet var btnDiscoverGames: UIButton!
    @IBOutlet var btnCreate: UIButton!

    @IBOutlet weak var lblYouHaveCreated: UILabel!
    @IBOutlet weak var lblNoUpcoming: UILabel!
    @IBOutlet weak var imgVwUpcomingDiscvoer: UIImageView!

    //MARK:- Properties
    var collectioDataSourceCreated: CollectionViewDataSource?
    var collectioDataSourceUpcoming: CollectionViewDataSource?
    var collectioDataSourcePast: CollectionViewDataSource?
    var myGamesData: MyGamesData?
    var shouldShowLoader = true
    var isTryout = false
    
    override func setUpTheme() {

        
//        bottomConstraintScrollView.constant = UIDevice.current.hasNotch ? tabBarHeight : 0
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        imgVwUpcomingDiscvoer.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_ph_discover_dark") : #imageLiteral(resourceName: "ic_ph_discover")

        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        btnRequestsCount?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.3843137255, green: 0.3843137255, blue: 0.3843137255, alpha: 1) , for: .normal)
        btnInvitesCount?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.3843137255, green: 0.3843137255, blue: 0.3843137255, alpha: 1) , for: .normal)
        btnPendingPaymentCount?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.3843137255, green: 0.3843137255, blue: 0.3843137255, alpha: 1) , for: .normal)

        btnRequestsCount?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.8352941176, green: 0.8352941176, blue: 0.8352941176, alpha: 1) , forState: .normal)
        btnInvitesCount?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.8352941176, green: 0.8352941176, blue: 0.8352941176, alpha: 1) , forState: .normal)

        btnPendingPaymentCount?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.8352941176, green: 0.8352941176, blue: 0.8352941176, alpha: 1) , forState: .normal)

//        btnRequestsCount!.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , for: .normal)
//        btnInvitesCount!.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
//        btnPendingPaymentCount!.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
        
//        btnRequestsCount!.setBackgroundColor(AppMode.isDarkMode ? UIColor(hexString: "#292929") : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
//        btnInvitesCount!.setBackgroundColor(AppMode.isDarkMode ? UIColor(hexString: "#292929") : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
//        btnPendingPaymentCount!.setBackgroundColor(AppMode.isDarkMode ? UIColor(hexString: "#292929") : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        
        btnViewAllCreated.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllPlayed.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnViewAllUpcoming.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        btnCreateGames.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        btnDiscoverGames.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        btnCreate.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: ((viewUpcomingPlaceHolder?.rx.backgroundColor)!))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (vwSubVwDownloadGames.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (vwBg.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwGameRequestBg.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwGameInvitesBg.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (viewPendingPayments.rx.backgroundColor))
            .bind({ $0.myGamesGameRequestTextColor }, to: (lblrequest!.rx.textColor))
            .bind({ $0.myGamesGameRequestTextColor }, to: (lblInvite!.rx.textColor))
//            .bind({ $0.myGamesGameRequestTextColor }, to: (lblPendingPayment!.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblCreated.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblUpcoming.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblPlayed.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblYouHaveCreated.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblNoUpcoming.rx.textColor))

            .disposed(by: self.disposeBag)

        }


    //MARK:- Life Cycle Functions
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        setUpTheme()

//        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
//        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
//        btnRequestsCount?.layer.cornerRadius = (/(btnRequestsCount?.frame.size.width))/2
//        btnInvitesCount?.layer.cornerRadius = (/(btnInvitesCount?.frame.size.width))/2
//        btnPendingPaymentCount?.layer.cornerRadius = (/(btnPendingPaymentCount?.frame.size.width))/2

        configureCollectionViewForCreated()
        configureCollectionViewForUpcoming()
        configureCollectionViewForPast()
        
        viewCreatedPlaceHolder?.isHidden = true
        viewUpcomingPlaceHolder?.isHidden = true
        
        viiewPast?.isHidden = false
        
        // hide scroll View before getting api response
        scrollViewMyGames?.isHidden = true
        
        if L102Language.isRTL {
            lblInvite?.textAlignment = .right
            lblrequest?.textAlignment = .right
        }
        
        if !Utility.shared.guestLogin() {
            self.getMyGamesData()
        }
        
        //Download Games View is hidden for now
       // subViewDownloadGames.isHidden = !GLiveConstants.isGliveEnabled
        subViewDownloadGames.isHidden = true
        btnGliveButton?.isHidden = true
       // btnGliveButton?.isHidden = !GLiveConstants.isGliveEnabled
        
        
        tableViewHeaderRefresh(scrollViewMyGames)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()

        
    }
    
    //Header Refresh for Table View for post request
    func tableViewHeaderRefresh(_ table: UIScrollView?) {
        
        let header = scrollViewMyGames?.setUpHeaderRefresh { [weak self] in
            
            self?.refreshOnTabTapped()
            
//            self?.isFirstTime = true
//
//            self?.arrSuccessStoriesList = []
//            self?.pageNo = 1
//            table?.resetFooterToDefault()
//            self?.getHomeData()
//
//            ez.dispatchDelay(0.8, closure: {
//                table?.endHeaderRefreshing()})
        }
        
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }
    
  
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        Analytics.logEvent("open_my_activities_page", parameters: nil)

        
        redDotNotification?.isHidden = UserSingleton.shared.unreadNotificationCount == 0
        
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
//        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "FEED_SWIPE_GESTURE"), object: nil, userInfo: ["value":false])

        
        if Utility.shared.guestLogin() {
            setupUIForGuest()
        } else {
            refreshAndReorder()
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
//        var bottomSafeArea: CGFloat
//
//        if #available(iOS 11.0, *) {
//
//            bottomSafeArea = view.safeAreaInsets.bottom
//        } else {
//
//            bottomSafeArea = bottomLayoutGuide.length
//        }
//
//        print(bottomSafeArea)
        
//        if GLiveConstants.isGliveEnabled {
//
//            let safeAreaH =  UIApplication.shared.windows.first{$0.isKeyWindow }?.safeAreaInsets
//
//            scrollViewMyGames?.contentSize = CGSize(width: Int(scrollViewMyGames?.frame.size.width ?? 0), height: Int(scrollViewMyGames?.frame.size.height ?? 0) +  Int(safeAreaH?.bottom ?? 0))
//        }
        
        
        
//        if UIDevice().userInterfaceIdiom == .phone {
//            switch UIScreen.main.nativeBounds.height {
//           
//                
//            case 2436 , 2688 , 1792:
//               
//                let safeAreaH =  UIApplication.shared.windows.first{$0.isKeyWindow }?.safeAreaInsets
//                scrollViewMyGames?.contentSize = CGSize(width: Int(scrollViewMyGames?.frame.size.width ?? 0), height: Int(scrollViewMyGames?.frame.size.height ?? 0) +  Int(92.0 ?? 0))
//                
//            default:
//                
//                print("Unknown")
//                
//            }
//        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
//        btnRequestsCount?.layer.cornerRadius = (/(btnRequestsCount?.frame.size.width))/2
//        btnInvitesCount?.layer.cornerRadius = (/(btnInvitesCount?.frame.size.width))/2
//        btnPendingPaymentCount?.layer.cornerRadius = (/(btnPendingPaymentCount?.frame.size.width))/2
    }
    
    func setupUIForGuest() {
        scrollViewMyGames?.isHidden = false
        viewCreatedPlaceHolder?.isHidden = false
        viewUpcomingPlaceHolder?.isHidden = false
        viiewPast?.isHidden = true
        btnCreatedViewAll?.isHidden = true
        self.lblCreated.isHidden = true
        self.scrollViewMyGames?.endHeaderRefreshing()
    }
    
    ///For setup UI
    func setupViewAllButton() {
        
        btnCreatedViewAll?.isHidden = (^self.myGamesData?.created?.count == 0) || (self.myGamesData?.created == nil)
        
        btnUpcomingViewAll?.isHidden = (^self.myGamesData?.upcoming?.count == 0) || (self.myGamesData?.upcoming == nil)
        
        btnPastViewAll?.isHidden = (^self.myGamesData?.played?.count == 0) || (self.myGamesData?.played == nil)
        
        btnRequest?.isUserInteractionEnabled = (^self.myGamesData?.requestedCount != 0) || (self.myGamesData?.requested != nil)
        
        btnInvites?.isUserInteractionEnabled = (^self.myGamesData?.requestCount != 0) || (self.myGamesData?.request != nil)
        
    }
    
    func refreshOnTabTapped() {
        if Utility.shared.guestLogin() {
            setupUIForGuest()
            
        } else {
            //self.shouldShowLoader = true
            self.getMyGamesData()
            refreshAndReorder()
        }
    }
    
    func refreshAndReorder() {
        
        scrollViewMyGames?.setContentOffset(.zero, animated: true)
        if L102Language.isRTL {
            let offsetX1: CGFloat = (^collectionViewCreated?.contentSize.width - ^collectionViewCreated?.frame.size.width)
            //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
            collectionViewCreated?.setContentOffset(CGPoint.init(x: offsetX1, y: 0), animated: true)
            
            let offsetX2: CGFloat = (^collectionViewUpcoming?.contentSize.width - ^collectionViewUpcoming?.frame.size.width)
            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
            collectionViewUpcoming?.setContentOffset(CGPoint.init(x: offsetX2, y: 0), animated: true)
            
            let offsetX3: CGFloat = (^collectionViewPast?.contentSize.width - ^collectionViewPast?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewPast?.setContentOffset(CGPoint.init(x: offsetX3, y: 0), animated: true)
            
            btnViewAllCreated.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllPlayed.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllUpcoming.transform = CGAffineTransform(scaleX: -1, y: 1)

        } else {
            collectionViewCreated?.setContentOffset(.zero, animated: true)
            collectionViewUpcoming?.setContentOffset(.zero, animated: true)
            collectionViewPast?.setContentOffset(.zero, animated: true)
            
            btnViewAllCreated.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllPlayed.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllUpcoming.transform = CGAffineTransform(scaleX: 1, y: 1)

        }
    }
    
    func rearrangeScreentoRTL() {
        if L102Language.isRTL {
            let offsetX1: CGFloat = (^collectionViewCreated?.contentSize.width - ^collectionViewCreated?.frame.size.width)
            //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
            collectionViewCreated?.setContentOffset(CGPoint.init(x: offsetX1, y: 0), animated: true)
            
            let offsetX2: CGFloat = (^collectionViewUpcoming?.contentSize.width - ^collectionViewUpcoming?.frame.size.width)
            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
            collectionViewUpcoming?.setContentOffset(CGPoint.init(x: offsetX2, y: 0), animated: true)
            
            let offsetX3: CGFloat = (^collectionViewPast?.contentSize.width - ^collectionViewPast?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewPast?.setContentOffset(CGPoint.init(x: offsetX3, y: 0), animated: true)
            
            btnViewAllCreated.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllPlayed.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllUpcoming.transform = CGAffineTransform(scaleX: -1, y: 1)

        } else {
            collectionViewCreated?.setContentOffset(.zero, animated: true)
            collectionViewUpcoming?.setContentOffset(.zero, animated: true)
            collectionViewPast?.setContentOffset(.zero, animated: true)
            
            btnViewAllCreated.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllPlayed.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllUpcoming.transform = CGAffineTransform(scaleX: 1, y: 1)

        }

    }

    @IBAction func actnCreateGames(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        
        
        
        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
        
        if (clubAccount){
//                let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
//                let vc = StoryboardScene.PickupGame.createPickupGameViewController.instantiate()
//                self.pushVC(vc)
            
            let navVC = UINavigationController()
            navVC.setNavigationBarHidden(true, animated: false)
            
            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
            vc.isFromTryout = true
            vc.isFromMyGamePlaceHolder = true
            navVC.viewControllers = [vc]
            navVC.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(navVC)
            
        }else{
            
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .fullScreen
                vc.block = { [weak self] in
                    self?.openCreateGame()
                }
                self.present(vc, animated: false)
                
            }else{
                openCreateGame()
            }
           
        }
    }
    
    func openCreateGame(){
        
        let navVC = UINavigationController()
        navVC.setNavigationBarHidden(true, animated: false)
        
        let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
        vc.isFromMyGamePlaceHolder = true
        navVC.viewControllers = [vc]
        navVC.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navVC)
    }
  
    @IBAction func actnDiscoverGames(_ sender: Any) {
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func openDownloadedGames(_ sender: Any) {
        if let vc = R.storyboard.gLive.downloadedLiveGamesViewController() {
            self.pushVC(vc)
        }
    }
    
    //MARK:- Collection View Config and Handling Functions
    func configureCollectionViewForCreated () {
        
        collectionViewCreated?.registerNibs(nibNames: [.createdGameCell])

        collectioDataSourceCreated = CollectionViewDataSource(items: nil, collectionView: collectionViewCreated, cellIdentifier: CellIdentifiers.createdGameCell.rawValue, headerIdentifier: "", cellHeight: 210, cellWidth: 310.0, configureCellBlock: { (cell, item, indexPath) in
            guard let cell = cell as? CreatedGameDetailsCell else {return}
            cell.delegate = self
            cell.clipsToBounds = false
            themeService.rx
//                .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
//                .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
                .disposed(by: self.disposeBag)

            cell.gameData = item as? DiscoverGameData
            cell.playerCountView?.maxValue = CGFloat(^(item as? DiscoverGameData)?.playersNeeded)
            cell.playerCountView?.selectedMaxValue = CGFloat(^(item as? DiscoverGameData)?.joined)
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            guard let item = item as? DiscoverGameData else {return}
            self?.apiGetGameDetails(gameId: item._id , gameType: .Created, isCreator: "true")
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewCreated?.delegate   = collectioDataSourceCreated
        collectionViewCreated?.dataSource = collectioDataSourceCreated
    }
    
    func configureCollectionViewForUpcoming () {
        
        collectionViewUpcoming?.registerNibs(nibNames: [.upcomingGameCell])

        collectioDataSourceUpcoming = CollectionViewDataSource(items: nil, collectionView: collectionViewUpcoming, cellIdentifier: CellIdentifiers.upcomingGameCell.rawValue, headerIdentifier: "", cellHeight: 180, cellWidth: 310.0, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? UpcomingGameDetailsCell , let item  = item as? DiscoverGameData else {return}
//            cell.gameData = item
//            cell.delegate = self
//            themeService.rx
////                .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
////                .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
//                .disposed(by: self.disposeBag)
//
//
//            cell.btnGameOption?.isHidden =  item.isCreator == 1
//            cell.btnGameOption?.setTitle("Withdraw".localized, for: .normal)
            
            cell.indexPath  = indexPath
            cell.item = item
            cell.delegateUpcoming = self
            cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
            let title = (^(item.isCreator)) ? "Details".localized : "Withdraw".localized
            
            cell.btnGameOption?.setTitle(title, for: .normal)
//            cell.btnGameOption?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
           

//            themeService.rx
//                .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOption?.rx.borderColor)!))
//                .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOption?.rx.backgroundColor)!))
//                .disposed(by: self.disposeBag)
           
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            guard let item = item as? DiscoverGameData else {return}
            let isCreator =  ^item.isCreator ? "true" : "false"
            self?.apiGetGameDetails(gameId: item._id , gameType: nil, isCreator: isCreator)
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewUpcoming?.delegate   = collectioDataSourceUpcoming
        collectionViewUpcoming?.dataSource = collectioDataSourceUpcoming
    }
    
    func configureCollectionViewForPast () {
        
        collectionViewPast?.registerNibs(nibNames: [.upcomingGameCell])
        
        collectioDataSourcePast = CollectionViewDataSource(items: nil, collectionView: collectionViewPast, cellIdentifier: CellIdentifiers.upcomingGameCell.rawValue, headerIdentifier: "", cellHeight: 180, cellWidth: 310.0, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? UpcomingGameDetailsCell , let item  = item as? DiscoverGameData else {return}
//            cell.gameData = item
//            cell.delegate = self
//            themeService.rx
////                .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
////                .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
//                .disposed(by: self.disposeBag)
//
//
//            cell.btnGameOption?.isHidden =  item.isCreator == 1
//            cell.btnGameOption?.setTitle("Withdraw".localized, for: .normal)
            
            cell.indexPath  = indexPath
            cell.item = item
            cell.delegateUpcoming = self
            (cell).btnGameOption?.isHidden = false
            (cell).btnShare?.isHidden = true
            cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
            let title = L102Language.isRTL ? "قيم" : "Rate".localized
            
            cell.btnGameOption?.setTitle(title, for: .normal)
            
//            (cell).btnGameOption?.backgroundColor = .clear
//            (cell).btnGameOption?.setTitleColor(UIColor.white, for: .normal)
//            (cell).btnGameOption?.borderColor = .white
            
            (cell).btnGameOption?.isEnabled = false
//            cell.imgOrganisor.isHidden = ^item.joinedPeople?.count == 0



        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            guard let item = item as? DiscoverGameData else {return}
            self?.apiGetGameDetails(gameId: item._id , gameType: .Played, isCreator: nil)
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewPast?.delegate   = collectioDataSourcePast
        collectionViewPast?.dataSource = collectioDataSourcePast
    }
  
    func handleMyGameDataResponse(response: Response) {
        
        switch response {
            
        case .success(let responseValue):
            guard let model = responseValue  as? MyGamesModel else {return}
            myGamesData = model.data
            
            btnRequestsCount?.setTitle(myGamesData?.requestedCount.toString, for: .normal)
            btnInvitesCount?.setTitle(myGamesData?.requestCount.toString, for: .normal)
            btnPendingPaymentCount?.setTitle(^myGamesData?.paymentPendingCount.toString, for: .normal)
//            btnCreatedViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.createdCount))", for: .normal)
//            btnUpcomingViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.upcomingCount))", for: .normal)
//            btnPastViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.playedCount))", for: .normal)
            
            self.setupViewAllButton()
            
            if let createdGames = myGamesData?.created, !createdGames.isEmpty {
                viewCreatedPlaceHolder?.isHidden = true
                viewCreated?.isHidden = false
                collectioDataSourceCreated?.items = createdGames
                collectionViewCreated?.reloadData()
            } else {
                
               // viewCreatedPlaceHolder?.isHidden = false
                viewCreated?.isHidden = true
                collectioDataSourceCreated?.items = []
                collectionViewCreated?.reloadData()
            }
            
            if let upcomingGames = myGamesData?.upcoming, !upcomingGames.isEmpty {
                
                viewUpcomingPlaceHolder?.isHidden = true
                collectioDataSourceUpcoming?.items = upcomingGames
                collectionViewUpcoming?.reloadData()
                
            } else {
                
                viewUpcomingPlaceHolder?.isHidden = false
//                viewUpComing?.isHidden = true
                collectioDataSourceUpcoming?.items = []
                collectionViewUpcoming?.reloadData()
            }
            
            if let pastGames = myGamesData?.played, !pastGames.isEmpty {
                viiewPast?.isHidden = false
                collectioDataSourcePast?.items = pastGames
                collectionViewPast?.reloadData()
            } else {
                
                 viiewPast?.isHidden = true
                collectioDataSourcePast?.items = []
                collectionViewPast?.reloadData()
            }
            
            
            // unhide ScrollView
            scrollViewMyGames?.isHidden = false
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.01 , execute: {
                self.rearrangeScreentoRTL()
            })


            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
}

//MARK:- Custom Functions
extension MyGamesNewViewController {

    
    
    
    ///For showing upcoming , requsted games
    func showGamesVC(_ type : GameSectionType? ,_ title : String?, gameType:String) {
        
        let vc  = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        vc.titleVC = ^title
        vc.isTryout = self.isTryout
        vc.gameSectionType = type
        vc.delegate = self
        vc.gametype = gameType
        self.pushVC(vc)
        
    }
}

//MARK:- Buton Actions
extension MyGamesNewViewController {
    
    @IBAction func actionChat(_ sender: UIButton) {
        showChatVC()
    }
    
    @IBAction func actionPendingPayments(_ sender: Any) {
        
        if (^myGamesData?.paymentPendingCount != 0) {
            showGamesVC(.PendingPayment , "Pending Payments".localized, gameType: "My Games")
        }
        
    }
    
    @IBAction func openGameRequests(_ sender: Any) {
        if (^myGamesData?.requestedCount != 0) {
            showGamesVC(.Requested , "Requested".localized, gameType: "My Games" )
        }
    }
    
    @IBAction func openGameInvites(_ sender: Any) {
        if (^myGamesData?.requestCount != 0) {
            showGamesVC(.Request , "Invites".localized, gameType: "My Games")
        }
    }
    
    @IBAction func viewAllCreatedGames(_ sender: Any) {
        if (isTryout){
            showGamesVC(.Created , "Created Tryouts".localized, gameType: "My Games")
        }else{
            showGamesVC(.Created , "Created".localized, gameType: "My Games")
        }
    }
    
    @IBAction func viewAllUpcomingGames(_ sender: Any) {
        
        if (isTryout){
            
            showGamesVC(.Upcoming ,"Upcoming Tryouts".localized, gameType: "My Games")

        }else{
            
            showGamesVC(.Upcoming ,"Upcoming".localized, gameType: "My Games")

        }
        
    }
    
    @IBAction func viewAllPastGames(_ sender: Any) {
        
        if (isTryout){
            showGamesVC(.Played ,"Played Tryout".localized, gameType: "My Games")
        }else{
            showGamesVC(.Played ,"Played Games".localized, gameType: "My Games")

        }
    }
}

//MARK:-  Data handling Functions
extension MyGamesNewViewController {
    
    func getMyGamesData() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getMyGamesDataV2(offset: String(format:"%i", dateOffset), tryOut: isTryout), completion: { [weak self] (response) in
            
            self?.handleMyGameDataResponse(response: response)
            self?.shouldShowLoader = false
            
            self?.scrollViewMyGames?.endHeaderRefreshing()
            
            }, loader: shouldShowLoader)
    }
    
    
}

//MARK:- API Functions
extension MyGamesNewViewController {
    
    //MARK: - Api's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String? ) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
                    
                    
                  //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.controllerTypee = "MyGamesNewViewController"
                    vc.gameId = response.data?._id
                    self.pushVC(vc)
                    
                    
                    /*
                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                    vc.gameDetailModel = response
                    vc.gameSectionType = gameType
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: (^response.data?.createdById == ^UserSingleton.shared.loggedInUser?.data?._id)
                    vc.delegate = self
                    self.pushVC(vc)
                    */
                    
                } else {
                    
                  //  let vc = StoryboardScene.Play.gameDetailPlayerViewController.instantiate()
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.gameId = response.data?._id
                    vc.controllerTypee = "MyGamesNewViewController"
                    self.pushVC(vc)
                    
//                    let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
//                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: (^response.data?.createdById == ^UserSingleton.shared.loggedInUser?.data?._id)
//                    vc.delegate = self
//                    self.pushVC(vc)
                }
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
}

//MARK:- Delegate Method to refresh My Game Data
extension MyGamesNewViewController : MyGamesResultsViewControllerDelegate , GameDetailViewControllerDelegate , DelegateShareGame {
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, id: String?, gameDate: String?, time: String?, title: String?) {
        
        guard let gameId = id , let type = type  else {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let date = gameDate?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego🔥🔥🔥? ?\n•\n\(^title)\nOn \(^date) \(^time)\n Haz clic en el enlace y ver \nQuién está jugando 👥 \nUbicación 🗺 \nCompartir 💵 \nDespués del juego, puedes ... \nPuntuar a los jugadores con los que jugaste ⭐ \nVotar por el jugador del partido 🥇 \nSubir la tarjeta de puntuación del juego y las estadísticas ⚽ \nSubir videos de tus goles o imágenes 🎥📸 \n • \n • \nMuéstranos tu Grinta 🔥 "
        
        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^title) \n التاريخ و الوقت: \(^date) \(^time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date & Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^title, date: ^date, time: ^time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
//        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/title)\n\(/date) \(/time)\nالتمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/title)\nOn \(/date) \(/time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        
        self.CreateBranchIOLink(type: type.rawValue , id : gameId, txt: ^text)
        
    }
    
    func updateGameListModel(gameIdFromDiscoverGame : String?){
        if Utility.shared.guestLogin() {
            setupUIForGuest()
            
        } else {
            self.getMyGamesData()
        }
    }

    
    
    func updateGameListModel() {
        if Utility.shared.guestLogin() {
            setupUIForGuest()
            
        } else {
            self.getMyGamesData()
        }
    }
    
}
