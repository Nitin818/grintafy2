//
//  PlayViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 27/02/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import SideMenu

class PlayViewController: BaseTabViewController {
    
    //MARK: - Properties
    var segmentedViewController = SJSegmentedViewController()
    let dataa = ["Fixture","Games","Tryouts","Fields","Users"]
  //  var buttonCenterTab = UIButton()
   // var imageBlinker = UIImageView()
  //  var lblMe = UILabel()
   // var viewBgg1 = UIView()
  //  var viewBggTutorial = UIView()
  //  var viewBggShadow = UIView()
  //  var imageViewBgTutorial = UIImageView()
 //   var imageViewCircleTutorial = UIImageView()
    var countBlinker = 0
    var counterTutorial = 0
    var childVCMiddle = StoryboardScene.Play.newtabMiddleViewController.instantiate()
    var firstTimeShoww = true
    var selectedIndexCheckk = true
    //MARK: - IBOUTLETS
    @IBOutlet weak var sjSegmentedView: UIView!
   // @IBOutlet weak var tableViewGame: UITableView!
    @IBOutlet weak var containerSegmentedView: UIView!
    @IBOutlet weak var viewBgg: UIView!
    @IBOutlet weak var viewContainerTabMenu: UIView!
    
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var btnBck: UIButton!
    
    //MARK: - Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
//        UserDefaults.standard.removeObject(forKey: "TutorialMenu")
//        UserDefaults.standard.synchronize()
      //  if firstTimeShoww == true{
//        if Utility.shared.guestLogin() {
//            return
//        }
     //   CreateBranchIOLinkForManually(type: "55", id: "", txt: "", alias: "buy_coins", challengeId: "")
        
   //     self.CreateBranchIOLink1(type: DeeplinkType.BRANCH_LEAGUES.rawValue , id : "69268a7928ce8d5e322f9ec3", txt: "",alias: "PremierLeague")

        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        
        if L102Language.isRTL{
            btnBck?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        lblHeaderTitle?.text = "Games".localized
        
            firstTimeShoww = false
            setTabBarIcon()
            setupUI()
            (SideMenuManager.default.rightMenuNavigationController) = nil
            (SideMenuManager.default.leftMenuNavigationController) = nil
//            self.tabBarItem.title = ""//"Play"
//            self.tabBarController?.tabBar.backgroundColor = .clear
//            self.tabBarController?.tabBar.layer.borderWidth = 0
//            self.tabBarController?.tabBar.clipsToBounds = true
//            self.tabBarController?.tabBar.shadowImage = UIImage.image(with: UIColor.clear)
            
//            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationChangeMenuIconIdentifier"), object: nil)
//            
////            NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedChangeMenuIconNotification(notification:)), name: Notification.Name("NotificationChangeMenuIconIdentifier"), object: nil)
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationAutoTutorialIdentifier"), object: nil)
            
           // NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedAutoTutorialNotification(notification:)), name: Notification.Name("NotificationAutoTutorialIdentifier"), object: nil)
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationPushGame"), object: nil)
            
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfPushGameNotification(notification:)), name: Notification.Name("NotificationPushGame"), object: nil)
            
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationPushTryOut"), object: nil)
            
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfPushTryoutNotification(notification:)), name: Notification.Name("NotificationPushTryout"), object: nil)
            
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationPushField"), object: nil)
            
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfPushFieldNotification(notification:)), name: Notification.Name("NotificationPushField"), object: nil)
            
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationPushFixture"), object: nil)
            
            NotificationCenter.default.addObserver(self, selector: #selector(methodOfPushFixtureNotification(notification:)), name: Notification.Name("NotificationPushFixture"), object: nil)
            
            
            NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationRedDot"), object: nil)
            
//            NotificationCenter.default.addObserver(self, selector: #selector(methodOfRedDotNotification(notification:)), name: Notification.Name("NotificationRedDot"), object: nil)
            

      //  }
    }
    
    func selectedPreviousIndex(index:Int){
        self.tabBarController?.selectedIndex = index
    }
    
    func animationWhatOn(){
        
        UIView.animate(withDuration: 0.5, delay: 0.5, options: [.allowUserInteraction,UIView.AnimationOptions.curveEaseIn], animations: {

               // HERE
           // self.imageBlinker.transform = CGAffineTransform.identity.scaledBy(x: 0.6, y: 0.6) // Scale your image 1.14

         }) { (finished) in
             UIView.animate(withDuration: 1, animations: {
               
            //  self.imageBlinker.transform = CGAffineTransform.identity // undo in 1 seconds
                 self.countBlinker = self.countBlinker + 1
                 if self.countBlinker <= 1{
                  //   self.animationWhatOn()
                 }
           })
        }
    }
    
    func animationRedDotOn(){
        
        UIView.animate(withDuration: 0.5, delay: 0.5, options: [.allowUserInteraction,UIView.AnimationOptions.curveEaseIn], animations: {

               // HERE
           // self.imageBlinker.transform = CGAffineTransform.identity.scaledBy(x: 0.6, y: 0.6) // Scale your image 1.14

         }) { (finished) in
             UIView.animate(withDuration: 0.5, animations: {
               
           //   self.imageBlinker.transform = CGAffineTransform.identity // undo in 1 seconds
           })
        }
    }
    
    func tutorialRoundImageAnimation(){
       // imageViewBgTutorial.isHidden = false
        UIView.animate(withDuration: 0.5, delay: 0.5, options: [.allowUserInteraction,UIView.AnimationOptions.curveEaseIn], animations: {

               // HERE
           // self.imageViewCircleTutorial.transform = CGAffineTransform.identity.scaledBy(x: 0.6, y: 0.6) // Scale your image 1.14

         }) { (finished) in
             UIView.animate(withDuration: 0.5, animations: {
               
             // self.imageViewCircleTutorial.transform = CGAffineTransform.identity // undo in 1 seconds
                
           })
        }
        
    }
    
    func tutorialRoundImageThirdAnimation(){
      //  imageViewBgTutorial.isHidden = false
     //   imageViewCircleTutorial.isHidden = false
        UIView.animate(withDuration: 0.5, delay: 0.5, options: [.allowUserInteraction,UIView.AnimationOptions.curveEaseIn], animations: {

               // HERE
         //   self.imageViewCircleTutorial.transform = CGAffineTransform.identity.scaledBy(x: 1.4, y: 1.4) // Scale your image 1.14

         }) { (finished) in
             UIView.animate(withDuration: 0.5, animations: {
              
         //     self.imageViewCircleTutorial.transform = CGAffineTransform.identity // undo in 1 seconds
           
           })
        }
    }
    
    
    @objc func methodOfPushTryoutNotification(notification: Notification) {
        let tryoutIdd = UserDefaults.standard.value(forKey: "TryoutIdd") as? String
        if tryoutIdd != nil{
            UserDefaults.standard.removeObject(forKey: "TryoutIdd")
            UserDefaults.standard.synchronize()
            //let vc = R.storyboard.play.gameDetailPlayerViewController()!
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.controllerTypee = "NewSearchResultsVC"
            vc.titleText = "Tryout Detail".localized
            vc.gameId = tryoutIdd
            self.pushVC(vc)
        }
    }
    
    
    
//    @objc func methodOfRedDotNotification(notification: Notification) {
//        imageBlinker.image = UIImage(named: "BlinkerMenuTabRedIcon")
//        let showAnimationOneTime = UserDefaults.standard.value(forKey: "showAnimationOneTime") as? Bool
//        if showAnimationOneTime == nil{
//            UserDefaults.standard.setValue(true, forKey: "showAnimationOneTime")
//            UserDefaults.standard.synchronize()
//            animationRedDotOn()
//        }
//        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
//           // self.imageBlinker.image = UIImage(named: "BlinkerMenuTabBlackIcon")
//        }
//
//    }
    
    @objc func methodOfPushFixtureNotification(notification: Notification) {
        
        let vc = StoryboardScene.Play.newGameFixturePlaydetailViewController.instantiate()
          vc.imgViewRectangle?.isHidden = false
          vc.tableViewGameDetail?.backgroundColor = UIColor.clear
          vc.backBtnShow = true
         // vc.getFixturePlayApi()
          vc.checkGame = {  value in
              ez.runThisAfterDelay(seconds: 0.1, after: { [self] in
                  if UserSingleton.isClubAccount == false{
                      if value == 0 {
                      //    self.tabBarController?.selectedIndex = 1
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
                      vc.modalPresentationStyle = .fullScreen
                      ez.topMostVC?.presentVC(vc)
                      //self.pushVC(vc)
                  }
              })
          }
          self.pushVC(vc)
        
        
    }
    
    @objc func methodOfPushFieldNotification(notification: Notification) {
      //  let fieldDatta = UserDefaults.standard.value(forKey: "FieldDatta") as? DescriptionData
        let fieldIdd = UserDefaults.standard.value(forKey: "FieldIdd") as? String
        if fieldIdd != nil{
            UserDefaults.standard.removeObject(forKey: "FieldIdd")
            UserDefaults.standard.removeObject(forKey: "FieldDatta")
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
          //  vc.fieldDetailModel = fieldDatta
            vc.fieldDetailId = fieldIdd ?? ""
            vc.isFromDiscoverTab = true
            vc.isHideBottomBtn = true
            self.pushVC(vc)
            
        }
        
    }
    
    @objc func methodOfPushGameNotification(notification: Notification) {
        let gameIdd = UserDefaults.standard.value(forKey: "GameIdd") as? String
        if gameIdd != nil{
            UserDefaults.standard.removeObject(forKey: "GameIdd")
            UserDefaults.standard.synchronize()
          //  let vc = StoryboardScene.Play.gameDetailPlayerViewController.instantiate() //R.storyboard.play.gameDetailPlayerViewController()!
           // let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = gameIdd
            self.pushVC(vc)
        }
    }
    
    @objc func methodOfReceivedAutoTutorialNotification(notification: Notification) {

    }

    
    @objc func buttonClicked() {
        print("Button Clicked")
        
//        CreateBranchIOLinkForManually(type: "55", id: "", txt: "", alias: "buy_coins", challengeId: "")

          /*  let vc = StoryboardScene.LoginAndSignup.deleteAccountVerificationPopup.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: false, completion: nil)
        
        
        return*/
        
//            buttonCenterTab.isSelected = !buttonCenterTab.isSelected
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }

        
//        UserDefaults.standard.setValue(true, forKey: "TutorialMenu")
//        UserDefaults.standard.synchronize()
        
        

        
            //  buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_active"), for: .normal)
            //        buttonCenterTab.origin = CGPoint(x: 0, y: 10)
            //  self.buttonCenterTab.frame.origin.y = 10
            //        UIView.animate(withDuration: 2) {
            //            self.view.layoutIfNeeded()
            //        }
            
            
            /*  UIView.animate(withDuration: 0.5, delay: 0, options: [.allowUserInteraction,UIView.AnimationOptions.curveEaseIn], animations: {
             
             //       UIView.animate(withDuration: 0.5, delay: 2.0, options: [.allowUserInteraction,UIView.AnimationOptions.transitionCrossDissolve], animations: {
             
             // HERE
             self.buttonCenterTab.transform = CGAffineTransform.identity.scaledBy(x: 1.2, y: 1.2) // Scale your image
             
             }) { (finished) in
             UIView.animate(withDuration: 1, animations: {
             
             self.buttonCenterTab.transform = CGAffineTransform.identity // undo in 1 seconds
             self.view.layoutIfNeeded()
             })
             }*/
            
            /*  UIView.animate(withDuration:0.8,
             delay: 0,
             usingSpringWithDamping: 0.5,
             initialSpringVelocity: 0.5,
             options: [.allowUserInteraction,UIView.AnimationOptions.autoreverse],
             animations: {
             //Do all animations here
             //self.buttonCenterTab.transform = CGAffineTransform.identity.scaledBy(x: 1.2, y: 1.2) // Scale your image
             
             //            CGRect frame = view.frame;
             //            frame.origin.y -= 8;
             
             self.buttonCenterTab.frame.origin.y = 10
             }, completion: {
             //Code to run after animating
             (value: Bool) in
             
             //self.buttonCenterTab.transform = CGAffineTransform.identity // undo in 1 seconds
             //self.view.layoutIfNeeded()
             
             })*/
            
            // self.buttonCenterTab.frame.origin.y = 10
        
   /*     if tutorialMenu == false{
                if buttonCenterTab.isSelected{
                    print("selected")
                    DispatchQueue.main.async { [self] in
                        UserDefaults.standard.set(true, forKey: "MenuButtonFirstSelected")
                        UserDefaults.standard.set(true, forKey: "MenuButtonSelected")
                        UserDefaults.standard.synchronize()
                        //  buttonCenterTab.addShadowView()
                        imageViewBgTutorial.isHidden = false
                        /*  let selectedTabBarIndexx = UserDefaults.standard.value(forKey: "SelectedTabBarIndexx") as? Int
                         
                         if selectedTabBarIndexx == nil{
                         self.tabBarController?.selectedIndex = 2
                         NotificationCenter.default.post(name: Notification.Name("NotificationFeedIdentifier"), object: nil)
                         }else if selectedTabBarIndexx == 0{
                         self.tabBarController?.selectedIndex = 0
                         NotificationCenter.default.post(name: Notification.Name("NotificationFeedIdentifier"), object: nil)
                         }else if selectedTabBarIndexx == 3{
                         NotificationCenter.default.post(name: Notification.Name("NotificationClubIdentifier"), object: nil)
                         self.tabBarController?.selectedIndex = selectedTabBarIndexx ?? 0
                         }else if selectedTabBarIndexx == 4{
                         NotificationCenter.default.post(name: Notification.Name("NotificationBellIdentifier"), object: nil)
                         self.tabBarController?.selectedIndex = selectedTabBarIndexx ?? 0
                         }
                         else{
                         self.tabBarController?.selectedIndex = selectedTabBarIndexx ?? 0
                         }*/
                        
                        //self.tabBarController?.selectedIndex = 2
                        
                        let checkIndexx = UserDefaults.standard.value(forKey: "checkIndexx") as? Bool
                        if checkIndexx == nil{
                            UserDefaults.standard.setValue(true, forKey: "checkIndexx")
                            UserDefaults.standard.synchronize()
                            self.tabBarController?.selectedIndex = 2
                        }
                       // NotificationCenter.default.post(name: Notification.Name("NotificationProfileIdentifier"), object: nil)
                        NotificationCenter.default.post(name: .myNotification, object: nil)
                        
                        //                if checlFisrtt == false {
                        //                }else{
                        //                    checlFisrtt = true
                        //                }
                        
                        //  NotificationCenter.default.post(name: Notification.Name("NotificationProfileIdentifier"), object: nil)
                        //     NotificationCenter.default.post(name: Notification.Name("NotificationCloseMainSubMenuIdentifier"), object: nil)
                        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationMenuCloseIdentifier"), object: nil)
                        
                        // "SelectedMenuuOption"
                        
                        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedMenuCloseNotification(notification:)), name: Notification.Name("NotificationMenuCloseIdentifier"), object: nil)
                        
                        
                        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationMenuCloseIdentifier1"), object: nil)
                        
                        // "SelectedMenuuOption"
                        
                        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedMenuCloseNotification1(notification:)), name: Notification.Name("NotificationMenuCloseIdentifier1"), object: nil)
                        
                        
                        
                        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationMenuInnerCloseIdentifier"), object: nil)
                        
                        // "SelectedMenuuOption"
                        
                        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedMenuIneerCloseNotification(notification:)), name: Notification.Name("NotificationMenuInnerCloseIdentifier"), object: nil)
                        
                        
                        
                        
                    }
                    
                    if UserSingleton.shared.loggedInUser?.data?.gender == "male"{
                        //                    buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_active"), for: .normal)
                        
                        buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_activeShadow"), for: .normal)
                    }else{
                        //  buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_active_female"), for: .normal)
                        buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_active_femaleSelected"), for: .normal)
                    }
                    
                    imageBlinker.image = UIImage(named: "BlinkerMenuTabBlackSelectedIcon")
                    
                    //                self.buttonCenterTab.layer.shadowColor = UIColor.colorLightGray.cgColor
                    //                self.buttonCenterTab.layer.shadowOffset = CGSizeMake(0, 1.0);
                    //                self.buttonCenterTab.layer.shadowOpacity = 1.0;
                    //                self.buttonCenterTab.layer.shadowRadius = 0.0;
                    //
                    self.imageBlinker.frame.origin.x = 38
                    buttonCenterTab.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
                    lblMe.text = "Me".localized
                    UIView.animate(withDuration: 0.3, delay: 0,
                                   usingSpringWithDamping: 0.25,
                                   initialSpringVelocity: 4,
                                   options: .curveEaseOut,
                                   animations: {
                        self.buttonCenterTab.frame.size.width = 70
                        self.buttonCenterTab.frame.size.height = 80
                        self.buttonCenterTab.frame.origin.y = 15
                        self.buttonCenterTab.frame.origin.x = 16//-11
                        self.imageBlinker.frame.origin.y = 65
                        
                        self.buttonCenterTab.transform = .identity
                    })
                    // viewContainerTabMenu.isHidden = false
                    //   childVCMiddle.countTutorial = 0
                    //   childVCMiddle.enableMainView()
                    let checkChildTab = UserDefaults.standard.value(forKey: "checkChildTab") as? Bool
                    if checkChildTab == true{
                        UserDefaults.standard.removeObject(forKey: "checkChildTab")
                        UserDefaults.standard.synchronize()
                        
                        //             NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationMenuCloseIdentifier"), object: nil)
                        //
                        //             NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedMenuCloseNotification(notification:)), name: Notification.Name("NotificationMenuCloseIdentifier"), object: nil)
                        
                        /*  childVCMiddle = StoryboardScene.Play.newtabMiddleViewController.instantiate()
                         childVCMiddle.countTutorial = 0
                         self.addChild(childVCMiddle)
                         
                         // Set the frame of the child view controller's view to match the bounds of the container view
                         if let containere = viewContainerTabMenu{
                         childVCMiddle.view.frame = containere.bounds
                         containere.backgroundColor = .clear
                         childVCMiddle.view.backgroundColor = .clear
                         // Add the child's view to the container view
                         containere.addSubview(childVCMiddle.view)
                         // Notify the child view controller
                         childVCMiddle.didMove(toParent: self)
                         }*/
                        
                    }else{
                        NotificationCenter.default.post(name: Notification.Name("NotificationIdentifier"), object: nil)
                    }
                    
                    /* let vc = StoryboardScene.Play.newtabMiddleViewController.instantiate()
                     vc.modalPresentationStyle = .overFullScreen
                     vc.hidesBottomBarWhenPushed = false
                     vc.clouserClose = { [self] in
                     buttonCenterTab.isSelected = !buttonCenterTab.isSelected
                     buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_inactive"), for: .normal)
                     buttonCenterTab.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
                     
                     UIView.animate(withDuration: 1, delay: 0,
                     usingSpringWithDamping: 0.25,
                     initialSpringVelocity: 4,
                     options: .curveEaseOut,
                     animations: {
                     self.buttonCenterTab.frame.origin.y = 40
                     self.buttonCenterTab.transform = .identity
                     })
                     self.dismissVC {
                     }
                     //  ez.topMostVC?.dismiss(animated: false)
                     }
                     
                     //    ez.topMostVC?.presentVC(vc)
                     self.presentVC(vc)*/
                    //  ez.topMostVC?.pushVC(vc)
                    
                    
                }else{
                    
                    let selectedSubMenu = UserDefaults.standard.value(forKey: "SelectedSubMenu") as? Bool
                    if selectedSubMenu == true{
                        buttonCenterTab.isSelected = !buttonCenterTab.isSelected
                        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
                        UserDefaults.standard.synchronize()
                        NotificationCenter.default.post(name: Notification.Name("NotificationCloseSubMenuIdentifier"), object: nil)

                    }else{
                        UserDefaults.standard.set(false, forKey: "MenuButtonSelected")
                        UserDefaults.standard.synchronize()
                        //   NotificationCenter.default.post(name: Notification.Name("NotificationCloseMainSubMenuIdentifier"), object: nil)
                        imageViewBgTutorial.isHidden = true
                        let selectedTabBarIndexx = UserDefaults.standard.value(forKey: "SelectedTabBarIndexx") as? Int
                        
                        if selectedTabBarIndexx == nil || selectedTabBarIndexx == 0{
                            //  NotificationCenter.default.post(name: Notification.Name("NotificationFeedCloseIdentifier"), object: nil)
                            // NotificationCenter.default.post(name: Notification.Name("NotificationplayVideoIdentifier"), object: nil)
                        }else if selectedTabBarIndexx == 3{
                            // NotificationCenter.default.post(name: Notification.Name("NotificationClubCloseIdentifier"), object: nil)
                        }else if selectedTabBarIndexx == 4{
                            // NotificationCenter.default.post(name: Notification.Name("NotificationBellCloseIdentifier"), object: nil)
                        }
//                        self.buttonCenterTab.frame.origin.x = 0
//                        self.buttonCenterTab.frame.size.width = 45
//                        self.buttonCenterTab.frame.size.height = 60
                      //  lblMe.text = "".localized
                        NotificationCenter.default.post(name: Notification.Name("NotificationIdentifier1"), object: nil)
                        if UserSingleton.shared.loggedInUser?.data?.gender == "male"{
                          //  buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_inactive"), for: .normal)
                        }else{
                           // buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_inactive_female"), for: .normal)
                        }
                    /*    self.imageBlinker.frame.origin.x = 12
                        imageBlinker.image = UIImage(named: "BlinkerMenuTabBlackIcon")
                        buttonCenterTab.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
                        UIView.animate(withDuration: 0.3, delay: 0,
                                       usingSpringWithDamping: 0.25,
                                       initialSpringVelocity: 4,
                                       options: .curveEaseOut,
                                       animations: {
                            if UIDevice.current.hasNotch{
                                self.buttonCenterTab.frame.origin.y = 40
                                self.imageBlinker.frame.origin.y = 79
                            }else{
                                self.buttonCenterTab.frame.origin.y = 60
                                self.imageBlinker.frame.origin.y = 99
                            }
                            self.buttonCenterTab.transform = .identity
                        })*/
                        
                        //   DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        self.viewContainerTabMenu?.isHidden = true
                        
                        if let selectedTabBarIndexx12 = UserDefaults.standard.value(forKey: "SelectedTabBarIndexx") as? Int{
                            // self.tabBarController?.selectedIndex = selectedTabBarIndexx12
                        }else{
                            // self.tabBarController?.selectedIndex = 0
                        }
                        
                        NotificationCenter.default.post(name: Notification.Name("NotificationShowSubMenuIdentifier"), object: nil)
                        
                        
                        
                        // }
                        
                        //                self.dismissVC {
                        //                }
                        //ez.topMostVC?.dismiss(animated: false)
                    }
                }
                
          //  }
        }*/
    }
    
//    func createShieldTabBtn(){
//        let viewBgg = UIView()
//        viewBgg.frame = CGRect(x: Int(self.view.frame.center.x - 25), y: Int(self.view.frame.height - 132), width: 100, height: 130)
//       // viewBgg.backgroundColor = .red
//        buttonCenterTab? = UIButton(frame: CGRect(x: 0, y: 30, width: 45, height: 60))
//        buttonCenterTab?.backgroundColor = UIColor.clear
//        buttonCenterTab?.setImage(UIImage(named: "ic_bottom_navigation_profile_inactive"), for: .normal)
//        buttonCenterTab?.addTarget(self, action:#selector(self.buttonClicked), for: .touchUpInside)
//        viewBgg.addSubview(buttonCenterTab ?? UIButton())
//        self.tabBarController?.view.addSubview(viewBgg)
//    }
    
    
    
    
    @objc func methodOfReceivedMenuIneerCloseNotification(notification: Notification) {
     //   buttonCenterTab.isSelected = !buttonCenterTab.isSelected
        self.selectedIndexCheckk = true
        UserDefaults.standard.set(false, forKey: "MenuButtonSelected")
        UserDefaults.standard.synchronize()
     //   NotificationCenter.default.post(name: Notification.Name("NotificationCloseMainSubMenuIdentifier"), object: nil)
   //     imageViewBgTutorial.isHidden = true
        let selectedTabBarIndexx = UserDefaults.standard.value(forKey: "SelectedTabBarIndexx") as? Int
        
        if selectedTabBarIndexx == nil || selectedTabBarIndexx == 0{
          //  NotificationCenter.default.post(name: Notification.Name("NotificationFeedCloseIdentifier"), object: nil)
           // NotificationCenter.default.post(name: Notification.Name("NotificationplayVideoIdentifier"), object: nil)
        }else if selectedTabBarIndexx == 3{
           // NotificationCenter.default.post(name: Notification.Name("NotificationClubCloseIdentifier"), object: nil)
        }else if selectedTabBarIndexx == 4{
           // NotificationCenter.default.post(name: Notification.Name("NotificationBellCloseIdentifier"), object: nil)
        }
//        self.buttonCenterTab.frame.origin.x = 0
//        self.buttonCenterTab.frame.size.width = 45
//        self.buttonCenterTab.frame.size.height = 60
       // lblMe.text = "".localized
        NotificationCenter.default.post(name: Notification.Name("NotificationIdentifier1"), object: nil)
        if UserSingleton.shared.loggedInUser?.data?.gender == "male"{
         //   buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_inactive"), for: .normal)
        }else{
           // buttonCenterTab.setImage(UIImage(named: "ic_bottom_navigation_profile_inactive_female"), for: .normal)
        }
    /*    imageBlinker.image = UIImage(named: "BlinkerMenuTabBlackIcon")
        self.imageBlinker.frame.origin.x = 12
        buttonCenterTab.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        UIView.animate(withDuration: 0.3, delay: 0,
                       usingSpringWithDamping: 0.25,
                       initialSpringVelocity: 4,
                       options: .curveEaseOut,
                       animations: {
            
            if UIDevice.current.hasNotch{
                self.buttonCenterTab.frame.origin.y = 40
                self.imageBlinker.frame.origin.y = 79
            }else{
                self.buttonCenterTab.frame.origin.y = 60
                self.imageBlinker.frame.origin.y = 99
            }
            
//            self.buttonCenterTab.frame.origin.y = 40
//            
//            self.imageBlinker.frame.origin.y = 79
            self.buttonCenterTab.transform = .identity
        })*/
        
        //   DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
        self.viewContainerTabMenu?.isHidden = true
        if let selectedTabBarIndexx12 = UserDefaults.standard.value(forKey: "SelectedTabBarIndexx") as? Int{
           // self.tabBarController?.selectedIndex = selectedTabBarIndexx12
        }else{
           // self.tabBarController?.selectedIndex = 0
        }
        
        NotificationCenter.default.post(name: Notification.Name("NotificationShowSubMenuIdentifier"), object: nil)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()

        setTabBarIcon()
        
        
       /* DispatchQueue.main.asyncAfter(wallDeadline: .now() + 2) { [self] in
            //buttonCenterTab = UIButton()
            buttonCenterTab = nil
            buttonCenterTab = UIButton()
            let viewBgg = UIView()
            viewBgg.frame = CGRect(x: Int(self.view.frame.center.x - 25), y: Int(self.view.frame.height - 132), width: 100, height: 130)
           // viewBgg.backgroundColor = .red
            buttonCenterTab? = UIButton(frame: CGRect(x: 0, y: 30, width: 45, height: 60))
            buttonCenterTab?.backgroundColor = UIColor.clear
            buttonCenterTab?.setImage(UIImage(named: "ic_bottom_navigation_profile_inactive"), for: .normal)
            buttonCenterTab?.addTarget(self, action:#selector(self.buttonClicked), for: .touchUpInside)
            viewBgg.addSubview(buttonCenterTab ?? UIButton())
            self.tabBarController?.view.addSubview(viewBgg)
        }*/

    }
    
    override func viewWillDisappear(_ animated: Bool) {
     //   self.tabBarItem.title = ""
        selectedIndexCheckk = true
    }
    
    override func viewWillAppear(_ animated: Bool) {
//        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 0, left: 0, bottom: 0, right: 0) : .init(top: 0, left: 0, bottom: 0, right: 0)
//        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        self.tabBarItem.title = "Play".localized
    }

    func setTabBarIcon(){
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "ic_play_bottom_icon".localized
        let selectedNImageName = "PlaySelectedNewIcons".localized
        self.tabBarItem.image = UIImage(named: normalImageName)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
        self.tabBarItem.selectedImage = UIImage(named: selectedNImageName)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
        
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        let attributesUnselected = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 10),NSAttributedString.Key.foregroundColor: UIColor.white]
        self.tabBarItem.setTitleTextAttributes(attributesUnselected as [NSAttributedString.Key : Any], for: .normal)
        
//        let myString = "Play"
//        let myAttribute = [ NSAttributedString.Key.foregroundColor: UIColor.blue ]
//        let myAttrString = NSAttributedString(string: myString, attributes: myAttribute)
        
        self.tabBarItem.title = "Play".localized
    }
    
    //MARK: Setup SJSegmentedScrollView
    func setupUI() {
       // addChild(segmentedViewController)
//        self.sjSegmentedView.addSubview(segmentedViewController.view)
//
//        // Constrain the child view controller's view to fill the parent view controller's view
//        segmentedViewController.view.translatesAutoresizingMaskIntoConstraints = false
//        NSLayoutConstraint.activate([
//            segmentedViewController.view.topAnchor.constraint(equalTo: view.topAnchor),
//            segmentedViewController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            segmentedViewController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            segmentedViewController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
//        ])
//
//        segmentedViewController.didMove(toParent: self)
        
        
        for (index12,dataaaa) in dataa.enumerated(){
            self.gamesTitleWithCount(titleText:dataaaa , titleCount: dataa.count == 0 ? "0" : dataa.count.toString, index: index12)
        }
        
        //segmentedViewController.segments[].setTitle("Fixture")
        
      //  tableViewGame.register(UINib(nibName: "GamesTVCell", bundle: Bundle.main), forCellReuseIdentifier: "GamesTVCellIdentifier")
        
        ez.runThisAfterDelay(seconds: 1) { [self] in
            let childVC = StoryboardScene.Play.newGamePlayTabViewController.instantiate()
            //   vc.gameData = (gameId : "12" , setSelectedIndexAt : 0)//L102Language.isRTL ? (^gameDetailModel?.data?.isStcPay ? 3 - index : 3 - index)  : index)
            //        vc.gameDetails = self.gameDetailModel?.data
            /* self.containerSegmentedView.addSubview(vc.view)
             vc.view.frame = self.containerSegmentedView.bounds */
            
            // Optional: Pass data to the child view controller if needed
            // childVC.someProperty = someValue
            
            // Add the child view controller to the parent
            self.addChild(childVC)
            // Set the frame of the child view controller's view to match the bounds of the container view
            if let containere = containerSegmentedView{
                childVC.view.frame = containere.bounds
                containere.backgroundColor = .clear
                childVC.view.backgroundColor = .clear
                // Add the child's view to the container view
                containere.addSubview(childVC.view)
                // Notify the child view controller
                childVC.didMove(toParent: self)
                
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
              //  self.viewBgg?.isHidden = true
            }
            
        }
    }
    
    func gamesTitleWithCount (titleText : String ,titleCount : String , index : Int) {
//        segmentedViewController.segments[0].setTitle("Fixture")
    }
    
    @IBAction func didTapPlusButton(_ sender: UIButton) {
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        switch sender.tag {
        case 0:
            
            let fieldSelect = UserDefaults.standard.value(forKey: "FieldSelect") as? Bool
            if fieldSelect == false {
                let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
                if (clubAccount) {
                    let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                    vc.isFromTryout = true
                    vc.modalPresentationStyle = .fullScreen
                    ez.topMostVC?.presentVC(vc)
                  //  self.pushVC(vc)
                    
                } else {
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
                
            } else {
                if (UserSingleton.shared.isShowFieldsInDiscover){
                    
                    EventsManager.logEvent(withNameString: "BookAFieldClickedOnMenu", infoDictionary: nil)
                    let vc = StoryboardScene.BookAField.initialScene.instantiate()
                    vc.isFromDiscoverTab = false
                    vc.isRequiredToShowGliveSlots = true
                    pushVC(vc)
                }else{
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Fields in your country are currently unavailable".localized, type: .info)
                    
                }
            }
            
        case 1:
            let vc = StoryboardScene.New.promotionsNewViewController.instantiate()
            vc.isFromDeepLink = true
            ez.topMostVC?.pushVC(vc)
            
            
//            let vc = StoryboardScene.LoginAndSignup.phoneVerifyPopup.instantiate()
//            vc.modalPresentationStyle = .overFullScreen
//          //  vc.delegate = self
//            self.present(vc, animated: false, completion: nil)
            
            
            //            let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()
            //
            //            self.pushVC(vc)
            //
            /*  let vc = StoryboardScene.Play.manOfTheMatchNewViewController.instantiate()
             vc.modalPresentationStyle = .custom
             ez.topMostVC?.presentVC(vc)*/
            
        default:
            break
        }
        
    }
    
    @IBAction func searchClicked(_ sender: UIButton) {
        let vc = StoryboardScene.Home2.newSearchViewController.instantiate()
       // vc.searchText = handle
        vc.fromTag = .hash
        ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
}

/*extension PlayViewController: UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      return 5
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "GamesTVCellIdentifier", for: indexPath) as? GamesTVCell{
            return cell
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 276
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = GamesHeaderView.instanceFromNib()
        return view
       }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 50
    }

}*/

extension CALayer {
    func applyCornerRadiusShadow(
        color: UIColor = .black,
        alpha: Float = 0.5,
        x: CGFloat = 0,
        y: CGFloat = 2,
        blur: CGFloat = 4,
        spread: CGFloat = 0,
        cornerRadiusValue: CGFloat = 0)
    {
        cornerRadius = cornerRadiusValue
        shadowColor = color.cgColor
        shadowOpacity = alpha
        shadowOffset = CGSize(width: x, height: y)
        shadowRadius = blur / 2.0
        if spread == 0 {
            shadowPath = nil
        } else {
            let dx = -spread
            let rect = bounds.insetBy(dx: dx, dy: dx)
            shadowPath = UIBezierPath(rect: rect).cgPath
        }
    }
    
}
