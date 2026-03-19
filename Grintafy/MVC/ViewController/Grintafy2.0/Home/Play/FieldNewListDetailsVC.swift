//
//  FieldNewListDetailsVC.swift
//  Grintafy
//
//  Created by admin on 01/05/24.
//  Copyright © 2024 com.example. All rights reserved.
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


class FieldNewListDetailsVC:  BaseViewController , FieldCellDelegate , SortViewControllerDelegate , MapViewControllerDelegate , FilterViewControllerDelegate, FeedsCellDelegate  {
    
    func updateFieldList(type: AcademySortTypeField?) {
        
    }
        
    //MARK: - Outlets
    @IBOutlet weak var tableViewFieldList: UITableView?
    @IBOutlet weak var lblTopBarTitle: UILabel!
    
    
    //MARK: - Properties
    var fieldNewListDataSource : TableViewDataSource??
    
    var isNoDataMore = false
    var isDiscoverFields = false

    
    var isDirectedFromMapVC : Bool?
    
    var bookAFieldData : BookingDetail?
    
    var arrayFieldsList = [FieldsData]()
    var adsData = [FieldsData]()
    var index : Double  = 0.0
    
    var milliseconds : UnixTime?
    var selectedDay  : String?
    
    var sortType : Int = SortTypeField.distanceNearestFirst.rawValue
    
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
    var totalCount: Int = 0
    
    weak var fieldVC:DiscoverFieldsGamesViewController?
    var discoverFieldRouter: BookAFieldEndPoint {
        let groundtype  = arrSelectedGroundType == nil ?  nil : convertArrayIntoJson(array: arrSelectedGroundType)
        let amenities   = arrSelectedGroundType == nil ?  nil : convertArrayIntoJson(array: arrSelectedAmenities)
        return BookAFieldEndPoint.discoverField(skip: index , limit: 10.0 , lat: lat , lng: lng , sortType: sortType.toString, maxPrice :  selectedMaxPrice , minPrice :  selectedMinPrice, maxDistance :  selectedMaxDistance, minDistance :  selectedMinDistance , maxSize :  formatedMaxSize, minSize : formatedMinSize , groundType : groundtype , Amenities : amenities, fieldDate: nil, glive: isGliveFilterEnabled)
    }
    let disposeBag = DisposeBag()
    var isGliveFilterEnabled: Bool = false {
        didSet {
            
            var gliveCheckBox:UIImage?
            
            if AppMode.isDarkMode{
                gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1))
            }else{
                gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.2901960784, green: 0.2901960784, blue: 0.2901960784, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0")
            }
            
            //            btnGlive?.setImage(/isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt") : #imageLiteral(resourceName: "ic_check_0"), for: .normal)
            hitApi()
        }
        
    }
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        

   
        
    }
    
    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
      //  tableViewFieldList?.registerCell(FieldsAdsCell.className)
        
        setUpTheme()
        initialSetUp()
        self.footerRefresh()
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
//        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        
    }
    
    //MARK:- Custom's Method
    func initialSetUp() {
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        
        self.lat = LocationManager.shared.latitude
        self.lng = LocationManager.shared.longitude
        lblTopBarTitle.text = ""
        
        configureBookTableView(arr: arrayFieldsList)
        
        if let dateJson = self.convertArrayIntoJson(array: isDiscoverFields ? [(Date().millisecondsSince1970).toString] : bookAFieldData?.dateArray as? [String]) {
            
            if let millsec = bookAFieldData?.dateArray as? [String]{
                
                selectedDay =  millsec[0].miliSecondToDateStringWithLocale(format: "dd MMM YYYY" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : "en_US")
            }
            
            dateArrayDateString = dateJson
        }
        
        self.arrayFieldsList = [FieldsData]()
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
        
        if (isDiscoverFields) {
            self.isNoDataMore = false
            index = 0.0
            apiFieldsListing(router: discoverFieldRouter)
        }else {
            if let date = dateArrayDateString {
                apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: date , time: bookAFieldData?.timeSlot , bookingType: bookAFieldData?.type?.uppercased(), period: bookAFieldData?.period?.uppercased(), frequency: bookAFieldData?.frequency, skip: 0.0, limit: 10.0 , lat: lat , lng: lng  ,sortType: sortType.toString , maxPrice : nil , minPrice :  nil, maxDistance :  nil, minDistance :  nil , maxSize :  nil, minSize : nil , groundType : nil , Amenities : nil, glive: isGliveFilterEnabled))
            }
            
        }
    }
    
    
    //MARK:- Footer Refresh
    
    func footerRefresh() {
        
        let footer = tableViewFieldList?.setUpFooterRefresh { [weak self] in
            
            self?.index += 10.0 // skip Limit
            
           // self?.tableViewFieldList?.endFooterRefreshing()
             
            
            self?.isFooterRefresh = true
            
          /*  if !isFilterApply {
                
                /*if let isDiscoverable = self?.isDiscoverFields, let router = self?.discoverFieldRouter {
                 self?.apiFieldsListing(router: router)
                 
                 } else {
                 
                 self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : nil , minPrice :  nil, maxDistance :  nil, minDistance :  nil , maxSize :  nil, minSize : nil , groundType : nil , Amenities : nil, glive: /self?.isGliveFilterEnabled))
                 }*/
                if self!.isDiscoverFields {
                    
                    if (^self?.isNoDataMore){
                        self?.tableViewFieldList?.endFooterRefreshing()

                        return
                    }
                    let router = self!.discoverFieldRouter
                    self?.apiFieldsListing(router: router)
                    
                } else {
                    
                    self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : nil , minPrice :  nil, maxDistance :  nil, minDistance :  nil , maxSize :  nil, minSize : nil , groundType : nil , Amenities : nil, glive: ^self?.isGliveFilterEnabled))
                }
                
                
            }
            else { */
                /*if let isDiscoverable = self?.isDiscoverFields,
                 let router = self?.discoverFieldRouter  {
                 self?.apiFieldsListing(router: router)
                 
                 } else {
                 let groundtype  = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedGroundType)
                 let amenities   = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedAmenities)
                 self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : self?.selectedMaxPrice , minPrice :  self?.selectedMinPrice, maxDistance :  self?.selectedMaxDistance, minDistance :  self?.selectedMinDistance , maxSize :  self?.formatedMaxSize, minSize : self?.formatedMinSize , groundType : groundtype , Amenities : amenities, glive: /self?.isGliveFilterEnabled))
                 }*/
                if self!.isDiscoverFields {
                    
                    if (^self?.isNoDataMore){
                        self?.tableViewFieldList?.endFooterRefreshing()
                        return
                    }
                    let router = self!.discoverFieldRouter
                    self?.apiFieldsListing(router: router)
                    
                } else {
                    
                    let groundtype  = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedGroundType)
                    
                    let amenities   = self?.arrSelectedGroundType == nil ?  nil : self?.convertArrayIntoJson(array: self?.arrSelectedAmenities)
                    
                    self?.apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: self?.dateArrayDateString ?? [] , time: self?.bookAFieldData?.timeSlot , bookingType: self?.bookAFieldData?.type?.uppercased() , period: self?.bookAFieldData?.period?.uppercased() , frequency: self?.bookAFieldData?.frequency, skip: self?.index, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: self?.sortType.toString , maxPrice : self?.selectedMaxPrice , minPrice :  self?.selectedMinPrice, maxDistance :  self?.selectedMaxDistance, minDistance :  self?.selectedMinDistance , maxSize :  self?.formatedMaxSize, minSize : self?.formatedMinSize , groundType : groundtype , Amenities : amenities, glive: ^self?.isGliveFilterEnabled))
                }
          //  }
            
            
            
        }.SetUp { (footer) in
            
            footer.setText("", mode: .pullToRefresh)
            footer.setText("string.loading".localized, mode: .refreshing)
        }
        
        footer?.refreshMode = .scroll
        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //MARK:- Api's Discover and Book a FieldsListing
    
    func apiFieldsListing(router : Router) {
        

        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                
                guard let self = self else { return }
                
                guard let responses = responseValue  as? FieldsListModel else {
                    self.tableViewFieldList?.endFooterRefreshing()
                    
                    return}
                guard let arr = responses.data?.fields  else {
                    self.tableViewFieldList?.endFooterRefreshing()
                    
                    return}
                
               // self.totalCount = self.totalCount  + arr.count
                
                if(^self.arrayFieldsList.count == 0 || self.index == 0.0) {
                    self.arrayFieldsList = arr
                    
                }else {
                    arr.forEach({ (element) in
                        self.arrayFieldsList.append(element)
                    })
                }
                

                
                self.fieldNewListDataSource??.items = self.arrayFieldsList
                self.tableViewFieldList?.endFooterRefreshing()
                self.tableViewFieldList?.reloadData()
                self.setTableViewBgView()
                self.isFooterRefresh = false
                
                self.isNoDataMore = (arr.isEmpty || arr.count < 10)
                
                if self.isDiscoverFields{
                    guard let adsData = responses.data?.ads else {
                        self.tableViewFieldList?.endFooterRefreshing()
                        return }
                    if adsData.adType == "popup"{
                        self.showAdPopup(model: adsData)
                    }else{
                        
                        if self.arrayFieldsList.count > 0{
                            if arrayFieldsList.count > 1 && adsData != nil{
                            var startRange = 0
                            let adGameData = FieldsData()
                            adGameData.advertisement = adsData
                            let presntArr = self.arrayFieldsList.filter({$0.advertisement != nil})
                            if presntArr.count > 0 {
                                let lastObject = presntArr.last
                                let mArray = self.arrayFieldsList as NSArray
                                startRange =  mArray.index(of: lastObject!)
                            }
                            
                            let position = ^adsData.position
                            var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                            if adPlacementIndex >= self.arrayFieldsList.count{
                                adPlacementIndex = self.arrayFieldsList.count
                            }
                            
                            
                            let randomIndex = Int.random(within: startRange..<(self.arrayFieldsList.count ))
                            
                            if adPlacementIndex >= 0{
                                
                                self.arrayFieldsList.insert(adGameData, at: adPlacementIndex)
                            }
                            //                                                        if self.adsData.count == 0{
                            //                                                            self.adsData.append(adGameData)
                            //                                                        }else{
                            //                                                            let presntArr = self.adsData.filter({$0.advertisement?._id == adGameData.advertisement?._id})
                            //                                                            if presntArr.count == 0 {
                            //                                                                self.adsData.append(adGameData)
                            //                                                            }
                            //                                                        }
                            //                                                        self.addAdvertisements()
                        }
                        }
                        
                    }
                    
                    
                }
                
                self.fieldNewListDataSource??.items = self.arrayFieldsList
                self.tableViewFieldList?.reloadData()
                self.setTableViewBgView()
                self.isFooterRefresh = false
                
                //                if let isDiscoverFields = self.isDiscoverFields , let selectedDay = self.selectedDay {
                
                if (!self.isDiscoverFields) {
                    
                    guard let selectedDay = self.selectedDay else { return }
                    
                    let strTime = L102Language.isRTL ? ^self.bookAFieldData?.timeSlot?.lowercased() + " - " +  selectedDay : selectedDay + " - " + ^self.bookAFieldData?.timeSlot?.lowercased()
                    let localizedValue = "string.resultsFor".localized
                    let lblValue = "\(self.arrayFieldsList.count) " + localizedValue + " · "
                    self.lblTopBarTitle.text = strTime
                    self.totalCount = self.arrayFieldsList.count
                 //   self.lblTimeTitle.text = strTime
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
    
    func showAdPopup(model:Advertisement){
        if ^ez.topMostVC?.isKind(of: NewPopupAdVC.self){
            return
        }
        
        let vc = StoryboardScene.LoginAndSignup.newPopupAdViewController.instantiate()
        print(model.descArabic)
        vc.modalPresentationStyle = .overFullScreen
        vc.modelAds = model
        ez.topMostVC?.presentVC(vc)
    }
    
    
    func addAdvertisements(){
        for f in self.arrayFieldsList{
            if f.advertisement != nil{
                let mArray = self.arrayFieldsList as! NSArray
                let index = mArray.index(of: f)
                self.arrayFieldsList.remove(at: index)
            }
        }
        var adCount = 0
        for ads in self.adsData{
            
            for i in 0...self.arrayFieldsList.count {
                
                if Double(i).truncatingRemainder(dividingBy: Double(5 + adCount)) == 1{
                    
                    
                    self.arrayFieldsList.insert(ads, at: i )
                    
                    
                }
            }
            
            
            
            adCount += 3
        }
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
    
    
    //MARK:- Table View Configure Function
    var storedOffset = [Int:CGFloat]()
    var collapsedIndices = [Int:Bool]()
    
    func configureBookTableView(arr : [FieldsData]) {
        
//        TableViewDataSource(items: isDiscoverFields == true ?  arr : arrayFieldsList, tableView: tableViewFieldList, cellIdentifier:FieldTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
        tableViewFieldList?.registerCell(FieldTVCell.className)
        tableViewFieldList?.registerCell(FieldsAdsCell.className)
    //    tableViewFieldList?.register(UINib.init(nibName: FieldTVCell.className, bundle: nil), forCellReuseIdentifier: FieldTVCell.className)

        
        fieldNewListDataSource = TableViewDataSource(items: isDiscoverFields == true ?  arr : arrayFieldsList, tableView: tableViewFieldList, cellIdentifier:FieldTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
            guard let mItem = item as? FieldsData else { return }
            if mItem.advertisement != nil{
                let cell = cell as? FieldsAdsCell
                
                if let indexPath = indexpath{
                    
                    cell?.modelAds = mItem.advertisement
                    cell?.delegate = self
                    cell?.index = indexPath
                    cell?.reloadBlock = {[weak self] in
                        self?.tableViewFieldList?.beginUpdates()
                        self?.tableViewFieldList?.endUpdates()
                    }
                }
            }else{
//                let cell = cell as? FieldListTableViewCell
//                
//                if let indexPath = indexpath  {
//                    
//                    cell?.configureCell (model : item as? FieldsData , indexPath : indexPath)
//                    cell?.delegate = self
//                }
                
                let cell = cell as? FieldTVCell
               // let fields = playFieldResults[indexpath!.row]
                if let indexPath = indexpath{
                    cell?.configureCell (model : item as? FieldsData , indexPath : indexPath)
                }
            }
            
        }, aRowSelectedListener: { (indexPath, cell) in
            
//            let vc = StoryboardScene.BookAField.academyDetailViewController.instantiate()
//            vc.prevoiusIndexPath = indexPath
//            self.pushVC(vc)
            
            if !self.isDiscoverFields {

                let distance = self.arrayFieldsList[indexPath.row].distance ?? 0
                
                if distance > Float(30){
                    
                    var completeString = ""
                    if L102Language.isRTL{
                        completeString = "عنك, هل تريد إكمال اجرائات حجز الملعب ؟  "+"\(String(format:"%.1f",^distance/1000))"+"\("string.km".localized)"+" هذا الملعب يبعد مسافة"
                    }else{
                        completeString = "This field is "+"\(String(format:"%.1f",^distance/1000))"+"\("string.km".localized)"+" away from you, are you sure you want to book this field?"
                    }

                    completeString.alert(title: nil, options: "No".localized, "Yes".localized) { [weak self] (response) in
                        guard let self = self else { return }
                        if response == "Yes".localized {
                            self.getFieldDetails(grpId: ^self.arrayFieldsList[indexPath.row].fieldId ,
                                                 index: indexPath.row ,
                                                 dates : self.dateArrayDateString ,
                                                 isFromDiscoverTab : self.isDiscoverFields ,
                                                 bookingDetail: self.bookAFieldData ?? (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil),
                                                 delegate: self ,
                                                 indexPath : indexPath,
                                                 isHideBottomBtn: false) // definition in Base Class

                        }
                    }
                }else{
                    if self.arrayFieldsList[indexPath.row].advertisement != nil {return}
                    self.getFieldDetails(grpId: ^self.arrayFieldsList[indexPath.row].fieldId ,
                                         index: indexPath.row ,
                                         dates : self.dateArrayDateString ,
                                         isFromDiscoverTab : self.isDiscoverFields ,
                                         bookingDetail: self.bookAFieldData ?? (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil),
                                         delegate: self,
                                         indexPath : indexPath,
                                         isHideBottomBtn: false) // definition in Base Class
                }

            }else{
                if self.arrayFieldsList[indexPath.row].advertisement != nil {return}
                self.getFieldDetails(grpId: ^self.arrayFieldsList[indexPath.row].fieldId ,
                                     index: indexPath.row ,
                                     dates : self.dateArrayDateString ,
                                     isFromDiscoverTab : self.isDiscoverFields ,
                                     bookingDetail: self.bookAFieldData ?? (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil),
                                     delegate: self ,
                                     indexPath : indexPath,
                                     isHideBottomBtn: false) // definition in Base Class

            }



            
            
        }, willDisplayCell: { (indexPath,cell,item) in
//            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
            if let mCell = cell as? FieldsAdsCell{
                
                mCell.collectionViewOffset = self.storedOffset[indexPath.row] ?? 0
                // mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
                mCell.collapsedIndices = self.collapsedIndices
                // self.tableViewFeeds.reloadData()
            }
        }, viewforHeaderInSection: { (int) -> UIView? in
            
            let view = GamesHeaderView.instanceFromNib()
            view.lblTitle?.text = "\(self.totalCount)" +  " Fields found for you"
            view.lblFilterText.text = "Choose New Date".localized
            view.imgFilter.image = UIImage(named: "calendar")
            view.fieldScreen = true
            view.viewMain.backgroundColor = UIColor(hexString: "161918")
            view.redirectTofilter = {
                self.popVC()
            }
            return view
        })
        
        if let hhh = fieldNewListDataSource{
            tableViewFieldList?.delegate   = hhh
            tableViewFieldList?.dataSource = hhh
        }
        
        fieldNewListDataSource??.cellHeight = 187
        fieldNewListDataSource??.headerHeight = 50
    }
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (arrayFieldsList.count == 0) {
            
          //  viewPlaceholder?.isHidden = false

            
//            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
//            emptyLabel.text = "LabelTitle.noFields".localized
//            emptyLabel.textAlignment = .center
//            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
//            emptyLabel.textColor = .darkGray
//            self.tableViewFieldList?.backgroundView = emptyLabel
            
            self.fieldNewListDataSource??.items = []
            self.tableViewFieldList?.reloadData()
            
        }else {
           // viewPlaceholder?.isHidden = true

            self.tableViewFieldList?.backgroundView = nil
        }
    }
    
    
    //MARK: - Fields Cell Delegate
    
    func actionLikeAndShare(indexpath : IndexPath? , tag : Int?) {
        
        /*  guard let indexPath = indexpath else {return}
        
        if let model = fieldListDataSource?.items?[indexPath.row] as? FieldsData  {
            
            switch tag {
            case 1?:
                self.handleFieldsLikeFeature(indexPath : indexPath , model : model)
                
            case 2?:
                self.handleShare(indexPath : indexPath , model : model)
                
            default: break
            }
        }*/
    }
    
    // MARK: - Handle Fields Feature - Like  Share
    func handleFieldsLikeFeature (indexPath  : IndexPath , model : FieldsData) {
        
        
        let isLiked = model.isLiked == true ? "false" : "true"
        
        let model = self.arrayFieldsList[indexPath.row]
        
        model.isLiked = isLiked.toBool()
        
        apiLikeField(isLike : isLiked , fieldId: model.fieldId)
        if let cell = tableViewFieldList?.cellForRow(at: indexPath) as? FieldListTableViewCell {
            cell.likeCountUpdate(selected: ^model.isLiked)
        }
        //        tableViewFieldList.reloadRows(at: [indexPath], with: .none)
    }
    
    // Field share feature
    func handleShare(indexPath  : IndexPath , model : FieldsData) {
        
        guard let fieldId = model.fieldId else {return}
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.fieldShared.rawValue , id : fieldId, txt: ^model.name)
    }
    
}

//MARK:- Button Actions
extension FieldNewListDetailsVC {
    
    @IBAction func btnBackClick(_ sender: UIButton) {
        self.popVC()
    }
    
    //MARK: -  Sorting Delegate
    func applyFieldsSort( type : SortTypeField?) {
        self.updateFieldsModel(type: type)
    }
    
    //MARK: - MapViewControllerDelegate
    
    func updateFieldList( type : SortTypeField?) {
        
        self.updateFieldsModel(type: type)
    }
    
    // Update FieldList Thorugh Delegate
    
    func updateFieldsModel (type : SortTypeField?) {
        
        guard let type1 = type?.rawValue  else{return}
        
        self.isNoDataMore = false
        self.index = 0
        
        sortType = type1
        arrayFieldsList = [FieldsData]()
        
        let groundtype  = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedGroundType)
        let amenities   = self.arrSelectedGroundType == nil ?  nil : self.convertArrayIntoJson(array: self.arrSelectedAmenities)
        
        
        if (isDiscoverFields) {
            
            apiFieldsListing(router: discoverFieldRouter)
            
        }else {
            
            apiFieldsListing(router: BookAFieldEndPoint.bookingStep1(date: dateArrayDateString ?? [] , time: bookAFieldData?.timeSlot , bookingType: bookAFieldData?.type?.uppercased(), period: bookAFieldData?.period?.uppercased(), frequency: bookAFieldData?.frequency, skip: 0.0, limit: 10.0 , lat: LocationManager.shared.latitude , lng: LocationManager.shared.longitude  ,sortType: sortType.toString , maxPrice : isFilterApply ? selectedMaxPrice : nil , minPrice : isFilterApply ? selectedMinPrice : nil, maxDistance : isFilterApply ? selectedMaxDistance : nil, minDistance : isFilterApply ? selectedMinDistance : nil , maxSize : isFilterApply ? formatedMaxSize : nil , minSize : isFilterApply ? formatedMinSize : nil , groundType : isFilterApply ? groundtype : nil , Amenities : isFilterApply ? amenities : nil, glive: isGliveFilterEnabled))
            
        }
    }
}

extension FieldNewListDetailsVC {
    
    //MARK: -  FilterViewController Delegate
    
    func applyFieldsFilter( selectedMinPrice : String? , selectedMaxPrice : String? ,selectedMinDistance : String? ,selectedMaxDistance : String? ,selectedMinSize : String? ,selectedMaxSize : String? ,selectedAmenities : [String]? ,selectedGroundType : [String]? , isFilterApplied : Bool?) {
        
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
        
        Analytics.logEvent("field_ad_click", parameters: nil)

        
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
    
}

extension FieldNewListDetailsVC : fieldDetailViewControllerDelegate {
    
    func fieldLike (indexPath : IndexPath , isLiked : Bool?){
        
        let model = self.arrayFieldsList[indexPath.row]
        model.isLiked = isLiked
        tableViewFieldList?.reloadRows(at: [indexPath], with: .none)
    }
}
