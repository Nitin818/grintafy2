//
//  BottomMiddleTabVC.swift
//  Grintafy
//
//  Created by admin on 13/08/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

var childProfileVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
//var childClubeddVC = StoryboardScene.ClubV2.clubProfileVc.instantiate()

class BottomMiddleTabVC: UIViewController {

    var clouserClose:(()->())?
    
    @IBOutlet weak var imgViewCircle: UIImageView!
    @IBOutlet weak var viewAnimatedOptions: UIView!
    @IBOutlet weak var imgViewBggg: UIImageView!
    @IBOutlet weak var viewBggg: UIView!
    @IBOutlet weak var viewAnimatedOptionBottomConstraint: NSLayoutConstraint! //-60 //66
    
    @IBOutlet weak var lblProfileTxtt: UILabel!
    @IBOutlet weak var lblActivitiesTxtt: UILabel!
    @IBOutlet weak var lblMessagesTxtt: UILabel!
    @IBOutlet weak var lblSettingTxtt: UILabel!
    
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var viewSecondMain: UIView!
    @IBOutlet weak var imgViewSecondTutorial: UIImageView!
    
    @IBOutlet weak var viewTutorialText: UIView!
    @IBOutlet weak var lblTutorialFirstText: UILabel!
    @IBOutlet weak var lblTutorialSecondText: UILabel!
    
    @IBOutlet weak var viewTutorialTxtBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewContainerMessageChildAdd: UIView!
    @IBOutlet weak var viewContainerSettingChildAdd: UIView!
    @IBOutlet weak var viewContainerProfileChildAdd: UIView!
    @IBOutlet weak var viewContainerActivitiesChildAdd: UIView!
    
    @IBOutlet weak var imgViewActivityMenu: UIImageView!
    @IBOutlet weak var imgViewMessageTabMenu: UIImageView!
    @IBOutlet weak var imgViewRedDotEng: UIImageView!
    @IBOutlet weak var imgViewRedDotArb: UIImageView!
    
    var countTutorial = 0
    var fistTimeMessageSubMenu = true
    var fistTimeSettingSubMenu = true
    var fistTimeProfileSubMenu = true
    var fistTimeActivitySubMenu = true
    var selectedOption = ""
    var selectedProfileScreen = false
    var isProfileEnabled = (UserSingleton.shared.isShowAchievements && UserSingleton.isClubAccount == false && Utility.shared.guestLogin() == false)
    var childClubeddVC1 = StoryboardScene.ClubV2.clubProfileVc.instantiate()

    
    deinit {
            NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLoad(){
        super.viewDidLoad()
      //  self.tabBarController?.tabBar.isHidden = false
        // Do any additional setup after loading the view.
      // startSpinning()
        meDotPlayApi()
        if L102Language.isRTL {
            imgViewActivityMenu?.image = UIImage(named: "MessagesTabMenuBottom")
            imgViewMessageTabMenu?.image = UIImage(named: "ActivityTabMenuBottom")
        }else{
            imgViewActivityMenu?.image = UIImage(named: "ActivityTabMenuBottom")
            imgViewMessageTabMenu?.image = UIImage(named: "MessagesTabMenuBottom")
        }
        
//        let anticlockAnimation = CABasicAnimation(keyPath: "transform.rotation")
//        anticlockAnimation.fromValue = CGFloat.pi
//        anticlockAnimation.toValue = 0
//        anticlockAnimation.isAdditive = true
//        anticlockAnimation.duration = 1.0
//        self.imgViewCircle.layer.add(anticlockAnimation, forKey: "rotate")
//        self.imgViewCircle.transform = CGAffineTransform(rotationAngle: -CGFloat.pi)
        viewMain?.addTapGesture { gesture in
//            let selectedTabBarIndexx = UserDefaults.standard.value(forKey: "SelectedTabBarIndexx") as? Int
//            
//            if selectedTabBarIndexx == nil || selectedTabBarIndexx == 0{
//                NotificationCenter.default.post(name: Notification.Name("NotificationplayVideoIdentifier"), object: nil)
//            }
//            NotificationCenter.default.post(name: Notification.Name("NotificationFeedCloseIdentifier"), object: nil)
//            NotificationCenter.default.post(name: Notification.Name("NotificationMenuCloseIdentifier"), object: nil)
//            NotificationCenter.default.post(name: Notification.Name("NotificationClubCloseIdentifier"), object: nil)
//            NotificationCenter.default.post(name: Notification.Name("NotificationBellCloseIdentifier"), object: nil)
         NotificationCenter.default.post(name: Notification.Name("NotificationMenuInnerCloseIdentifier"), object: nil)
        }
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationCloseSubMenuIdentifier"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedCloseSubMenuNotification(notification:)), name: Notification.Name("NotificationCloseSubMenuIdentifier"), object: nil)
        
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationShowSubMenuIdentifier"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedShowSubMenuNotification(notification:)), name: Notification.Name("NotificationShowSubMenuIdentifier"), object: nil)
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationCloseMainSubMenuIdentifier"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedCloseMainSubMenuNotification(notification:)), name: Notification.Name("NotificationCloseMainSubMenuIdentifier"), object: nil)
        
        self.imgViewSecondTutorial?.transform = CGAffineTransform.identity.scaledBy(x: 0.6, y: 0.6)
        
        if countTutorial == 1{
            viewTutorialText?.isHidden = false
            if L102Language.isRTL{
                lblTutorialFirstText?.text = "نقدم لك يا كابتن صفحة ( أنا )"
            }else if L102Language.isSpanish{
                let s2: String = "Me"
                lblTutorialFirstText?.text = "Le presentamos, Capitán, la página " + "\"\(s2)\""
            }
            lblTutorialSecondText?.text = "Click on the icon and discover everything about you as a player".localized
            viewMain?.isHidden = true
            viewSecondMain?.isHidden = true
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationIdentifier"), object: nil)
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationIdentifier1"), object: nil)
        

            NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedNotification(notification:)), name: Notification.Name("NotificationIdentifier"), object: nil)
            
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedNotification1(notification:)), name: Notification.Name("NotificationIdentifier1"), object: nil)
            

            viewAnimatedOptions?.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            lblProfileTxtt?.text = "ProfileMenu".localized
            if L102Language.isRTL {
                lblActivitiesTxtt?.text = "MessagesMenu".localized
                lblMessagesTxtt?.text =  "ActivitesMenu".localized
            }else{
                lblActivitiesTxtt?.text = "ActivitesMenu".localized
                lblMessagesTxtt?.text = "MessagesMenu".localized
            }
            lblSettingTxtt?.text = "SettingsMenu".localized
            
            DispatchQueue.main.asyncAfter(deadline: .now()){ [self] in
                viewAnimatedOptions?.isHidden = false
                imgViewCircle?.isHidden = false
                if let img = imgViewCircle{
                    rotateAnimation(imageView: img, duration: 0.5)
                }
                // viewBggg.backgroundColor = UIColor.black.withAlphaComponent(0.7)
               // imgViewBggg.image = UIImage(named: "BG1")//"home_menu_bg")
              //  imgViewBggg.alpha = 0.95
                
                viewAnimatedOptions?.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
                
                UIView.animate(withDuration: 1, delay: 0,
                               usingSpringWithDamping: 0.25,
                               initialSpringVelocity: 4,
                               options: .curveEaseOut,
                               animations: {
                    self.viewAnimatedOptionBottomConstraint?.constant = 66
                    self.viewAnimatedOptions?.transform = .identity
                })
                
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1){ [self] in
                //rotateBackAnimation(imageView: imgViewCircle, duration: 0.5)
                if let img = imgViewCircle{
                    rotateAnimation(imageView: img, duration: 0.5)
                }
            }
        }else if countTutorial == 2{
            if let img = imgViewCircle{
                rotateAnimation(imageView: img, duration: 0.5)
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1){ [self] in
                if let img = imgViewCircle{
                    rotateAnimation(imageView: img, duration: 0.5)
                }
            }
            viewTutorialTxtBottomConstraint?.constant = 140
            viewMain?.isHidden = false
            viewSecondMain?.isHidden = false
            lblTutorialFirstText?.text = "With a single tap".localized
            lblTutorialSecondText?.text = "You'll access your profile, activities, messages, and settings".localized
            tutorialRoundImageSecondAnimation()
        }else if countTutorial == 3{
            viewTutorialTxtBottomConstraint?.constant = 70
            lblTutorialFirstText?.text = "Don't miss the new updates".localized
            lblTutorialSecondText?.text = "The red Grintafy icon means a call from Grintafy for you, and you must respond".localized
            viewMain?.isHidden = true
            viewSecondMain?.isHidden = true
        }else{
            viewTutorialText?.isHidden = true
            viewSecondMain?.isHidden = true
            viewMain?.isHidden = false
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedNotification(notification:)), name: Notification.Name("NotificationIdentifier"), object: nil)
            
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedNotification1(notification:)), name: Notification.Name("NotificationIdentifier1"), object: nil)
            
            
            viewAnimatedOptions?.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            lblProfileTxtt?.text = "ProfileMenu".localized
            if L102Language.isRTL {
                lblActivitiesTxtt?.text = "MessagesMenu".localized
                lblMessagesTxtt?.text =  "ActivitesMenu".localized
            }else{
                lblActivitiesTxtt?.text = "ActivitesMenu".localized
                lblMessagesTxtt?.text = "MessagesMenu".localized
            }
            lblSettingTxtt?.text = "SettingsMenu".localized
            
            DispatchQueue.main.asyncAfter(deadline: .now()){ [self] in
                viewAnimatedOptions?.isHidden = false
                imgViewCircle?.isHidden = false
                if let img = imgViewCircle{
                    rotateAnimation(imageView: img, duration: 0.5)
                }
                // viewBggg.backgroundColor = UIColor.black.withAlphaComponent(0.7)
               // imgViewBggg.image = UIImage(named: "BG1")//UIImage(named: "home_menu_bg")
             //   imgViewBggg.alpha = 1//0.95
                
                viewAnimatedOptions?.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
                
                UIView.animate(withDuration: 0.2, delay: 0,
                               usingSpringWithDamping: 0.25,
                               initialSpringVelocity: 4,
                               options: .curveEaseOut,
                               animations: { [self] in
                    self.viewAnimatedOptionBottomConstraint?.constant = 66
                    self.viewAnimatedOptions?.transform = .identity
                    if let img = imgViewCircle{
                        rotateAnimation(imageView: img, duration: 0.5)
                    }

                })
                
            }
            
           /* DispatchQueue.main.asyncAfter(deadline: .now() + 1){ [self] in
               // rotateBackAnimation(imageView: imgViewCircle, duration: 0.5)
                rotateAnimation(imageView: imgViewCircle, duration: 0.5)
            }*/
        }
        
        if selectedProfileScreen == true{
            selectedProfileScreen = false
            viewContainerProfileChildAdd?.isHidden = false
            viewContainerProfileChildAdd?.alpha = 0.1
            viewContainerProfileChildAdd?.isUserInteractionEnabled = true
            viewContainerMessageChildAdd?.isHidden = true
            viewContainerSettingChildAdd?.isHidden = true
            viewContainerActivitiesChildAdd?.isHidden = true
            selectedOption = "profile click"
            
            if fistTimeProfileSubMenu == true{
                fistTimeProfileSubMenu = false
                
                if UserSingleton.isClubAccount == false{
                    childProfileVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
                    
                    childProfileVC.btnBack?.isHidden = true
                    childProfileVC.isMyprofile = true
                    childProfileVC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                    childProfileVC.isFromTryout = false
                    childProfileVC.isFromHome = true
                    childProfileVC.comeFromTab = true
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        childProfileVC.scrollToAchievemnt = true
                        childProfileVC.scrollToAcheivement()
                        
                    }
                    
                    
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        //                        VC.scrollToAchievemnt = true
                        //                        VC.scrollToAcheivement()
                        //
                        //                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
                        
                        childProfileVC.isMyprofile = true
                        childProfileVC.isFirstTime = true
                      //  childProfileVC.updateProfile()
                        
                    }else{
                        
                        childProfileVC.isMyprofile = true
                        childProfileVC.isFirstTime = true
                       // childProfileVC.updateProfile()
                        
                    }
                    
                    // Add the child view controller to the parent
                    self.addChild(childProfileVC)
                    viewContainerProfileChildAdd?.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerProfileChildAdd{
                        childProfileVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childProfileVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childProfileVC.view)
                        // Notify the child view controller
                        childProfileVC.didMove(toParent: self)
                        
                    }
                }else{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                        childClubeddVC1 = StoryboardScene.ClubV2.clubProfileVc.instantiate()
                        
                        childClubeddVC1.clubId = UserSingleton.shared.loggedInUser?.data?._id
                        childClubeddVC1.comeFrom = .tabProfile
                        
                        // Add the child view controller to the parent
                        self.addChild(childClubeddVC1)
                        viewContainerProfileChildAdd?.isHidden = false
                        // Set the frame of the child view controller's view to match the bounds of the container view
                        if let containere = viewContainerProfileChildAdd{
                            childClubeddVC1.view.frame = containere.frame
                            containere.backgroundColor = .clear
                            childClubeddVC1.view.backgroundColor = .clear
                            // Add the child's view to the container view
                            containere.addSubview(childClubeddVC1.view)
                            // Notify the child view controller
                            childClubeddVC1.didMove(toParent: self)
                        }
                    }
                   
                }
            }else{
                viewContainerProfileChildAdd?.isHidden = false
            }
        }else{
            viewContainerProfileChildAdd?.isHidden = false
            viewContainerProfileChildAdd?.alpha = 0.1
            viewContainerProfileChildAdd?.isUserInteractionEnabled = true
            viewContainerMessageChildAdd?.isHidden = true
            viewContainerSettingChildAdd?.isHidden = true
            viewContainerActivitiesChildAdd?.isHidden = true
            selectedOption = "profile click"

        }
        
    }
    
    func meDotPlayApi(){
        APIManager.shared.request(with: HomeEndPoint.meDot, completion: { [weak self] (response) in
            self?.handleMeDotPlayCountResponse(response: response)
            }, loader: false)
    }
    
    func handleMeDotPlayCountResponse(response: Response) {
        switch response {
        case .success(let data):
//            guard let unreadCountData = data as? ChatCountData else { return }
//            UserSingleton.shared.unreadChatCount = unreadCountData.count
            guard let unreadCountData = data as? DotStatus else { return }
          //  UserSingleton.shared.isShowChatDot = unreadCountData.dot
          // NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: unreadCountData.dot)
            if unreadCountData.dot == true{
                if L102Language.isRTL {
                    imgViewRedDotArb?.isHidden = false
                }else{
                    imgViewRedDotEng?.isHidden = false
                }
              //  NotificationCenter.default.post(name: Notification.Name("NotificationRedDot"), object: nil)
            }else{
                if L102Language.isRTL {
                    imgViewRedDotArb?.isHidden = true
                }else{
                    imgViewRedDotEng?.isHidden = true
                }
               // NotificationCenter.default.post(name: Notification.Name("NotificationBlackDot"), object: nil)
            }
            
        case .failure(let errorMsg, _):
            if errorMsg != "cancelled" { //not if cancelled
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            }
        }
    }
    
    func enableMainView(){
        meDotPlayApi()
        viewSecondMain?.isHidden = true
        viewMain?.isHidden = false
        viewTutorialText?.isHidden = true
        if L102Language.isRTL {
            lblActivitiesTxtt?.text = "MessagesMenu".localized
            lblMessagesTxtt?.text =  "ActivitesMenu".localized
        }else{
            lblActivitiesTxtt?.text = "ActivitesMenu".localized
            lblMessagesTxtt?.text = "MessagesMenu".localized
        }
        let selectedMenuuOption = UserDefaults.standard.value(forKey: "SelectedMenuuOption") as? String
        if selectedMenuuOption == "Activity click"{
            if UserSingleton.isClubAccount == false{
             /*   childProfileVC.removeFromParent()
                childProfileVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
                childProfileVC.loaderHideee = true
                childProfileVC.btnBack?.isHidden = true
                childProfileVC.isMyprofile = true
                childProfileVC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                childProfileVC.isFromTryout = false
                childProfileVC.isFromHome = true
                childProfileVC.comeFromTab = true
                if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                    
                    childProfileVC.scrollToAchievemnt = true
                    childProfileVC.scrollToAcheivement()
                    
                }
                
                
                if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                    
                    //                        VC.scrollToAchievemnt = true
                    //                        VC.scrollToAcheivement()
                    //
                    //                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
                    
                    childProfileVC.isMyprofile = true
                    childProfileVC.isFirstTime = true
                    childProfileVC.updateProfile()
                    
                }else{
                    
                    childProfileVC.isMyprofile = true
                    childProfileVC.isFirstTime = true
                    childProfileVC.updateProfile()
                    
                }
                
                self.addChild(childProfileVC)
                viewContainerProfileChildAdd?.isHidden = false
                // Set the frame of the child view controller's view to match the bounds of the container view
                if let containere = viewContainerProfileChildAdd{
                    childProfileVC.view.frame = containere.bounds
                    containere.backgroundColor = .clear
                    childProfileVC.view.backgroundColor = .clear
                    // Add the child's view to the container view
                    containere.addSubview(childProfileVC.view)
                    // Notify the child view controller
                    childProfileVC.didMove(toParent: self)
                    
                }*/
            }else{
                
                
            }
            viewContainerActivitiesChildAdd?.alpha = 0.1
            viewContainerActivitiesChildAdd?.isUserInteractionEnabled = false
            viewContainerMessageChildAdd?.isHidden = true
            viewContainerSettingChildAdd?.isHidden = true
            viewContainerProfileChildAdd?.isHidden = true
        }else if selectedMenuuOption == "Messages click"{
            if UserSingleton.isClubAccount == false{
              /*  childProfileVC.removeFromParent()
                childProfileVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
                childProfileVC.loaderHideee = true
                childProfileVC.btnBack?.isHidden = true
                childProfileVC.isMyprofile = true
                childProfileVC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                childProfileVC.isFromTryout = false
                childProfileVC.isFromHome = true
                childProfileVC.comeFromTab = true
                if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                    
                    childProfileVC.scrollToAchievemnt = true
                    childProfileVC.scrollToAcheivement()
                    
                }
                
                
                if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                    
                    //                        VC.scrollToAchievemnt = true
                    //                        VC.scrollToAcheivement()
                    //
                    //                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
                    
                    childProfileVC.isMyprofile = true
                    childProfileVC.isFirstTime = true
                    childProfileVC.updateProfile()
                    
                }else{
                    
                    childProfileVC.isMyprofile = true
                    childProfileVC.isFirstTime = true
                    childProfileVC.updateProfile()
                    
                }
                
                self.addChild(childProfileVC)
                viewContainerProfileChildAdd?.isHidden = false
                // Set the frame of the child view controller's view to match the bounds of the container view
                if let containere = viewContainerProfileChildAdd{
                    childProfileVC.view.frame = containere.bounds
                    containere.backgroundColor = .clear
                    childProfileVC.view.backgroundColor = .clear
                    // Add the child's view to the container view
                    containere.addSubview(childProfileVC.view)
                    // Notify the child view controller
                    childProfileVC.didMove(toParent: self)
                    
                }*/
            }else{
                
                
                
            }
            viewContainerMessageChildAdd?.alpha = 0.1
            viewContainerMessageChildAdd?.isUserInteractionEnabled = false
            viewContainerActivitiesChildAdd?.isHidden = true
            viewContainerSettingChildAdd?.isHidden = true
            viewContainerProfileChildAdd?.isHidden = true
        }else if selectedMenuuOption == "Settings click"{
            if UserSingleton.isClubAccount == false{
              /*  childProfileVC.removeFromParent()
                childProfileVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
                childProfileVC.loaderHideee = true
                childProfileVC.btnBack?.isHidden = true
                childProfileVC.isMyprofile = true
                childProfileVC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                childProfileVC.isFromTryout = false
                childProfileVC.isFromHome = true
                childProfileVC.comeFromTab = true
                if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                    
                    childProfileVC.scrollToAchievemnt = true
                    childProfileVC.scrollToAcheivement()
                    
                }
                
                
                if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                    
                    //                        VC.scrollToAchievemnt = true
                    //                        VC.scrollToAcheivement()
                    //
                    //                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
                    
                    childProfileVC.isMyprofile = true
                    childProfileVC.isFirstTime = true
                    childProfileVC.updateProfile()
                    
                }else{
                    
                    childProfileVC.isMyprofile = true
                    childProfileVC.isFirstTime = true
                    childProfileVC.updateProfile()
                    
                }
                
                self.addChild(childProfileVC)
                viewContainerProfileChildAdd?.isHidden = false
                // Set the frame of the child view controller's view to match the bounds of the container view
                if let containere = viewContainerProfileChildAdd{
                    childProfileVC.view.frame = containere.bounds
                    containere.backgroundColor = .clear
                    childProfileVC.view.backgroundColor = .clear
                    // Add the child's view to the container view
                    containere.addSubview(childProfileVC.view)
                    // Notify the child view controller
                    childProfileVC.didMove(toParent: self)
                    
                }*/
            }else{
                
                
            }
            viewContainerSettingChildAdd?.alpha = 0.1
            viewContainerSettingChildAdd?.isUserInteractionEnabled = false
            viewContainerActivitiesChildAdd?.isHidden = true
            viewContainerMessageChildAdd?.isHidden = true
            viewContainerProfileChildAdd?.isHidden = true
        }else{
            
            if UserSingleton.isClubAccount == false{
                
                if selectedProfileScreen == true{
                    selectedProfileScreen = false
                    viewContainerProfileChildAdd?.isHidden = false
                    viewContainerProfileChildAdd?.alpha = 0.1
                    viewContainerProfileChildAdd?.isUserInteractionEnabled = true
                    viewContainerMessageChildAdd?.isHidden = true
                    viewContainerSettingChildAdd?.isHidden = true
                    viewContainerActivitiesChildAdd?.isHidden = true
                    selectedOption = "profile click"
                   /* childProfileVC.removeFromParent()
                    childProfileVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
                    childProfileVC.loaderHideee = false
                    childProfileVC.btnBack?.isHidden = true
                    childProfileVC.isMyprofile = true
                    childProfileVC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                    childProfileVC.isFromTryout = false
                    childProfileVC.isFromHome = true
                    childProfileVC.comeFromTab = true
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        childProfileVC.scrollToAchievemnt = true
                        childProfileVC.scrollToAcheivement()
                        
                    }
                    
                    
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        //                        VC.scrollToAchievemnt = true
                        //                        VC.scrollToAcheivement()
                        //
                        //                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
                        
                        childProfileVC.isMyprofile = true
                        childProfileVC.isFirstTime = true
                        childProfileVC.updateProfile()
                        
                    }else{
                        
                        childProfileVC.isMyprofile = true
                        childProfileVC.isFirstTime = true
                        childProfileVC.updateProfile()
                        
                    }
                    
                    self.addChild(childProfileVC)
                    viewContainerProfileChildAdd?.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerProfileChildAdd{
                        childProfileVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childProfileVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childProfileVC.view)
                        // Notify the child view controller
                        childProfileVC.didMove(toParent: self)
                        
                    }*/
                    
                }
            }else{
                
                viewContainerProfileChildAdd?.isHidden = false
                viewContainerProfileChildAdd?.alpha = 0.1
                viewContainerProfileChildAdd?.isUserInteractionEnabled = true
                viewContainerMessageChildAdd?.isHidden = true
                viewContainerSettingChildAdd?.isHidden = true
                viewContainerActivitiesChildAdd?.isHidden = true
                selectedOption = "profile click"
                
                
             //   childClubeddVC.removeFromParent()
              /*  DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
                    childClubeddVC1.removeFromParent()
                    childClubeddVC1 = StoryboardScene.ClubV2.clubProfileVc.instantiate()

                   // let childClubeddVC = StoryboardScene.ClubV2.clubProfileVc.instantiate()
                    
                    childClubeddVC1.clubId = UserSingleton.shared.loggedInUser?.data?._id
                    childClubeddVC1.comeFrom = .tabProfile
                    
                    // Add the child view controller to the parent
                    self.addChild(childClubeddVC1)
                    viewContainerProfileChildAdd?.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerProfileChildAdd{
                        childClubeddVC1.view.frame = containere.frame
                        containere.backgroundColor = .clear
                        childClubeddVC1.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childClubeddVC1.view)
                        // Notify the child view controller
                        childClubeddVC1.didMove(toParent: self)
                        
                    }
                }*/
                
            }
             /*    if fistTimeProfileSubMenu == true{
                fistTimeProfileSubMenu = false
                
                if isProfileEnabled{
                    let childVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
                    
                    childVC.btnBack?.isHidden = true
                    childVC.isMyprofile = true
                    childVC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                    childVC.isFromTryout = false
                    childVC.isFromHome = true
                    childVC.comeFromTab = true
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        childVC.scrollToAchievemnt = true
                        childVC.scrollToAcheivement()
                        
                    }
                    
                    
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        //                        VC.scrollToAchievemnt = true
                        //                        VC.scrollToAcheivement()
                        //
                        //                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
                        
                        childVC.isMyprofile = true
                        childVC.isFirstTime = true
                        childVC.updateProfile()
                        
                    }else{
                        
                        childVC.isMyprofile = true
                        childVC.isFirstTime = true
                        childVC.updateProfile()
                        
                    }
                    
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerProfileChildAdd?.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerProfileChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                        
                    }
                }else{
                    let childVC = StoryboardScene.ClubV2.clubProfileVc.instantiate()
                    
                    childVC.clubId = UserSingleton.shared.loggedInUser?.data?._id
                    childVC.comeFrom = .tabProfile
                    
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerProfileChildAdd?.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerProfileChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                    }
                }
                 }else{
                     viewContainerProfileChildAdd?.isHidden = false
                 }*/
        }
    }
    
    func tutorialRoundImageSecondAnimation(){
        imgViewSecondTutorial?.isHidden = false
        UIView.animate(withDuration: 0, delay: 0, options: [.allowUserInteraction,UIView.AnimationOptions.curveEaseIn], animations: {

               // HERE
            self.imgViewSecondTutorial?.transform = CGAffineTransform.identity.scaledBy(x: 0.6, y: 0.6) // Scale your image 1.14

         }) { (finished) in
             UIView.animate(withDuration: 0.2, animations: {
               
              self.imgViewSecondTutorial?.transform = CGAffineTransform.identity // undo in 1 seconds
                
           })
        }
        
    }
    
    @objc func methodOfReceivedNotification(notification: Notification) {
        viewAnimatedOptions?.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        
        DispatchQueue.main.asyncAfter(deadline: .now()){ [self] in
            viewAnimatedOptions?.isHidden = false
            imgViewCircle?.isHidden = false
            rotateAnimation(imageView: imgViewCircle, duration: 0.5)
            
            
            viewAnimatedOptions?.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            
            UIView.animate(withDuration: 0.2, delay: 0,
                           usingSpringWithDamping: 0.25,
                           initialSpringVelocity: 4,
                           options: .curveEaseOut,
                           animations: {
                self.viewAnimatedOptionBottomConstraint?.constant = 66
                self.viewAnimatedOptions?.transform = .identity
            })
            
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1){ [self] in
          //  rotateBackAnimation(imageView: imgViewCircle, duration: 0.5)
           // rotateAnimation(imageView: imgViewCircle, duration: 0.5)
        }
    }
    
    @objc func methodOfReceivedNotification1(notification: Notification) {
        viewAnimatedOptions?.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        UIView.animate(withDuration: 1.5, delay: 0,
                       usingSpringWithDamping: 0.25,
                       initialSpringVelocity: 4,
                       options: .curveEaseOut,
                       animations: {
            self.viewAnimatedOptionBottomConstraint?.constant = -60
            self.viewAnimatedOptions?.transform = .identity
            self.viewAnimatedOptions?.isHidden = true
            self.imgViewCircle?.isHidden = true
            self.viewAnimatedOptions?.layer.removeAllAnimations()
        })
    }
    
    @objc func methodOfReceivedShowSubMenuNotification(notification: Notification) {
       // DispatchQueue.main.async { [self] in
            viewMain?.isHidden = true
            viewSecondMain?.isHidden = true
            if selectedOption == "profile click"{
                viewContainerProfileChildAdd?.isHidden = false
                viewContainerProfileChildAdd?.alpha = 1
                viewContainerProfileChildAdd?.isUserInteractionEnabled = true
                viewContainerMessageChildAdd?.isHidden = true
                viewContainerSettingChildAdd?.isHidden = true
                viewContainerActivitiesChildAdd?.isHidden = true
                selectedOption = "profile click"
            }else if selectedOption == "Activity click"{
                viewContainerActivitiesChildAdd?.alpha = 1
                viewContainerActivitiesChildAdd?.isUserInteractionEnabled = true
                viewContainerMessageChildAdd?.isHidden = true
                viewContainerSettingChildAdd?.isHidden = true
                viewContainerProfileChildAdd?.isHidden = true
            }
            else if selectedOption == "Messages click"{
                viewContainerMessageChildAdd?.alpha = 1
                viewContainerMessageChildAdd?.isUserInteractionEnabled = true
                viewContainerActivitiesChildAdd?.isHidden = true
                viewContainerSettingChildAdd?.isHidden = true
                viewContainerProfileChildAdd?.isHidden = true
            }else{
                viewContainerSettingChildAdd?.alpha = 1
                viewContainerSettingChildAdd?.isUserInteractionEnabled = true
                viewContainerActivitiesChildAdd?.isHidden = true
                viewContainerMessageChildAdd?.isHidden = true
                viewContainerProfileChildAdd?.isHidden = true
            }
      //  }
        
        
    }
    
    @objc func methodOfReceivedCloseMainSubMenuNotification(notification: Notification) {
        viewContainerProfileChildAdd?.isHidden = true
        viewContainerMessageChildAdd?.isHidden = true
        viewContainerSettingChildAdd?.isHidden = true
        viewContainerActivitiesChildAdd?.isHidden = true
    }
    
    @objc func methodOfReceivedCloseSubMenuNotification(notification: Notification) {
        viewMain.isHidden = false
        if selectedOption == "profile click"{
            viewContainerProfileChildAdd?.alpha = 0.1
            viewContainerProfileChildAdd?.isUserInteractionEnabled = false
            viewContainerMessageChildAdd?.isHidden = true
            viewContainerSettingChildAdd?.isHidden = true
            viewContainerActivitiesChildAdd?.isHidden = true
        }else if selectedOption == "Activity click"{
            viewContainerActivitiesChildAdd?.alpha = 0.1
            viewContainerActivitiesChildAdd?.isUserInteractionEnabled = false
            viewContainerMessageChildAdd?.isHidden = true
            viewContainerSettingChildAdd?.isHidden = true
            viewContainerProfileChildAdd?.isHidden = true
        }
        else if selectedOption == "Messages click"{
            viewContainerMessageChildAdd?.alpha = 0.1
            viewContainerMessageChildAdd?.isUserInteractionEnabled = false
            viewContainerActivitiesChildAdd?.isHidden = true
            viewContainerSettingChildAdd?.isHidden = true
            viewContainerProfileChildAdd?.isHidden = true
        }else{
            viewContainerSettingChildAdd?.alpha = 0.1
            viewContainerSettingChildAdd?.isUserInteractionEnabled = false
            viewContainerActivitiesChildAdd?.isHidden = true
            viewContainerMessageChildAdd?.isHidden = true
            viewContainerProfileChildAdd?.isHidden = true
        }
    }
    
    func rotateAnimation(imageView:UIImageView,duration: CFTimeInterval = 2.0) {
            let rotateAnimation = CABasicAnimation(keyPath: "transform.rotation")
            rotateAnimation.fromValue = 0.0
            rotateAnimation.toValue = CGFloat(.pi * 0.5)
            rotateAnimation.duration = duration
            rotateAnimation.repeatCount = .nan

            imageView.layer.add(rotateAnimation, forKey: nil)
        }
    
    func rotateBackAnimation(imageView:UIImageView,duration: CFTimeInterval = 2.0) {
            let rotateAnimation = CABasicAnimation(keyPath: "transform.rotation")
            rotateAnimation.fromValue = 0.0
        rotateAnimation.toValue = -CGFloat(.pi * 0.5)
            rotateAnimation.duration = duration
            rotateAnimation.repeatCount = .nan

            imageView.layer.add(rotateAnimation, forKey: nil)
        }
    
    
    func startSpinning()  {
        UIView.animate(withDuration: 0.3, delay: 0, options: .repeat, animations: { () -> Void in
            self.imgViewCircle?.transform = self.imgViewCircle.transform.rotated(by: .pi / 6)
        })
    }
    
    func stopSpinning(){
        self.imgViewCircle?.layer.removeAllAnimations()
    }
    
    override func viewWillAppear(_ animated: Bool) {
//        self.tabBarController?.tabBar.isHidden = false
//        self.tabBarController?.hidesBottomBarWhenPushed = false
    }

    @IBAction func closeClicked(_ sender: UIButton) {
        
//        viewAnimatedOptions.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
//        
//        UIView.animate(withDuration: 1, delay: 0,
//                       usingSpringWithDamping: 0.25,
//                       initialSpringVelocity: 4,
//                       options: .curveEaseOut,
//                       animations: {
//            self.viewAnimatedOptionBottomConstraint.constant = -60
//            self.viewAnimatedOptions.transform = .identity
//            self.viewAnimatedOptions.isHidden = true
//            self.imgViewCircle.isHidden = true
//        })
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
//            self.clouserClose?()
//        }
      
    }
    
    
    @IBAction func allClicked(_ sender: UIButton) {
        
        UserDefaults.standard.setValue(true, forKey: "SelectedSubMenu")
        UserDefaults.standard.synchronize()
        viewMain.isHidden = true
        
        let menuButtonSelected = UserDefaults.standard.value(forKey: "MenuButtonSelected") as? Bool
        if menuButtonSelected == true{
       /*     NotificationCenter.default.post(name: Notification.Name("NotificationFeedCloseIdentifier"), object: nil)
            NotificationCenter.default.post(name: Notification.Name("NotificationMenuCloseIdentifier"), object: nil)
            NotificationCenter.default.post(name: Notification.Name("NotificationClubCloseIdentifier"), object: nil)
            NotificationCenter.default.post(name: Notification.Name("NotificationBellCloseIdentifier"), object: nil)*/
        }
        
        switch sender.tag {
        case 0:
            print("profile click")
          //  let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
           // vc.otherUserId = userId
            UserDefaults.standard.setValue("profile click", forKey: "SelectedMenuuOption")
            UserDefaults.standard.synchronize()
            viewContainerProfileChildAdd.isHidden = false
            viewContainerProfileChildAdd.alpha = 1
            viewContainerProfileChildAdd.isUserInteractionEnabled = true
            viewContainerMessageChildAdd.isHidden = true
            viewContainerSettingChildAdd.isHidden = true
            viewContainerActivitiesChildAdd.isHidden = true
            selectedOption = "profile click"
            
            if fistTimeProfileSubMenu == true{
                fistTimeProfileSubMenu = false
                
                if UserSingleton.isClubAccount == false{
                    let childVC = StoryboardScene.SideMenu.profileNewViewController.instantiate()
                    
                    childVC.btnBack?.isHidden = true
                    childVC.isMyprofile = true
                    childVC.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
                    childVC.isFromTryout = false
                    childVC.isFromHome = true
                    childVC.comeFromTab = true
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        childVC.scrollToAchievemnt = true
                        childVC.scrollToAcheivement()
                        
                    }
                    
                    
                    if (UserSingleton.isClubAccount == false && UserSingleton.shared.isShowAchievements){
                        
                        //                        VC.scrollToAchievemnt = true
                        //                        VC.scrollToAcheivement()
                        //
                        //                        VC.profileAchievementsViewController.getAchievements(playerId: ^UserSingleton.shared.loggedInUser?.data?._id,isFromTabBar: true)
                        
                        childVC.isMyprofile = true
                        childVC.isFirstTime = true
                        childVC.updateProfile()
                        
                    }else{
                        
                        childVC.isMyprofile = true
                        childVC.isFirstTime = true
                        childVC.updateProfile()
                        
                    }
                    
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerProfileChildAdd.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerProfileChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                        
                    }
                }else{
                    let childVC = StoryboardScene.ClubV2.clubProfileVc.instantiate()
                    
                    childVC.clubId = UserSingleton.shared.loggedInUser?.data?._id
                    childVC.comeFrom = .tabProfile
                    
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerProfileChildAdd.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerProfileChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                        
                    }
                }
            }else{
                viewContainerProfileChildAdd.isHidden = false
            }
            
            
          //  self.pushVC(vc)
        case 1:
            print("Activity click")
          //  let vc = StoryboardScene.Play.newGameFixturePlaydetailViewController.instantiate()
            
            if L102Language.isRTL {
                selectedOption = "Messages click"
                UserDefaults.standard.setValue("Messages click", forKey: "SelectedMenuuOption")
                UserDefaults.standard.synchronize()
                viewContainerMessageChildAdd.isHidden = false
                viewContainerMessageChildAdd.alpha = 1
                viewContainerMessageChildAdd.isUserInteractionEnabled = true
                viewContainerActivitiesChildAdd.isHidden = true
                viewContainerSettingChildAdd.isHidden = true
                viewContainerProfileChildAdd.isHidden = true
                if fistTimeMessageSubMenu == true{
                    fistTimeMessageSubMenu = false
                    let childVC = StoryboardScene.Chat.chatLogsNewViewController.instantiate()
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerMessageChildAdd.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerMessageChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                        
                    }
                }else{
                    viewContainerMessageChildAdd.isHidden = false
                }
            }else{
                
                
                
                UserDefaults.standard.setValue("Activity click", forKey: "SelectedMenuuOption")
                UserDefaults.standard.synchronize()
                selectedOption = "Activity click"
                viewContainerActivitiesChildAdd.isHidden = false
                viewContainerActivitiesChildAdd.alpha = 1
                viewContainerActivitiesChildAdd.isUserInteractionEnabled = true
                viewContainerMessageChildAdd.isHidden = true
                viewContainerSettingChildAdd.isHidden = true
                viewContainerProfileChildAdd.isHidden = true
                if fistTimeActivitySubMenu == true{
                    fistTimeActivitySubMenu = false
                    let childVC = StoryboardScene.Play.newGameFixturePlaydetailViewController.instantiate()
                    
                    
                    childVC.imgViewRectangle?.isHidden = false
                    childVC.tableViewGameDetail?.backgroundColor = UIColor.clear
                    // vc.getFixturePlayApi()
                    childVC.checkGame = {  value in
                        ez.runThisAfterDelay(seconds: 0.1, after: { [self] in
                            if UserSingleton.isClubAccount == false{
                                if value == 0 {
                                    UserDefaults.standard.removeObject(forKey:  "checkIndexx")
                                    UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
                                    UserDefaults.standard.synchronize()
                                 //   self.tabBarController?.selectedIndex = 1
                                    UserDefaults.standard.set(1, forKey: "SelectedTabBarIndexx")
                                    UserDefaults.standard.synchronize()
                                    UserDefaults.standard.setValue("profile click", forKey: "SelectedMenuuOption")
                                    UserDefaults.standard.synchronize()
                                    viewContainerMessageChildAdd.isHidden = true
                                    viewContainerSettingChildAdd.isHidden = true
                                    viewContainerProfileChildAdd.isHidden = true
                                    viewContainerActivitiesChildAdd.isHidden = true
                                    //   NotificationCenter.default.post(name: Notification.Name("NotificationFeedCloseIdentifier"), object: nil)
                                    NotificationCenter.default.post(name: Notification.Name("NotificationMenuCloseIdentifier"), object: nil)
                                    //  NotificationCenter.default.post(name: Notification.Name("NotificationClubCloseIdentifier"), object: nil)
                                    // NotificationCenter.default.post(name: Notification.Name("NotificationBellCloseIdentifier"), object: nil)
                                    
                                    // self.popVC()
                                }else{
                                    if !(^UserSingleton.shared.menuModal?.dataEnter){
                                        
                                        // Add your desired action here
                                        let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
                                        vc.block = { [weak self] in
                                            let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                                            ez.topMostVC?.pushVC(vc)
                                        }
                                        ez.topMostVC?.pushVC(vc)
                                        
                                    }else{
                                        let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                                        ez.topMostVC?.pushVC(vc)
                                    }
                                }
                            }else{
                                let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                                vc.isFromTryout = true
                                self.pushVC(vc)
                            }
                        })
                    }
                    
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerActivitiesChildAdd.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerActivitiesChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                        
                    }
                }else{
                    viewContainerActivitiesChildAdd.isHidden = false
                }
            }
            
           // self.pushVC(vc)
        case 2:
            print("Messages click")
            
            if L102Language.isRTL {
                
                UserDefaults.standard.setValue("Activity click", forKey: "SelectedMenuuOption")
                UserDefaults.standard.synchronize()
                selectedOption = "Activity click"
                viewContainerActivitiesChildAdd.isHidden = false
                viewContainerActivitiesChildAdd.alpha = 1
                viewContainerActivitiesChildAdd.isUserInteractionEnabled = true
                viewContainerMessageChildAdd.isHidden = true
                viewContainerSettingChildAdd.isHidden = true
                viewContainerProfileChildAdd.isHidden = true
                if fistTimeActivitySubMenu == true{
                    fistTimeActivitySubMenu = false
                    let childVC = StoryboardScene.Play.newGameFixturePlaydetailViewController.instantiate()
                    
                    
                    childVC.imgViewRectangle?.isHidden = false
                    childVC.tableViewGameDetail?.backgroundColor = UIColor.clear
                    // vc.getFixturePlayApi()
                    childVC.checkGame = {  value in
                        ez.runThisAfterDelay(seconds: 0.1, after: { [self] in
                            if UserSingleton.isClubAccount == false{
                                if value == 0 {
                                    UserDefaults.standard.removeObject(forKey:  "checkIndexx")
                                    UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
                                    UserDefaults.standard.synchronize()
                                 //   self.tabBarController?.selectedIndex = 1
                                    UserDefaults.standard.set(1, forKey: "SelectedTabBarIndexx")
                                    UserDefaults.standard.synchronize()
                                    UserDefaults.standard.setValue("profile click", forKey: "SelectedMenuuOption")
                                    UserDefaults.standard.synchronize()
                                    viewContainerMessageChildAdd.isHidden = true
                                    viewContainerSettingChildAdd.isHidden = true
                                    viewContainerProfileChildAdd.isHidden = true
                                    viewContainerActivitiesChildAdd.isHidden = true
                                    //   NotificationCenter.default.post(name: Notification.Name("NotificationFeedCloseIdentifier"), object: nil)
                                    NotificationCenter.default.post(name: Notification.Name("NotificationMenuCloseIdentifier"), object: nil)
                                    //  NotificationCenter.default.post(name: Notification.Name("NotificationClubCloseIdentifier"), object: nil)
                                    // NotificationCenter.default.post(name: Notification.Name("NotificationBellCloseIdentifier"), object: nil)
                                    
                                    // self.popVC()
                                }else{
                                    if !(^UserSingleton.shared.menuModal?.dataEnter){
                                        
                                        // Add your desired action here
                                        let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
                                        vc.block = { [weak self] in
                                            let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                                            ez.topMostVC?.pushVC(vc)
                                        }
                                        ez.topMostVC?.pushVC(vc)
                                        
                                    }else{
                                        let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                                        ez.topMostVC?.pushVC(vc)
                                    }
                                }
                            }else{
                                let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                                vc.isFromTryout = true
                                self.pushVC(vc)
                            }
                        })
                    }
                    
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerActivitiesChildAdd.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerActivitiesChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                        
                    }
                }else{
                    viewContainerActivitiesChildAdd.isHidden = false
                }
            }else{
                
                selectedOption = "Messages click"
                UserDefaults.standard.setValue("Messages click", forKey: "SelectedMenuuOption")
                UserDefaults.standard.synchronize()
                viewContainerMessageChildAdd.isHidden = false
                viewContainerMessageChildAdd.alpha = 1
                viewContainerMessageChildAdd.isUserInteractionEnabled = true
                viewContainerActivitiesChildAdd.isHidden = true
                viewContainerSettingChildAdd.isHidden = true
                viewContainerProfileChildAdd.isHidden = true
                if fistTimeMessageSubMenu == true{
                    fistTimeMessageSubMenu = false
                    let childVC = StoryboardScene.Chat.chatLogsNewViewController.instantiate()
                    // Add the child view controller to the parent
                    self.addChild(childVC)
                    viewContainerMessageChildAdd.isHidden = false
                    // Set the frame of the child view controller's view to match the bounds of the container view
                    if let containere = viewContainerMessageChildAdd{
                        childVC.view.frame = containere.bounds
                        containere.backgroundColor = .clear
                        childVC.view.backgroundColor = .clear
                        // Add the child's view to the container view
                        containere.addSubview(childVC.view)
                        // Notify the child view controller
                        childVC.didMove(toParent: self)
                        
                    }
                }else{
                    viewContainerMessageChildAdd.isHidden = false
                }
            }
            //self.pushVC(vc)
        case 3:
            print("Settings click")
            UserDefaults.standard.setValue("Settings click", forKey: "SelectedMenuuOption")
            UserDefaults.standard.synchronize()
            //let vc = StoryboardScene.SideMenu.settingsViewController.instantiate()
            viewContainerSettingChildAdd.isHidden = false
            viewContainerSettingChildAdd.alpha = 1
            viewContainerSettingChildAdd.isUserInteractionEnabled = true
            viewContainerActivitiesChildAdd.isHidden = true
            viewContainerMessageChildAdd.isHidden = true
            viewContainerProfileChildAdd.isHidden = true
            selectedOption = "Settings click"
            if fistTimeSettingSubMenu == true{
                fistTimeSettingSubMenu = false
                let childVC = StoryboardScene.SideMenu.settingsViewController.instantiate()
                // Add the child view controller to the parent
                self.addChild(childVC)
                viewContainerSettingChildAdd.isHidden = false
                // Set the frame of the child view controller's view to match the bounds of the container view
                if let containere = viewContainerSettingChildAdd{
                    childVC.view.frame = containere.bounds
                    containere.backgroundColor = .clear
                    childVC.view.backgroundColor = .clear
                    // Add the child's view to the container view
                    containere.addSubview(childVC.view)
                    // Notify the child view controller
                    childVC.didMove(toParent: self)
                    
                }
            }else{
                viewContainerSettingChildAdd.isHidden = false
            }
            
           // self.pushVC(vc)
        default:
            break
        }
    }
}

extension UIImageView {

    func rotate(degrees:CGFloat){
        self.transform = CGAffineTransform(rotationAngle: degrees * CGFloat(Double.pi/180))
      }
    }


extension UIViewController {
    func add(_ parent: UIViewController) {
        parent.addChild(self)
        parent.view.addSubview(view)
        didMove(toParent: parent)
    }

    func remove() {
        guard parent != nil else { return }

        willMove(toParent: nil)
        removeFromParent()
        view.removeFromSuperview()
    }
}
