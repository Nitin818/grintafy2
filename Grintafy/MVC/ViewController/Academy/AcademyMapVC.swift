//
//  AcademyMapVC.swift
//  Grintafy
//
//  Created by Interns on 11/11/20.
//  Copyright © 2020 com.example. All rights reserved.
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


class AcademyMapVC: BaseViewController , GMSMapViewDelegate ,  GMUClusterManagerDelegate ,UIScrollViewDelegate , UICollectionViewDelegate ,  SortViewControllerDelegate , MapCellDelegate,CheckInPlacePickerViewControllerDelegate {

    //MARK:- Outlets
    @IBOutlet weak var mapView: GMSMapView!
    @IBOutlet weak var collectionViewMap: UICollectionView!
    @IBOutlet var redDot: UIView!
    @IBOutlet var lblCityName: UILabel!
    
    //MARK:- Properties
    
    var arrCityListing = [LanguageHandlerString]()

    var selctedCoordinates : CLLocationCoordinate2D?
    var clusterManager     : GMUClusterManager?
    var mapCollectionDataSource : CollectionViewDataSource?
    var scrollOffset  = CGPoint()
    var reverseScroll : Bool?
    var selectedIndex = 0
    
    //  var arrLocations = [(30.79,90.45),(30.19,90.45)]
    var mapViewFieldData : (isFromDiscover : Bool? ,items : [Academy]? ,dateArray : [String]?)
    var isDiscoverFields = false
    var bookAFieldData : BookingDetail?
    var dateArrayDateString : Any?
    
    var sortType : Int?
    var arrFieldDataList = [Academy]()
    var delegate : MapViewControllerDelegate?
    
    var isSortFilterApplied = false
    var isGliveFilterEnabled: Bool = false
    var isFilterApply = false

    
    // Filter PArmater
    var selectedCityId: String?
    var selectedFilter: Int?
    var selectedAgeGroup = [Int]()
    var selectedAgeGroupString: String?
    
    var selectedMaxPrice : String?
    var selectedMinPrice : String?
    
    var selectedMaxDistance : String?
    var selectedMinDistance : String?
    
    var selectedMaxSize : String?
    var selectedMinSize : String?
    
    var arrSelectedGroundType : [String]?
    var arrSelectedAmenities  : [String]?
    
    var formatedMinSize : String?
    var formatedMaxSize : String?
    var isRedDotHidden = true
    var index    = 1.0
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var currentAddress: String?
    let disposeBag = DisposeBag()
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnList: UIButton!
    @IBOutlet weak var btnSort: UIButton!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet var vwMenuList: UIView!

    var discoverFieldRouter: BookAFieldEndPoint {
        
        selectedAgeGroupString = selectedAgeGroupString == "[]" ? nil : selectedAgeGroupString

        return BookAFieldEndPoint.academiesList(lat: lat, lng: lng, minDistance: selectedMinDistance, maxDistance: selectedMaxDistance, minPrice: selectedMinPrice, maxPrice: selectedMaxPrice, type: sortType?.toString, cityId: selectedCityId, ageGroup: selectedAgeGroupString,fdl:isFromFDL) //BookAFieldEndPoint.discoverField(skip: index , limit: 10.0 , lat: lat , lng: lng , sortType: sortType.toString, maxPrice :  selectedMaxPrice , minPrice :  selectedMinPrice, maxDistance :  selectedMaxDistance, minDistance :  selectedMinDistance , maxSize :  formatedMaxSize, minSize : formatedMinSize , groundType : groundtype , Amenities : amenities, fieldDate: nil, glive: isGliveFilterEnabled)
    }
    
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
        mapView.enableTheme()
        
        setupMap()
        intialSetUp()
    }
    
    // MARK: - GMUClusterManagerDelegate For performing Action On Tapping Cluster
    
    internal func clusterManager(_ clusterManager: GMUClusterManager, didTap cluster: GMUCluster) -> Bool {
        let newCamera = GMSCameraPosition.camera(withTarget: cluster.position,zoom: mapView.camera.zoom + 1)
        let update = GMSCameraUpdate.setCamera(newCamera)
        mapView.moveCamera(update)
        
        return false
    }
    
    func recentreMapView() {
        mapView.animate(to: GMSCameraPosition.init(target: CLLocationCoordinate2D.init(latitude: self.lat, longitude: self.lng), zoom: 6.0, bearing: CLLocationDirection(), viewingAngle: 0.0))
    }
    
    // MARK: - GMUMapViewDelegate  For performing Action On Tapping Marker Inside Cluster
    
    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
        
        if let poiItem = marker.userData as? MapClusteringModel {
            let index  : IndexPath = IndexPath(row : self.getIndex(position: poiItem.position), section: 0)
            
            self.collectionViewMap.scrollToItem(at: index , at: .centeredHorizontally, animated: true)
            self.selectedIndex = index.row
            self.collectionViewMap.reloadData()
            
            generateClusterItems(SelectedPosition: marker.position)
            
        } else if let clusters = (marker.userData as? GMUCluster)?.items{
            print(clusters.count)
        }
        return false
    }
    
    // MARK:- Get Index of Currently Selected Marker
    func getIndex( position : CLLocationCoordinate2D? ) -> Int {
        
        guard let cordinates = position else {return 0}
        guard let count = mapViewFieldData.1?.count else {return 0}
        for item in 0..<count {
            guard let arrfieldLocation = mapViewFieldData.1?[item].location else {return 0 }
            if(Double(arrfieldLocation[1]) == cordinates.latitude && Double(arrfieldLocation[0]) == cordinates.longitude) {
                selectedIndex =  item
            }
        }
        return selectedIndex
    }
    
    // MARK:- Setup Cluster Map
    
    func setupMap() {
        
        let iconGenerator = GMUDefaultClusterIconGenerator()
        let algorithm = GMUNonHierarchicalDistanceBasedAlgorithm()
        
        let renderer = GMUDefaultClusterRenderer(mapView: mapView, clusterIconGenerator: iconGenerator)
        mapView.isMyLocationEnabled = true
//        mapView.settings.myLocationButton = true
        mapView.mapType = .normal
        
        clusterManager = GMUClusterManager(map: mapView, algorithm: algorithm, renderer: renderer)
        
        if self.mapViewFieldData.items?.count == 0 {
            
            clusterManager?.cluster()
            clusterManager?.setDelegate(self, mapDelegate: self)
            return
        }
        
        guard let latitude = self.mapViewFieldData.items?[0].location?[1] , let  longitude = self.mapViewFieldData.items?[0].location?[0]  else {return}

        
        self.selctedCoordinates = CLLocationCoordinate2D.init(latitude: latitude , longitude: longitude)
        generateClusterItems(SelectedPosition: selctedCoordinates)
        
        clusterManager?.cluster()
        clusterManager?.setDelegate(self, mapDelegate: self)
    }
    
    func intialSetUp() {
        
        
        redDot.isHidden = isRedDotHidden
        
        if let arrFieldList = mapViewFieldData.items {
            arrFieldDataList = arrFieldList
        }
        
        
        //MARK:- Setup Map
        
        guard let arrfieldLocation = mapViewFieldData.items?[0].location else {return}
        
//        if let dateJson = self.convertArrayIntoJson(array: isDiscoverFields ? [(Date().millisecondsSince1970).toString] : bookAFieldData?.dateArray as? [String]) {
//
//            dateArrayDateString = dateJson
//        }
        
        self.mapView.moveCamera(GMSCameraUpdate.setCamera(GMSCameraPosition.camera(withTarget:CLLocationCoordinate2DMake(CLLocationDegrees(arrfieldLocation[1]), CLLocationDegrees(arrfieldLocation[0])),zoom: 14)))
        
        //MARK:- Setup Collection View Layout
        
        var anOffset: UIOffset = UIOffset.zero
        anOffset = UIOffset(horizontal: 40, vertical: 0)
        guard let layout = collectionViewMap.collectionViewLayout as? EBCardCollectionViewLayout else {return}
        layout.offset = anOffset
        layout.layoutType = EBCardCollectionLayoutType.horizontal
        self.mapCollectionView()
        
        hitApi()

    }
    
    func hitApi() {
        
        apiFieldsListing(router: discoverFieldRouter)
        
    }
    
    
    // MARK: - Private function for generating PoItems
     func generateClusterItems(SelectedPosition : CLLocationCoordinate2D?) {
        
        clusterManager?.clearItems()
        for item in mapViewFieldData.1!{
            
            guard let position = item.location else  {return}
            
            if(!isSortFilterApplied) {
            
                let item = MapClusteringModel(position : CLLocationCoordinate2D.init(latitude: position[1] , longitude: position[0]),  icon:  position[1] == SelectedPosition?.latitude && position[0] == SelectedPosition?.longitude ?  AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_marker_green_dark") : #imageLiteral(resourceName: "ic_marker_green") : #imageLiteral(resourceName: "ic_marker_grey"), view: UIView.init(x: 0, y: 0, w: 0, h: 0))
                clusterManager?.add(item)
            }
            else {
                
                //MARK: - For Changing Markers in Map
                let view = CustomMarkerView(frame: CGRect(x: 0 , y: 0 ,width: 72,height: 40))
                let label = UILabel(frame: CGRect.init(x: 2, y: 0, w: 68, h: 30))
                label.textAlignment = NSTextAlignment.center
                label.text = self.getMarkerText(model : item)    //"SAR" + String(/item.price)
                label.font = UIFont(name: AppFontName.bold.get(), size: 14)
                
                view.addSubview(label)
                
                view.backgroundColor = UIColor.clear
                
                if(position[1] == SelectedPosition?.latitude && position[0] == SelectedPosition?.longitude ) {
                    view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                    
                } else {
                    view.backgroundColor = UIColor.white
                    label.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
                }
                
                let img = UtilityFunctions.imageWithView(view: view)
//                let img =  UIImage.init(view: view)
                let items = MapClusteringModel(position: CLLocationCoordinate2DMake(position[1], position[0]) ,icon:img, view: UIView.init(x: 0, y: 0, w: 0, h: 0))
                
                clusterManager?.add(items)

            }
        }
    }
    
    func getMarkerText(model : Academy?) -> String {
    
        switch sortType {
            
        case 0 , 1:

            return "SAR".localized + " " + "\(^model?.price)"

        case 2:

            guard let distance = model?.distance else {return ""}
            return String(describing: ^Int(distance)/1000) + " " + "Km".localized

        default:
            return ""
        }
    }
    
    //MARK:- Configure Collection Cell
    func mapCollectionView() {
        
        collectionViewMap.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
        
        mapCollectionDataSource = CollectionViewDataSource.init(items: arrFieldDataList , collectionView: collectionViewMap, cellIdentifier: "AcademyMapCollectionViewCell", headerIdentifier: nil, cellHeight: 200, cellWidth: 285, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? AcademyMapCollectionViewCell else { return }

            cell.isFromFDL = self.isFromFDL
            cell.selectedIndexPath = indexPath
//            cell.viewSelectedField.backgroundColor = indexPath?.row == self.selectedIndex ?  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1): .clear
            cell.delegate = self
            cell.contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
          cell.modelData = item as? Academy
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            guard let academies = self.mapViewFieldData.items else {return}

            self.getAcademyDetails(isFromDiscoverTab: true, indexPath: indexPath, id: ^academies[indexPath.item]._id, academy: academies[indexPath.item])
            
//            let vc = StoryboardScene.BookAField.academyDetailViewController.instantiate()
//            vc.prevoiusIndexPath = indexPath
//            self.pushVC(vc)
            
//            guard let fieldData = self.mapViewFieldData.items else {return}
//
//            self.getFieldDetails(grpId: /fieldData[indexPath.item].fieldId , index: indexPath.item , dates : self.dateArrayDateString, isFromDiscoverTab: self.isDiscoverFields , bookingDetail: self.bookAFieldData ?? (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil) , delegate : self , indexPath : indexPath, isHideBottomBtn: false)
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
            self.scrollOffset = scrollView.contentOffset
            
            let newoffSet = scrollView.contentOffset
            
            if newoffSet.x < self.scrollOffset.x  {self.reverseScroll = true}
            else if newoffSet.x > self.scrollOffset.x  {self.reverseScroll = false}
        })
        
        mapCollectionDataSource?.scrollViewEndDraggingListener = {[weak self] (scrollView, decelerate) in
            if !(decelerate) {
                
                if let centreIndex = self?.collectionViewMap.centerCellIndexPath(view: self?.collectionViewMap.superview) {
                    
                    let item = self?.mapViewFieldData.items?[centreIndex.item]
                    let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.last, longitude: ^item?.location?.first))
                    self?.mapView.moveCamera(camera)
                    self?.mapView.animate(toZoom: 14)
                }
            }
        }
        
        mapCollectionDataSource?.scrollViewEndDeceleratingListener = {[weak self] (scrollView) in
            
            if let centreIndex = self?.collectionViewMap.centerCellIndexPath(view: self?.collectionViewMap.superview) {
                    let item = self?.mapViewFieldData.items?[centreIndex.item]
                    let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.last, longitude: ^item?.location?.first))
                    self?.mapView.moveCamera(camera)
                    self?.mapView.animate(toZoom: 14)
                }
        }
        
        self.collectionViewMap.dataSource = mapCollectionDataSource
        self.collectionViewMap.delegate   = mapCollectionDataSource
        self.collectionViewMap.reloadData()
    }
    
    //MARK: - Refresh Footer
    
    func footerRefresh() {
        
//        let groundtype  = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedGroundType)
//        let amenities   = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedAmenities)
//
//        _ = collectionViewMap.setUpRightRefresh { [weak self] in
//
//            self?.index += 10.0
//
//            self?.apiFieldsListing(router: BookAFieldEndPoint.discoverField(skip: 0.0 , limit: 5000.0 , lat: self?.lat , lng: self?.lng , sortType: self?.sortType?.toString, maxPrice : self?.isFilterApply == true ? self?.selectedMaxPrice : nil , minPrice :  self?.isFilterApply == true ? self?.selectedMinPrice : nil , maxDistance : self?.isFilterApply == true ? self?.selectedMaxDistance : nil , minDistance :  self?.isFilterApply == true ? self?.selectedMinDistance : nil , maxSize : self?.isFilterApply == true ? self?.selectedMaxSize : nil , minSize : self?.isFilterApply == true ? self?.selectedMinSize : nil , groundType : self?.isFilterApply == true ? groundtype : nil , Amenities : self?.isFilterApply == true ? amenities : nil, fieldDate: nil, glive: /self?.isGliveFilterEnabled))
//
//            ez.dispatchDelay(0.8, closure: {
//            self?.collectionViewMap.endFooterRefreshing()
//            })
//
//            }.SetUp { (footer) in
//
//                footer.setText("", mode: RefreshKitLeftRightText.releaseToAction)
//                footer.setText("", mode: RefreshKitLeftRightText.scrollToAction)
//        }
    }

    
    //MARK: - Apply Filter In MapViewContrller Delegate 's
    
     func applyAcademySort(type: AcademySortTypeField?) {
        
        guard let type1 = type?.rawValue  else{return}
        
        isSortFilterApplied = true
        
        sortType = type1
        arrFieldDataList = [Academy]()
        
        delegate?.updateFieldList(type: type)
     
        hitApi()
        
//        if (isDiscoverFields) {
//
//            apiFieldsListing(router: BookAFieldEndPoint.discoverField(skip: 0.0 , limit: 5000.0 , lat: self.lat , lng: self.lng , sortType: sortType?.toString, maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice :  isFilterApply ? selectedMinPrice : nil , maxDistance : isFilterApply ? selectedMaxDistance : nil , minDistance :  isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? selectedMaxSize : nil , minSize : isFilterApply ?selectedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, fieldDate: nil, glive: isGliveFilterEnabled))
//
//        }else {
//
//            apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: dateArrayDateString ?? [] , time: bookAFieldData?.timeSlot , bookingType: bookAFieldData?.type?.uppercased(), period: bookAFieldData?.period?.uppercased(), frequency: bookAFieldData?.frequency, skip: 0.0, limit: 5000.0 , lat: self.lat , lng: self.lng  ,sortType: sortType?.toString , maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice : isFilterApply ? selectedMinPrice : nil, maxDistance : isFilterApply ? selectedMaxDistance : nil, minDistance : isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? selectedMaxSize : nil, minSize : isFilterApply ? selectedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, glive: isGliveFilterEnabled))
//        }

    }

    //MARK: - Map Cell Delegate
    func actionLikeAndShare(indexpath : IndexPath? , tag : Int?) {
    
        guard let indexPath = indexpath else {return}
        
        if let model = mapCollectionDataSource?.items?[indexPath.row] as? Academy  {
            
            self.handleShare(indexPath : indexPath , model : model)
            
        }
    }
    
    // MARK: - Handle Fields Feature - Like  Share
    func handleFieldsLikeFeature (indexPath  : IndexPath , model : FieldsData) {
        
//        let isLiked = model.isLiked == true ? "false" : "true"
//
//        let model = self.arrFieldDataList[indexPath.row]
//
//        model.isLiked = isLiked.toBool()
//        apiLikeField(isLike : isLiked , fieldId: model.fieldId)
//        collectionViewMap.reloadData()
    }
    
    // post share feature
    func handleShare(indexPath : IndexPath , model : Academy) {
        
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.academy.rawValue , id : ^model._id, txt: ^model.name)
    }
    
    
    // Api Fields Like
    func apiLikeField (isLike : String? , fieldId: String?) {
        
        APIManager.shared.request(with: BookAFieldEndPoint.likeFields(fieldId: fieldId, isLike: isLike) , completion: { (response) in
            switch response {
                
            case .success(_): break
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
        
    }
}

//MARK:- Button Actions
extension AcademyMapVC {
    
    @IBAction func btnFieldsList(_ sender: Any) {
        popVC()
        
    }
    
    @IBAction func btnSort(_ sender: Any) {
        
        let vc = StoryboardScene.BookAField.sortViewController.instantiate()
        vc.arrSort =  Arrays.academyFilter.get()
        vc.delegate = self
        vc.isFromAcademy = true
        vc.selectedIndex = sortType

        pushVC(vc)
    }
    
    @IBAction func btnFilter(_ sender: Any) {
        
        let vc = StoryboardScene.BookAField.AcademyFilterVC.instantiate()
        vc.isDiscoverFieldFilter = isDiscoverFields
        vc.academyDelegate = self
        vc.selectedMinPrice = selectedMinPrice
        vc.selectedMaxPrice = selectedMaxPrice
        
        vc.selectedMinDistance = selectedMinDistance
        vc.selectedMaxDistance = selectedMaxDistance
        
        vc.arrCityListing = self.arrCityListing ?? []
        vc.selectedAgeGroup = self.selectedAgeGroup ?? []
        vc.selectedCityId = self.selectedCityId
        
        pushVC(vc)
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
//            self?.arrFieldDataList = []
//            self?.collectionViewMap.reloadData()
//            self?.collectionViewMap.contentOffset = .zero
//            self?.recentreMapView()
//            self?.applyFieldsSort(type: SortTypeField(rawValue: /self?.sortType))
//        }
    }
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
                    self.lblCityName?.text = address
                    self.currentAddress = address
                    self.lat = coordinates.latitude
                    self.lng = coordinates.longitude
                    self.index = 1.0
                    self.mapCollectionDataSource?.items = []
                    self.arrFieldDataList = []
                    self.collectionViewMap.reloadData()
                    self.collectionViewMap.contentOffset = .zero
                    self.recentreMapView()
        self.applyAcademySort(type: AcademySortTypeField(rawValue: ^self.sortType))
        
    }
    
    @IBAction func btnCurrentLocation() {
        if let coords = LocationManager.shared.currentLoc?.coordinate {
            let newCamera = GMSCameraPosition.camera(withTarget: coords, zoom: mapView.camera.zoom + 1)
            mapView.animate(to: newCamera)
        }
        
    }
    @IBAction func toggleMapOptions(_ sender: Any) {
        mapView.mapType = mapView.mapType == .satellite ? .normal : .satellite
    }
}


extension AcademyMapVC : AcademyFilterViewControllerDelegate  , fieldDetailViewControllerDelegate {
    
    //MARK:- Api's Discover and Book a FieldsListing
    
    // Collection Handling
    func setTableViewBgView () {
        
        if (^self.arrFieldDataList.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = UIColor.white//.darkGray
            emptyLabel.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            self.collectionViewMap.backgroundView = emptyLabel
            
            self.mapCollectionDataSource?.items = []
            self.collectionViewMap.reloadData()
            
        } else {
            self.collectionViewMap.backgroundView = nil
        }
    }
    
    func apiFieldsListing(router : Router) {
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? AcademyListModel else {return}
                guard let arr = responses.data?.academy  else {return}
                
                self?.setTableViewBgView()
//                if(/self?.arrFieldDataList.count == 0) {
                    self?.arrFieldDataList = arr
                    
//                }else {
//                    arr.forEach({ (element) in
//                        self?.arrFieldDataList.append(element)
//                    })
//                }
                
                self?.mapCollectionDataSource?.items = self?.arrFieldDataList
                self?.collectionViewMap.reloadData()
                
                
                if self?.arrFieldDataList.count != 0 {
                    
                    self?.mapViewFieldData.items = self?.arrFieldDataList
                    
                    self?.setupMap()
                    
                    if(self?.index == 1) {
                        
                        guard let latitude = self?.arrFieldDataList[0].location?[1] , let  longitude = self?.arrFieldDataList[0].location?[0]  else {return}
                        
                        self?.selctedCoordinates = CLLocationCoordinate2D.init(latitude: latitude , longitude: longitude)
                        
                        guard let arrfieldLocation = self?.arrFieldDataList[0].location else {return}
                        
                    self?.mapView.moveCamera(GMSCameraUpdate.setCamera(GMSCameraPosition.camera(withTarget:CLLocationCoordinate2DMake(CLLocationDegrees(arrfieldLocation[1]), CLLocationDegrees(arrfieldLocation[0])),zoom: 14)))
                        
                        self?.collectionViewMap.setContentOffset(CGPoint.zero, animated: true)
                    }
                } else {
                    
                    self?.mapViewFieldData.items = []
                    self?.setupMap()
                }
                
                
                if let centreIndex = self?.collectionViewMap.centerCellIndexPath(view: self?.collectionViewMap.superview) {
                        let item = self?.mapViewFieldData.items?[centreIndex.item]
                        let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.last, longitude: ^item?.location?.first))
                        self?.mapView.moveCamera(camera)
                        self?.mapView.animate(toZoom: 14)
                    }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: self.index == 1 ? true : false)
    }
    
    
    //MARK: -  FilterViewController Delegate
    
    
    func applyAcademyFilter(selectedMinPrice: String?, selectedMaxPrice: String?, selectedMinDistance: String?, selectedMaxDistance: String?, isFilterApplied: Bool?, selectedCityId: String?, selectedAgeGroup: [Int], selectedFilter: Int?) {
        
        redDot.isHidden = !(^isFilterApplied)
        
        isFilterApply = isFilterApplied!
        self.index = 0
        
        self.selectedMinPrice = ^selectedMinPrice == "" ? nil : ^selectedMinPrice
        self.selectedMaxPrice = ^selectedMaxPrice == "" ? nil : ^selectedMaxPrice
        
        self.selectedMinDistance = ^selectedMinDistance == "" ? nil : ^selectedMinDistance
        self.selectedMaxDistance = ^selectedMaxDistance == "" ? nil : ^selectedMaxDistance
        
        self.selectedMinSize = ^selectedMinSize == "" ? nil : ^selectedMinSize
        self.selectedMaxSize = ^selectedMaxSize == "" ? nil : ^selectedMaxSize
        
        
        if self.selectedMinSize != "" {
            self.formatedMinSize = ^selectedMinSize + "x" + ^selectedMinSize
        } else {
            
            self.formatedMinSize = nil
        }
        
        if self.selectedMaxSize != "" {
            self.formatedMaxSize = ^selectedMaxSize + "x" + ^selectedMaxSize
        } else {
            self.formatedMaxSize = nil
            
        }
        
        
        self.selectedCityId = selectedCityId
        self.selectedAgeGroup = selectedAgeGroup
        self.selectedFilter = selectedFilter
        let selectedAgeGroupArray = selectedAgeGroup.map{"\($0)"}
        //        self.selectedAgeGroupString = "\(selectedAgeGroupArray)"
        if self.selectedAgeGroup.first != 0{
            self.selectedAgeGroupString = self.convertArrayIntoJsonIncludingRemovalOfBackslash(array: selectedAgeGroupArray)
        }
        else {
            self.selectedAgeGroupString = "[]"
        }
        self.selectedCityId = selectedCityId

        arrFieldDataList = [Academy]()
        
        
        hitApi()
        
    }
    

    
    //MARK: - fieldDetailViewControllerDelegate
    
    func fieldLike (indexPath : IndexPath , isLiked : Bool?) {
        
        
    }
    
}
