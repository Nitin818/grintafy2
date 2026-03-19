//
//  SummerCampMapViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 08/09/22.
//  Copyright © 2022 com.example. All rights reserved.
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


class SummerCampMapViewController: BaseViewController , GMSMapViewDelegate ,  GMUClusterManagerDelegate ,UIScrollViewDelegate , UICollectionViewDelegate , CheckInPlacePickerViewControllerDelegate, DelegateSortingImplemented, DelegateSummerCampFilterImplemented {
    
    func filterApplied(data: SummerCampFilterData?) {
        
        filterSelectedData = data
        
    }
    
    func sortingApplied(type: String?) {
        
        let type = ENUM_SORT_LIST_TYPE(rawValue: ^type?.toInt())
        
        sortSelected = type
        self.pageNo = 1
        apiList()
    }
    
    //MARK:- Outlets
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnGlive: UIButton!
    @IBOutlet weak var mapView: GMSMapView!
    @IBOutlet weak var collectionViewMap: UICollectionView!
    @IBOutlet var redDot: UIView!
    @IBOutlet var lblCityName: UILabel!
    
    //MARK:- Properties
    var selctedCoordinates : CLLocationCoordinate2D?
    var clusterManager     : GMUClusterManager?
    var mapCollectionDataSource : CollectionViewDataSource?
    var scrollOffset  = CGPoint()
    var reverseScroll : Bool?
    var selectedIndex = 0
    
    //  var arrLocations = [(30.79,90.45),(30.19,90.45)]
//    var mapViewFieldData : (isFromDiscover : Bool? ,items : [FieldsData]? ,dateArray : [String]?)
//    var isDiscoverFields = false
//    var bookAFieldData : BookingDetail?
//    var dateArrayDateString : Any?
    
    var sortType : Int?
//    var arrFieldDataList = [FieldsData]()
    var delegate : MapViewControllerDelegate?
    
//    var isSortFilterApplied = false
//    var isFilterApply = false

    
    // Filter PArmater
    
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
    weak var fieldVC:DiscoverFieldsGamesViewController?

    //new
    var sortSelected:ENUM_SORT_LIST_TYPE? = nil
    var filterSelectedData:SummerCampFilterData?{
        didSet{
            
            if (redDot != nil){ //check means if this screen just opened and filter param from previous screen list one
            redDot?.isHidden = filterSelectedData == nil
            self.pageNo = 1
            apiList()
            }
        }
    }
    
    var type:ENUM_MARKET_PLACE_SEGMENT_TYPE = .open
    var clubId:String?
    var pageNo:Int = 1
    var arrayList:[CampData] = []{
        
        didSet{
            
//            self.viewMainPlaceholder.isHidden = arrayTransactions.isEmpty == false
            
        }
        
    }

//    var isGliveFilterEnabled: Bool = false {
//        didSet {
//
//            var gliveCheckBox:UIImage?
//
//            if AppMode.isDarkMode{
//                gliveCheckBox = /isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1))
//            }else{
//                gliveCheckBox = /isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.2901960784, green: 0.2901960784, blue: 0.2901960784, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0")
//            }
//
//            btnGlive?.setImage(gliveCheckBox ?? #imageLiteral(resourceName: "ic_check_0"), for: .normal)
//
////            btnGlive?.setImage(/isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt") : #imageLiteral(resourceName: "ic_check_0"), for: .normal)
//
//            let groundtype  = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedGroundType)
//            let amenities   = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedAmenities)
//
//
//            apiFieldsListing(router: BookAFieldEndPoint.discoverField(skip: 0.0 , limit: 5000.0 , lat: self.lat , lng: self.lng , sortType: sortType?.toString, maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice :  isFilterApply ? selectedMinPrice : nil , maxDistance : isFilterApply ? selectedMaxDistance : nil , minDistance :  isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? selectedMaxSize : nil , minSize : isFilterApply ?selectedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, fieldDate: nil, glive: isGliveFilterEnabled))
//
//        }
//    }
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        btnList.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_switch_map_dark_list_new") : #imageLiteral(resourceName: "ic_switch_list") , for: .normal)
        btnSort.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_switch_sort_dark") : #imageLiteral(resourceName: "ic_switch_sort") , for: .normal)
        btnFilter.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_switch_filter_dark") : #imageLiteral(resourceName: "ic_switch_filter") , for: .normal)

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
        let count = arrayList.count
        for item in 0..<count {
            guard let arrfieldLocation = arrayList[item].location?.longLat else {return 0 }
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
        
        if self.arrayList.count == 0 {
            
            clusterManager?.cluster()
            clusterManager?.setDelegate(self, mapDelegate: self)
            return
        }
        
        guard let latitude = self.arrayList[0].location?.latitude , let  longitude = self.arrayList[0].location?.longitude  else {return}

        
        self.selctedCoordinates = CLLocationCoordinate2D.init(latitude: latitude , longitude: longitude)
        generateClusterItems(SelectedPosition: selctedCoordinates)
        
        clusterManager?.cluster()
        clusterManager?.setDelegate(self, mapDelegate: self)
    }
    
    func intialSetUp() {
        
//        if (isDiscoverFields){
//            btnGlive?.isHidden = !GLiveConstants.isGliveEnabled
//        }else{
//            btnGlive.isHidden = !isDiscoverFields
//        }
//
//        btnGlive?.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
//        btnGlive?.titleEdgeInsets = UIEdgeInsets(top: 0, left: L102Language.isRTL ? 8 : -8, bottom: 0, right: 0)
//        btnGlive?.imageEdgeInsets = UIEdgeInsets(top: 0, left: L102Language.isRTL ? -8 : 8, bottom: 0, right: 0)
//        btnGlive?.setTitle("G Live".localized, for: .normal)
//
//        var gliveCheckBox:UIImage?
//
//        if AppMode.isDarkMode{
//            gliveCheckBox = /isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1))
//        }else{
//            gliveCheckBox = /isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.2901960784, green: 0.2901960784, blue: 0.2901960784, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0")
//        }
//
//        btnGlive?.setImage(gliveCheckBox ?? #imageLiteral(resourceName: "ic_check_0"), for: .normal)
        
//        redDot.isHidden = isRedDotHidden
        
//        if let arrFieldList = mapViewFieldData.items {
//            arrFieldDataList = arrFieldList
//        }
        
        redDot.isHidden = self.filterSelectedData == nil
        lblTitle.text = self.title
        
        //MARK:- Setup Map
        
        guard let arrfieldLocation = arrayList.first?.location else {return}
        
//        if let dateJson = self.convertArrayIntoJson(array: isDiscoverFields ? [(Date().millisecondsSince1970).toString] : bookAFieldData?.dateArray as? [String]) {
//
//            dateArrayDateString = dateJson
//        }
        
        self.mapView.moveCamera(GMSCameraUpdate.setCamera(GMSCameraPosition.camera(withTarget:CLLocationCoordinate2DMake(CLLocationDegrees(^arrfieldLocation.latitude), CLLocationDegrees(^arrfieldLocation.longitude)),zoom: 14)))
        
        //MARK:- Setup Collection View Layout
        
        var anOffset: UIOffset = UIOffset.zero
        anOffset = UIOffset(horizontal: 40, vertical: 0)
        guard let layout = collectionViewMap.collectionViewLayout as? EBCardCollectionViewLayout else {return}
        layout.offset = anOffset
        layout.layoutType = EBCardCollectionLayoutType.horizontal
        self.mapCollectionView()
        self.apiList()
        
//        if (isDiscoverFields) {
//
//            apiFieldsListing(router: BookAFieldEndPoint.discoverField(skip: 0.0 , limit: 500.0 , lat: self.lat , lng: self.lng , sortType: nil , maxPrice : nil , minPrice :  nil, maxDistance :  nil, minDistance :  nil , maxSize :  nil, minSize : nil , groundType : nil , Amenities : nil, fieldDate: nil, glive: isGliveFilterEnabled))
//
//        }else {
//
//            apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: dateArrayDateString ?? [] , time: bookAFieldData?.timeSlot , bookingType: bookAFieldData?.type?.uppercased(), period: bookAFieldData?.period?.uppercased(), frequency: bookAFieldData?.frequency, skip: 0.0, limit: 5000.0 , lat: self.lat , lng: self.lng  ,sortType: nil , maxPrice : nil , minPrice :  nil, maxDistance :  nil, minDistance :  nil , maxSize :  nil, minSize : nil , groundType : nil , Amenities : nil, glive: isGliveFilterEnabled))
//        }
        
        
//        footerRefresh()
    }
    
    // MARK: - Private function for generating PoItems
     func generateClusterItems(SelectedPosition : CLLocationCoordinate2D?) {
        
        clusterManager?.clearItems()
        for item in arrayList{
            
            guard let position = item.location else  {return}
            
            if(self.sortSelected == .dateSoonerFirst) {
            
                let item = MapClusteringModel(position : CLLocationCoordinate2D.init(latitude: ^position.latitude , longitude: ^position.longitude),  icon:  position.latitude == SelectedPosition?.latitude && position.longitude == SelectedPosition?.longitude ?  AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_marker_green_dark") : #imageLiteral(resourceName: "ic_marker_green") : #imageLiteral(resourceName: "ic_marker_grey"), view: UIView.init(x: 0, y: 0, w: 0, h: 0))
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
                
                if(^position.latitude == SelectedPosition?.latitude && ^position.longitude == SelectedPosition?.longitude ) {
                    view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                    
                } else {
                    view.backgroundColor = UIColor.white
                    label.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
                }
                
                let img = UtilityFunctions.imageWithView(view: view)
//                let img =  UIImage.init(view: view)
                let items = MapClusteringModel(position: CLLocationCoordinate2DMake(^position.latitude, ^position.longitude) ,icon:img, view: UIView.init(x: 0, y: 0, w: 0, h: 0))
                
                clusterManager?.add(items)

            }
        }
    }
    
    //todo camp
    func getMarkerText(model : CampData?) -> String {

        switch (sortSelected ?? .dateSoonerFirst){
            
        case .pricelowestToHighest:
            let text =  L102Language.isRTL ? (model?.currencyId?.nameAr) : (model?.currencyId?.nameEn)
            return "SAR".localized + " " + "\(^model?.price)"
        case .priceHighestToLow:
            let text =  L102Language.isRTL ? (model?.currencyId?.nameAr) : (model?.currencyId?.nameEn)
            return "SAR".localized + " " + "\(^model?.price)"
        case .distanceNearestFirst:

            guard let distance = model?.distance else {return ""}
            return String(describing: ^Int(distance)/1000) + " " + "Km".localized
            
        case .dateSoonerFirst:
            
            let dateAndTime = model?.date?.start?.stringToFullDateFormatForChat().toString(format: "dd MMM",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)

            return ^dateAndTime

        default:
            return ""
        }
  
    }
    
    //MARK:- Configure Collection Cell
    func mapCollectionView() {
        
        collectionViewMap.registerNibCollectionCell(nibName: SummerCampCollectionViewCell.className)
        collectionViewMap.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
        mapCollectionDataSource = CollectionViewDataSource.init(items: arrayList , collectionView: collectionViewMap, cellIdentifier: SummerCampCollectionViewCell.className, headerIdentifier: nil, cellHeight: 200, cellWidth: 285, configureCellBlock: { (cell, item, indexPath) in
            
            
            let c = cell as? SummerCampCollectionViewCell
            c?.configureCell(data: item)
            c?.contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)

            
//            guard let cell = cell as? MapCollectionViewCell else { return }

//            cell.selectedIndexPath = indexPath
//            cell.viewSelectedField.backgroundColor = indexPath?.row == self.selectedIndex ?  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1): .clear
//            cell.delegate = self
//            cell.contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
//           cell.modelData = item as? FieldsData
            
        }, aRowSelectedListener: { (indexPath, item) in
            
//            guard let fieldData = self.arrayList else {return}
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
                    
                    let item = self?.arrayList[centreIndex.item]
                    let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.latitude, longitude: ^item?.location?.longitude))
                    self?.mapView.moveCamera(camera)
                    self?.mapView.animate(toZoom: 14)
                }
            }
        }
        
        mapCollectionDataSource?.scrollViewEndDeceleratingListener = {[weak self] (scrollView) in
            
            if let centreIndex = self?.collectionViewMap.centerCellIndexPath(view: self?.collectionViewMap.superview) {
                let item = self?.arrayList[centreIndex.item]
                    let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.latitude, longitude: ^item?.location?.longitude))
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
//
//        let groundtype  = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedGroundType)
//        let amenities   = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedAmenities)
        
        _ = collectionViewMap.setUpRightRefresh { [weak self] in
            
            guard let self = self else{return}
            
            self.pageNo += 1
            self.apiList()
            
//            self?.index += 10.0
//
//            self?.apiFieldsListing(router: BookAFieldEndPoint.discoverField(skip: 0.0 , limit: 5000.0 , lat: self?.lat , lng: self?.lng , sortType: self?.sortType?.toString, maxPrice : self?.isFilterApply == true ? self?.selectedMaxPrice : nil , minPrice :  self?.isFilterApply == true ? self?.selectedMinPrice : nil , maxDistance : self?.isFilterApply == true ? self?.selectedMaxDistance : nil , minDistance :  self?.isFilterApply == true ? self?.selectedMinDistance : nil , maxSize : self?.isFilterApply == true ? self?.selectedMaxSize : nil , minSize : self?.isFilterApply == true ? self?.selectedMinSize : nil , groundType : self?.isFilterApply == true ? groundtype : nil , Amenities : self?.isFilterApply == true ? amenities : nil, fieldDate: nil, glive: /self?.isGliveFilterEnabled))
            
//            ez.dispatchDelay(0.8, closure: {
//            self?.collectionViewMap.endFooterRefreshing()
//            })
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: RefreshKitLeftRightText.releaseToAction)
                footer.setText("", mode: RefreshKitLeftRightText.scrollToAction)
        }
    }

    
    //MARK: - Apply Filter In MapViewContrller Delegate 's
    
//    func applyFieldsSort( type : SortTypeField?) {
//
//        guard let type1 = type?.rawValue  else{return}
//
//        isSortFilterApplied = true
//
//        sortType = type1
//        arrFieldDataList = [FieldsData]()
//
//        delegate?.updateFieldList(type: type)
//
//        let groundtype  = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedGroundType)
//        let amenities   = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedAmenities)
//
//        if (isDiscoverFields) {
//
//            apiFieldsListing(router: BookAFieldEndPoint.discoverField(skip: 0.0 , limit: 5000.0 , lat: self.lat , lng: self.lng , sortType: sortType?.toString, maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice :  isFilterApply ? selectedMinPrice : nil , maxDistance : isFilterApply ? selectedMaxDistance : nil , minDistance :  isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? selectedMaxSize : nil , minSize : isFilterApply ?selectedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, fieldDate: nil, glive: isGliveFilterEnabled))
//
//        }else {
//
//            apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: dateArrayDateString ?? [] , time: bookAFieldData?.timeSlot , bookingType: bookAFieldData?.type?.uppercased(), period: bookAFieldData?.period?.uppercased(), frequency: bookAFieldData?.frequency, skip: 0.0, limit: 5000.0 , lat: self.lat , lng: self.lng  ,sortType: sortType?.toString , maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice : isFilterApply ? selectedMinPrice : nil, maxDistance : isFilterApply ? selectedMaxDistance : nil, minDistance : isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? selectedMaxSize : nil, minSize : isFilterApply ? selectedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, glive: isGliveFilterEnabled))
//        }
//
//    }

    //MARK: - Map Cell Delegate
//    func actionLikeAndShare(indexpath : IndexPath? , tag : Int?) {
//
//        guard let indexPath = indexpath else {return}
//
//        if let model = mapCollectionDataSource?.items?[indexPath.row] as? FieldsData  {
//
//            switch tag {
//            case 1?:
//                self.handleFieldsLikeFeature(indexPath : indexPath , model : model)
//
//            case 2?:
//                self.handleShare(indexPath : indexPath , model : model)
//
//            default: break
//            }
//        }
//    }
    
    // MARK: - Handle Fields Feature - Like  Share
//    func handleFieldsLikeFeature (indexPath  : IndexPath , model : FieldsData) {
//
//        let isLiked = model.isLiked == true ? "false" : "true"
//
//        let model = self.arrFieldDataList[indexPath.row]
//
//        model.isLiked = isLiked.toBool()
//        apiLikeField(isLike : isLiked , fieldId: model.fieldId)
////        collectionViewMap.reloadData()
//    }
    
    // post share feature
//    func handleShare(indexPath : IndexPath , model : FieldsData) {
//
//        guard let fieldId = model.fieldId else {return}
//        GIFLoader.shared.showGIFLoaderXib()
//        self.CreateBranchIOLink(type: DeeplinkType.fieldShared.rawValue , id : fieldId, txt: /model.name)
//    }
    
    
    // Api Fields Like
//    func apiLikeField (isLike : String? , fieldId: String?) {
//
//        APIManager.shared.request(with: BookAFieldEndPoint.likeFields(fieldId: fieldId, isLike: isLike) , completion: { (response) in
//            switch response {
//
//            case .success(_): break
//
//
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//            }
//
//        }, loader: false)
//
//    }
    
//    @IBAction func btnActionGlive(_ sender: UIButton) {
//        
//        isGliveFilterEnabled = !isGliveFilterEnabled
//       
//        fieldVC?.gLiveFilterBtnAction(sender)
//        
//    }
}

//MARK:- Button Actions
extension SummerCampMapViewController {
    
    @IBAction func btnFieldsList(_ sender: Any) {
        popVC()
        
    }
    
    @IBAction func btnSort(_ sender: Any) {
        
        let sortVC   = StoryboardScene.DiscoverGamesFields.discoverGamesSortViewController.instantiate()
        sortVC.selectedIndex = sortSelected == nil ? nil : IndexPath.init(row: ^sortSelected?.rawValue, section: 0)
        sortVC.delegate = self
        pushVC(sortVC)
    }
    
    @IBAction func btnFilter(_ sender: Any) {
        
        let filterVC = StoryboardScene.MarketPlace.summerCampFilterViewController.instantiate()
        filterVC.filterData = self.filterSelectedData
        filterVC.delegate = self
        pushVC(filterVC)
    }
    
    @IBAction func selectCity(_ sender: Any) {
//        self.view.endEditing(true)
//
//        ez.runThisInMainThread {
//
//            guard let vc = R.storyboard.pickupGame.checkInPlacePickerViewController() else{return}
//            vc.delegate = self
//            ez.topMostVC?.presentVC(vc)
//
//        }
        
        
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
//                    self.lblCityName?.text = address
//                    self.currentAddress = address
//                    self.lat = coordinates.latitude
//                    self.lng = coordinates.longitude
//                    self.index = 1.0
//                    self.mapCollectionDataSource?.items = []
//                    self.arrFieldDataList = []
//                    self.collectionViewMap.reloadData()
//                    self.collectionViewMap.contentOffset = .zero
//                    self.recentreMapView()
//                    self.applyFieldsSort(type: SortTypeField(rawValue: /self.sortType))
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


extension SummerCampMapViewController {
    
    //MARK:- Api's Discover and Book a FieldsListing
    
    // Collection Handling
    func setTableViewBgView () {
        
        if (^self.arrayList.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = UIColor.white//.darkGray
            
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
        
//        APIManager.shared.request(with: router , completion: { [weak self] (response) in
//            switch response {
//            case .success(let responseValue):
//                guard let responses = responseValue  as? FieldsListModel else {return}
//                guard let arr = responses.data?.fields  else {return}
//
//                self?.setTableViewBgView()
//
////                if(/self?.arrFieldDataList.count == 0) {
//                    self?.arrFieldDataList = arr
//
////                }else {
////                    arr.forEach({ (element) in
////                        self?.arrFieldDataList.append(element)
////                    })
////                }
//                self?.mapCollectionDataSource?.items = self?.arrFieldDataList
//                self?.collectionViewMap.reloadData()
//
//
//                if self?.arrFieldDataList.count != 0 {
//
//                    self?.mapViewFieldData.items = self?.arrFieldDataList
//
//                    self?.setupMap()
//
//                    if(self?.index == 1) {
//
//                        guard let latitude = self?.arrFieldDataList[0].location?[1] , let  longitude = self?.arrFieldDataList[0].location?[0]  else {return}
//
//                        self?.selctedCoordinates = CLLocationCoordinate2D.init(latitude: latitude , longitude: longitude)
//
//                        guard let arrfieldLocation = self?.arrFieldDataList[0].location else {return}
//
//                    self?.mapView.moveCamera(GMSCameraUpdate.setCamera(GMSCameraPosition.camera(withTarget:CLLocationCoordinate2DMake(CLLocationDegrees(arrfieldLocation[1]), CLLocationDegrees(arrfieldLocation[0])),zoom: 14)))
//
//                        self?.collectionViewMap.setContentOffset(CGPoint.zero, animated: true)
//                    }
//                } else {
//
//                    self?.mapViewFieldData.items = []
//                    self?.setupMap()
//                }
//
//                if let centreIndex = self?.collectionViewMap.centerCellIndexPath(view: self?.collectionViewMap.superview) {
//                        let item = self?.mapViewFieldData.items?[centreIndex.item]
//                        let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: /item?.location?.last, longitude: /item?.location?.first))
//                        self?.mapView.moveCamera(camera)
//                        self?.mapView.animate(toZoom: 14)
//                    }
//
//
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//            }
//
//            }, loader: self.index == 1 ? true : false)
    }
    
    
    func apiList(){
                
        APIManager.shared.request(with: DiscoverPlayerEndPoint.summerCampSideList(pageNo: nil, type: type.rawValue, clubId: clubId, gender: filterSelectedData?.genderSelected?.getServerType , ageGroups: filterSelectedData?.jsonSelectedAgeGroups, minPrice: filterSelectedData?.minPriceSelected, maxPrice: filterSelectedData?.maxPriceSelected, minDistance: filterSelectedData?.minDistanceSelected, maxDistance: filterSelectedData?.maxDistanceSelected,sort: sortSelected == nil ? nil : sortSelected?.getType), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
 
                guard let responses = responseValue  as? MarketPlaceSummerCampList,let list = responses.camps else {
                    return
                }

                if (^self?.pageNo == 1){

                    self?.arrayList = list

                }else{

                    self?.arrayList.append(contentsOf: list)

                }

                self?.setTableViewBgView()
                
                self?.mapCollectionDataSource?.items = self?.arrayList
                self?.collectionViewMap.reloadData()

                
                if self?.arrayList.count != 0 && self?.pageNo == 1 {
                    
                    guard let latitude = self?.arrayList[0].location?.latitude , let  longitude = self?.arrayList[0].location?.longitude  else {return}
                    
                    self?.selctedCoordinates = CLLocationCoordinate2D.init(latitude: latitude , longitude: longitude)
                    
                    guard let arrfieldLocation = self?.arrayList[0].location else {return}
                    
                    self?.mapView.moveCamera(GMSCameraUpdate.setCamera(GMSCameraPosition.camera(withTarget:CLLocationCoordinate2DMake(CLLocationDegrees(^arrfieldLocation.latitude), CLLocationDegrees(^arrfieldLocation.longitude)),zoom: 14)))
                    
                    self?.collectionViewMap.setContentOffset(CGPoint.zero, animated: true)
                    
                }
                
                self?.setupMap()
                
                if let centreIndex = self?.collectionViewMap.centerCellIndexPath(view: self?.collectionViewMap.superview) {
                        let item = self?.arrayList[centreIndex.item]
                        let camera = GMSCameraUpdate.setTarget( CLLocationCoordinate2D.init(latitude: ^item?.location?.latitude, longitude: ^item?.location?.longitude))
                        self?.mapView.moveCamera(camera)
                        self?.mapView.animate(toZoom: 14)
                    }
            
                self?.collectionViewMap.endFooterRefreshing()

                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                self?.collectionViewMap.endFooterRefreshing()

            }
            
        }, loader: pageNo == 1)
        
    }
    
    
//    //MARK: -  FilterViewController Delegate
//
//    func applyFieldsFilter( selectedMinPrice : String? , selectedMaxPrice : String? ,selectedMinDistance : String? ,selectedMaxDistance : String? ,selectedMinSize : String? ,selectedMaxSize : String? ,selectedAmenities : [String]? ,selectedGroundType : [String]? , isFilterApplied : Bool? ) {
//
//        redDot.isHidden = !(/isFilterApplied)
//        isFilterApply = isFilterApplied ?? true
//
//        self.selectedMinPrice = /selectedMinPrice == "" ? nil : /selectedMinPrice
//        self.selectedMaxPrice = /selectedMaxPrice == "" ? nil : /selectedMaxPrice
//
//        self.selectedMinDistance = /selectedMinDistance == "" ? nil : /selectedMinDistance
//        self.selectedMaxDistance = /selectedMaxDistance == "" ? nil : /selectedMaxDistance
//
//        self.selectedMinSize = /selectedMinSize == "" ? nil : /selectedMinSize
//        self.selectedMaxSize = /selectedMaxSize == "" ? nil : /selectedMaxSize
//
//        self.formatedMinSize = /selectedMinSize + "x" + /selectedMinSize == "x" ? nil : /selectedMinSize + "x" + /selectedMinSize
//        self.formatedMaxSize = /selectedMaxSize + "x" + /selectedMaxSize == "x" ? nil : /selectedMaxSize + "x" + /selectedMaxSize
//
//        self.arrSelectedAmenities  = selectedAmenities
//        self.arrSelectedGroundType = selectedGroundType
//
//        let groundtype  = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedGroundType)
//        let amenities   = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedAmenities)
//
//        arrFieldDataList = [FieldsData]()
//
//
//        if (isDiscoverFields) {
//
//             apiFieldsListing(router: BookAFieldEndPoint.discoverField(skip: 0.0 , limit: 5000.0 , lat: self.lat , lng: self.lng , sortType: sortType?.toString, maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice :  isFilterApply ? selectedMinPrice : nil , maxDistance : isFilterApply ? selectedMaxDistance : nil , minDistance :  isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? formatedMaxSize : nil , minSize : isFilterApply ? formatedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, fieldDate: nil, glive: isGliveFilterEnabled))
//
//        }else {
//
//             apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: dateArrayDateString ?? [] , time: bookAFieldData?.timeSlot , bookingType: bookAFieldData?.type?.uppercased(), period: bookAFieldData?.period?.uppercased(), frequency: bookAFieldData?.frequency, skip: 0.0, limit: 5000.0 , lat: self.lat , lng: self.lng  ,sortType: sortType?.toString , maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice : isFilterApply ? selectedMinPrice : nil, maxDistance : isFilterApply ? selectedMaxDistance : nil, minDistance : isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? selectedMaxSize : nil, minSize : isFilterApply ? selectedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, glive: isGliveFilterEnabled))
//        }
//    }
    
    //MARK: - fieldDetailViewControllerDelegate
    
//    func fieldLike (indexPath : IndexPath , isLiked : Bool?) {
//
//
//    }
    
}
