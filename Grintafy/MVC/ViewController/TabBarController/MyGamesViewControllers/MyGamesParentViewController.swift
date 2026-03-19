//
//  MyGamesParentViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 09/04/22.
//  Copyright © 2022 com.example. All rights reserved.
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

class MyGamesParentViewController: BaseTabViewController {
    
    enum ENUM_MY_ACTIVITIES_SEGMENTS:Int {
        case myGames = 0
        case myTryouts
        case myCamps
        case myBookings
        case paymentHistory
        case likedFields
        case likedVideos
    }
    
    @IBOutlet weak var leftSliderLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewSliderLeft: ViewGreenColor!
    @IBOutlet weak var leadingConstraintSlider: NSLayoutConstraint!
    @IBOutlet weak var headingSegmentView: HeadingScrollView!
    @IBOutlet weak var heightSegmentsView: NSLayoutConstraint!
    @IBOutlet weak var viewSlider: UIView?
    @IBOutlet var btnSegmentOutlets: [UIButton]!
    @IBOutlet weak var btnGliveButton: UIButton?
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var containerView: UIView!
    var gamesVc:GameDetailPlayerNewVC?
    var likedFieldsVC:LikedFieldsViewController?
    var tryOutVC:MyTryoutsViewController?
    var myCamps:MyCampsViewController?
    var myBookingsVC:MyBookingsV2ViewController?
    var paymentHistoryVC:PaymentHistoryViewController?
    var likedVideos:MyLikedGamesViewController?
    var activityStatus:MyActivityStatus?
    var currentVC:UIViewController?
    var isFristTime:Bool = true
    var isOpenMyBooking:Bool = false
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        setTabBarIcon()

        btnGliveButton?.isHidden = true
        
        if L102Language.isRTL{
            self.headingSegmentView.transform = CGAffineTransform(scaleX:-1,y: 1)
            self.headingSegmentView.subviews.forEach { view in
                view.transform = CGAffineTransform(scaleX:-1,y: 1)
            }
            setSliderPosition(button: btnSegmentOutlets.first,isAnimated: false)
        }

        NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue: "RELOAD_MY_ACTIVITIES_STATUS"), object: nil, queue: nil) { _ in
            
            self.apiGetActivityStatus()
        }
        
        btnSegmentOutlets.forEach { btn in
            btn.superview?.isHidden = btn.tag != 0
        }
        
        if (Utility.shared.guestLogin()){
            initialSetup()
        }
        
        if (UserSingleton.isClubAccount || Utility.shared.guestLogin()) == false {
            apiGetActivityStatus()
        }
        
       
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        self.tabBarItem.title = "Clubs".localized
        redDotNotification?.isHidden = UserSingleton.shared.unreadNotificationCount == 0

    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.tabBarItem.title = ""
    }
    
    func initialSetup(){
        
        
        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        btnGliveButton?.isHidden = true
        
        if (L102Language.isRTL){
            viewSliderLeft?.isHidden = true
            viewSlider?.isHidden = false
            
        }else{
            viewSliderLeft?.isHidden = false
            viewSlider?.isHidden = true

        }
        
        if UserSingleton.isClubAccount{
            
            
            if (^activityStatus?.camps){
                
                tryOutVC = StoryboardScene.Games.myTryoutsViewController.instantiate()
                myCamps = StoryboardScene.MarketPlace.myCampsViewController.instantiate()
           
                ez.runThisAfterDelay(seconds: 0.1) {
                    self.didTapSegmentButtons(self.btnSegmentOutlets[ENUM_MY_ACTIVITIES_SEGMENTS.myTryouts.rawValue])
                }
                
                headingSegmentView.isHidden = false
                heightSegmentsView.constant = 56
                
            }else{
                
                tryOutVC = StoryboardScene.Games.myTryoutsViewController.instantiate()

                
//                btnSegmentOutlets.forEach { btn in
//                    btn.superview?.isHidden = btn.tag != 1
//                }
                ez.runThisAfterDelay(seconds: 0.1) {
                    self.didTapSegmentButtons(self.btnSegmentOutlets[ENUM_MY_ACTIVITIES_SEGMENTS.myTryouts.rawValue])
                }
                heightSegmentsView.constant = 0
                headingSegmentView.isHidden = true
                
            }
            
            //if mycamps is false then show two segments
            //by default select 2nd mytryout segment

        }else{
            
            
            gamesVc = StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()//StoryboardScene.Play.gameDetailPlayerViewController.instantiate()
            likedFieldsVC = StoryboardScene.SideMenu.likedFieldsViewController.instantiate()
            tryOutVC = StoryboardScene.Games.myTryoutsViewController.instantiate()
            myCamps = StoryboardScene.MarketPlace.myCampsViewController.instantiate()
            myBookingsVC = StoryboardScene.Games.myBookingsV2ViewController.instantiate()
            paymentHistoryVC = StoryboardScene.New.paymentHistoryViewController.instantiate()
            likedVideos = StoryboardScene.Games.myLikedGamesViewController.instantiate()
            
            
            ez.runThisAfterDelay(seconds: 0.1) {
                
                if (self.isOpenMyBooking){
                    
                    self.isOpenMyBooking = false
                    self.openMyBookings()
                    
                }else{
                    
                    self.didTapSegmentButtons(self.btnSegmentOutlets.first ?? UIButton())
                    
                }
            }
            
            headingSegmentView.isHidden = Utility.shared.guestLogin()
            heightSegmentsView.constant = Utility.shared.guestLogin() ? 0 : 56
            
            
        }
        
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()

        setTabBarIcon()

    }
    
    func openMyBookings(){
        
        if let myBookButton = self.btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.myBookings.rawValue}){
            
            didTapSegmentButtons(myBookButton)
            myBookingsVC?.apiMyBookings()
            
        }
        
    }
    
    func scrollSegmentToFrist(){
        
        if L102Language.isRTL{

            self.headingSegmentView.setContentOffset(.zero, animated: false)
        }else{
            self.headingSegmentView.setContentOffset(.zero, animated: false)
        }
    }
    
    
    func reloadSegments(){
        
        btnSegmentOutlets.forEach { btn in
            
            
            switch ENUM_MY_ACTIVITIES_SEGMENTS.init(rawValue: btn.tag){
                
            case .myCamps:
                
                btn.superview?.isHidden = (activityStatus?.camps ?? false) == false
                if (currentVC is MyCampsViewController && ^btn.superview?.isHidden){
                    
                    self.scrollSegmentToFrist()
                    self.didTapSegmentButtons(self.btnSegmentOutlets.first ?? UIButton())
                    
                }
                
            case .likedFields:
                
                let prevStatus = ^btn.superview?.isHidden
                
                btn.superview?.isHidden = (activityStatus?.likedFields ?? false) == false
                
                if (prevStatus != ^btn.superview?.isHidden){ //change
                    likedFieldsVC?.isReloadApi = true
                }
                
                if (currentVC is LikedFieldsViewController && ^btn.superview?.isHidden){
                    
                    self.scrollSegmentToFrist()
                    self.didTapSegmentButtons(self.btnSegmentOutlets.first ?? UIButton())
                    
                }
                
                break;
            case .myBookings:
                btn.superview?.isHidden = (activityStatus?.bookings ?? false) == false
                if (currentVC is MyBookingsV2ViewController && ^btn.superview?.isHidden){
                    self.scrollSegmentToFrist()

                    self.didTapSegmentButtons(self.btnSegmentOutlets.first ?? UIButton())
                }
                
                break;
                
            case .myGames:
                break;
                
            case .myTryouts:
                btn.superview?.isHidden = (activityStatus?.tryouts ?? false) == false
                if (currentVC is MyTryoutsViewController && ^btn.superview?.isHidden){
                    
                    self.scrollSegmentToFrist()
                    self.didTapSegmentButtons(self.btnSegmentOutlets.first ?? UIButton())
                    
                }
                break;
                
            case .paymentHistory:
                btn.superview?.isHidden = (activityStatus?.payments ?? false) == false
                
                if (currentVC is PaymentHistoryViewController && ^btn.superview?.isHidden){
                    
                    self.scrollSegmentToFrist()
                    self.didTapSegmentButtons(self.btnSegmentOutlets.first ?? UIButton())
                    
                }
                
            case .likedVideos:
                
                let prevStatus = ^btn.superview?.isHidden

                btn.superview?.isHidden = (activityStatus?.likedVideos ?? false) == false
                
                if (prevStatus != ^btn.superview?.isHidden){ //change
//                    likedVideos?.isReloadApi = true
                    likedVideos?.reloadPage()
                }
                
//                likedVideos?.reloadPage()
                
                if (currentVC is MyLikedGamesViewController && ^btn.superview?.isHidden){
                    
                    self.scrollSegmentToFrist()
                    self.didTapSegmentButtons(self.btnSegmentOutlets.first ?? UIButton())
                    
                }
                
                break;
                
            default:
                break
            }
            
            if (isFristTime){
                
                
                self.initialSetup()
                
                isFristTime = false
            }
            
        }
        
    }
    
    func reloadSegmentsForClubView(){

        if (^activityStatus?.camps){
            
            btnSegmentOutlets.forEach { btn in
                btn.superview?.isHidden = !(ENUM_MY_ACTIVITIES_SEGMENTS.myCamps.rawValue == btn.tag || ENUM_MY_ACTIVITIES_SEGMENTS.myTryouts.rawValue == btn.tag)
            }
            
        }else{
            
            btnSegmentOutlets.forEach { btn in
                btn.superview?.isHidden = !(ENUM_MY_ACTIVITIES_SEGMENTS.myTryouts.rawValue == btn.tag)
            }
            
        }

        if (isFristTime){
            
            self.initialSetup()
            
            isFristTime = false
        }
        
    }
    
    @IBAction func didTapSegmentButtons(_ sender: UIButton) {
        
        switch ENUM_MY_ACTIVITIES_SEGMENTS(rawValue: sender.tag){
            
        case .myGames:
            
            guard let btn = btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.myGames.rawValue}) else { return }
            
            setupPagination(childVC: gamesVc!, sender:btn)
            
            break
        case .myTryouts:
            
            guard let btn = btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.myTryouts.rawValue}) else { return }
            
            setupPagination(childVC: tryOutVC!, sender:btn)
            
            break
        case .myBookings:
            
            guard let btn = btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.myBookings.rawValue}) else { return }
            
            setupPagination(childVC: myBookingsVC!, sender:btn)
            
            break
        case .paymentHistory:
            
            guard let btn = btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.paymentHistory.rawValue}) else { return }
            
            setupPagination(childVC: paymentHistoryVC!, sender:btn)
            
            break
        case .likedFields:
            
            guard let btn = btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.likedFields.rawValue}) else { return }
            
            setupPagination(childVC: likedFieldsVC!, sender:btn)
            
        case .likedVideos:
            
            guard let btn = btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.likedVideos.rawValue}) else { return }
            
            setupPagination(childVC: likedVideos!, sender:btn)
            
            break
            
        case .myCamps:
            
            guard let btn = btnSegmentOutlets.first(where: {$0.tag == ENUM_MY_ACTIVITIES_SEGMENTS.myCamps.rawValue}) else { return }
            
            setupPagination(childVC: myCamps!, sender:btn)
            
        default:
            break
            
        }
        
    }
    
    
}

//MARK: - Tab Bar
extension MyGamesParentViewController{
    
    func setTabBarIcon(){
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "clubUnSelectNewTab".localized
        let darkImageName = "clubSelectNewTab".localized
        let lightImageName = "clubSelectNewTab".localized
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""

    }
    
}

//MARK: - Add view controller to container view
extension MyGamesParentViewController{
    
    //MARK: - Container Function
    func add(asChildViewController viewController: UIViewController) {
        
        addChild(viewController)
        containerView?.addSubview(viewController.view)
        viewController.view.frame = (containerView?.bounds)!
        
        viewController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        viewController.didMove(toParent: self)
        
    }
    
    func removeChildView() {
        
        for view in (self.containerView?.subviews)! {
            view.removeFromSuperview()
        }
    }
    
    func setupPagination(childVC : UIViewController , sender : UIButton) {
        
        currentVC = childVC
        setSliderPosition(button : sender)
        
        self.removeChildView()
        self.add(asChildViewController: childVC)
    }
    
    //MARK: - set position Of Slider Function
    func setSliderPosition(button : UIButton?,isAnimated:Bool = true) {
        
        btnSegmentOutlets.forEach { btn in
            
            btn.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
            if let sliderView = btn.superview?.viewWithTag(100){
                sliderView.isHidden = button != btn
            }
            
            
        }
        
        button?.setTitleColor(UIColor.white, for: .normal)
        
        
    }
    
    //MARK: - Api's Activity status
    func apiGetActivityStatus() {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getActivityStatus , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let status = responseValue  as? MyActivityStatus else {return}
                
                self?.activityStatus = status
                
                if (UserSingleton.isClubAccount){
                    
                    self?.reloadSegmentsForClubView()
                    
                }else{
                    
                    self?.reloadSegments()
                    
                }
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
    }
}
