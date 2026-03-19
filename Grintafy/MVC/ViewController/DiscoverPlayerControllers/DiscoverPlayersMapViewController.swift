//
//  DiscoverPlayersMapViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/7/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import Alamofire
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class DiscoverPlayersMapViewController: BaseViewController, FilterDelegateImplemented , SortingDelegateImplemented, PlayerListTableViewCellDelegate, ProfileVcDelegate, GMSMapViewDelegate, CheckInPlacePickerViewControllerDelegate {
    
    //MARK:-Outlets
    @IBOutlet weak var mapView: GMSMapView!
    @IBOutlet weak var collectionViewDiscoverPlayerMap: UICollectionView!
    @IBOutlet var redDot: UIView!
    @IBOutlet var lblCityName: UILabel!
    @IBOutlet var activityIndicator: UIActivityIndicatorView!
    let disposeBag = DisposeBag()
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnList: UIButton!
    @IBOutlet weak var btnSort: UIButton!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet var vwMenuList: UIView!
    
    @IBOutlet weak var map: GMSMapView!
    
    //MAKR: - Property
    var playerListDataSource : CollectionViewDataSource?
    var arrayPlayerList = [PlayerData]()
    var index : Double  = 1.0
    var dictFiltersApplied : PlayerFilterData?
    var sortType = 0
    var cityId: String?
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var isRedDotHidden = true
    private var heatmapLayer: GMUHeatmapTileLayer!
    private var gradientColors = [UIColor.colorLightGreen, UIColor.red]
    private var gradientStartPoints = [0.2, 1.0] as? [NSNumber]
    var shouldShowLoader = true
    var shouldLoadMapData = true
    var isLoadingNext = false
    var isFirstTime = true
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        btnList.setImage(AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_switch_map_dark_list_new") :  #imageLiteral(resourceName: "ic_switch_list") , for: .normal)
        btnSort.setImage(AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_switch_sort_dark") :  #imageLiteral(resourceName: "ic_switch_sort") , for: .normal)
        btnFilter.setImage(AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_switch_filter_dark") :  #imageLiteral(resourceName: "ic_switch_filter") , for: .normal)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwMenuList.rx.backgroundColor))
            
            //            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnViewSort.rx.backgroundColor))
            
            .disposed(by: self.disposeBag)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        
        initialSetUp()
        
        heatmapLayer = GMUHeatmapTileLayer()
        self.heatmapLayer.map = self.mapView
        heatmapLayer.radius = 80
        heatmapLayer.gradient = GMUGradient(colors: gradientColors,
                                            startPoints: gradientStartPoints!,
                                            colorMapSize: 256)
        heatmapLayer.opacity = 0.8
//        heatmapLayer.maximumZoomIntensity = UInt(15.0)
        mapView.animate(to: GMSCameraPosition.init(target: CLLocationCoordinate2D.init(latitude: self.lat, longitude: self.lng), zoom: 6.0, bearing: CLLocationDirection(), viewingAngle: 0.0))
        //recentreMapView()
        //mapView.animate(toZoom: 6.0)
        
        mapView.enableTheme()
        Utility.shared.calculateAddress(lat: lat, long: lng) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
            if !(city?.isEmpty ?? true) {
                self?.lblCityName.text = fullAddress
            } else {
                self?.lblCityName.text = "\(coordinates.latitude),\(coordinates.longitude)"
            }
        }
        
        configureCollectionViewForPlayers()
        apiDiscoverCall()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    }
    
    //MARK : - Method's
    func  initialSetUp() {
        mapView.delegate = self
        mapView.mapType = .normal
        redDot.isHidden = isRedDotHidden
        self.collectionViewDiscoverPlayerMap.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
    }
    
    func recentreMapView() {
        DispatchQueue.main.async {[weak self] in
            self?.view.layoutIfNeeded()
            let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^self?.lat, longitude: ^self?.lng))
            //self?.mapView.animate(with: camera)
            //self?.mapView.animate(to: GMSCameraPosition.init(target: CLLocationCoordinate2D.init(latitude: /self?.lat, longitude: /self?.lng), zoom: 6.0, bearing: CLLocationDirection(), viewingAngle: 0.0))
            self?.mapView.moveCamera(camera)
        }
    }
    
    @IBAction func btnCurrentLocationAction() {
        if let location = LocationManager.shared.currentLoc {
            let camera = GMSCameraPosition.init(target: location.coordinate, zoom: 6.0, bearing: CLLocationDirection(), viewingAngle: 0.0)
            mapView.animate(to: camera)
        }
        
        //        mapView.animate(to: GMSCameraPosition.init(target: CLLocationCoordinate2D.init(latitude: self.lat, longitude: self.lng), zoom: 6.0, bearing: CLLocationDirection(), viewingAngle: 0.0))
    }
    
    @IBAction func toggleMapOptions(_ sender: Any) {
        mapView.mapType = (mapView.mapType == .satellite) ? .normal : .satellite
    }
    
    //MARK: -
    func configureCollectionViewForPlayers() {
        
        playerListDataSource = CollectionViewDataSource(items: nil, collectionView: collectionViewDiscoverPlayerMap, cellIdentifier: CellIdentifiers.PopularPlayerCell.rawValue, headerIdentifier: "", cellHeight: 212.0, cellWidth: Screen.WIDTH - 60, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let item  = item as? PlayerData, let indexPath = indexPath else {return}
            (cell as? PopularPlayerCell)?.isFromMap = true
            (cell as? PopularPlayerCell)?.modelData = item
            (cell as? PopularPlayerCell)?.delegate = self
            (cell as? PopularPlayerCell)?.configureCell(model: item, indexPath: indexPath, myCreatedGameCount: 0)
            
            
            
            (cell as? PopularPlayerCell)?.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            (cell as? PopularPlayerCell)?.btnInvite.setTitleColor(AppMode.isDarkMode ? .white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) , for: .normal)
            (cell as? PopularPlayerCell)?.btnFollow.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
            (cell as? PopularPlayerCell)?.btnFollow.borderColor = .clear
            (cell as? PopularPlayerCell)?.btnInvite.setBackgroundColor(AppMode.isDarkMode ? .clear : .clear , forState: .normal)
            (cell as? PopularPlayerCell)?.lblPlayerPosition.textColor = .black
            (cell as? PopularPlayerCell)?.lblStatsDisplay[0].textColor = AppMode.isDarkMode ? .white :  #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
            (cell as? PopularPlayerCell)?.lblStatsDisplay[1].textColor = AppMode.isDarkMode ? .white :  #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
            (cell as? PopularPlayerCell)?.lblStatsDisplay[2].textColor = AppMode.isDarkMode ? .white :  #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
            (cell as? PopularPlayerCell)?.lblStatsDisplay[3].textColor = AppMode.isDarkMode ? .white :  #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
            
            
            themeService.rx
                .bind({ $0.discoverCreateGameBackgoundColor }, to: (((cell as? PopularPlayerCell)?.viewBg.rx.backgroundColor)!))
                //                .bind({ $0.discoverHorizontalVerticalLineColor }, to: (((cell as? PopularPlayerCell)?.vwHorizontalLine.rx.backgroundColor)!))
                //                .bind({ $0.discoverHorizontalVerticalLineColor }, to: (((cell as? PopularPlayerCell)?.vwVerticalLine.rx.backgroundColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblPlayerName.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblCityAndAge.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblRatingCount.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblRatingValue?.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblPlayerGoals.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblPlayerAssists.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblNutmegs.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblGameCount.rx.textColor)!))
                //                .bind({ $0.editProfileButtonTitleColor }, to: (((cell as? PopularPlayerCell)?.lblPlayerPosition.rx.borderColor)!))
                .bind({ $0.editProfileButtonBackgroundColor }, to: (((cell as? PopularPlayerCell)?.lblPlayerPosition.rx.backgroundColor)!))
                .disposed(by: self!.disposeBag)
            
           
            
            
            }, aRowSelectedListener: {[weak self] (indexPath, item) in
                
                if  let model =  item as? PlayerData  {
                    EventsManager.logEvent(withNameString: "ActivePlayerTapped", infoDictionary: [ "playerName" : ^model.fullName])
                    self?.openOtherUserProfile(model: model , indexPath : indexPath)
                }
                
            }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
                
                let offset = scrollView.contentOffset
                
                let shouldLoadnext = L102Language.isRTL ? (offset.x < -20 && offset.x > -30) : (offset.x > (scrollView.contentSize.width - (UIScreen.main.bounds.width - 25)))
                
                if  shouldLoadnext && !(^self?.isLoadingNext) {
                    self?.isLoadingNext = true
                    self?.index = ^self?.index + 1.0
                    self?.apiDiscoverCall()
                }
                
                
        })
        
        collectionViewDiscoverPlayerMap?.delegate   = playerListDataSource
        collectionViewDiscoverPlayerMap?.dataSource = playerListDataSource
    }
    
    //MARK: - Filter Delegate
    func filterApplied(item: PlayerFilterData?, isDefault: Bool) {
        
        index = 1.0
        redDot.isHidden = isDefault
        self.dictFiltersApplied = item
        self.cityId = item?.cityId
        self.playerListDataSource?.items = [PlayerData]()
        self.arrayPlayerList = [PlayerData]()
        self.collectionViewDiscoverPlayerMap.reloadData()
        self.collectionViewDiscoverPlayerMap.contentOffset = .zero
        self.shouldShowLoader = true
        self.apiDiscoverCall()
    }
    
    //MARK: - Sort Delegate
    func sortingApplied(type: String?) {
        
        index = 1.0
        self.playerListDataSource?.items = []
        self.arrayPlayerList = [PlayerData]()
        self.sortType = type?.toInt() ?? 0
        self.apiDiscoverCall()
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
        //            self?.lat = coordinates.latitude
        //            self?.lng = coordinates.longitude
        //            self?.index = 1.0
        //            self?.playerListDataSource?.items = []
        //            self?.arrayPlayerList = [PlayerData]()
        //            self?.collectionViewDiscoverPlayerMap.reloadData()
        //            self?.collectionViewDiscoverPlayerMap.contentOffset = .zero
        //            self?.recentreMapView()
        //            self?.shouldShowLoader = true
        //            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: {
        //                self?.apiDiscoverCall()
        //            })
        //        }
    }
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        self.lblCityName?.text = address
        self.lat = coordinates.latitude
        self.lng = coordinates.longitude
        self.index = 1.0
        self.playerListDataSource?.items = []
        self.arrayPlayerList = [PlayerData]()
        self.collectionViewDiscoverPlayerMap.reloadData()
        self.collectionViewDiscoverPlayerMap.contentOffset = .zero
        self.recentreMapView()
        self.shouldShowLoader = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: {
            self.apiDiscoverCall()
        })
    }
    
    //MARK: - open User Profile
    func openOtherUserProfile(model: PlayerData? , indexPath : IndexPath?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = model?._id
        vc.delegate = self
        vc.indexPath = indexPath
        self.pushVC(vc)
    }
    
    //MARK: Profile delegate
    func updateModelForFollowOrFollowing(value: Bool, indexPath: IndexPath?) {
        
    }
    
    func inviteAndFollowPlayer(type : Int? , model : PlayerData? , indexPath: IndexPath?) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if type == 0 {
            
            guard let indexPath = indexPath else {return}
            let model = self.arrayPlayerList[indexPath.item]
            
            if model.isFollowing == true {
                
                UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToUnfollow".localized, buttonText: "buttonTitle.unfollow".localized) { [weak self] in
                    
                    model.isFollowing = false
                    //                    self?.tableViewDiscoverPlayer.reloadRows(at: [indexPath], with: .none)
                    self?.playerListDataSource?.items = self?.arrayPlayerList
                    self?.collectionViewDiscoverPlayerMap?.reloadData()
                    self?.apiFollow(isFollow :  "0", otherUserId: model._id)
                }
                
            } else {
                
                model.isFollowing = true
                
                //                tableViewDiscoverPlayer.reloadRows(at: [indexPath], with: .none)
                playerListDataSource?.items = arrayPlayerList
                collectionViewDiscoverPlayerMap?.reloadData()
                self.apiFollow(isFollow : "1" , otherUserId: model._id)
            }
            
        } else if type == 2 { //Share User Profile
            
            guard let userID = model?._id else  {return}
            GIFLoader.shared.showGIFLoaderXib()
            let text = L102Language.isRTL ? "سلام، شوف الملف الرياضي للاعب هذا في قرنتافاي ، شكله لعيب! ممكن نطلبه يلعب معنا تمرين او مباراه عبر التطبيق✊🏼" : "Hey, check out this player’s profile on Grintafy, we could invite him for a pickup game through the app , he seems good ✊🏼".localized
            self.CreateBranchIOLink(type: DeeplinkType.userProfileShare.rawValue , id : userID, txt: text)
            
        } else {
            
            let vc = StoryboardScene.DiscoverPlayer.gameListViewController.instantiate()
            vc.playerId = model?._id
            pushVC(vc)
        }
    }
    
    func apiDiscoverCall() {
        
//        let type = self.sortType.toString == "" ? nil : self.sortType.toString
//        let minAge = (dictFiltersApplied?.minAge ?? 0.0) == 0 ? nil : dictFiltersApplied?.minAge
//        let maxAge = (dictFiltersApplied?.maxAge ?? 0.0) == 0 ? nil : dictFiltersApplied?.maxAge
//        let minRating = (dictFiltersApplied?.minRating ?? 0.0) == 0 ? nil : dictFiltersApplied?.minRating
//        let minAge = (dictFiltersApplied?.minAge ?? 0.0) == 0 = nil : dictFiltersApplied?.minAge
        
        self.apiDiscoverPlayer(router: DiscoverPlayerEndPoint.discoverPlayerV3(pageNo: self.index.toInt , lat: self.lat, lng: self.lng, type: self.sortType.toString, minAge: redDot.isHidden ? nil : ^dictFiltersApplied?.minAge?.toInt, maxAge: redDot.isHidden ? nil : ^dictFiltersApplied?.maxAge?.toInt, minRating: redDot.isHidden ? nil : dictFiltersApplied?.minRating?.rounded(toPlaces: 2), maxRating: redDot.isHidden ? nil : dictFiltersApplied?.maxRating?.rounded(toPlaces: 2), minRatingNumber: redDot.isHidden ? nil : dictFiltersApplied?.minRatingNumber?.toInt, maxRatingNumber: redDot.isHidden ? nil : dictFiltersApplied?.maxRatingNumber?.toInt, minGameNumber: redDot.isHidden ? nil : ^dictFiltersApplied?.minGameNumber?.toInt, maxGameNumber: redDot.isHidden ? nil : ^dictFiltersApplied?.maxGameNumber?.toInt, minGoals: redDot.isHidden ? nil : ^dictFiltersApplied?.minGoals?.toInt, maxGoals: redDot.isHidden ? nil : ^dictFiltersApplied?.maxGoals?.toInt, minAssists: redDot.isHidden ? nil : ^dictFiltersApplied?.minAssists?.toInt, maxAssists: redDot.isHidden ? nil : ^dictFiltersApplied?.maxAssists?.toInt, primaryPosition: redDot.isHidden ? nil : dictFiltersApplied?.primaryPosition, secondaryPosition: redDot.isHidden ? nil : dictFiltersApplied?.secondaryPosition, cityId: cityId, isMap: shouldLoadMapData))
    }
    
    //MARK: - APi's
    
    // Collection Handling
    func setTableViewBgView () {
        
        if (^self.arrayPlayerList.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = UIColor.white//.darkGray
            emptyLabel.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            self.collectionViewDiscoverPlayerMap.backgroundView = emptyLabel
            
            self.playerListDataSource?.items = []
            self.collectionViewDiscoverPlayerMap.reloadData()
            
        } else {
            self.collectionViewDiscoverPlayerMap.backgroundView = nil
        }
    }
    
    func apiDiscoverPlayer(router : Router) {
        APIManager.shared.request(with: router , completion: {[weak self] (response) in
            self?.shouldShowLoader = false
            self?.isLoadingNext = false
            self?.isFirstTime = false
            
            switch response {
            case .success(let responseValue):
                
                
                self?.setTableViewBgView()
                self?.activityIndicator.stopAnimating()
                guard let responses = responseValue  as? DiscoverPlayerModel else {
                    if ^self?.index > 1.0 {
                        self?.index -= 1.0
                    }
                    return
                }
                
                guard let arr = responses.data?.arrPlayerData else {
                    if ^self?.index > 1.0 {
                        self?.index -= 1.0
                    }
                    return
                }
                var peviousIndex = ^self?.arrayPlayerList.count - 1
                
                if(^self?.arrayPlayerList.count == 0 || ^self?.index == 1) {
                    self?.arrayPlayerList = arr
                    peviousIndex = 0
                } else {
                    arr.forEach({ (element) in
                        self?.arrayPlayerList.append(element)
                    })
                }
                
                self?.collectionViewDiscoverPlayerMap.isHidden = ^self?.arrayPlayerList.isEmpty
                
                self?.playerListDataSource?.items = self?.arrayPlayerList
                self?.collectionViewDiscoverPlayerMap.endFooterRefreshing()
                self?.collectionViewDiscoverPlayerMap.reloadData()
                if ^self?.arrayPlayerList.count > peviousIndex {
                    self?.collectionViewDiscoverPlayerMap.scrollToItem(at: IndexPath.init(item: peviousIndex, section: 0), at: .centeredHorizontally, animated: false)
                }
                
                if ^self?.index == 1.0 {
                    //                    if L102Language.isRTL {
                    //                        let offsetX1: CGFloat = (/self?.collectionViewDiscoverPlayerMap?.contentSize.width - /self?.collectionViewDiscoverPlayerMap?.frame.size.width)
                    //                        //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
                    //                        self?.collectionViewDiscoverPlayerMap.contentOffset = CGPoint.init(x: offsetX1, y: 0)
                    //                    } else {
                    //                        self?.collectionViewDiscoverPlayerMap.contentOffset = .zero
                    //                    }
                }
                
                if let mapData = responses.data?.mapData, !mapData.isEmpty {
                    self?.shouldLoadMapData = false
                    var heatMapList = [GMUWeightedLatLng]()
                    
                    mapData.forEach() { obj in
                        let coords = GMUWeightedLatLng(coordinate: CLLocationCoordinate2DMake(obj.lat, obj.lng), intensity: 1.0)
                        heatMapList.append(coords)
                    }
                    DispatchQueue.main.async {[weak self] in
                        self?.heatmapLayer.weightedData = heatMapList
//                        self?.heatmapLayer.fadeIn = false
                        self?.heatmapLayer.map = self?.mapView
                        self?.heatmapLayer.clearTileCache()
                        self?.mapView.animate(toZoom: 6.1)
                    }
                }
                
            case.failure(let str, let msg):
                if ^self?.index > 1.0 {
                    self?.index -= 1.0
                }
                if str != "cancelled" { //not if cancelled
                    self?.activityIndicator.stopAnimating()
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
            }
            }, loader: isFirstTime)
        
    }
    
    //MRK: - Api's apiFollow
    func apiFollow (isFollow : String? , otherUserId : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: otherUserId, notificationId: nil) , completion: { (response) in
            
            switch response {
                
            case .success(_):
                // Post Notification to refresh Slide Screen Data
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
    }
    
    
    @IBAction func actionMapSortOrFilter(_ sender: UIButton) {
        
        switch sender.tag {
            
        case 1:
            break
            
        case 2:
            let sortVC   = StoryboardScene.DiscoverPlayer.discoverPlayerSortViewController.instantiate()
            sortVC.delegate = self
            sortVC.selectedIndex = IndexPath(row: self.sortType, section: 0)
            pushVC(sortVC)
            
        default:
            let filterVC   = StoryboardScene.DiscoverPlayer.discoverPlayerFilterViewController.instantiate()
            filterVC.dictFiltersApplied = self.dictFiltersApplied
            filterVC.delegate = self
            pushVC(filterVC)
        }
    }
    
    func mapView(_ mapView: GMSMapView, idleAt position: GMSCameraPosition) {
        print("ewfwefewfewf")
        
        if self.lat == position.target.latitude && self.lng == position.target.longitude {
            return
        }
        self.lat = position.target.latitude
        self.lng = position.target.longitude
        self.index = 1.0
        self.cityId = nil
        self.playerListDataSource?.items = []
        self.arrayPlayerList = [PlayerData]()
        self.collectionViewDiscoverPlayerMap.reloadData()
        self.collectionViewDiscoverPlayerMap.contentOffset = .zero
        Alamofire.Session.default.session.getAllTasks { [weak self](tasks) in
            DispatchQueue.main.async {
                self?.activityIndicator.stopAnimating()
            }
            tasks.forEach({$0.cancel()})
        }
        activityIndicator.startAnimating()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.apiDiscoverCall()
            
        }
        
        Utility.shared.calculateAddress(lat: lat, long: lng) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
            if !(city?.isEmpty ?? true) {
                self?.lblCityName?.text = fullAddress
                
            } else {
                self?.lblCityName.text = "\(coordinates.latitude),\(coordinates.longitude)"
            }
        }
    }
    
    func mapView(_ mapView: GMSMapView, didChange position: GMSCameraPosition) {
        //        if self.lat == position.target.latitude && self.lng == position.target.longitude {
        //            return
        //        }
        //        self.lat = position.target.latitude
        //        self.lng = position.target.longitude
        //        self.index = 1.0
        //        self.cityId = nil
        //        self.playerListDataSource?.items = []
        //        self.arrayPlayerList = [PlayerData]()
        //        self.collectionViewDiscoverPlayerMap.reloadData()
        //        self.collectionViewDiscoverPlayerMap.contentOffset = .zero
        //        Alamofire.SessionManager.default.session.getAllTasks { [weak self](tasks) in
        //            DispatchQueue.main.async {
        //                self?.activityIndicator.stopAnimating()
        //            }
        //            tasks.forEach({$0.cancel()})
        //        }
        //        activityIndicator.startAnimating()
        //
        //        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
        //                    self.apiDiscoverCall()
        //
        //        }
        //
        //        Utility.shared.calculateAddress(lat: lat, long: lng) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
        //            if !(city?.isEmpty ?? true) {
        //                self?.lblCityName?.text = fullAddress
        //
        //            } else {
        //                self?.lblCityName.text = "\(coordinates.latitude),\(coordinates.longitude)"
        //            }
        //        }
    }
    
    
}
