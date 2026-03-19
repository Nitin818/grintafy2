//
//  AcademyListVC.swift
//  Grintafy
//
//  Created by Interns on 04/11/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit
import EZSwiftExtensions
import AVKit
import AVFoundation
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable
import FirebaseAnalytics

class AcademyListVC: BaseViewController , FieldCellDelegate , SortViewControllerDelegate , MapViewControllerDelegate , AcademyFilterViewControllerDelegate, FeedsCellDelegate {
    
  
    //MARK: - Outlets
    
    @IBOutlet weak var viewPlaceholder: ViewGrayWhiteBackground!
    @IBOutlet weak var tableViewFieldList: UITableView?
    @IBOutlet weak var viewNavigationBar: UIView!
    @IBOutlet weak var lblTopBarTitle: UILabel!
    @IBOutlet weak var lblTimeTitle: UILabel!
    @IBOutlet var redDot: UIView!
    
    @IBOutlet weak var btnMap: UIButton!
    @IBOutlet weak var btnSort: UIButton!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet var vwMenuList: AnimatableView?
    
    //MARK: - Properties
    var academyDataSource : AcademyDataSource?
    
    var isFromFDL = false
    var isDiscoverFields = false
    var isGliveFilterEnabled: Bool = false {
        didSet {
            
            hitApi()
        }
    }
    
    
    var arrCityListing = [LanguageHandlerString]()

    var isDirectedFromMapVC : Bool?
    
    var bookAFieldData : BookingDetail?
    
    var arrayAcademyList = [Academy]()
    var adsData = [Academy]()
    var index : Double  = 0.0
    
    var milliseconds : UnixTime?
    var selectedDay  : String?
    
    var selectedCityId: String?
    var selectedFilter: Int?
    var selectedAgeGroup = [Int]()
    var selectedAgeGroupString: String?
    
    var sortType : Int = AcademySortTypeField.distanceNearestFirst.rawValue
    
    var selectedMaxPrice : String? = nil
    var selectedMinPrice : String? = nil
    
    var selectedMaxDistance : String? = nil
    var selectedMinDistance : String? = nil
    
    var selectedMaxSize : String? = FilterFields.maxSize.get()
    var selectedMinSize : String? = FilterFields.minSize.get()
    var formatedMinSize : String?
    var formatedMaxSize : String?
    var arrSelectedGroundType : [String]?
    var arrSelectedAmenities  : [String]?
    var dateArrayDateString : Any?
    var isFilterApply = false
    var isFooterRefresh = false
    var shouldRefreshData = false
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var currentAddress: String?
    weak var fieldVC:DiscoverFieldsGamesViewController?
    var discoverFieldRouter: BookAFieldEndPoint {
        
        selectedAgeGroupString = selectedAgeGroupString == "[]" ? nil : selectedAgeGroupString
        
        return BookAFieldEndPoint.academiesList(lat: lat, lng: lng, minDistance: selectedMinDistance, maxDistance: selectedMaxDistance, minPrice: selectedMinPrice, maxPrice: selectedMaxPrice, type: sortType.toString, cityId: selectedCityId, ageGroup: selectedAgeGroupString, fdl: isFromFDL) //BookAFieldEndPoint.discoverField(skip: index , limit: 10.0 , lat: lat , lng: lng , sortType: sortType.toString, maxPrice :  selectedMaxPrice , minPrice :  selectedMinPrice, maxDistance :  selectedMaxDistance, minDistance :  selectedMinDistance , maxSize :  formatedMaxSize, minSize : formatedMinSize , groundType : groundtype , Amenities : amenities, fieldDate: nil, glive: isGliveFilterEnabled)
    }
    let disposeBag = DisposeBag()
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        //        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //        segmentControllerHome.backg
        
        
        btnMap.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_switch_map-1") : #imageLiteral(resourceName: "ic_switch_map_dark") ) : #imageLiteral(resourceName: "ic_switch_map") , for: .normal)
        btnSort.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_sortby") : #imageLiteral(resourceName: "ic_switch_sort_dark") ): #imageLiteral(resourceName: "ic_switch_sort") , for: .normal)
        btnFilter.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_filter-1") : #imageLiteral(resourceName: "ic_switch_filter_dark") ) : #imageLiteral(resourceName: "ic_switch_filter") , for: .normal)
        
        //        btnAll.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , forState: .normal)
        //        btnNearBy.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , forState: .normal)
        //        btnOthers.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , forState: .normal)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: ((vwMenuList?.rx.backgroundColor)!))
            
            //            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnAll.rx.backgroundColor))
            //            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnNearBy.rx.backgroundColor))
            //            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnOthers.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }
    
    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpTheme()
        
        initialSetUp()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if shouldRefreshData {
            shouldRefreshData = false
            self.hitApi()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        
    }
    
    //MARK:- Custom's Method
    func initialSetUp() {
        
        apiGetAllCities(shouldOpenList: false)
        
        redDot.isHidden = true
        
        self.lat = LocationManager.shared.latitude
        self.lng = LocationManager.shared.longitude
        lblTopBarTitle.text = ""
        
        viewNavigationBar.isHidden =  isDiscoverFields
        configureBookTableView(arr: arrayAcademyList)
        
        if let dateJson = self.convertArrayIntoJson(array: isDiscoverFields ? [(Date().millisecondsSince1970).toString] : bookAFieldData?.dateArray as? [String]) {
            
            if let millsec = bookAFieldData?.dateArray as? [String]{
                
                selectedDay =  millsec[0].miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : "en_US")
            }
            
            dateArrayDateString = dateJson
        }
        
        self.arrayAcademyList = [Academy]()
        if !shouldRefreshData {
            hitApi()
        }
    }
    
 
    //MARK: - City changed
    func placeChanegd(lat: Double, lng: Double, address: String?, isInFront: Bool) {
        
        self.lat = lat
        self.lng = lng
        self.currentAddress = address
        
        if isInFront {
            self.hitApi()
        } else {
            shouldRefreshData = true
        }
    }
    
    func hitApi () {
        
        
        apiFieldsListing(router: discoverFieldRouter)
        
    }
    
    
    //MARK:- Footer Refresh
    
//    func footerRefresh() {
//
//        let footer = tableViewFieldList?.setUpFooterRefresh { [weak self] in
//
//            self?.index += 10.0 // skip Limit
//
//            guard let isFilterApply = self?.isFilterApply else { self?.tableViewFieldList?.endFooterRefreshing()
//                return }
//
//            self?.isFooterRefresh = true
//
//            if !isFilterApply {
//
//                /*if let isDiscoverable = self?.isDiscoverFields, let router = self?.discoverFieldRouter {
//                 self?.apiFieldsListing(router: router)
//
//                 } else {
//
//                 self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : nil , minPrice :  nil, maxDistance :  nil, minDistance :  nil , maxSize :  nil, minSize : nil , groundType : nil , Amenities : nil, glive: /self?.isGliveFilterEnabled))
//                 }*/
//                if self!.isDiscoverFields {
//                    let router = self!.discoverFieldRouter
//                    self?.apiFieldsListing(router: router)
//
//                } else {
//
//                    self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : nil , minPrice :  nil, maxDistance :  nil, minDistance :  nil , maxSize :  nil, minSize : nil , groundType : nil , Amenities : nil, glive: /self?.isGliveFilterEnabled))
//                }
//
//
//            }
//            else {
//                /*if let isDiscoverable = self?.isDiscoverFields,
//                 let router = self?.discoverFieldRouter  {
//                 self?.apiFieldsListing(router: router)
//
//                 } else {
//                 let groundtype  = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedGroundType)
//                 let amenities   = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedAmenities)
//                 self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : self?.selectedMaxPrice , minPrice :  self?.selectedMinPrice, maxDistance :  self?.selectedMaxDistance, minDistance :  self?.selectedMinDistance , maxSize :  self?.formatedMaxSize, minSize : self?.formatedMinSize , groundType : groundtype , Amenities : amenities, glive: /self?.isGliveFilterEnabled))
//                 }*/
//                if self!.isDiscoverFields {
//                    let router = self!.discoverFieldRouter
//                    self?.apiFieldsListing(router: router)
//
//                } else {
//                    let groundtype  = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedGroundType)
//                    let amenities   = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedAmenities)
//                    self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : self?.selectedMaxPrice , minPrice :  self?.selectedMinPrice, maxDistance :  self?.selectedMaxDistance, minDistance :  self?.selectedMinDistance , maxSize :  self?.formatedMaxSize, minSize : self?.formatedMinSize , groundType : groundtype , Amenities : amenities, glive: /self?.isGliveFilterEnabled))
//                }
//            }
//
//
//
//        }.SetUp { (footer) in
//
//            footer.setText("", mode: .pullToRefresh)
//            footer.setText("string.loading".localized, mode: .refreshing)
//        }
//
//        footer?.refreshMode = .scroll
//        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//        footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
//    }
    
    //MARK:- Api's Discover and Book a FieldsListing
    
    func apiFieldsListing(router : Router) {
        
        APIManager.shared.request(with: router , completion: {  (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? AcademyListModel else {
                    self.tableViewFieldList?.endFooterRefreshing()
                    
                    return}
                guard let arr = responses.data?.academy  else {
                    self.tableViewFieldList?.endFooterRefreshing()
                    
                    return}
                
                self.arrayAcademyList = arr
                    
               
                self.academyDataSource?.items = self.arrayAcademyList
                self.tableViewFieldList?.endFooterRefreshing()
                self.tableViewFieldList?.reloadData()
                self.setTableViewBgView()
                self.isFooterRefresh = false
                
              
                self.academyDataSource?.items = self.arrayAcademyList
                self.tableViewFieldList?.reloadData()
                self.setTableViewBgView()
                self.isFooterRefresh = false
                
                //                if let isDiscoverFields = self.isDiscoverFields , let selectedDay = self.selectedDay {
                
                if (!self.isDiscoverFields) {
                    
                    guard let selectedDay = self.selectedDay else { return }
                    
                    let strTime = L102Language.isRTL ? ^self.bookAFieldData?.timeSlot?.lowercased() + " · " +  selectedDay : selectedDay + " · " + ^self.bookAFieldData?.timeSlot?.lowercased()
                    let localizedValue = "string.resultsFor".localized
                    let lblValue = "\(self.arrayAcademyList.count) " + localizedValue + " · "
                    self.lblTopBarTitle.text = lblValue
                    
                    self.lblTimeTitle.text = strTime
                }
                //                }
                ez.dispatchDelay(0.8, closure: {
                    self.tableViewFieldList?.endFooterRefreshing()
                })
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: !isFooterRefresh)
    }
    
   
    //MARK:- Table View Configure Function
    var storedOffset = [Int:CGFloat]()
    var collapsedIndices = [Int:Bool]()
    
    func configureBookTableView(arr : [Academy]) {
        
        academyDataSource = AcademyDataSource.init(items: arr, tableView: tableViewFieldList, cellIdentifier: "AcademyListTableViewCell", configureCellBlock: { (cell, item, indexpath) in
            guard let mItem = item as? Academy else { return }
            
            let cell = cell as? AcademyListTableViewCell
            
            if let indexPath = indexpath  {
                
                cell?.isFromFDL = self.isFromFDL
                cell?.configureCell (model : item as? Academy , indexPath : indexPath)
                cell?.delegate = self
            }
            
            
        }, aRowSelectedListener: { (indexPath, cell) in
            
//            let vc = StoryboardScene.BookAField.academyDetailViewController.instantiate()
//            vc.prevoiusIndexPath = indexPath
//            self.pushVC(vc)
            
             let academies = self.arrayAcademyList

             self.getAcademyDetails(isFromDiscoverTab: true, indexPath: indexPath, id: ^academies[indexPath.item]._id, academy: academies[indexPath.item])

        }, willDisplayCell: { (indexPath,cell,item) in
            
            if let mCell = cell as? FieldsAdsCell{
                
                mCell.collectionViewOffset = self.storedOffset[indexPath.row] ?? 0
                // mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
                mCell.collapsedIndices = self.collapsedIndices
                // self.tableViewFeeds.reloadData()
            }
            
        }, didEndDisplayCell: {
            (indexPath,cell,item) in
        
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewFieldList?.delegate   = academyDataSource
        tableViewFieldList?.dataSource = academyDataSource
    }
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (arrayAcademyList.count == 0) {
            
            viewPlaceholder?.isHidden = false
            
//            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
//            emptyLabel.text = "No Academies".localized
//            emptyLabel.textAlignment = .center
//            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
//            emptyLabel.textColor = .darkGray
//            self.tableViewFieldList?.backgroundView = emptyLabel
            
            self.academyDataSource?.items = []
            self.tableViewFieldList?.reloadData()
            
        }else {
            viewPlaceholder?.isHidden = true
            self.tableViewFieldList?.backgroundView = nil
        }
    }
    
    
    //MARK: - Fields Cell Delegate
    
    func actionLikeAndShare(indexpath : IndexPath? , tag : Int?) {
        
        guard let indexPath = indexpath else {return}
        
        
        
        if let model = self.academyDataSource?.items?[indexPath.row] as? Academy {
            
            self.handleShare(indexPath : indexPath , model : model)
        }
    }
    

    // Field share feature
    func handleShare(indexPath  : IndexPath , model : Academy) {
        
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.academy.rawValue , id : ^model._id, txt: ^model.name)
        
    }
    
}

//MARK:- Button Actions
extension AcademyListVC {
    
    @IBAction func btnMap(_ sender: UIButton) {
        
        if (self.arrayAcademyList.count != 0) {

            //MARK:- Check whether arrFieldList or arrDiscoverFields are not empty
            let vc = StoryboardScene.BookAField.AcademyMapVC.instantiate()

            vc.isFromFDL = self.isFromFDL
            vc.index = self.index
            vc.mapViewFieldData = (false , arrayAcademyList ,[])
            vc.isDiscoverFields = self.isDiscoverFields
            vc.bookAFieldData = self.bookAFieldData
            vc.currentAddress = self.currentAddress
            vc.lat = self.lat
            vc.lng = self.lng
            vc.isRedDotHidden = self.redDot.isHidden
            vc.sortType = self.sortType
            vc.delegate = self

            vc.selectedMinPrice = selectedMinPrice
            vc.selectedMaxPrice = selectedMaxPrice

            vc.selectedMinDistance = selectedMinDistance
            vc.selectedMaxDistance = selectedMaxDistance

            vc.selectedMinSize = selectedMinSize
            vc.selectedMaxSize = selectedMaxSize
            vc.arrCityListing = self.arrCityListing
            vc.isFilterApply = isFilterApply

            self.pushVC(vc)
            //
        } else {

            let str = "No Academies are Available to Locate".localized
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: str, type: .info)
        }
    }
    
    @IBAction func btnSort(_ sender: UIButton) {
        
        //MARK:- Check whether arrFieldList or arrDiscoverFields are not empty
        
        let vc = StoryboardScene.BookAField.sortViewController.instantiate()
        vc.arrSort =  Arrays.academyFilter.get()
        vc.delegate = self
        vc.isFromAcademy = true
        vc.selectedIndex = sortType
        pushVC(vc)
    }
    
    
    @IBAction func btnFilter(_ sender: UIButton) {
        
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
    
    
    func applyAcademySort(type: AcademySortTypeField?) {
        self.updateFieldsModel(type: type)
    }
    
    //MARK: -  Sorting Delegate
    func applyFieldsSort( type : AcademySortTypeField?) {
        self.updateFieldsModel(type: type)
    }
    
    //MARK: - MapViewControllerDelegate
    
    func updateFieldList( type : AcademySortTypeField?) {
        
        self.updateFieldsModel(type: type)
    }
    
    // Update FieldList Thorugh Delegate
    
    func updateFieldsModel (type : AcademySortTypeField?) {
        
        guard let type1 = type?.rawValue  else{return}
        
        self.index = 0
        
        sortType = type1
        arrayAcademyList = [Academy]()
      
        hitApi()
    }
}

extension AcademyListVC {
    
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

        arrayAcademyList = [Academy]()
        
        
        hitApi()
        
    }
  
    
    func actionPostLikeCommentAndShare(indexpath: IndexPath?, tag: Int?) {
        
    }
    
    func actionViewProfile(id: String?) {
        
    }
    
    func actionViewMore(model:Advertisement){
        let url  = URL(string: model.url ?? "" )
        
        if let URL = url,UIApplication.shared.canOpenURL(URL) {
            
            self.apiNewAdsClick(modelAds: model)

            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                
                _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                
            }else{
                
                
                UIApplication.shared.open(url!, options: [:], completionHandler: nil)
            }
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
        }
    }
    
    func apiNewAdsClick(modelAds : Advertisement) {
        
        Analytics.logEvent("academy_ad_click", parameters: nil)

        APIManager.shared.request(with:  NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: modelAds.viewId ?? ""), completion: {
            (response) in
            
            switch response {
            case .success(_):
                print("success")
                //                guard let url  = URL(string: modelAds.url ?? "www.google.com") else { return }
                //
                //                if UIApplication.shared.canOpenURL(url) {
                //                    UIApplication.shared.openURL(url)
                //                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func actionVideo(url : URL?) {
        
        guard let urlVideo = url  else { return}
        
        let player = AVPlayer(url: urlVideo)
        let playerViewController = AVPlayerViewController()
        
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        
        playerViewController.player = player
        player.play()
        
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
    }
    
    func actionFilterBtnPressed(senderTag: Int?) {
        print("actionFilterBtnPressed")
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
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: shouldOpenList)
    }
    
}

