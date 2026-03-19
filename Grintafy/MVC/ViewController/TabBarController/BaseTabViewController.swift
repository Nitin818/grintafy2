//
//  BaseTabViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 28/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import LGSideMenuController
import EZSwiftExtensions

class BaseTabViewController: BaseViewController {
    
    
    //MARK:- Outlets
    @IBOutlet weak var viewNotificationIcon: UIView!
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    
    @IBOutlet weak var redDotNotification: UIView!
    @IBOutlet weak var imageViewArrowXP: UIImageView!
    @IBOutlet weak var btnXP: UIbuttonGreenText!
    @IBOutlet weak var stackViewXP: UIStackView!
    @IBOutlet weak var imageViewUserPic: GrintafyPlayerCardImageView?
    @IBOutlet weak var btnLiveGames: UIButton?
    
    var isFirstTime2:Bool = true
    
    deinit {
        debugPrint("Deinit ",self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements && Utility.shared.guestLogin() == false){
            
            viewNotificationIcon?.isHidden = false
            
        }else{
            
            viewNotificationIcon?.isHidden = true
            
        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.setXP), name: NSNotification.Name(rawValue: "XP_UPDATE"), object: nil)
        
        stackViewXP?.isHidden = UserSingleton.isClubAccount || Utility.shared.guestLogin() || UserSingleton.shared.isShowAchievements == false
        imageViewArrowXP?.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1, y: 1) : CGAffineTransform(scaleX: 1, y: 1)
        // Do any additional setup after loading the view.
        self.setUserImage()
        setUpTheme()
        
        NotificationCenter.default.addObserver(self, selector: #selector(updateUserImage), name: .updateUserImageInBaseTab, object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        grintafyPlusIcon?.isHidden = UserSingleton.shared.isGrintafyPlus || UserSingleton.shared.isGrintafyPlusAvail == false
        
        setXP()
        
        btnLiveGames?.isHidden = true//!GLiveConstants.isGliveEnabled
        
        if (isFirstTime2 == false){
            
            NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
            
        }else{
            
            isFirstTime2 = true
            
        }
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        btnLiveGames?.isHidden =  true//!GLiveConstants.isGliveEnabled
    }
    
    let disposeBag = DisposeBag()
    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }
    
    @objc func setXP(){
        
        stackViewXP?.isHidden = UserSingleton.isClubAccount || Utility.shared.guestLogin() || UserSingleton.shared.isShowAchievements == false
        btnXP?.setTitle(^UserSingleton.shared.menuModal?.xp?.roundedWithAbbreviations + " XP", for: .normal)
        
    }
    
    @IBAction func didTapNotifications(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
        vc.isNeedBackButton = true
        self.pushVC(vc)
    }
    
    @IBAction func didTapXP(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.isMyprofile = true
        vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
        vc.isFromTryout = false
        vc.scrollToAchievemnt = true
        ez.topMostVC?.pushVC(vc)
        
    }
    
    func setUserImage () {
        
        //        imageViewUserPic?.image = R.image.ic_place_holder()
        if let model = UserSingleton.shared.loggedInUser?.data {
            DispatchQueue.main.async {
                self.imageViewUserPic?.data = model
                self.imageViewUserPic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.thumbnail ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority)
                self.imageViewUserPic?.shield = ^model.shield
                self.imageViewUserPic?.isFemale = ^model.isFemale
                
                //                self.imageViewUserPic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.thumbnail ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority) {[weak self] (img, error, cacheType, url) in
                //                self?.imageViewUserPic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.original ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
                //            }
            }
        }
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func actionSearch(_ sender: UIButton) {
        EventsManager.logEvent(withNameString: "SearchClicked", infoDictionary: nil)
//        let vc = StoryboardScene.Home2.searchViewController.instantiate()
//        pushVC(vc)
        
        let vc = StoryboardScene.Home2.newSearchViewController.instantiate()
       // vc.searchText = handle
        vc.fromTag = .hash
        ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionOpenLiveGames(_ sender: UIButton) {
        if let vc = R.storyboard.gLive.liveGamesListingViewController() {
            pushVC(vc)
        }
    }
    
    @IBAction func actionGameCalender(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }
        
        let vc = StoryboardScene.MyGames.gameCalenderViewController.instantiate()
        pushVC(vc)
        
    }
    
    //MARK: - Update user Image
    
    @objc func updateUserImage(_ notification: Notification) {
        
        setUserImage()
    }
    
    
}


class BaseFeedTabViewController: LGSideMenuController {
    
    //MARK:- Outlets
    @IBOutlet weak var imageViewUserPic: GrintafyPlayerCardImageView?
    @IBOutlet weak var btnLiveGames: UIButton?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        //        self.setUserImage()
        //        setUpTheme()
        
        //        NotificationCenter.default.addObserver(self, selector: #selector(self.updateUserImage), name: .updateUserImageInBaseTab, object: nil)
    }
    
    //    override func viewWillAppear(_ animated: Bool) {
    //        super.viewWillAppear(animated)
    //        btnLiveGames?.isHidden = true//!GLiveConstants.isGliveEnabled
    //        NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
    //    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        btnLiveGames?.isHidden = true // !GLiveConstants.isGliveEnabled
    }
    
    let disposeBag = DisposeBag()
    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }
    
    func setUserImage () {
        
        imageViewUserPic?.contentMode = .scaleAspectFill
        //        imageViewUserPic?.image = R.image.ic_place_holder()
        if let model = UserSingleton.shared.loggedInUser?.data {
            
            DispatchQueue.main.async { [weak self] in
                
                guard let self = self else { return }
                
                self.imageViewUserPic?.data = model
                self.imageViewUserPic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.thumbnail ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority)
                
                self.imageViewUserPic?.shield = ^model.shield
                self.imageViewUserPic?.isFemale = ^model.isFemale
                
                //                self.imageViewUserPic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.thumbnail ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority) {[weak self] (img, error, cacheType, url) in
                //                self?.imageViewUserPic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.original ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
                //            }
            }
        }
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func actionSearch(_ sender: UIButton) {
        EventsManager.logEvent(withNameString: "SearchClicked", infoDictionary: nil)
//        let vc = StoryboardScene.Home2.searchViewController.instantiate()
//        pushVC(vc)
        let vc = StoryboardScene.Home2.newSearchViewController.instantiate()
       // vc.searchText = handle
        vc.fromTag = .hash
        ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionOpenLiveGames(_ sender: UIButton) {
        if let vc = R.storyboard.gLive.liveGamesListingViewController() {
            pushVC(vc)
            
        }
    }
    
    @IBAction func actionGameCalender(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }
        
        let vc = StoryboardScene.MyGames.gameCalenderViewController.instantiate()
        pushVC(vc)
        
    }
    
    //MARK: - Update user Image
    
    func updateUserImage(_ notification: Notification) {
        
        setUserImage()
    }
    
    
}



