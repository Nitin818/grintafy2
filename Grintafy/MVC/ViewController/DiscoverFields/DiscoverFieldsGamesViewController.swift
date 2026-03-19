//
//  DiscoverViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 03/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import GooglePlaces
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class DiscoverFieldsGamesViewController: BaseViewController , CheckInPlacePickerViewControllerDelegate{
    
    //MARK: - Outlets
    
    @IBOutlet weak var btnAcademies: UIButton!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var leadingConstraintSlider: NSLayoutConstraint!
    @IBOutlet weak var centerConstraintViewSlider: NSLayoutConstraint!
    @IBOutlet weak var btnTryout: UIButton!
    @IBOutlet weak var viewSlider: UIView?
    @IBOutlet weak var containerViewDiscover: UIView?
    @IBOutlet weak var btnFields: UIButton!
    @IBOutlet weak var btnGames: UIButton!
    @IBOutlet weak var btnTopRanking: UIButton?
    @IBOutlet weak var btnGLiveFilter: UIButton?
    @IBOutlet weak var btnPlayer: UIButton!
    
    @IBOutlet weak var btnWorkouts: UIButton!
    
    @IBOutlet weak var widthWorkout: NSLayoutConstraint!
    @IBOutlet weak var lcConstraintsHeaderTop: NSLayoutConstraint!
    @IBOutlet var lblCityName: UILabel!
    @IBOutlet var subViewLocationFilter: UIView!
    @IBOutlet var lblScreenTitle: UILabel!
    @IBOutlet weak var btnElite: UIButton!
    @IBOutlet weak var vwPlayersGroup: UIView!
    
    @IBOutlet weak var vwHeader: UIView!
    
    //MARK: - Properties
    
    lazy var workoutVC:WorkoutVC = {
        
       return StoryboardScene.DiscoverWorkouts.discoverWorkouts.instantiate()
        
    }()
    
    lazy var fieldVc = {
        StoryboardScene.BookAField.fieldsListViewController.instantiate() // tag - 1
    }()
    
    lazy var gamesVc:DiscoverGamesViewController = {
        return StoryboardScene.DiscoverGamesFields.discoverGamesViewController.instantiate()
    }()// tag - 2
    
    lazy var playerVC = {
        
        StoryboardScene.DiscoverPlayer.discoverPlayerViewController.instantiate()
        
    }() // tag - 3
    
    lazy var tryOutVc = { StoryboardScene.DiscoverGamesFields.discoverTryoutsViewController.instantiate()
    }()
    
    lazy var academyVC = {
        StoryboardScene.BookAField.AcademyListVC.instantiate()
    }()
    
    var isTryoutEnabled:Bool = false
    var isWorkoutEnabled = false
    var isGames = false
    var isOpenOnlineGames = false
    var isOpenOnlineTryout = false
    var isHaveAnyGliveGame = false
    var point : CGPoint?
    //    var arrDiscoverField : DiscoverFieldModal?
    var selectedIndex = 0
    var prevoiusSelectedButton:UIButton?
    var arrCityListing = [LanguageHandlerString]()
    var cityId : String?
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var currentVc: UIViewController?
    var isFromFeeds = false
    let disposeBag = DisposeBag()
    
    var isAcademiesEnabled:Bool = false
    var isOpenNearbyCashGames = false
    var isOpenNearbyOnlineGames = false
    
    deinit {
        debugPrint("deinit \(self.className)")
    }
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        //            imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //        segmentControllerHome.backg
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (scrollView.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwPlayersGroup.rx.backgroundColor))
            .bind({ $0.chatSliderColor }, to: (viewSlider!.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }
    
    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        
        btnFields.isHidden = UserSingleton.shared.isShowFieldsInDiscover == false
        isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
        isWorkoutEnabled = UserSingleton.shared.isWorkOutEnabled
        
        setUpTheme()
        
        if isFromFeeds{
            btnGLiveFilter?.isSelected = true
//            tryOutVc.isGliveFilterEnabled = true
            gamesVc.isGliveFilterEnabled = true
            fieldVc.isGliveFilterEnabled = true
        }
        
        initialSetUp()
        
        self.automaticallyAdjustsScrollViewInsets = false
        
    }
    
    override func btnBack(_ sender: UIButton) {
        super.btnBack(sender)
        
        UserSingleton.shared.currentSelectedPromoId = nil

    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        self.viewSlider?.isHidden = false
        if isWorkoutEnabled && isTryoutEnabled{
            
            switch selectedIndex {
                
            case 0:
                currentVc = workoutVC
                prevoiusSelectedButton = btnWorkouts
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                setSliderPosition(button: self.btnWorkouts)
                btnGLiveFilter?.isHidden = true
                
            case 1:
                currentVc = gamesVc
                prevoiusSelectedButton = btnGames
                setSliderPosition(button: self.btnGames)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 2:
                currentVc = tryOutVc
                prevoiusSelectedButton = btnTryout
                setSliderPosition(button: self.btnTryout)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 3:
                
                currentVc = fieldVc
                prevoiusSelectedButton = btnFields
                setSliderPosition(button: self.btnFields)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                btnGLiveFilter?.isHidden = !GLiveConstants.isGliveEnabled

                
            case 4:
                
                currentVc = playerVC
                prevoiusSelectedButton = btnPlayer
                setSliderPosition(button: self.btnPlayer)
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                btnGLiveFilter?.isHidden = true
                
            case 5:
                
                currentVc = academyVC
                prevoiusSelectedButton = btnAcademies
                setSliderPosition(button: self.btnAcademies)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            default: break
                
            }
            
        }else if isWorkoutEnabled{
            
            switch selectedIndex {
                
            case 0:
                currentVc = workoutVC
                prevoiusSelectedButton = btnWorkouts
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                setSliderPosition(button: self.btnWorkouts)
                btnGLiveFilter?.isHidden = true
                
            case 1:
                currentVc = gamesVc
                prevoiusSelectedButton = btnGames
                setSliderPosition(button: self.btnGames)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
                //            case 2:
                //                currentVc = tryOutVc
                //                prevoiusSelectedButton = btnTryout
                //                setSliderPosition(button: self.btnTryout)
                //                subViewLocationFilter.isHidden = false
                //                lblScreenTitle.isHidden = true
                
            case 2:
                
                currentVc = fieldVc
                prevoiusSelectedButton = btnFields
                setSliderPosition(button: self.btnFields)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                btnGLiveFilter?.isHidden = !GLiveConstants.isGliveEnabled

                
            case 3:
                
                currentVc = playerVC
                prevoiusSelectedButton = btnPlayer
                setSliderPosition(button: self.btnPlayer)
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                btnGLiveFilter?.isHidden = true
                
            case 5:
                
                currentVc = academyVC
                prevoiusSelectedButton = btnAcademies
                setSliderPosition(button: self.btnAcademies)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            default: break
                
            }
            
        }else if isTryoutEnabled{
            
            switch selectedIndex {
                
            case 0:
                currentVc = gamesVc
                prevoiusSelectedButton = btnGames
                subViewLocationFilter.isHidden = false
                setSliderPosition(button: self.btnGames)
                lblScreenTitle.isHidden = true
                
            case 1:
                currentVc = tryOutVc
                prevoiusSelectedButton = btnTryout
                subViewLocationFilter.isHidden = false
                setSliderPosition(button: self.btnTryout)
                lblScreenTitle.isHidden = true
                
            case 2:
                currentVc = fieldVc
                prevoiusSelectedButton = btnFields
                setSliderPosition(button: self.btnFields)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                btnGLiveFilter?.isHidden = !GLiveConstants.isGliveEnabled
                
            case 3:
                currentVc = playerVC
                prevoiusSelectedButton = btnPlayer
                setSliderPosition(button: self.btnPlayer)
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                btnGLiveFilter?.isHidden = true
                
            case 5:
                
                currentVc = academyVC
                prevoiusSelectedButton = btnAcademies
                setSliderPosition(button: self.btnAcademies)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            default: break
                
            }
            
        }else{
            
            switch selectedIndex {
                
            case 0:
                currentVc = gamesVc
                prevoiusSelectedButton = btnGames
                subViewLocationFilter.isHidden = false
                setSliderPosition(button: self.btnGames)
                lblScreenTitle.isHidden = true
                
                //            case 1:
                //                currentVc = tryOutVc
                //                prevoiusSelectedButton = btnTryout
                //                subViewLocationFilter.isHidden = false
                //                setSliderPosition(button: self.btnTryout)
                //                lblScreenTitle.isHidden = true
                
            case 1:
                currentVc = fieldVc
                prevoiusSelectedButton = btnFields
                setSliderPosition(button: self.btnFields)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                btnGLiveFilter?.isHidden = !GLiveConstants.isGliveEnabled

                
            case 2:
                currentVc = playerVC
                prevoiusSelectedButton = btnPlayer
                setSliderPosition(button: self.btnPlayer)
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                btnGLiveFilter?.isHidden = true
                
                
            case 5:
                
                currentVc = academyVC
                prevoiusSelectedButton = btnAcademies
                setSliderPosition(button: self.btnAcademies)
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
            default: break
                
            }
            
            
        }
        
        
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
    }
    
    
    //MARK: - CUSTOM METHODS
    
    func initialSetUp() {
        
        tryOutVc.isTryout = true//self.isTryout
        btnTryout.isHidden = !(UserSingleton.shared.isTryoutEnabled ?? false)
        btnWorkouts.isHidden = !UserSingleton.shared.isWorkOutEnabled
        btnAcademies.isHidden = !(UserSingleton.shared.isAcademiesEnabled ?? false)
        
        let lat = LocationManager.shared.latitude
        let lng = LocationManager.shared.longitude
        btnGLiveFilter?.isHidden = !GLiveConstants.isGliveEnabled
        
        if lat == 0.0 && lng == 0.0 {
            self.lblCityName.text = "Select location".localized
            
        } else {
            Utility.shared.calculateAddress(lat: lat, long: lng) { [weak self] (coordinates, address, _, _, _, _) in
                self?.lblCityName.text = address
                self?.playerVC.currentAddress = address
                self?.fieldVc.currentAddress = address
                self?.gamesVc.currentAddress = address
                self?.academyVC.currentAddress = address
                self?.tryOutVc.currentAddress = address
            }
        }
        
        lcConstraintsHeaderTop.constant = UIScreen.main.bounds.height >= 812 ? 24 : 0
        
        self.academyVC.isDiscoverFields = true
        self.fieldVc.isDiscoverFields = true
        self.viewSlider?.isHidden = true
        
        if isWorkoutEnabled && isTryoutEnabled{
            switch selectedIndex {
                
            case 0:
                self.isGames = false
                self.setupPagination(childVC : self.workoutVC , button : self.btnFields, sender: self.btnWorkouts )
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                
            case 1:
                self.isGames = true
                self.setupPagination(childVC : self.gamesVc , button : self.btnFields, sender: self.btnGames )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 2:
                
                self.isGames = false
                self.setupPagination(childVC : self.tryOutVc , button : self.btnFields, sender: self.btnTryout )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 3:
                self.isGames = false
                self.setupPagination(childVC : self.fieldVc , button : self.btnGames, sender: self.btnFields )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 4:
                self.isGames = false
                self.setupPagination(childVC : self.playerVC , button : self.btnGames, sender: self.btnPlayer )
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                
            case 5:
                self.isGames = false
                self.setupPagination(childVC : self.academyVC , button : self.btnGames, sender: self.btnAcademies )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            default: break
                
            }
            
        }else if isWorkoutEnabled{
            
            switch selectedIndex {
                
            case 0:
                self.isGames = false
                self.setupPagination(childVC : self.workoutVC , button : self.btnFields, sender: self.btnWorkouts )
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                
            case 1:
                self.isGames = true
                self.setupPagination(childVC : self.gamesVc , button : self.btnFields, sender: self.btnGames )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                //
                //            case 2:
                //
                //                self.isGames = false
                //                self.setupPagination(childVC : self.tryOutVc , button : self.btnFields, sender: self.btnTryout )
                //                subViewLocationFilter.isHidden = false
                //                lblScreenTitle.isHidden = true
                
            case 2:
                self.isGames = false
                self.setupPagination(childVC : self.fieldVc , button : self.btnGames, sender: self.btnFields )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 3:
                self.isGames = false
                self.setupPagination(childVC : self.playerVC , button : self.btnGames, sender: self.btnPlayer )
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                
            case 5:
                self.isGames = false
                self.setupPagination(childVC : self.academyVC , button : self.btnGames, sender: self.btnAcademies )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
            default: break
                
            }
            
        }else if isTryoutEnabled{
            
            switch selectedIndex {
                
            case 0:
                self.isGames = true
                self.setupPagination(childVC : self.gamesVc , button : self.btnFields, sender: self.btnGames )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 1:
                
                self.isGames = true
                self.setupPagination(childVC : self.tryOutVc , button : self.btnFields, sender: self.btnTryout )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 2:
                self.isGames = false
                self.setupPagination(childVC : self.fieldVc , button : self.btnGames, sender: self.btnFields )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 3:
                
                self.isGames = false
                self.setupPagination(childVC : self.playerVC , button : self.btnGames, sender: self.btnPlayer )
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                
            case 5:
                self.isGames = false
                self.setupPagination(childVC : self.academyVC , button : self.btnGames, sender: self.btnAcademies )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
            default: break
                
            }
        }else{
            
            switch selectedIndex {
                
            case 0:
                self.isGames = true
                self.setupPagination(childVC : self.gamesVc , button : self.btnFields, sender: self.btnGames )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
                //            case 1:
                //
                //                self.isGames = true
                //                self.setupPagination(childVC : self.tryOutVc , button : self.btnFields, sender: self.btnTryout )
                //                subViewLocationFilter.isHidden = false
                //                lblScreenTitle.isHidden = true
                
            case 1:
                self.isGames = false
                self.setupPagination(childVC : self.fieldVc , button : self.btnGames, sender: self.btnFields )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
                
            case 2:
                
                self.isGames = false
                self.setupPagination(childVC : self.playerVC , button : self.btnGames, sender: self.btnPlayer )
                subViewLocationFilter.isHidden = true
                lblScreenTitle.isHidden = false
                
            case 5:
                self.isGames = false
                self.setupPagination(childVC : self.academyVC , button : self.btnGames, sender: self.btnAcademies )
                subViewLocationFilter.isHidden = false
                lblScreenTitle.isHidden = true
            default: break
                
            }
            
        }
        
        
        gamesVc.fieldVC = self
        fieldVc.fieldVC = self
        academyVC.fieldVC = self
        
    
        if (isOpenNearbyCashGames){
            
            ez.runThisAfterDelay(seconds: 0.5) { [weak self] in
                self?.gamesVc.openNearbyCashGames()
            }
            
        }
        
        if (isOpenNearbyOnlineGames){
            
            ez.runThisAfterDelay(seconds: 0.5) {[weak self] in

                self?.gamesVc.openNearbyOnlineGames()
                
            }
            
        }
        
        if (isOpenOnlineGames){
            
            ez.runThisAfterDelay(seconds: 0.5) {[weak self] in

                self?.gamesVc.openOnlineGames()
                
            }
            
        }
        
        if (isOpenOnlineTryout){
            
            ez.runThisAfterDelay(seconds: 0.5) {[weak self] in

                self?.tryOutVc.openOnlineGames()
                
            }
            
        }
    }
    
    //MARK: - set position Of Slider Function
    func setSliderPosition(button : UIButton?) {
        
        btnAcademies.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
        btnFields.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
        btnGames.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
        btnTryout.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
        btnPlayer.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
        btnWorkouts.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
        
//        self.viewSlider?.translatesAutoresizingMaskIntoConstraints = true
        
//        self.viewSlider?.center.x = (button?.center.x)!//(self?.point) ?? .zero

        UIView.animate(withDuration: 0.25) { [weak self] in
            
            button?.setTitleColor(UIColor.white, for: .normal)
            
//            self?.point = self?.viewSlider?.center
//            self?.point?.x = (button?.center.x)!
            let centerPoint = L102Language.isRTL ? button?.convert(CGPoint(x: ^button?.bounds.midX, y: ^button?.bounds.midY), to: self?.view!).x : ((button?.center.x)! + 26)
            
            self?.viewSlider?.center.x = ^centerPoint//(self?.point) ?? .zero

        }
        
        self.viewSlider?.layoutIfNeeded()

    }
   
    
    //MARK: - Container Function
    func add(asChildViewController viewController: UIViewController) {
        
        addChild(viewController)
        containerViewDiscover?.addSubview(viewController.view)
        viewController.view.frame = (containerViewDiscover?.bounds)!
        
        viewController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        viewController.didMove(toParent: self)
        
    }
    
    func removeChildView() {
        
        for view in (self.containerViewDiscover?.subviews)! {
            view.removeFromSuperview()
        }
    }
    
    func setupPagination(childVC : UIViewController , button : UIButton , sender : UIButton) {
        
        if (sender == btnPlayer){
            btnGLiveFilter?.isHidden = true
        }else{
            btnGLiveFilter?.isHidden = !GLiveConstants.isGliveEnabled
        }
        
        // Hide for player section
        btnTopRanking?.isHidden = (sender != btnPlayer)
        btnElite?.isHidden = (sender != btnPlayer)
        currentVc = childVC
        setSliderPosition(button : sender)
        
        self.removeChildView()
        self.add(asChildViewController: childVC)
    }
    
    @IBAction func selectCity(_ sender: Any) {
        self.view.endEditing(true)
        ez.runThisInMainThread {
            guard let vc = R.storyboard.pickupGame.checkInPlacePickerViewController() else{return}
            vc.delegate = self
            ez.topMostVC?.presentVC(vc)
        }
        
        
        //        Utility.shared.getPlacePicker {[weak self] (coordinates, address, name, _,_,_) in
        //            self?.lblCityName?.text = address
        //            self?.fieldVc.placeChanegd(lat: coordinates.latitude, lng: coordinates.longitude, address: self?.lblCityName.text, isInFront: (/self?.selectedIndex == 1))
        //            self?.gamesVc.placeChanegd(lat: coordinates.latitude, lng: coordinates.longitude, address: self?.lblCityName.text, isInFront: (/self?.selectedIndex == 0))
        //        }
    }
    
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        
        self.lblCityName?.text = address
        self.fieldVc.placeChanegd(lat: coordinates.latitude, lng: coordinates.longitude, address: self.lblCityName.text, isInFront: (^self.selectedIndex == 1))
        self.gamesVc.placeChanegd(lat: coordinates.latitude, lng: coordinates.longitude, address: self.lblCityName.text, isInFront: (^self.selectedIndex == 0))
    }
    
    @IBAction func btnTopRankingAction() {
        
        let eliteVC =  StoryboardScene.SideMenu.eliteViewController.instantiate()
        self.pushVC(eliteVC)
    }
    
    @IBAction func gLiveFilterBtnAction(_ sender: UIButton) {
        
//    sender.isSelected = !sender.isSelected
        btnGLiveFilter?.isSelected = !(^btnGLiveFilter?.isSelected)
        
        sender.tintColor = UIColor.darkGray
        sender.setImage(^btnGLiveFilter?.isSelected ? #imageLiteral(resourceName: "ic_check_1_wt") : #imageLiteral(resourceName: "ic_check_0"), for: .normal)
        
        gamesVc.isGliveFilterEnabled = ^btnGLiveFilter?.isSelected
//        tryOutVc.isGliveFilterEnabled = sender.isSelected
        fieldVc.isGliveFilterEnabled = ^btnGLiveFilter?.isSelected
        
    }
    
    
    
}

//MARK: - Button Actions
extension DiscoverFieldsGamesViewController {
    
    
    @IBAction func actionElite(_ sender: Any) {
        
        if let vc = R.storyboard.sideMenu.topRatingsViewController() {
            self.pushVC(vc)
        }
        
    }
    
    @IBAction func btnActionTryout(_ sender: UIButton) {
        
        self.isGames = true
        setupPagination(childVC : self.tryOutVc , button : prevoiusSelectedButton!, sender: sender)
        prevoiusSelectedButton = sender
        
        if isWorkoutEnabled && isTryoutEnabled{
            selectedIndex = 2
        }else {
            selectedIndex = 1
        }
        
        subViewLocationFilter.isHidden = false
        lblScreenTitle.isHidden = true
        
    }
    
    
    @IBAction func btnGames(_ sender: UIButton) {
        self.isGames = true
        setupPagination(childVC : self.gamesVc , button : prevoiusSelectedButton!, sender: sender)
        prevoiusSelectedButton = sender
        
        if isWorkoutEnabled{
            selectedIndex = 1
        }else{
            selectedIndex = 0
        }
        
        //        if isWorkoutEnabled{
        //            selectedIndex = 1
        //        }else{
        //            selectedIndex = 0
        //        }
        
        subViewLocationFilter.isHidden = false
        lblScreenTitle.isHidden = true
    }
    
    @IBAction func btnActionWorkout(_ sender: UIButton) {
        self.isGames = false
        
        
        self.setupPagination(childVC : self.workoutVC , button : prevoiusSelectedButton!, sender: sender )
        prevoiusSelectedButton = sender
        
        selectedIndex = 0
        
        
        subViewLocationFilter.isHidden = true
        lblScreenTitle.isHidden = false
    }
    
    @IBAction func btnActionAcademies(_ sender: UIButton) {
        
        self.isGames = false
        self.academyVC.isDiscoverFields = true
        
        self.setupPagination(childVC : self.academyVC , button : prevoiusSelectedButton!, sender: sender )
        prevoiusSelectedButton = sender
        
        selectedIndex = 5
     
        subViewLocationFilter.isHidden = false
        lblScreenTitle.isHidden = true
    }
    
    @IBAction func btnFields(_ sender: UIButton) {
        
        self.isGames = false
        self.fieldVc.isDiscoverFields = true
        
        
        self.setupPagination(childVC : self.fieldVc , button : prevoiusSelectedButton!, sender: sender )
        prevoiusSelectedButton = sender
        
        if isWorkoutEnabled && isTryoutEnabled{
            selectedIndex = 3
        }else if isWorkoutEnabled || isTryoutEnabled{
            selectedIndex = 2
        }else{
            selectedIndex = 1
        }
        
        //        if isWorkoutEnabled{
        //            selectedIndex = 2
        //        }else{
        //            selectedIndex = 1
        //        }
        
        subViewLocationFilter.isHidden = false
        lblScreenTitle.isHidden = true
    }
    
    @IBAction func actionBtnPlayer(_ sender: UIButton) {
        
        self.isGames = false
        self.setupPagination(childVC : self.playerVC , button : prevoiusSelectedButton!, sender: sender )
        prevoiusSelectedButton = sender
        
        if isWorkoutEnabled && isTryoutEnabled{
            selectedIndex = 4
        }else if isWorkoutEnabled || isTryoutEnabled{
            selectedIndex = 3
        }else{
            selectedIndex = 2
        }
        
        
        //        if isWorkoutEnabled{
        //            selectedIndex = 3
        //        }else{
        //            selectedIndex = 2
        //        }
        
        subViewLocationFilter.isHidden = true
        lblScreenTitle.isHidden = false
    }
    
    @IBAction func btnSearch(_ sender: UIButton) {
        
        
        
    }
    
    
    func apiGetAllCities(shouldOpenList: Bool) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getAllCites , completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? LocationModal else {return}
                guard var arr = responses.data else {return}
                
                let model = LanguageHandlerString.init()
                model._id = nil
                model.ar = "الكل"
                model.en = "All"
                
                arr.insert(model, at: 0)
                self?.arrCityListing = arr
                
                if self?.cityId == nil {
                    
                    self?.lblCityName.text = L102Language.isRTL ? model.ar : model.en
                    
                } else {
                    
                    guard let arr = self?.arrCityListing else {return}
                    
                    for model in arr {
                        
                        if self?.cityId == model._id {
                            self?.lblCityName.text = L102Language.isRTL ? model.ar : model.en
                        }
                    }
                }
                
                if shouldOpenList, !arr.isEmpty {
                    self?.configurePickerViews(array: arr)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func configurePickerViews(array : [LanguageHandlerString]) { 
        var textField: UITextField? = self.view.viewWithTag(-455) as? UITextField
        if textField == nil {
            textField = UITextField(frame: CGRect.init(x: -1, y: 0, width: 1, height: 1))
            textField?.tag = -455
            textField?.delegate = self
            self.view.addSubview(textField!)
        }
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        lblCityName?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        cityId = array[0]._id
        self.pickerView.selectRow(0, inComponent: 0, animated: false)
        
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            
            guard let item = item as? LanguageHandlerString else {return}
            self?.lblCityName?.text = L102Language.isRTL ? item.ar : item.en
            self?.cityId = item._id
        })
    }
}

extension DiscoverFieldsGamesViewController {
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField.tag == -455 {
            //playerVC.cityChanegd(cityId: self.cityId)
        }
    }
}
