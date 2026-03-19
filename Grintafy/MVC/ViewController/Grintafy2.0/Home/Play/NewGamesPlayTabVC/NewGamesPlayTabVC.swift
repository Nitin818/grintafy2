//
//  NewGamesPlayTabVC.swift
//  Grintafy
//
//  Created by admin on 28/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

class NewGamesPlayTabVC: BaseViewController {
    
    //MARK: - Properties
    var segmentedViewController = SJSegmentedViewController()
    var gamePlayDetailVC : NewGameDetailPlayTabVC?
    var fieldPlayDetailVC  : NewTryoutDetailPlayTabVC?
    var fixturePlayDetailVC   : NewGameFixtureDetailPlayTabVC?
    var tryoutPlayDetailVC   : NewTryoutDetailPlayTabVC?
    var selectedSegment: SJSegmentTab?
    
    @IBOutlet weak var viiewBgg: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        UserDefaults.standard.set(false, forKey: "FieldSelect")
        UserDefaults.standard.synchronize()
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//            self.viiewBgg.isHidden = true
//        }
        
        setupChilds()
        //setupUI()
        var second = 3.2
        if L102Language.isRTL{
            second = 0.4
            
        }
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationMoveTryoutIdentifier"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedMoveTryoutotification(notification:)), name: Notification.Name("NotificationMoveTryoutIdentifier"), object: nil)
                
        ez.runThisAfterDelay(seconds: second, after: {
            if UserSingleton.isClubAccount == false{
              /*  let vc = self.segmentedViewController.segmentControllers[0]
                self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:0)
                self.segmentedViewController.setSelectedSegmentAt(0, animated: true)*/
               // self.viiewBgg?.isHidden = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                    //self.viiewBgg?.isHidden = true
                }
            }else{
                /*let vc = self.segmentedViewController.segmentControllers[0]
                self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:0)
                self.segmentedViewController.setSelectedSegmentAt(0, animated: true)*/
               // self.viiewBgg?.isHidden = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                  // self.viiewBgg?.isHidden = true
                }
            }
        })
        
      
        
    }
    
    @objc func methodOfReceivedMoveTryoutotification(notification: Notification) {
        if UserSingleton.isClubAccount == false{
            let vc = self.segmentedViewController.segmentControllers[1]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
            self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    print("test")
        
        let changeClubTab = UserDefaults.standard.value(forKey: "changeClubTab") as? Bool
        if changeClubTab == true{
            UserDefaults.standard.removeObject(forKey: "changeClubTab")
            UserDefaults.standard.synchronize()
            
            var second = 0.2
            if L102Language.isRTL{
                second = 0.3
            }
            
            ez.runThisAfterDelay(seconds: second, after: {
                if UserSingleton.isClubAccount == false{
                    let vc = self.segmentedViewController.segmentControllers[1]
                    self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
                    self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
                }else{
                    let vc = self.segmentedViewController.segmentControllers[0]
                    self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:0)
                    self.segmentedViewController.setSelectedSegmentAt(0, animated: true)
                }
            })
        }
        
        if UserSingleton.isClubAccount == true{
            let screenBackCancel = UserDefaults.standard.value(forKey: "screenBackCancel") as? Bool
            if screenBackCancel == true{
                UserDefaults.standard.removeObject(forKey: "screenBackCancel")
                UserDefaults.standard.synchronize()
                NotificationCenter.default.post(name: Notification.Name("NotificationRefreshTryout"), object: nil)
                
            }
        }
        
        let changeFixtureTab = UserDefaults.standard.value(forKey: "changeFixtureTab") as? Bool
        
        if changeFixtureTab == true{
            UserDefaults.standard.removeObject(forKey: "changeFixtureTab")
            UserDefaults.standard.synchronize()
//            let vc = self.segmentedViewController.segmentControllers[0]
//            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:0)
//            self.segmentedViewController.setSelectedSegmentAt(0, animated: true)
            
         //   NotificationCenter.default.post(name: Notification.Name"NotificationPushFixture", object: nil)
            
         //   NotificationCenter.default.post(name: Notification.Name("NotificationPushFixture"), object: nil)
         //   self.tabBarController?.selectedIndex = 1
            
        /*    let vc = StoryboardScene.Play.newGameFixturePlaydetailViewController.instantiate()
              vc.imgViewRectangle?.isHidden = false
              vc.tableViewGameDetail?.backgroundColor = UIColor.clear
              vc.backBtnShow = true
             // vc.getFixturePlayApi()
              vc.checkGame = {  value in
                  ez.runThisAfterDelay(seconds: 0.1, after: { [self] in
                      if UserSingleton.isClubAccount == false{
                          if value == 0 {
                              self.tabBarController?.selectedIndex = 1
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
              self.pushVC(vc)*/

        }
        
        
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

        gamePlayDetailVC = StoryboardScene.Play.newGamePlaydetailViewController.instantiate()
        gamePlayDetailVC?.title = "Games".localized
        gamePlayDetailVC?.type = NewPlayType.games
        gamePlayDetailVC?.tableViewGameDetail?.backgroundColor = UIColor.clear
//        gamePlayDetailVC?.closserrCheck = {
////            let vc = self.segmentedViewController.segmentControllers[1]
////            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
////            self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
//        }
        
        fieldPlayDetailVC  = StoryboardScene.Play.newTryoutPlayDetailViewController.instantiate()
        fieldPlayDetailVC?.title = "string.fields".localized
        fieldPlayDetailVC?.type = NewPlayType.fields
        fieldPlayDetailVC?.tableViewTryoutDetail?.backgroundColor = UIColor.clear
        
        fixturePlayDetailVC  = StoryboardScene.Play.newGameFixturePlaydetailViewController.instantiate()
        fixturePlayDetailVC?.title = "Fixture".localized
        fixturePlayDetailVC?.type = NewPlayType.fixture
        fixturePlayDetailVC?.tableViewGameDetail?.backgroundColor = UIColor.clear
        
        tryoutPlayDetailVC  = StoryboardScene.Play.newTryoutPlayDetailViewController.instantiate()
        tryoutPlayDetailVC?.title = "Tryouts".localized
        tryoutPlayDetailVC?.type = NewPlayType.tryouts
        tryoutPlayDetailVC?.tableViewTryoutDetail?.backgroundColor = UIColor.clear
        setUpPagination()
    }
    
    //MARK:- setup Pagination
    func setUpPagination() {
        let id = UserSingleton.shared.loggedInUser?.data?._id
        segmentedViewController.headerViewHeight = 0.0
        guard let games = gamePlayDetailVC , let fields = fieldPlayDetailVC , let fixture = fixturePlayDetailVC , let tryouts = tryoutPlayDetailVC  else {return}
        
        if UserSingleton.isClubAccount == false{
            
            
            if let idMatchArr = gamePlayData?.fieldsEnabled{
                if idMatchArr.contains(id ?? ""){
                    segmentedViewController.segmentControllers = [games,fields]
                }else{
                    segmentedViewController.segmentControllers = [games]
                }
            }else{
                segmentedViewController.segmentControllers = [games]//[games,tryouts,fields]//[fixture,games,tryouts,fields]
            }
        }else{
            segmentedViewController.segmentControllers = [tryouts]//[fixture,tryouts]
        }
        segmentedViewController.headerViewOffsetHeight =  0 //UIScreen.main.bounds.height >= 812 ? 124.0 :
        
        
        segmentedViewController.selectedSegmentViewHeight = 1.0
        guard let font = UIFont(name: HelperNames.fontName.get(), size: 14) else {return}
        segmentedViewController.segmentTitleFont = font
        segmentedViewController.segmentViewHeight = 44.0
        segmentedViewController.selectedSegmentViewColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)  //.white
      //  segmentedViewController.segmentBackgroundColor = UIColor.black
        segmentedViewController.segmentBackgroundColor = UIColor(r: 26, g: 26, b: 26, a: 1)
//        segmentedViewController.segmentViewOffsetWidth = 16.0//todo sj
        
        segmentedViewController.view.backgroundColor = UIColor.clear//AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
//        if let segmentedScrollView = segmentedViewController.view.subviews.first(where: { $0 is SJSegmentedScrollView }) as? SJSegmentedScrollView {
//            segmentedScrollView.backgroundColor = UIColor.clear //AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
//        }
        
        segmentedViewController.segmentedScrollView.backgroundColor = UIColor.clear

        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 1, height: 1), color: UIColor(hexString: "#333333"), radius: 0.5, opacity: 1)
        
        segmentedViewController.showsHorizontalScrollIndicator = false
        segmentedViewController.showsVerticalScrollIndicator   = false
        segmentedViewController.delegate = self
        
        segmentedViewController.segmentSelectedTitleColor = UIColor.white//AppMode.isDarkMode ? UIColor.white : UIColor.black
        segmentedViewController.segmentTitleColor = #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315)//UIColor(hexString: "#CCCCCC")
        if UserSingleton.isClubAccount == false{
            //segmentedViewController.segments[0].setTitle("Fixture".localized)
        //    segmentedViewController.segments[0].setTitle("Games".localized)
          //  segmentedViewController.segments[1].setTitle("Tryouts".localized)
            //segmentedViewController.segments[1].setTitle("string.fields".localized)
            
            
            if let idMatchArr = gamePlayData?.fieldsEnabled{
                if idMatchArr.contains(id ?? ""){
                    segmentedViewController.segments[0].setTitle("Games".localized)
                    segmentedViewController.segments[1].setTitle("string.fields".localized)
                }else{
                }
            }else{
            }
            
            
        }else{
           // segmentedViewController.segments[0].setTitle("Fixture".localized)
           // segmentedViewController.segments[0].setTitle("Tryouts".localized)
        }
        
        viiewBgg.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = viiewBgg.bounds
        
    }
    
}

//MARK:-  SJSegmented ViewController Delegate
extension NewGamesPlayTabVC: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        if selectedSegment != nil {
            selectedSegment?.titleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315))
        }
        
        if segmentedViewController.segments.count > 0 {
            selectedSegment = segmentedViewController.segments[index]
            selectedSegment?.titleColor(.white)
        }
        
        if UserSingleton.isClubAccount == false{
            let id = UserSingleton.shared.loggedInUser?.data?._id

            
            if let idMatchArr = gamePlayData?.fieldsEnabled{
                if idMatchArr.contains(id ?? ""){
                    
                    switch index {
                        
                 /*   case 0:
                        //  fixturePlayDetailVC?.configureFixtureTableView()
                        UserDefaults.standard.set(false, forKey: "FieldSelect")
                        UserDefaults.standard.synchronize()
                        fixturePlayDetailVC?.imgViewRectangle.isHidden = false
                        fixturePlayDetailVC?.tableViewGameDetail?.backgroundColor = UIColor.clear
                        fixturePlayDetailVC?.getFixturePlayApi()
                        fixturePlayDetailVC?.checkGame = {  value in
                            ez.runThisAfterDelay(seconds: 0.1, after: {
                                if UserSingleton.isClubAccount == false{
                                    if value == 0 {
                                        let vc = self.segmentedViewController.segmentControllers[1]
                                        self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
                                        self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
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
                        }*/
                    case 0:
                        UserDefaults.standard.set(false, forKey: "FieldSelect")
                        UserDefaults.standard.synchronize()
                        gamePlayDetailVC?.configureGameTableView()
                        gamePlayDetailVC?.imgViewRectangle.isHidden = true
                        gamePlayDetailVC?.type = NewPlayType.games
                        gamePlayDetailVC?.tableViewGameDetail?.backgroundColor = UIColor.clear
                        gamePlayDetailVC?.getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                        if let app = gamePlayDetailVC?.isFilterApplied{
                            if app{
                                gamePlayDetailVC?.getGameFilterPlayApi(type: "game", minPrice: Int(gamePlayDetailVC?.minPrice ?? 0), maxPrice: Int(gamePlayDetailVC?.maxPrice ?? 0), minAge: Int(gamePlayDetailVC?.minAge ?? 0), maxAge: Int(gamePlayDetailVC?.maxAge ?? 0), minDistance: Int(gamePlayDetailVC?.minDistance ?? 0), maxDistance: Int(gamePlayDetailVC?.maxDistance ?? 0), paymentType: gamePlayDetailVC?.paymentType ?? "", gameType: gamePlayDetailVC?.gameType ?? "", pullRefreshh: false,screen: "forYou",gender: gamePlayDetailVC?.genderType ?? "", date: gamePlayDetailVC?.gameMilliDate)
                            }else{
                                gamePlayDetailVC?.getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                            }
                        }
                    case 2:
                        break
        //                UserDefaults.standard.set(false, forKey: "FieldSelect")
        //                UserDefaults.standard.synchronize()
        //                tryoutPlayDetailVC?.configureTryoutTableView()
        //                tryoutPlayDetailVC?.type = NewPlayType.tryouts
        //                //  tryoutPlayDetailVC?.imgViewRectangle.isHidden = true
        //                tryoutPlayDetailVC?.tableViewTryoutDetail?.backgroundColor = UIColor.clear
        //
        //                if let app = tryoutPlayDetailVC?.isFilterApplied{
        //                    if app{
        //                        tryoutPlayDetailVC?.getTryoutFilterPlayApi(type: "tryout", minPrice: Int(tryoutPlayDetailVC?.minPrice ?? 0), maxPrice: Int(tryoutPlayDetailVC?.maxPrice ?? 0), minAge: Int(tryoutPlayDetailVC?.minAge ?? 0), maxAge: Int(tryoutPlayDetailVC?.maxAge ?? 0), minDistance: Int(tryoutPlayDetailVC?.minDistance ?? 0), maxDistance: Int(tryoutPlayDetailVC?.maxDistance ?? 0), paymentType: tryoutPlayDetailVC?.paymentType ?? "", gameType: tryoutPlayDetailVC?.gameType ?? "", pullRefreshh: false)
        //                    }else{
        //                        tryoutPlayDetailVC?.getTryoutPlayApi(type: "tryout", pullRefreshh: false)
        //                    }
        //                }
                        
                    case 1:
                        UserDefaults.standard.set(true, forKey: "FieldSelect")
                        UserDefaults.standard.synchronize()
                        fieldPlayDetailVC?.configureFieldTableView()
                        fieldPlayDetailVC?.type = NewPlayType.fields
                        // fieldPlayDetailVC?.imgViewRectangle.isHidden = true
                        fieldPlayDetailVC?.tableViewTryoutDetail?.backgroundColor = UIColor.clear
                        
                        if let app = fieldPlayDetailVC?.isFilterApplied{
                            if app{
                                fieldPlayDetailVC?.getFieldFilterPlayApi(type: "field", minPrice: Int(fieldPlayDetailVC?.minPrice ?? 0), maxPrice: Int(fieldPlayDetailVC?.maxPrice ?? 0), minSize: Int(fieldPlayDetailVC?.minSize ?? 0), maxSize: Int(fieldPlayDetailVC?.maxSize ?? 0), minDistance: Int(fieldPlayDetailVC?.minDistance ?? 0), maxDistance: Int(fieldPlayDetailVC?.maxDistance ?? 0), groundType: fieldPlayDetailVC?.fieldtype ?? "", pullRefreshh: false)
                            }else{
                                fieldPlayDetailVC?.getFieldPlayApi(type: "field", pullRefreshh: false)
                            }
                        }
                        
                        break
                    default:
                        break
                    }
                   
                }else{
                }
            }
            
            
            switch index {
                
         /*   case 0:
                //  fixturePlayDetailVC?.configureFixtureTableView()
                UserDefaults.standard.set(false, forKey: "FieldSelect")
                UserDefaults.standard.synchronize()
                fixturePlayDetailVC?.imgViewRectangle.isHidden = false
                fixturePlayDetailVC?.tableViewGameDetail?.backgroundColor = UIColor.clear
                fixturePlayDetailVC?.getFixturePlayApi()
                fixturePlayDetailVC?.checkGame = {  value in
                    ez.runThisAfterDelay(seconds: 0.1, after: {
                        if UserSingleton.isClubAccount == false{
                            if value == 0 {
                                let vc = self.segmentedViewController.segmentControllers[1]
                                self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
                                self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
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
                }*/
            case 0:
                UserDefaults.standard.set(false, forKey: "FieldSelect")
                UserDefaults.standard.synchronize()
              /*  gamePlayDetailVC?.configureGameTableView()
                gamePlayDetailVC?.imgViewRectangle.isHidden = true
                gamePlayDetailVC?.type = NewPlayType.games
                gamePlayDetailVC?.tableViewGameDetail?.backgroundColor = UIColor.clear
                gamePlayDetailVC?.getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                if let app = gamePlayDetailVC?.isFilterApplied{
                    if app{
                        gamePlayDetailVC?.getGameFilterPlayApi(type: "game", minPrice: Int(gamePlayDetailVC?.minPrice ?? 0), maxPrice: Int(gamePlayDetailVC?.maxPrice ?? 0), minAge: Int(gamePlayDetailVC?.minAge ?? 0), maxAge: Int(gamePlayDetailVC?.maxAge ?? 0), minDistance: Int(gamePlayDetailVC?.minDistance ?? 0), maxDistance: Int(gamePlayDetailVC?.maxDistance ?? 0), paymentType: gamePlayDetailVC?.paymentType ?? "", gameType: gamePlayDetailVC?.gameType ?? "", pullRefreshh: false,screen: "forYou",gender: gamePlayDetailVC?.genderType ?? "")
                    }else{
                        gamePlayDetailVC?.getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                    }
                }*/
            case 2:
                break
//                UserDefaults.standard.set(false, forKey: "FieldSelect")
//                UserDefaults.standard.synchronize()
//                tryoutPlayDetailVC?.configureTryoutTableView()
//                tryoutPlayDetailVC?.type = NewPlayType.tryouts
//                //  tryoutPlayDetailVC?.imgViewRectangle.isHidden = true
//                tryoutPlayDetailVC?.tableViewTryoutDetail?.backgroundColor = UIColor.clear
//                
//                if let app = tryoutPlayDetailVC?.isFilterApplied{
//                    if app{
//                        tryoutPlayDetailVC?.getTryoutFilterPlayApi(type: "tryout", minPrice: Int(tryoutPlayDetailVC?.minPrice ?? 0), maxPrice: Int(tryoutPlayDetailVC?.maxPrice ?? 0), minAge: Int(tryoutPlayDetailVC?.minAge ?? 0), maxAge: Int(tryoutPlayDetailVC?.maxAge ?? 0), minDistance: Int(tryoutPlayDetailVC?.minDistance ?? 0), maxDistance: Int(tryoutPlayDetailVC?.maxDistance ?? 0), paymentType: tryoutPlayDetailVC?.paymentType ?? "", gameType: tryoutPlayDetailVC?.gameType ?? "", pullRefreshh: false)
//                    }else{
//                        tryoutPlayDetailVC?.getTryoutPlayApi(type: "tryout", pullRefreshh: false)
//                    }
//                }
                
            case 1:
             /*   UserDefaults.standard.set(true, forKey: "FieldSelect")
                UserDefaults.standard.synchronize()
                fieldPlayDetailVC?.configureFieldTableView()
                fieldPlayDetailVC?.type = NewPlayType.fields
                // fieldPlayDetailVC?.imgViewRectangle.isHidden = true
                fieldPlayDetailVC?.tableViewTryoutDetail?.backgroundColor = UIColor.clear
                
                if let app = fieldPlayDetailVC?.isFilterApplied{
                    if app{
                        fieldPlayDetailVC?.getFieldFilterPlayApi(type: "field", minPrice: Int(fieldPlayDetailVC?.minPrice ?? 0), maxPrice: Int(fieldPlayDetailVC?.maxPrice ?? 0), minSize: Int(fieldPlayDetailVC?.minSize ?? 0), maxSize: Int(fieldPlayDetailVC?.maxSize ?? 0), minDistance: Int(fieldPlayDetailVC?.minDistance ?? 0), maxDistance: Int(fieldPlayDetailVC?.maxDistance ?? 0), groundType: fieldPlayDetailVC?.fieldtype ?? "", pullRefreshh: false)
                    }else{
                        fieldPlayDetailVC?.getFieldPlayApi(type: "field", pullRefreshh: false)
                    }
                }*/
                
                break
            default:
                break
            }
            
        }else{
            
            switch index {
         /*   case 0:
                //  fixturePlayDetailVC?.configureFixtureTableView()
                UserDefaults.standard.set(false, forKey: "FieldSelect")
                UserDefaults.standard.synchronize()
                fixturePlayDetailVC?.imgViewRectangle.isHidden = false
                fixturePlayDetailVC?.tableViewGameDetail?.backgroundColor = UIColor.clear
                fixturePlayDetailVC?.getFixturePlayApi()
                fixturePlayDetailVC?.checkGame = {  value in
                    ez.runThisAfterDelay(seconds: 0.1, after: {
                        if UserSingleton.isClubAccount == false{
                            if value == 0 {
                                let vc = self.segmentedViewController.segmentControllers[1]
                                self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
                                self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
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
                }*/
            case 0:
                UserDefaults.standard.set(false, forKey: "FieldSelect")
                UserDefaults.standard.synchronize()
                tryoutPlayDetailVC?.configureTryoutTableView()
                tryoutPlayDetailVC?.type = NewPlayType.tryouts
                //  tryoutPlayDetailVC?.imgViewRectangle.isHidden = true
                tryoutPlayDetailVC?.tableViewTryoutDetail?.backgroundColor = UIColor.clear
                
                if let app = tryoutPlayDetailVC?.isFilterApplied{
                    if app{
                        tryoutPlayDetailVC?.getTryoutFilterPlayApi(type: "tryout", minPrice: Int(tryoutPlayDetailVC?.minPrice ?? 0), maxPrice: Int(tryoutPlayDetailVC?.maxPrice ?? 0), minAge: Int(tryoutPlayDetailVC?.minAge ?? 0), maxAge: Int(tryoutPlayDetailVC?.maxAge ?? 0), minDistance: Int(tryoutPlayDetailVC?.minDistance ?? 0), maxDistance: Int(tryoutPlayDetailVC?.maxDistance ?? 0), paymentType: tryoutPlayDetailVC?.paymentType ?? "", gameType: tryoutPlayDetailVC?.gameType ?? "", pullRefreshh: false)
                    }else{
                        tryoutPlayDetailVC?.getTryoutPlayApi(type: "tryout", pullRefreshh: false)
                    }
                }
            default:
                break
            }
            
            
        }
    }
}


extension NewGamesPlayTabVC{
    
    
    
}
