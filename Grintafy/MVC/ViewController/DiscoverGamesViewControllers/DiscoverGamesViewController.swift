//
//  DiscoverGamesViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import AVKit
import AVFoundation
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable
import FirebaseAnalytics

class DiscoverGamesViewController: BaseViewController , DelegateSortingImplemented , DelegateFilterImplemented , DelegateFilterFromMapVC , GameDetailViewControllerDelegate ,FeedsCellDelegate{
    
    func actionFilterBtnPressed(senderTag: Int?) {
        print("actionFilterBtnPressed")
    }
    
    func actionPostLikeCommentAndShare(indexpath: IndexPath?, tag: Int?) {
        
    }
    
    func actionViewProfile(id: String?) {
        
    }
    
    
    //MARK: - GameDetailViewControllerDelegate
    func updateGameListModel(gameIdFromDiscoverGame: String?) {
        
        let value = self.gameTypeWentAhead
        
        let item = self.arrayGamesList.filter{($0._id == gameIdFromDiscoverGame)}
        
        
        switch value {
        case .Created? :
            print("efwefthw")
            
        case .Upcoming? :
            
            item.first?.keyType = 6
            
        case .Requested? :
            
            item.first?.keyType = 6
            
        case .Request? :
            
            item.first?.keyType = 6
            
        case .Played? :
            print("htyhyj")
            
        case .SendRequest?:
            item.first?.keyType = 2
            
        case .PendingPayment:
            break
            
        default:
            print("efwewf")
        }
        
        self.gamesListDataSource?.items = self.arrayGamesList
        self.tableViewGamesList?.reloadData()
        self.index = 1.0
        
    }
    
    
    //    func updateGameListModel() {
    //
    //        // just only for refresh Game Listing
    //        setupSortFilterData()
    //    }
    
    
    //MARK: - Outlets
    @IBOutlet weak var btnCreateGame: UIButtonGreenColor!
    
    @IBOutlet weak var lblTitleHeader: UILabel!
    @IBOutlet weak var viewMainTitleHeader: ViewMainHeaderBackground!
    
    @IBOutlet weak var stackViewFiltersHeader: UIStackView!
    @IBOutlet weak var lblNoActiveGames: UILabel!
    @IBOutlet weak var viewPlaceholder: UIView!
    @IBOutlet weak var imageViewPlaceholder: UIImageView!
    @IBOutlet weak var btnGlive: UIButton!
    
    @IBOutlet weak var tableViewGamesList: UITableView?
    @IBOutlet var redDot: UIView!
    
    @IBOutlet weak var btnOthers: UIButton!
    @IBOutlet weak var btnNearBy: UIButton!
    @IBOutlet weak var btnAll: UIButton!
    
    @IBOutlet weak var btnMap: UIButton!
    @IBOutlet weak var btnSort: UIButton!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet var vwMenuList: AnimatableView?
    
    
    //MARK: - Properties
    let sortVC   = StoryboardScene.DiscoverGamesFields.discoverGamesSortViewController.instantiate()
    var mapVC    = StoryboardScene.DiscoverGamesFields.discoverGamesMapViewController.instantiate()
    let filterVC = StoryboardScene.DiscoverGamesFields.discoverGamesFiltersViewController.instantiate()
    
    var gamesListDataSource : GamesTableDataSource?
    
    var promo:PromoData2?
    var isFromTryoutMoreList:Bool = false
    var isGliveFilterEnabled: Bool = false {
        didSet {
            
//            btnGlive?.setImage(/isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt") : #imageLiteral(resourceName: "ic_check_0"), for: .normal)
            var gliveCheckBox:UIImage?
            
            if AppMode.isDarkMode{
                gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1))
            }else{
                gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.2901960784, green: 0.2901960784, blue: 0.2901960784, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0")
            }
            
            btnGlive?.setImage(gliveCheckBox ?? #imageLiteral(resourceName: "ic_check_0"), for: .normal)
            
            apiGameListCallWithRouter()
        }
    }
    
    var arrayGamesList = [DiscoverGameData](){
        didSet{
         
        }
    }
    var adsData = [DiscoverGameData]()
    var index : Double  = 1.0
    var sortType : String?
    var shouldRefreshData = false
    var dictFiltersApplied : (minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String? , date : String? , gameType : String?,paymentType:String?,pinned:Bool?)
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var currentAddress: String?
    var screenValue = "3"
    var gameTypeWentAhead: GameSectionType?
    weak var fieldVC:DiscoverFieldsGamesViewController?
    var appGreenColor = UIColor(red:77.0/255.0, green:104.0/255.0, blue:54.0/255.0, alpha:255.0/255.0)
    
    static var isDoNotInitialHitApi = false
    var isTryout:Bool = false
    var isFromFDL:Bool = false
    var noMoreData = false
    
    var router: GameEndPoint {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        if screenValue != "3"{
            return GameEndPoint.discoverGame(minPrice: dictFiltersApplied.minPrice, maxPrice: dictFiltersApplied.maxPrice, minAge: dictFiltersApplied.minAge, maxAge: dictFiltersApplied.maxAge, minDistance: dictFiltersApplied.minDistance, maxDistance: dictFiltersApplied.maxDistance, gameDate: dictFiltersApplied.date, matchType: dictFiltersApplied.matchType, type: sortType ?? nil, pageNo:  index , gameType: dictFiltersApplied.gameType ?? nil, offset: String(format:"%i", dateOffset), lat: lat, lng: lng, glive: isGliveFilterEnabled, screen:screenValue,tryOut: isTryout, paymentType: dictFiltersApplied.paymentType,noPromo: UserSingleton.shared.currentSelectedPromoId != nil, fdl: isFromFDL, pinned: dictFiltersApplied.pinned)
        }else{
            return GameEndPoint.discoverAllGames(minPrice: dictFiltersApplied.minPrice, maxPrice: dictFiltersApplied.maxPrice, minAge: dictFiltersApplied.minAge, maxAge: dictFiltersApplied.maxAge, minDistance: dictFiltersApplied.minDistance, maxDistance: dictFiltersApplied.maxDistance, gameDate: dictFiltersApplied.date, matchType: dictFiltersApplied.matchType, type: sortType ?? nil, pageNo:  index , gameType: dictFiltersApplied.gameType ?? nil, offset: String(format:"%i", dateOffset), lat: lat, lng: lng, glive: isGliveFilterEnabled,tryOut: isTryout, paymentType: dictFiltersApplied.paymentType,noPromo: UserSingleton.shared.currentSelectedPromoId != nil,fdl:isFromFDL, pinned: dictFiltersApplied.pinned)
        }
        
    }
    
    let disposeBag = DisposeBag()
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        //        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //        segmentControllerHome.backg
        
        
        //#imageLiteral(resourceName: "ic_sortby")
        
        btnMap.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_switch_map-1") : #imageLiteral(resourceName: "ic_switch_map_dark")) : #imageLiteral(resourceName: "ic_switch_map") , for: .normal)
        btnSort.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_sortby") : #imageLiteral(resourceName: "ic_switch_sort_dark")) : #imageLiteral(resourceName: "ic_switch_sort") , for: .normal)
        btnFilter.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_filter-1") : #imageLiteral(resourceName: "ic_switch_filter_dark")) : #imageLiteral(resourceName: "ic_switch_filter") , for: .normal)
        
        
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
    
    //MARK: - Life Cycle Function1
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        if (isTryout){
            btnGlive?.isHidden = true
        }else{
            btnGlive?.isHidden = !GLiveConstants.isGliveEnabled
        }
        
        
        setUpTheme()
        
        initialSetUp()
        
        viewMainTitleHeader?.isHidden = isFromTryoutMoreList == false
        stackViewFiltersHeader?.isHidden = isFromTryoutMoreList
        if (isTryout){
            lblTitleHeader?.text = "Upcoming Tryouts".localized
        }else{
            lblTitleHeader?.text = "Upcoming".localized
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.automaticallyAdjustsScrollViewInsets = false
        
        if shouldRefreshData {
            shouldRefreshData = false
            index = 1.0
            self.apiGameListCallWithRouter()
        }
        
       
    }
    
    deinit {
        debugPrint("********* Deinit ********")
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
//        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }
    
    
    //MARK: - Initia Setup
    func initialSetUp() {
        
        redDot.isHidden = true
        configureBookTableView(arr: arrayGamesList)
     
        
        if !shouldRefreshData  {
            actionBtnNearBy(btnNearBy)
        }
        
        
        sortVC.delegate   = self
        filterVC.isTryout = self.isTryout
        filterVC.delegate = self
        mapVC.delegate    = self
        
        btnGlive?.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        btnGlive?.titleEdgeInsets = UIEdgeInsets(top: 0, left: L102Language.isRTL ? 8 : -8, bottom: 0, right: 0)
        btnGlive?.imageEdgeInsets = UIEdgeInsets(top: 0, left: L102Language.isRTL ? -8 : 8, bottom: 0, right: 0)
        btnGlive?.setTitle("G Live".localized, for: .normal)
        var gliveCheckBox:UIImage?
        
        if AppMode.isDarkMode{
            gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1))
        }else{
            gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.2901960784, green: 0.2901960784, blue: 0.2901960784, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0")
        }
        
        btnGlive?.setImage(gliveCheckBox ?? #imageLiteral(resourceName: "ic_check_0"), for: .normal)
        self.footerRefresh()
        
        
    }
    
    public func openNearbyCashGames(){
        
        redDot?.isHidden = false
        dictFiltersApplied.paymentType = "cash"
        actionBtnNearBy(btnNearBy)
        
        filterVC.selectedPaymentType = "cash"
        
    }
    
    public func openNearbyOnlineGames(){
        
        redDot?.isHidden = false
        dictFiltersApplied.paymentType = "stcPay"
        actionBtnNearBy(btnNearBy)
        
        filterVC.selectedPaymentType = "online"
        
    }
    
   @objc public func openOnlineGames(){
        
        redDot?.isHidden = false
        dictFiltersApplied.paymentType = "stcPay"
        actionBtnAll(btnAll)

        filterVC.selectedPaymentType = "online"
        
    }
    
    //MARK: - City changed
    func placeChanegd(lat: Double, lng: Double, address: String?, isInFront: Bool) {
        
        self.lat = lat
        self.lng = lng
        self.currentAddress = address
        
        if isInFront {
            // index = 1.0
            // self.gamesListDataSource?.items = []
            //self.arrayGamesList = []
            //self.tableViewGamesList?.reloadData()
            let source = LocationManager.shared.currentLoc
            let destination = CLLocation(latitude: lat, longitude: lng)
            let distance = Double(^source?.distance(from: destination)  / 1000)
            if distance > 30 {
                actionBtnOthers(btnOthers)
                //self.apiGameListCallWithRouter()
            } else {
                actionBtnNearBy(btnNearBy)
            }
        } else {
            shouldRefreshData = true
        }
    }
    
    func apiGameListCallWithRouter() {
        self.noMoreData = false
        index = 1
        self.arrayGamesList = []
        self.apiDiscoverGamesListing(router: router)
    }
    
    func footerRefresh() {
        
        let footer = tableViewGamesList?.setUpFooterRefresh { [weak self] in
            
            if (self?.noMoreData == false){
                
                self?.index += 1.0
                guard let router = self?.router else {
                    self?.tableViewGamesList?.endFooterRefreshing()
                    self?.index -= 1.0
                    return
                }
                self?.apiDiscoverGamesListing(router: router)
                
                ez.dispatchDelay(0.8, closure: {
                    self?.tableViewGamesList?.endFooterRefreshing()
                })
                
            }else{
                
                self?.tableViewGamesList?.endFooterRefreshing()
                
            }
            
           
            
        }.SetUp { (footer) in
            
            footer.setText("", mode: .pullToRefresh)
            footer.setText("string.loading".localized, mode: .refreshing)
        }
        
        footer?.refreshMode = .scroll
        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //MARK: - Api's Discover and Book a Games Listing
    func apiDiscoverGamesListing(router : Router) {
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let self = self else { return }
                guard let responses = responseValue  as? DiscoverGameModel else {return}
                guard let arr = responses.data?.games else {return}
                
                if (responses.data?.promo?._id != nil && responses.data?.ads != nil){ //for to handle two popups next to close one
                    
                    self.promo = responses.data?.promo
                    
                }else{
                    
                    if (self.index == 1.0){
                        if (responses.data?.promo?._id != nil ){
                            
                            self.openPromo(data: responses.data?.promo)
                            
                        }
                    }
                }
                
                if let adsData = responses.data?.ads,adsData.adType == "popup"{
                    
                    self.showAdPopup(model:adsData)
                    
                }

                self.noMoreData = arr.count < 10
                
                if arr.count == 0 && self.index > 1.0 {
                    self.index -= 1.0
                    self.setTableViewBgView()
                    return
                }
                
                if(^self.arrayGamesList.count == 0 || self.index == 1.0) {
                    self.arrayGamesList = arr
                }else {
                    arr.forEach({ (element) in
                        self.arrayGamesList.append(element)
                    })
                }
                
                // if(self.arrayGamesList.count == 0) {
                // self.setTableViewBgView()
                
                //  }else {
                if arr.count != 0 {
                    self.gamesListDataSource?.items = self.arrayGamesList
                    self.tableViewGamesList?.reloadData()
                }
                
                self.setTableViewBgView()
                if self.arrayGamesList.count > 0 {
                    guard let adsData = responses.data?.ads else { return }
                    
                    if adsData.adType != "popup"{
                        
                        var startRange = 0
                        let adGameData = DiscoverGameData()
                        adGameData.advertisement = adsData
                        let presntArr = self.arrayGamesList.filter({$0.advertisement != nil})
                        
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.arrayGamesList as NSArray
                            startRange =  mArray.index(of: lastObject!)
                            
                        }
                        
                        //                    (/self.index + /arr.count) - (10 - 6)
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index * 10) - (10 - position) - 1
                        if adPlacementIndex >= self.arrayGamesList.count{
                            adPlacementIndex = self.arrayGamesList.count
                        }
                        
                        _ = Int.random(within: startRange..<(self.arrayGamesList.count))
                        
                        if adPlacementIndex >= 0{
                            
                            self.arrayGamesList.insert(adGameData, at: adPlacementIndex)
                            
                        }
                    }
                }
                
                self.gamesListDataSource?.items = self.arrayGamesList
                self.tableViewGamesList?.reloadData()
                self.setTableViewBgView()
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: index == 1 ? true : false)
    }
    
    func openPromo(data:PromoData2?){
        
        if ez.topMostVC is STCPayPopupViewController {
            return
        }
        
        UserSingleton.shared.isPromoOpenedOnce = true

        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.popUpType = PopType.promo
        vc.popupData = data
        
        vc.blockDataUpdate = { [weak self] (dataReturn) in
            
            if (dataReturn == nil){ //means closed the popup
                return
            }
            
            UserSingleton.shared.currentSelectedPromoId = data?._id
            
            if (^data?.tryOut){
                self?.fieldVC?.btnActionTryout((self?.fieldVC?.btnTryout)!)
            }else{
                self?.openOnlineGames()
            }
        }
        
        self.presentVC(vc)
        
    }
    
    func addAdvertisements(){
        for f in self.arrayGamesList{
            if f.advertisement != nil{
                let mArray = self.arrayGamesList as NSArray
                let index = mArray.index(of: f)
                self.arrayGamesList.remove(at: index)
            }
        }
        var adCount = 0
        for ads in self.adsData{
            
            for i in 0...self.arrayGamesList.count {
                
                if Double(i).truncatingRemainder(dividingBy: Double(5 + adCount)) == 1{
                    
                    
                    self.arrayGamesList.insert(ads, at: i )
                    
                    
                }
            }
            
            
            
            adCount += 3
        }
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
        
        Analytics.logEvent("games_ad_click", parameters: nil)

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
    
    @IBAction func didTapGlive(_ sender: UIButton) {
        
        fieldVC?.gLiveFilterBtnAction(sender)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        //MARK:- Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let self = self else { return }
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                 //   let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    self.gameTypeWentAhead = gameType
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    vc.isFromDiscover = true
                    self.pushVC(vc)
                    
                } else {
                 //   let vc = StoryboardScene.Play.gameDetailPlayerViewController.instantiate()
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.gameId = response.data?._id
                    vc.controllerTypee = "DiscoverGamesViewController"
                    /*
                    let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    self.gameTypeWentAhead = gameType
                    vc.gameIdFromDiscoverGame = gameId
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    vc.isFromDiscover = true
                    */
                    self.pushVC(vc)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK: -Table View Configure Function
    var storedOffset = [Int:CGFloat]()
    var collapsedIndices = [Int:Bool]()
    func configureBookTableView(arr : [Any]) {
        
        gamesListDataSource = GamesTableDataSource.init(items: arr, tableView: tableViewGamesList, cellIdentifier: CellIdentifiers.GamesListTableViewCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            guard let self = self else { return }
            guard let item:DiscoverGameData = item as? DiscoverGameData else {return}
            
            if item.advertisement == nil{
                let cell = cell as? GamesListTableViewCell
                
                cell?.isFromFDL = self.isFromFDL
                cell?.delegate = self
                cell?.item = item
                themeService.rx
                    //                            .bind({ $0.myGamesVwDateTimeColor }, to: ((cell?.vwDateTime.rx.backgroundColor)!))
                    //                               .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
                    .disposed(by: self.disposeBag)
                
                cell?.configureMapViewGameCell(model: item, indexPath: indexpath!)
                
                cell?.playerCountView?.maxValue = CGFloat(^(item).playersNeeded)
                cell?.playerCountView?.selectedMaxValue = CGFloat(^(item).joined)
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
                cell?.btnGameOptions?.setTitle(title, for: .normal)
            }else{
                let cell = cell as? FieldsAdsCell
        
                cell?.delegate = self
                cell?.modelAds = item.advertisement
                cell?.index = indexpath
                cell?.reloadBlock = {  [weak self] in
                    
                   self?.tableViewGamesList?.beginUpdates()
                    self?.tableViewGamesList?.endUpdates()
                    
//                    self?.tableViewGamesList?.reloadRows(at: [indexpath!], with: .none)
                    
//                    self?.tableViewGamesList?.reloadData()
                }
            }
            
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            guard let self = self else { return }
            
            if let model = self.gamesListDataSource?.items?[indexPath.row]  as?  DiscoverGameData{
                if model.advertisement == nil{
                    var key = self.getGameType(keyType : model.keyType)
                    if ^model.isCreator {
                        key = .Created
                    }
                    
                    self.apiGetGameDetails(gameId: model._id , gameType: key, isCreator: ^model.isCreator ? "true" : "false" )
                }
            }
            
        }, willDisplayCell: { [weak self] (indexPath,cell,item) in
            
            guard let self = self else { return }
//            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
            if let cell = cell as? GamesListTableViewCell{
                cell.delegate = self
                cell.item = item as? DiscoverGameData
                themeService.rx
                    //                    .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
                    //                    .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
                    .disposed(by: self.disposeBag)
                
                guard let item:DiscoverGameData = item as? DiscoverGameData else {return}
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
                cell.btnGameOptions?.setTitle(title, for: .normal)
                
                
            }
            
            if let mCell = cell as? FieldsAdsCell{
                
                mCell.collectionViewOffset = self.storedOffset[indexPath.row] ?? 0
                //  mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
                mCell.collapsedIndices = self.collapsedIndices
                // self.tableViewFeeds.reloadData()
            }
        }, didEndDisplayCell: {
            [weak self] (indexPath,cell,item) in
            
            guard let self = self else { return }
            guard let mItem = item as? DiscoverGameData else{return}
            if let mCell = cell as? FieldsAdsCell{
                if mItem.advertisement != nil{
                    self.storedOffset[indexPath.row] = mCell.collectionViewOffset
                    self.collapsedIndices[indexPath.row] = mCell.showMoreCollapsed
                    mCell.collapsedIndices = self.collapsedIndices
                }
            }
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewGamesList?.delegate   = gamesListDataSource
        tableViewGamesList?.dataSource = gamesListDataSource
    }
    
    
    func showAdPopup(model:Advertisement){
        
        if ^ez.topMostVC?.isKind(of: NewPopupAdVC.self){
            return
        }
        
        let vc = StoryboardScene.LoginAndSignup.newPopupAdViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.modelAds = model
        vc.delegate = self
        self.presentVC(vc)
    }
    
    @IBAction func btnCreateGame(_ sender: Any) {
        
        createAGame()
        
    }
    
    func createAGame() {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
        
        if (clubAccount){
            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
            vc.isFromTryout = true
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(vc)
          //  ez.topMostVC?.pushVC(vc)
            
        }else{
            
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .fullScreen
                vc.block = { [weak self] in
                    let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
                    ez.topMostVC?.pushVC(vc)
                }
                self.present(vc, animated: false)
                
            }else{
                let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
                ez.topMostVC?.pushVC(vc)
            }
            
            
            
        }
    }
    
    // TableView Handling
    func setTableViewBgView () {
        
        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount

        if (arrayGamesList.count == 0) {
            
            self.viewPlaceholder?.isHidden = false
            
            if isTryout{
                
                self.imageViewPlaceholder?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_tryout") : #imageLiteral(resourceName: "ic_tryout")
                lblNoActiveGames?.text = "No active tryouts around".localized
                btnCreateGame?.setTitle("Create a Tryout".localized, for: .normal)
                btnCreateGame?.isHidden = !clubAccount
                
                
            }else{
                
               // self.imageViewPlaceholder?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_games_discover_new") : #imageLiteral(resourceName: "ic_games_discover_white_new")
                
                lblNoActiveGames?.text = "No active games around".localized
                btnCreateGame?.setTitle("Create a game".localized, for: .normal)
                btnCreateGame?.isHidden = clubAccount
          
//                let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
//                emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
//                emptyLabel.textColor = .darkGray
//
//                emptyLabel.text = "LabelTitle.noGames".localized
//                emptyLabel.textAlignment = .center
//                self.tableViewGamesList?.backgroundView = emptyLabel
            }
            
            self.gamesListDataSource?.items = []
            self.tableViewGamesList?.reloadData()
        }
        else {
            
            self.viewPlaceholder?.isHidden = true
            self.tableViewGamesList?.backgroundView = nil
        }
    }
    
    //MARK: - Delegate From Sort VC
    func sortingApplied(type : String?) {
        
        guard let sortType = type else {return}
        
        self.sortType = ^sortType
        setupSortFilterData()
    }
    
    //MARK: - Delegate From Filter VC
    func filterApplied(minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String? , date : String? , gameType : String?, isFilterApplied: Bool,paymentType:String?,pinned:Bool?) {
        
        redDot.isHidden = !isFilterApplied
        dictFiltersApplied.pinned = pinned
        dictFiltersApplied.minPrice = minPrice
        dictFiltersApplied.maxPrice = maxPrice
        dictFiltersApplied.gameType = gameType
        dictFiltersApplied.matchType = matchType
        dictFiltersApplied.paymentType = paymentType
        
        dictFiltersApplied.minAge = minAge
        dictFiltersApplied.maxAge = maxAge
        
        dictFiltersApplied.minDistance = minDistance
        dictFiltersApplied.maxDistance = maxDistance
        
        dictFiltersApplied.date = date
        
        setupSortFilterData()
    }
    
    func filterRemoved() {
        
    }
    
    //MARK: - Delegate from MapVC
    func filterAppliedFromMapVC(sortType : String?, minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String? , date : String? ,gameType : String?,paymentType:String?,pinned:Bool?) {
        
        redDot.isHidden = false
        
        self.sortType = sortType
        dictFiltersApplied.pinned = pinned
        dictFiltersApplied.minPrice = minPrice
        dictFiltersApplied.maxPrice = maxPrice
        dictFiltersApplied.gameType = gameType
        dictFiltersApplied.matchType = matchType
        dictFiltersApplied.paymentType = paymentType
        
        dictFiltersApplied.minAge = minAge
        dictFiltersApplied.maxAge = maxAge
        
        dictFiltersApplied.minDistance = minDistance
        dictFiltersApplied.maxDistance = maxDistance
        
        dictFiltersApplied.date = date
        
        setupSortFilterData()
    }
    
    //MARK: - Setup Data After Delegates
    func setupSortFilterData() {
        self.gamesListDataSource?.items = []
        self.arrayGamesList = []
        self.tableViewGamesList?.reloadData()
        self.index = 1.0
        self.noMoreData = false
        self.apiDiscoverGamesListing(router: router)
    }
    
}

//MARK: - Button Actions

extension DiscoverGamesViewController {
    
    @IBAction func btnMap(_ sender: UIButton) {
        
        if (self.arrayGamesList.count != 0) {
            
            self.mapVC = StoryboardScene.DiscoverGamesFields.discoverGamesMapViewController.instantiate()
            mapVC.isFromFDL = self.isFromFDL
            mapVC.delegate = self
            mapVC.index = self.index
            mapVC.mapViewGamesData = (arrMapViewGamesData : self.arrayGamesList , pageNo : self.index)
            mapVC.isSortingApplied = false
            mapVC.currentAddress = self.currentAddress
            mapVC.lat = self.lat
            mapVC.lng = self.lng
            mapVC.dictFiltersApplied = self.dictFiltersApplied
            mapVC.isRedDotHidden = self.redDot.isHidden
            mapVC.sortType = self.sortType
            mapVC.isTryout = self.isTryout
            self.pushVC(mapVC)
            
        } else {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "NoGamesAreAvailableToLocate".localized, type: .info)
        }
    }
    
    @IBAction func btnSort(_ sender: UIButton) {
        pushVC(sortVC)
    }
    
    @IBAction func btnFilter(_ sender: UIButton) {
        pushVC(filterVC)
    }
    
    @IBAction func actionBtnOthers(_ sender: UIButton) {
        sender.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//appGreenColor//UIColor.KoyomiColor.btnLightGreen
        sender.setTitleColor(.white, for: .normal)
        sender.titleLabel?.font = R.font.circularStdMedium(size: 16.0)
        
        btnNearBy.backgroundColor = UIColor.KoyomiColor.btnBackGoundGray
        btnNearBy.setTitleColor(UIColor.KoyomiColor.textGray, for: .normal)
        btnNearBy.titleLabel?.font = R.font.circularStdBook(size: 16.0)
        
        btnAll.backgroundColor = UIColor.KoyomiColor.btnBackGoundGray
        btnAll.setTitleColor(UIColor.KoyomiColor.textGray, for: .normal)
        btnAll.titleLabel?.font = R.font.circularStdBook(size: 16.0)
        screenValue = "1"
        // if !shouldRefreshData {
        apiGameListCallWithRouter()
        //}
    }
    
    @IBAction func actionBtnAll(_ sender: UIButton) {
        sender.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//appGreenColor//UIColor.KoyomiColor.btnLightGreen
        sender.setTitleColor(.white, for: .normal)
        
        sender.titleLabel?.font = R.font.circularStdMedium(size: 16.0)
        btnNearBy.titleLabel?.font = R.font.circularStdBook(size: 16.0)
        btnNearBy.backgroundColor = UIColor.KoyomiColor.btnBackGoundGray
        btnNearBy.setTitleColor(UIColor.KoyomiColor.textGray, for: .normal)
        
        btnOthers.titleLabel?.font = R.font.circularStdBook(size: 16.0)
        btnOthers.backgroundColor = UIColor.KoyomiColor.btnBackGoundGray
        btnOthers.setTitleColor(UIColor.KoyomiColor.textGray, for: .normal)
        
        screenValue = "3"
        // if !shouldRefreshData {
        apiGameListCallWithRouter()
        //}
    }
    
    
    @IBAction func actionBtnNearBy(_ sender: UIButton) {
        sender.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//appGreenColor//UIColor.KoyomiColor.btnLightGreen
        sender.setTitleColor(.white, for: .normal)
        sender.titleLabel?.font = R.font.circularStdMedium(size: 16.0)
        btnOthers.titleLabel?.font = R.font.circularStdBook(size: 16.0)
        btnOthers.backgroundColor = UIColor.KoyomiColor.btnBackGoundGray
        btnOthers.setTitleColor(UIColor.KoyomiColor.textGray, for: .normal)
        
        btnAll.backgroundColor = UIColor.KoyomiColor.btnBackGoundGray
        btnAll.setTitleColor(UIColor.KoyomiColor.textGray, for: .normal)
        btnAll.titleLabel?.font = R.font.circularStdBook(size: 16.0)
        screenValue = "0"
        //if !shouldRefreshData {
        apiGameListCallWithRouter()
        //}
    }
    
}

extension DiscoverGamesViewController : DelegateShareGame {
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, id: String?, gameDate: String?, time: String?, title: String?) {
        
        guard let gameId = id , let type = type  else {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let date = gameDate?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego🔥🔥🔥? ?\n•\n\(^title)\nOn \(^date) \(^time)\n Haz clic en el enlace y ver \nQuién está jugando 👥 \nUbicación 🗺 \nCompartir 💵 \nDespués del juego, puedes ... \nPuntuar a los jugadores con los que jugaste ⭐ \nVotar por el jugador del partido 🥇 \nSubir la tarjeta de puntuación del juego y las estadísticas ⚽ \nSubir videos de tus goles o imágenes 🎥📸 \n • \n • \nMuéstranos tu Grinta 🔥 "
        
        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^title) \n التاريخ و الوقت: \(^date) \(^time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date & Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^title, date: ^date, time: ^time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
//        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/title)\n\(/date) \(/time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/title)\nOn \(/date) \(/time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        self.CreateBranchIOLink(type: type.rawValue , id : gameId, txt: /text)
    }
}



extension DiscoverGamesViewController:NewPopupAdVCDelegate{
    
    func didClosePopupAd() {
        
        if (self.promo != nil){
            
            self.openPromo(data: self.promo)
            
        }
        
    }
    
}



