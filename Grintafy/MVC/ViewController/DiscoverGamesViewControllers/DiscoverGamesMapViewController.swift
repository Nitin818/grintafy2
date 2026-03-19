//
//  DiscoverGamesMapViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import GoogleMaps
import GooglePlaces
import EBCardCollectionViewLayout
import EZSwiftExtensions
import PullToRefreshKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol DelegateFilterFromMapVC {
    
    func filterAppliedFromMapVC(sortType : String?, minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String? , date : String? , gameType : String?,paymentType:String?,pinned:Bool?)
}

class DiscoverGamesMapViewController:  BaseViewController , GMSMapViewDelegate ,  GMUClusterManagerDelegate , UICollectionViewDelegate , DelegateSortingImplemented , DelegateFilterImplemented , UltraWeekCalendarDelegate, CheckInPlacePickerViewControllerDelegate  {
    
    //MARK:-Outlets
    
    @IBOutlet weak var mapView: GMSMapView!
    @IBOutlet weak var collectionViewDiscoverGameMap: UICollectionView!
    @IBOutlet var redDot: UIView!
    @IBOutlet var lblCityName: UILabel!
    let disposeBag = DisposeBag()
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnList: UIButton!
    @IBOutlet weak var btnSort: UIButton!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet var vwMenuList: UIView!

    //MARK:-Properties
    var dictFiltersApplied : (minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String?, date : String? , gameType : String?,paymentType:String?,pinned:Bool?)
    
    let sortVC   = StoryboardScene.DiscoverGamesFields .discoverGamesSortViewController.instantiate()
    var filterVC = StoryboardScene.DiscoverGamesFields.discoverGamesFiltersViewController.instantiate()
    
    var mapViewGamesData : (arrMapViewGamesData :[DiscoverGameData]? , pageNo : Double?)
    
    var mapCollectionDataSource : CollectionViewDataSource?
    var selctedCoordinates : CLLocationCoordinate2D?
    var clusterManager     : GMUClusterManager?
    var isSortingApplied   = false
    var isGliveFilterEnabled = false
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var currentAddress: String?
    var isRedDotHidden = true
    var selectedIndex = 0
    
    var delegate : DelegateFilterFromMapVC?
    var sortType : String?
    var index    = 1.0
    
    var calenderView : UltraWeekCalendar?
    var isTryout:Bool = false
    var isFromFDL = false
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        btnList.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_list") : #imageLiteral(resourceName: "ic_switch_map_dark_list_new")) : #imageLiteral(resourceName: "ic_switch_list") , for: .normal)
        btnSort.setImage(AppMode.isDarkMode ?  (isFromFDL ? #imageLiteral(resourceName: "ic_sortby") : #imageLiteral(resourceName: "ic_switch_sort_dark")) : #imageLiteral(resourceName: "ic_switch_sort") , for: .normal)
        btnFilter.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_filter-1") : #imageLiteral(resourceName: "ic_switch_filter_dark")) : #imageLiteral(resourceName: "ic_switch_filter") , for: .normal)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnViewSort.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (vwMenuList.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        }

    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()

        lblCityName.text = currentAddress
        
        intialSetUp()
        
        mapView.enableTheme()
        setupMap(array: mapViewGamesData.arrMapViewGamesData)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        setupCollectionView()
    }
    
    func recentreMapView() {
        mapView.animate(to: GMSCameraPosition.init(target: CLLocationCoordinate2D.init(latitude: self.lat, longitude: self.lng), zoom: 6.0, bearing: CLLocationDirection(), viewingAngle: 0.0))
    }
    
    //MARK:- Initial Setup
    
    func intialSetUp() {
        
        redDot.isHidden = isRedDotHidden
        sortVC.delegate   = self
        filterVC.delegate = self
        filterVC.isTryout = self.isTryout
        self.mapView.mapType = .normal
        self.mapView.isMyLocationEnabled = true
//        self.mapView.settings.myLocationButton = true



        //guard let arrfieldLocation = mapViewGamesData.arrMapViewGamesData?[0].location else {return}
    
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        self.apiDiscoverGamesListing(router: GameEndPoint.discoverGame(minPrice: nil, maxPrice: nil, minAge: nil, maxAge: nil, minDistance: nil, maxDistance: nil, gameDate: nil, matchType: nil, type: nil , pageNo: 0.0  , gameType : nil, offset: String(format:"%i", dateOffset), lat: self.lat, lng: self.lng, glive: isGliveFilterEnabled, screen: nil, tryOut: isTryout, paymentType: dictFiltersApplied.paymentType,noPromo: UserSingleton.shared.currentSelectedPromoId != nil, fdl: isFromFDL, pinned: dictFiltersApplied.pinned))
        
        self.setUpWeekCalender()
    }
    
    //MARK:- Setup Collection View Layout
    
    func setupCollectionView() {
        
        var anOffset: UIOffset = UIOffset.zero
        anOffset = UIOffset(horizontal: 32, vertical: 8)
        
        guard let layout = collectionViewDiscoverGameMap.collectionViewLayout as? EBCardCollectionViewLayout else {return}
        
        layout.layoutType = EBCardCollectionLayoutType.horizontal
        layout.offset = anOffset
        guard let arrayDiscoverGame = self.mapViewGamesData.arrMapViewGamesData else {return}
        self.configureMapCollectionView(arr : arrayDiscoverGame)
    }
    
    func setUpWeekCalender () {
        
        let today = Date()
        let calender = Calendar.init(identifier: .gregorian)
        
        var offsetComponent = DateComponents.init()
        offsetComponent.weekOfYear = 2
        let nextDate = calender.date(byAdding: offsetComponent, to: today, wrappingComponents: false)
        
        let YValue: CGFloat = 104 + (UIScreen.main.bounds.height >= 812 ? 44.0 : 20.0)
        
        calenderView = UltraWeekCalendar.init(frame: .init(x: mapView.frame.origin.x, y: YValue, w: Screen.WIDTH, h: 56))

        calenderView?.backgroundColor = UIColor.black
        calenderView?.dayScrollBGColor = UIColor.black
        calenderView?.dayNameTextColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        calenderView?.dayNumberTextColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        calenderView?.fixedMonthLabelWidth = 40
        calenderView?.languageLocale = Locale.init(identifier: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        calenderView?.isRTL =  L102Language.isRTL
        
        calenderView?.startDate = today
        calenderView?.monthBGColor = UIColor.red
        calenderView?.endDate = nextDate
        calenderView?.delegate = self
        
        self.view.addSubview(calenderView!)
    }
    
    
    // MARK:- Setup Cluster Map
    
    func setupMap(array : [DiscoverGameData]?) {
        
        if (^array?.count != 0) {
            
            let iconGenerator = GMUDefaultClusterIconGenerator()
            let algorithm = GMUNonHierarchicalDistanceBasedAlgorithm()
            
            let renderer = GMUDefaultClusterRenderer(mapView: mapView, clusterIconGenerator: iconGenerator)
            clusterManager = GMUClusterManager(map: mapView, algorithm: algorithm, renderer: renderer)
            guard let latitude = array?[0].location?[1] , let  longitude = array?[0].location?[0] else {return}

        self.mapView.moveCamera(GMSCameraUpdate.setCamera(GMSCameraPosition.camera(withTarget:CLLocationCoordinate2DMake(CLLocationDegrees(latitude), CLLocationDegrees(longitude)),zoom: 14)))
            
            self.selctedCoordinates = CLLocationCoordinate2D.init(latitude: latitude , longitude: longitude)
            generateClusterItems(SelectedPosition: selctedCoordinates)
            
            clusterManager?.cluster()
            clusterManager?.setDelegate(self, mapDelegate: self)
            self.collectionViewDiscoverGameMap.reloadData()
            
        } else {
            
            let iconGenerator = GMUDefaultClusterIconGenerator()
            let algorithm = GMUNonHierarchicalDistanceBasedAlgorithm()
            
            let renderer = GMUDefaultClusterRenderer(mapView: mapView, clusterIconGenerator: iconGenerator)
            clusterManager = GMUClusterManager(map: mapView, algorithm: algorithm, renderer: renderer)
            clusterManager?.cluster()
            clusterManager?.setDelegate(self, mapDelegate: self)
        }
    }
    
    
    //MARK:- Configure Collection Cell
    func configureMapCollectionView(arr : [DiscoverGameData]) {
        collectionViewDiscoverGameMap.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
        mapCollectionDataSource = CollectionViewDataSource.init(items: arr , collectionView: collectionViewDiscoverGameMap, cellIdentifier: CellIdentifiers.DiscoverGameMapCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 18.0 , cellWidth: Screen.WIDTH - 8, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? DiscoverGameMapCollectionViewCell else { return }
            cell.isFromFDL = self.isFromFDL
            cell.delegate = self
            cell.indexPath = indexPath
//            cell.viewSelectedGame.backgroundColor = indexPath?.row == self.selectedIndex ?  #colorLiteral(red: 0.297908932, green: 0.4074500203, blue: 0.2039215686, alpha: 1) : .clear
            cell.offsetWidth?.constant = indexPath?.row == self.selectedIndex ? 8 : 2
            cell.item = item as? DiscoverGameData
            cell.contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
            if let model = item as? DiscoverGameData , let indexPath =  indexPath{
                cell.configureMapViewGameCell(model: model , indexPath: indexPath)
                let title = (^(model.isCreator)) ? "Details".localized : (^model.keyType == 1) ? "Withdraw".localized : "Join".localized
                
                if AppMode.isDarkMode{
                    
                    cell.imgGame.borderColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
                    cell.imgGame.borderWidth = 0.0//1.0
                    
                }
                cell.btnGameOption?.setTitle(title, for: .normal)
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            if let model = self.mapCollectionDataSource?.items?[indexPath.row]  as?  DiscoverGameData{
                self.apiGetGameDetails(gameId: model._id , gameType: self.getGameType(keyType : model.keyType) , isCreator: ^model.isCreator ? "true" : "false")
            }
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
            var reverseScroll : Bool?
            let scrollOffset = scrollView.contentOffset
            let newoffSet    = scrollView.contentOffset
            
            if newoffSet.x < scrollOffset.x  {reverseScroll = true}
            else if newoffSet.x > scrollOffset.x  {reverseScroll = false}
        })
        
        mapCollectionDataSource?.scrollViewEndDraggingListener = {[weak self] (scrollView, decelerate) in
            if !(decelerate) {
                
                if let centreIndex = self?.collectionViewDiscoverGameMap.centerCellIndexPath(view: self?.collectionViewDiscoverGameMap.superview) {
                    let item = self?.mapCollectionDataSource?.items?[centreIndex.item] as? DiscoverGameData
                    let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.last, longitude: ^item?.location?.first))
                    self?.mapView.moveCamera(camera)
                    self?.mapView.animate(toZoom: 14)
                    self?.collectionViewDiscoverGameMap.backgroundColor = .clear
                }
            }
        }
        
        mapCollectionDataSource?.scrollViewEndDeceleratingListener = {[weak self] (scrollView) in
            
            if let centreIndex = self?.collectionViewDiscoverGameMap.centerCellIndexPath(view: self?.collectionViewDiscoverGameMap.superview) {
                let item = self?.mapCollectionDataSource?.items?[centreIndex.item] as? DiscoverGameData
                let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.last, longitude: ^item?.location?.first))
                self?.mapView.moveCamera(camera)
                self?.mapView.animate(toZoom: 14)
            }
        }
        self.collectionViewDiscoverGameMap.dataSource = mapCollectionDataSource
        self.collectionViewDiscoverGameMap.delegate   = mapCollectionDataSource
    }
    
    
    // Collection Handling
    func setTableViewBgView () {
        
        if (mapViewGamesData.arrMapViewGamesData?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = UIColor.white//.darkGray
            emptyLabel.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
            emptyLabel.text = isTryout ? "alert.tryout.noDataAvailable".localized : "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            self.collectionViewDiscoverGameMap.backgroundView = emptyLabel
            
            self.mapCollectionDataSource?.items = []
            self.collectionViewDiscoverGameMap.reloadData()
            
        } else {
            self.collectionViewDiscoverGameMap.backgroundView = nil
        }
    }
    
    
    //Scroll to Index
    func scollToItem(position : CLLocationCoordinate2D? ) {
        
        let index  : IndexPath = IndexPath(row : self.getIndex(position: position), section: 0)
        self.collectionViewDiscoverGameMap.scrollToItem(at: index , at: .centeredHorizontally, animated: true)
        
        self.selectedIndex = index.row
        self.collectionViewDiscoverGameMap.reloadData()
    }
    
    //MARK: - Calender Delegate
    func dateButtonClicked (){
        guard let selectedDate = self.calenderView?.selectedDate else {return}
        let dateMilliSec = selectedDate.millisecondsSince1970.toString
        
        self.dictFiltersApplied.date = dateMilliSec
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        self.apiDiscoverGamesListing(router: GameEndPoint.discoverGame(minPrice: self.dictFiltersApplied.minPrice , maxPrice: self.dictFiltersApplied.maxPrice , minAge: self.dictFiltersApplied.minAge , maxAge: self.dictFiltersApplied.maxAge , minDistance: self.dictFiltersApplied.minDistance , maxDistance: self.dictFiltersApplied.maxDistance, gameDate: self.dictFiltersApplied.date , matchType: self.dictFiltersApplied.matchType , type: self.sortType ?? nil , pageNo:  0.0  , gameType : self.dictFiltersApplied.gameType ?? nil , offset: String(format:"%i", dateOffset), lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude, glive: isGliveFilterEnabled, screen: nil,tryOut: isTryout, paymentType: dictFiltersApplied.paymentType,noPromo: UserSingleton.shared.currentSelectedPromoId != nil, fdl: isFromFDL, pinned: dictFiltersApplied.pinned))
        
    }
    
    
    
//MARK: - Api's Discover and Book a Games Listing
func apiDiscoverGamesListing(router : Router) {
    
    APIManager.shared.request(with: router , completion: { (response) in
        
        switch response {
            
        case .success(let responseValue):
            
            guard let responses = responseValue  as? DiscoverGameModel else {return}
            guard let arr = responses.data?.games else {return}
            
            self.mapViewGamesData.arrMapViewGamesData = arr
                
            
            self.setTableViewBgView()
            self.mapCollectionDataSource?.items = self.mapViewGamesData.arrMapViewGamesData
            self.collectionViewDiscoverGameMap.reloadData()
            
            if (^self.mapViewGamesData.arrMapViewGamesData?.count != 0 ){
                
                self.setupMap(array: self.mapViewGamesData.arrMapViewGamesData)
                
                guard let arrayMapViewGames = self.mapViewGamesData.arrMapViewGamesData else {return}
                self.configureMapCollectionView(arr : arrayMapViewGames)
                
                if(self.index == 1) {
                    
                    
                    guard let latitude = self.mapViewGamesData.arrMapViewGamesData?[0].location?[1] , let  longitude = self.mapViewGamesData.arrMapViewGamesData?[0].location?[0]  else {return}
                    self.selctedCoordinates = CLLocationCoordinate2D.init(latitude: latitude , longitude: longitude)
                    self.mapView.moveCamera(GMSCameraUpdate.setCamera(GMSCameraPosition.camera(withTarget:CLLocationCoordinate2DMake(CLLocationDegrees(latitude), CLLocationDegrees(longitude)),zoom: 14)))
                    
                    self.selectedIndex = 0
                    self.collectionViewDiscoverGameMap.setContentOffset(CGPoint.zero, animated: true)
                }
                
            } else {
                self.mapViewGamesData.arrMapViewGamesData = []
                self.setupMap(array: [])
            }
            
            if let centreIndex = self.collectionViewDiscoverGameMap.centerCellIndexPath(view: self.collectionViewDiscoverGameMap.superview) {
                let item = self.mapCollectionDataSource?.items?[centreIndex.item] as? DiscoverGameData
                let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.last, longitude: ^item?.location?.first))
                self.mapView.moveCamera(camera)
                self.mapView.animate(toZoom: 14)
            }
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
        
    }, loader: self.index == 1 ? true : false)
}

    // APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        //MARK:- Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                  //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    self.pushVC(vc)
                    
                } else {
                  //  let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                 //   let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                 //   vc.gameId = response.data?._id
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    self.pushVC(vc)
                }
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    
    // MARK: - GMUClusterManagerDelegate For performing Action On Tapping Cluster
    
    internal func clusterManager(_ clusterManager: GMUClusterManager, didTap cluster: GMUCluster) -> Bool {
        
        let newCamera = GMSCameraPosition.camera(withTarget: cluster.position,zoom: mapView.camera.zoom + 1)
        let update = GMSCameraUpdate.setCamera(newCamera)
        mapView.moveCamera(update)
        return false
    }
    
    
    // MARK: - GMUMapViewDelegate  For performing Action On Tapping Marker (Inside Cluster)
    
    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
        
        if let poiItem = marker.userData as? MapClusteringModel
        {
            scollToItem(position: poiItem.position)
            generateClusterItems(SelectedPosition: marker.position)
            
        } else if let clusters = (marker.userData as? GMUCluster)?.items {
            
            print(clusters.count)
        }
        return false
    }
    
    
    // MARK : - Get Index of Currently Selected Marker
    
    func getIndex( position : CLLocationCoordinate2D? ) -> Int {
        
        guard let cordinates = position else {return 0}
        for item in 0 ..< ^mapViewGamesData.arrMapViewGamesData?.count {
            
            guard let arrfieldLocation = mapViewGamesData.arrMapViewGamesData?[item].location else {return 0 }
            
            if(arrfieldLocation[1] == cordinates.latitude && arrfieldLocation[0] == cordinates.longitude) {
                selectedIndex =  item
            }
        }
        return selectedIndex
    }
    
    // MARK: - Private function for generating PoItems
    
    private func generateClusterItems(SelectedPosition : CLLocationCoordinate2D?) {
        
        clusterManager?.clearItems()
        
        guard let model = self.mapViewGamesData.arrMapViewGamesData else {return}
        
        for item in model {
            
            guard let arrLoaction = item.location else {return}
            
            if(!isSortingApplied) {
                
//                let item = MapClusteringModel(position : CLLocationCoordinate2D.init(latitude: arrLoaction[1] , longitude: arrLoaction[0]),  icon:  arrLoaction[1]
//                                              == SelectedPosition?.latitude && arrLoaction[0] == SelectedPosition?.longitude ?  (^item.premium ? #imageLiteral(resourceName: "grintafy_plus_map") : (AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_marker_green_dark") : #imageLiteral(resourceName: "ic_marker_green"))) : ^item.premium ? #imageLiteral(resourceName: "grintafy_plus_map") : #imageLiteral(resourceName: "ic_marker_grey"), view: UIView.init(x: 0, y: 0, w: 0, h: 0))
//                clusterManager?.add(item)
                
            }else {
                
                //MARK: - For Changing Markers in Map
                let view = CustomMarkerView(frame: CGRect(x: 0 , y: 0 ,width: 72,height: 40))
                let label = UILabel(frame: CGRect.init(x: 2, y: 0, w: 68, h: 30))
                label.textAlignment = NSTextAlignment.center
                label.text = self.getMarkerText(model : item)
                label.font = UIFont(name: HelperNames.fontBoldName.get(), size: 14)
                
                view.addSubview(label)
                view.backgroundColor = UIColor.clear

                
                
                
                
                if(arrLoaction[1] == SelectedPosition?.latitude && arrLoaction[0] == SelectedPosition?.longitude ){
                    
                    view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                    
                } else {
                    
                    view.backgroundColor = UIColor.white
                    label.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
                }
                
                let img =  UtilityFunctions.imageWithView(view: view)
                let items = MapClusteringModel(position: CLLocationCoordinate2DMake(arrLoaction[1], arrLoaction[0]) ,icon:img, view: UIView.init(x: 0, y: 0, w: 0, h: 0))
                
                clusterManager?.add(items)
            }
        }
    }
    
    
    // MARK: - Get Marker Text
    
    func getMarkerText(model : DiscoverGameData?) -> String {
        
        switch sortType {
            
        case "0"? , "1"?:
            return "string.SAR".localized + " " + "\(^model?.price)"
            
        case "2"?  :
            guard let distance = model?.distance else {return ""}
            return String(describing: ^Int(distance)/1000) + " " + "string.km".localized
            
        case "3"?:
            guard let date = model?.date else { return ""}
            return date.miliSecondToDateString(format: "dd MMM")
            
        default:
            return ""
        }
    }
    
    //MARK: - Delegate From Sort VC
    
    func sortingApplied(type : String?) {
        
        guard let sortType = type else {return}
        
        self.sortType = sortType
        self.isSortingApplied = true
        setupSortFilterData()
    }
    
    //MARK: - Delegate From Filter VC
    func filterApplied(minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String? , date : String? , gameType : String?, isFilterApplied: Bool,paymentType:String?,pinned:Bool?) {
        
        redDot.isHidden = !isFilterApplied
        dictFiltersApplied.pinned = pinned
        dictFiltersApplied.minPrice = minPrice
        dictFiltersApplied.maxPrice = maxPrice
        dictFiltersApplied.matchType = matchType
        dictFiltersApplied.paymentType = paymentType
        
        dictFiltersApplied.minAge = minAge
        dictFiltersApplied.maxAge = maxAge
        
        dictFiltersApplied.minDistance = minDistance
        dictFiltersApplied.maxDistance = maxDistance
        
        dictFiltersApplied.date = date
        dictFiltersApplied.gameType = gameType
        
        setupSortFilterData()
    }
    
    func filterRemoved() {
        
    }
    
    //MARK: - Setup Data After Delegates
    
    func setupSortFilterData() {
        
        self.mapCollectionDataSource?.items = []
        self.mapViewGamesData.arrMapViewGamesData = []
        self.collectionViewDiscoverGameMap.reloadData()
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        self.apiDiscoverGamesListing(router: GameEndPoint.discoverGame(minPrice: self.dictFiltersApplied.minPrice , maxPrice: self.dictFiltersApplied.maxPrice , minAge: self.dictFiltersApplied.minAge , maxAge: self.dictFiltersApplied.maxAge , minDistance: self.dictFiltersApplied.minDistance , maxDistance: self.dictFiltersApplied.maxDistance, gameDate: self.dictFiltersApplied.date , matchType: self.dictFiltersApplied.matchType , type: self.sortType ?? nil , pageNo:  0.0  , gameType : self.dictFiltersApplied.gameType ?? nil , offset: String(format:"%i", dateOffset), lat: self.lat, lng: self.lng, glive: isGliveFilterEnabled, screen: nil,tryOut:isTryout, paymentType: dictFiltersApplied.paymentType,noPromo: UserSingleton.shared.currentSelectedPromoId != nil, fdl: isFromFDL, pinned: dictFiltersApplied.pinned))
    }
    
}

//MARK: - Button Actions

extension DiscoverGamesMapViewController {
    
    @IBAction func btnGameList(_ sender: Any) {
        
        if(self.sortType == nil && self.dictFiltersApplied.minPrice == nil && self.dictFiltersApplied.maxPrice == nil && self.dictFiltersApplied.minAge == nil && self.dictFiltersApplied.maxAge == nil && self.dictFiltersApplied.minDistance == nil && self.dictFiltersApplied.maxDistance == nil && self.dictFiltersApplied.matchType == nil && self.dictFiltersApplied.gameType == nil  ) {
            
        }else {
            
            delegate?.filterAppliedFromMapVC(sortType: self.sortType, minPrice: self.dictFiltersApplied.minPrice , maxPrice: self.dictFiltersApplied.maxPrice , minAge: self.dictFiltersApplied.minAge , maxAge: self.dictFiltersApplied.maxAge , minDistance: self.dictFiltersApplied.minDistance , maxDistance: self.dictFiltersApplied.maxDistance , matchType: self.dictFiltersApplied.matchType, date: self.dictFiltersApplied.date  , gameType : self.dictFiltersApplied.gameType, paymentType: dictFiltersApplied.paymentType, pinned: dictFiltersApplied.pinned)
        }
        
        popVC()
    }
    
    @IBAction func btnSort(_ sender: Any) {
        pushVC(sortVC)
    }
    
    @IBAction func btnFilter(_ sender: Any) {
        pushVC(filterVC)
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
//            self?.currentAddress = address
//            self?.lat = coordinates.latitude
//            self?.lng = coordinates.longitude
//            self?.index = 1.0
//            self?.mapCollectionDataSource?.items = []
//            self?.mapViewGamesData.arrMapViewGamesData = []
//            self?.collectionViewDiscoverGameMap.reloadData()
//            self?.collectionViewDiscoverGameMap.contentOffset = .zero
//            self?.recentreMapView()
//            self?.setupSortFilterData()
//        }
    }
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
                    self.lblCityName?.text = address
                    self.currentAddress = address
                    self.lat = coordinates.latitude
                    self.lng = coordinates.longitude
                    self.index = 1.0
                    self.mapCollectionDataSource?.items = []
                    self.mapViewGamesData.arrMapViewGamesData = []
                    self.collectionViewDiscoverGameMap.reloadData()
                    self.collectionViewDiscoverGameMap.contentOffset = .zero
                    self.recentreMapView()
                    self.setupSortFilterData()
    }
    
    @IBAction func btnCurrentLocation() {
        if let coords = LocationManager.shared.currentLoc?.coordinate {
            let newCamera = GMSCameraPosition.camera(withTarget: coords, zoom: mapView.camera.zoom + 1)
            mapView.animate(to: newCamera)
        }
        
    }
    
    @IBAction func toggleMapOptions(_ sender: Any) {
        mapView.mapType = (mapView.mapType == .satellite) ? .normal : .satellite
    }
}

extension DiscoverGamesMapViewController : DelegateShareGamePlayer {
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, gameData: DiscoverGameData?) {

        guard let gameData = self.mapCollectionDataSource?.items?[^indexPath?.row] as? DiscoverGameData else {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        
        //"سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥"
        
        
//        "Ready for an exciting football match? \n Game name: \(/gameData.title) \n Date & Time: \(/date) \(/gameData.time) \n Click on the link for more details! Play with Grinta"
        
        
        //"Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        
        let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        self.CreateBranchIOLink(type: ^type?.rawValue , id : ^gameData._id, txt: ^text)
    }
}
        
