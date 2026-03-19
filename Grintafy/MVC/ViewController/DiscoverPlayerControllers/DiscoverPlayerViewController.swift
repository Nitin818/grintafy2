//
//  DiscoverPlayerViewController.swift
//  Grintafy
//
//  Created by OSX on 23/01/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import AVKit
import AVFoundation
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable
import FirebaseAnalytics


class DiscoverPlayerViewController: BaseViewController , FilterDelegateImplemented , SortingDelegateImplemented {
    
    
    @IBOutlet weak var imageViewPlaceholder: UIImageView!
    @IBOutlet weak var viewPlaceholder: ViewGrayWhiteBackground!
    @IBOutlet weak var tableViewDiscoverPlayer: UITableView!
    @IBOutlet var redDot: UIView!
    @IBOutlet weak var btnMap: UIButton!
    @IBOutlet weak var btnSort: UIButton!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet var vwMenuList: AnimatableView?
    
    //MAKR: - Property
    var playerListDataSource : TableViewDataSourceDiscoverPlayer?
    var arrayPlayerList = [PlayerData]()
    var arrayTopPlayerList = [PlayerData]()
    var adsData = [PlayerData]()
    var index : Double  = 1.0
    var myCreatedGameCount = 0
    var currentAddress: String?
    var dictFiltersApplied : PlayerFilterData?
    var sortType = 0
    var cityId: String?
    var shouldRefreshData = false
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var shouldShowTopPlayers: Bool {
        return !arrayTopPlayerList.isEmpty
    }
    var isLoaderNeeded:Bool = true
    let disposeBag = DisposeBag()
    var observer:NSObjectProtocol?
    deinit {
        debugPrint("deallocation \( self.className)")
        if (observer != nil){
            NotificationCenter.default.removeObserver(observer)
        }
    }
    var isNoDataMore = false

    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        
        btnMap.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_switch_map_dark") : #imageLiteral(resourceName: "ic_switch_map") , for: .normal)
        btnSort.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_switch_sort_dark") : #imageLiteral(resourceName: "ic_switch_sort") , for: .normal)
        btnFilter.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_switch_filter_dark") : #imageLiteral(resourceName: "ic_switch_filter") , for: .normal)
        
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: ((vwMenuList?.rx.backgroundColor)!))
            
            //            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnAll.rx.backgroundColor))
            //            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnNearBy.rx.backgroundColor))
            //            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnOthers.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        
        // Do any additional setup after loading the view.
        initialSetUp()
        
        configureBookTableView()
        
        if !shouldRefreshData {
            self.apiDiscoverCall()
        }
        
        self.footerRefresh()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        
        
        if shouldRefreshData {
            shouldRefreshData = false
            index = 1.0
            self.isNoDataMore = false
            self.playerListDataSource?.items = []
            self.arrayPlayerList = [PlayerData]()
            self.arrayTopPlayerList.removeAll()
            self.tableViewDiscoverPlayer.reloadData()
            self.apiDiscoverCall()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
//        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        
    }
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    //MARK : - Method's
    func initialSetUp() {
        
        observer = NotificationCenter.default.addObserver(forName: .refreshSlideScreenData, object: nil, queue: nil) { [weak self] (notif) in
            
            if let userInfo = notif.userInfo, let isDiscoverPlayer = userInfo["isDiscoverPlayer"] as? Bool, isDiscoverPlayer {
                return
            }
            
            self?.index = 1.0
            self?.isNoDataMore = false
            self?.playerListDataSource?.items = []
            self?.arrayPlayerList = [PlayerData]()
            self?.arrayTopPlayerList.removeAll()
            self?.apiDiscoverCall(true)
        }
        
        redDot.isHidden = true
        
        dictFiltersApplied = PlayerFilterData(minAge : FilterPlayers.minAge.get().toDouble() , maxAge : FilterPlayers.maxAge.get().toDouble() , minRating : FilterPlayers.minRating.get().toDouble() , maxRating : FilterPlayers.maxRating.get().toDouble() , minRatingNumber : FilterPlayers.minRatingNumber.get().toDouble() , maxRatingNumber : FilterPlayers.maxRatingNumber.get().toDouble() , minGameNumber : FilterPlayers.minGames.get().toDouble(), maxGameNumber : FilterPlayers.maxGames.get().toDouble() , minGoals : FilterPlayers.minGoals.get().toDouble() , maxGoals : FilterPlayers.maxGoals.get().toDouble() , minAssists : FilterPlayers.minAssists.get().toDouble(), maxAssists : FilterPlayers.maxAssists.get().toDouble() , primaryPosition : nil, secondaryPosition : nil , cityId : nil)
    }
    
    func apiDiscoverCall(_ isForRefresh:Bool = false) {
        
        self.apiDiscoverPlayer(router: DiscoverPlayerEndPoint.discoverPlayer(pageNo: self.index.toInt , lat: self.lat, lng: self.lng, type: self.sortType.toString, minAge: dictFiltersApplied?.minAge?.toInt, maxAge: dictFiltersApplied?.maxAge?.toInt, minRating: dictFiltersApplied?.minRating?.rounded(toPlaces: 2), maxRating: dictFiltersApplied?.maxRating?.rounded(toPlaces: 2), minRatingNumber: dictFiltersApplied?.minRatingNumber?.toInt, maxRatingNumber: dictFiltersApplied?.maxRatingNumber?.toInt, minGameNumber: dictFiltersApplied?.minGameNumber?.toInt, maxGameNumber: dictFiltersApplied?.maxGameNumber?.toInt, minGoals: dictFiltersApplied?.minGoals?.toInt, maxGoals: dictFiltersApplied?.maxGoals?.toInt, minAssists: dictFiltersApplied?.minAssists?.toInt, maxAssists: dictFiltersApplied?.maxAssists?.toInt, primaryPosition: dictFiltersApplied?.primaryPosition, secondaryPosition: dictFiltersApplied?.secondaryPosition, cityId: cityId), self.index.toInt, isForRefresh)
    }
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (arrayPlayerList.count == 0 && arrayTopPlayerList.isEmpty) {
            
            viewPlaceholder?.isHidden = false

            self.playerListDataSource?.items = []
            self.tableViewDiscoverPlayer?.reloadData()
            
        } else {
            
            viewPlaceholder?.isHidden = true
            self.tableViewDiscoverPlayer?.backgroundView = nil
        }
    }
    
    
    func footerRefresh() {
        
        let footer = tableViewDiscoverPlayer.setUpFooterRefresh { [weak self] in
            
            if (^self?.isNoDataMore){
                
                self?.tableViewDiscoverPlayer.endFooterRefreshing()
                return
            }
            
            self?.index += 1.0 // skip Limit
            self?.apiDiscoverCall()
            
        }.SetUp { (footer) in
            
            footer.setText("", mode: .pullToRefresh)
            footer.setText("string.loading".localized, mode: .refreshing)
        }
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //MARK:- Table View Configure Function
    var storedOffset = [Int:CGFloat]()
    var collapsedIndices = [Int:Bool]()
    func configureBookTableView() {
        
        tableViewDiscoverPlayer.register(UINib.init(nibName: "TopPlayersCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.TopPlayersCell.rawValue)
        
        playerListDataSource = TableViewDataSourceDiscoverPlayer.init(items: arrayPlayerList , tableView: tableViewDiscoverPlayer, cellIdentifier: CellIdentifiers.PlayerListTableViewCell.rawValue, configureCellBlock: {[weak self] (cell, item, indexpath) in
            
            guard let indexPath = indexpath else {return}
            
            if indexPath.row == 0, let topPlayers = self?.arrayTopPlayerList, !topPlayers.isEmpty
            {
                (cell as? TopPlayersCell)?.delegate = self
                (cell as? TopPlayersCell)?.topPlayers = topPlayers
            }
            
            if let model = item as? PlayerData {
                
                if model.advertisement != nil {
                    
                    let cell = cell as? FieldsAdsCell
                    cell?.modelAds = model.advertisement
                    cell?.delegate = self
                    cell?.index = indexPath
                    cell?.reloadBlock = {[weak self] in
                        self?.tableViewDiscoverPlayer?.beginUpdates()
                        self?.tableViewDiscoverPlayer?.endUpdates()
                    }
                }else{
                    let cell = cell as? PlayerListTableViewCell
                    cell?.configureCell (model : model, indexPath : indexPath , myCreatedGameCount: self?.myCreatedGameCount)
                    cell?.delegate = self
            
                    
                    themeService.rx
                        //                                .bind({ $0.cellBackgroundColor }, to: ((cell?.vwCellBg?.rx.backgroundColor)!))
                        //                               .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
                        .disposed(by: self!.disposeBag)
                }
                
                
            }
            
            }, aRowSelectedListener: {[weak self] (indexPath, cell) in
                guard !(indexPath.row == 0 && (^self?.shouldShowTopPlayers)) else {
                    return
                }
                
                var index = indexPath.row
                if ^self?.shouldShowTopPlayers {
                    index -= 1
                }
                index = (index < 0) ? 0 : index
                
                if ^self?.arrayPlayerList.count > index {
                    if  let model = self?.arrayPlayerList[index]  {
                        if model.advertisement == nil{
                            self?.openOtherUserProfile(model: model , indexPath : indexPath)
                        }
                        
                    }
                }
                
            }, willDisplayCell: { [weak self] (indexPath,cell,item) in
//                NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
                if let mCell = cell as? FieldsAdsCell{
                    
                    
                    mCell.collectionViewOffset = self?.storedOffset[indexPath.row] ?? 0
                    //mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
                    mCell.collapsedIndices = self?.collapsedIndices ?? [:]
                    // self.tableViewFeeds.reloadData()
                }
        }, didEndDisplayCell: { [weak self]
            (indexPath,cell,item) in
            guard let mItem = item as? PlayerData else{return}
            if let mCell = cell as? FieldsAdsCell{
                if mItem.advertisement != nil{
                    self?.storedOffset[indexPath.row] = mCell.collectionViewOffset
                    self?.collapsedIndices[indexPath.row] = mCell.showMoreCollapsed
                    mCell.collapsedIndices = self?.collapsedIndices ?? [:]
                }
            }
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        playerListDataSource?.shouldShowTopPlayers = !arrayTopPlayerList.isEmpty
        tableViewDiscoverPlayer.delegate   = playerListDataSource
        tableViewDiscoverPlayer.dataSource = playerListDataSource
    }
    
    
    //MARK: - APi's
    func apiDiscoverPlayer(router : Router, _ pageNo: Int, _ isForRefresh:Bool = false) {
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                
                self?.isLoaderNeeded = false
                
                guard let responses = responseValue  as? DiscoverPlayerModel else {return}
                
                guard let arr = responses.data?.arrPlayerData else {return}
                
                if pageNo == 1 {
                    if let topPlayers = responses.data?.arrTopPlayers, !topPlayers.isEmpty {
                        self?.arrayTopPlayerList = topPlayers
                        self?.playerListDataSource?.shouldShowTopPlayers = true
                    } else {
                        self?.arrayTopPlayerList.removeAll()
                        self?.playerListDataSource?.shouldShowTopPlayers = false
                    }
                }
                
                
                self?.isNoDataMore = (arr.isEmpty || arr.count < 10)
                
                if let count = responses.data?.gameCount {
                    self?.myCreatedGameCount = count
                }
                
                var newList:[PlayerData] = []
                
                if(^self?.arrayPlayerList.count == 0) {
                    
                    self?.arrayPlayerList = arr
                    
                } else {
                    
                    arr.forEach({ (element) in
                        
                        self?.arrayPlayerList.append(element)
                        newList.append(element)
                    })
                    
                }
                
                if let adsData = responses.data?.ads {
                    
                    if adsData.adType == "popup"{
                        
                        self?.showAdPopup(model: adsData)
                        
                    }else{
                        
                        let adGameData = PlayerData()
                        adGameData.advertisement = adsData
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self?.index * 10) - (10 - position) - 1
                        if adPlacementIndex >= ^self?.arrayPlayerList.count{
                            adPlacementIndex = ^self?.arrayPlayerList.count
                        }
                        
                        self?.arrayPlayerList.insert(adGameData, at: adPlacementIndex)
                        
//                        if (^self?.arrayPlayerList.count - 1 == adPlacementIndex){
//                            newList.append(adGameData)
//                        }else{
//
//                            if (adPlacementIndex - 1) >= 0{
//
//                               let item = self?.arrayPlayerList[adPlacementIndex - 1]
//                               item?._id
//
//                            }
//
//
//                        }
                    
                        var index = 10 - (10 - position) - 1
                        if index >= ^newList.count{
                            index = ^newList.count
                        }
                        
                        newList.insert(adGameData, at:index)
                    }
                    
                }
                
                if (pageNo == 1){
                    
                    self?.playerListDataSource?.items = self?.arrayPlayerList
                    
                    self?.tableViewDiscoverPlayer.reloadData()
                    
                }else{

//                    self?.playerListDataSource?.items?.append(item)
//
//                    self?.tableViewDiscoverPlayer.insertRows(at: [IndexPath.init(row: ^self?.playerListDataSource?.items?.count - 1, section: 0)], with: .none)
//
                    
//                    let newItemsCount = ^self?.arrayPlayerList.count - ^self?.playerListDataSource?.items?.count
//
//                    if let takingNewLastItems = self?.arrayPlayerList.suffix(newItemsCount){
//
//                        let newArrayList = Array(takingNewLastItems)

                      newList.forEach { item in

                            self?.playerListDataSource?.items?.append(item)

                            self?.tableViewDiscoverPlayer.insertRows(at: [IndexPath.init(row: ^self?.playerListDataSource?.items?.count - 1, section: 0)], with: .none)

                        }

//                    }
                    
                                        
                }
                
                self?.setTableViewBgView()
                self?.tableViewDiscoverPlayer.endFooterRefreshing()

                
                if !isForRefresh {
                    if self?.index == 1.0 && self?.arrayPlayerList.count != 0 {
                        self?.tableViewDiscoverPlayer.scrollToRow(at: IndexPath.init(row: 0, section: 0), at: .top, animated: true)
                    } else {
                        self?.tableViewDiscoverPlayer.endFooterRefreshing()
                    }
                }
                //                    }
                //                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: isLoaderNeeded)
        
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
        for f in self.arrayPlayerList{
            if f.advertisement != nil{
                let mArray = self.arrayPlayerList as! NSArray
                let index = mArray.index(of: f)
                self.arrayPlayerList.remove(at: index)
            }
        }
        var adCount = 0
        for ads in self.adsData{
            
            for i in 0...self.arrayPlayerList.count {
                
                if Double(i).truncatingRemainder(dividingBy: Double(5 + adCount)) == 1{
                    
                    
                    self.arrayPlayerList.insert(ads, at: i )
                    
                    
                }
            }
            
            
            
            adCount += 3
        }
    }
    
    //MRK: - Api's apiFollow
    func apiFollow(isFollow : String? , otherUserId : String?, model: PlayerData?, indexPath: IndexPath?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: otherUserId, notificationId: nil) , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                // Post Notification to refresh Slide Screen Data
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: ["isDiscoverPlayer" : true])
                
                
            case.failure(let str, let msg):
                model?.isFollowing = !(^model?.isFollowing)
                self?.tableViewDiscoverPlayer.reloadData()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: false)
    }
    
    @IBAction func actionMapSortOrFilter(_ sender: UIButton) {
        
    
        switch sender.tag {
            
        case 1:
            if let mapVC = R.storyboard.discoverPlayer.discoverPlayersMapViewController() {
                //mapVC.currentAddress = self.currentAddress
                //                mapVC.lat = self.lat
                //                mapVC.lng = self.lng
                mapVC.dictFiltersApplied = self.dictFiltersApplied
                mapVC.isRedDotHidden = self.redDot.isHidden
                mapVC.sortType = self.sortType
                pushVC(mapVC)
            }
            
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
    
    //MARK: - Filter Delegate
    func filterApplied(item: PlayerFilterData?, isDefault: Bool) {
        
        index = 1.0
        self.isNoDataMore = false
        redDot.isHidden = isDefault
        self.dictFiltersApplied = item
        self.cityId = item?.cityId
        self.playerListDataSource?.items = [PlayerData]()
        self.arrayPlayerList = [PlayerData]()
        self.arrayTopPlayerList.removeAll()
        self.tableViewDiscoverPlayer.reloadData()
        self.apiDiscoverCall()
    }
    
    //MARK: - Sort Delegate
    func sortingApplied(type: String?) {
        
        index = 1.0
        self.isNoDataMore = false
        self.playerListDataSource?.items = []
        self.arrayPlayerList = [PlayerData]()
        self.arrayTopPlayerList.removeAll()
        self.sortType = type?.toInt() ?? 0
        self.apiDiscoverCall()
    }
    
    //MARK: - City changed
    func placeChanegd(lat: Double, lng: Double, address: String?, isInFront: Bool) {
        
        //        self.lat = lat
        //        self.lng = lng
        //        self.currentAddress = address
        //
        //        if isInFront {
        //            index = 1.0
        //            self.playerListDataSource?.items = []
        //            self.arrayPlayerList = [PlayerData]()
        //            self.arrayTopPlayerList.removeAll()
        //            self.tableViewDiscoverPlayer.reloadData()
        //            self.apiDiscoverCall()
        //
        //        } else {
        //            shouldRefreshData = true
        //        }
    }
    
    //MARK: - open User Profile
    func openOtherUserProfile(model: PlayerData? , indexPath : IndexPath?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        
        vc.otherUserId = model?._id
        vc.delegate = self
        vc.indexPath = indexPath
        vc.isFromDiscover = true
        self.pushVC(vc)
    }
}

extension DiscoverPlayerViewController : PlayerListTableViewCellDelegate , ProfileVcDelegate {
    
    func updateModelForFollowOrFollowing(value: Bool, indexPath: IndexPath?) {
        
        guard let indexPath = indexPath else {return}
        var index = indexPath.row
        if shouldShowTopPlayers {
            index -= 1
        }
        index = (index < 0) ? 0 : index
        
        if arrayPlayerList.count > index {
            let model = self.arrayPlayerList[index]
            model.isFollowing = value
            tableViewDiscoverPlayer.reloadRows(at: [indexPath], with: .none)
        }
    }
    
    
    func inviteAndFollowPlayer(type: Int?, model: PlayerData?, indexPath: IndexPath?) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if type == 0 {
            
            guard let indexPath = indexPath else {return}
            var index = indexPath.row
            if shouldShowTopPlayers {
                index -= 1
            }
            index = (index < 0) ? 0 : index
            guard arrayPlayerList.count > index else { return }
            let model = arrayPlayerList[index]
            
            if model.isFollowing == true {
                
                UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToUnfollow".localized, buttonText: "buttonTitle.unfollow".localized) { [weak self] in
                    
                    model.isFollowing = false
                    self?.tableViewDiscoverPlayer.reloadRows(at: [indexPath], with: .none)
//                    self?.tableViewDiscoverPlayer.reloadData()
                    self?.apiFollow(isFollow :  "0", otherUserId: model._id, model: model, indexPath: indexPath)
                }
                
            } else {
                
                model.isFollowing = true
                
                self.tableViewDiscoverPlayer.reloadRows(at: [indexPath], with: .none)
//                self.tableViewDiscoverPlayer.reloadData()
                self.apiFollow(isFollow : "1" , otherUserId: model._id, model: model, indexPath: indexPath)
            }
            
        }else if type == 2 { //Share User Profile
            
            guard let userID = model?._id else  {return}
            GIFLoader.shared.showGIFLoaderXib()
            let text = L102Language.isRTL ? "سلام، شوف الملف الرياضي للاعب هذا في قرنتافاي ، شكله لعيب! ممكن نطلبه يلعب معنا تمرين او مباراه عبر التطبيق✊🏼" : "Hey, check out this player’s profile on Grintafy, we could invite him for a pickup game through the app , he seems good ✊🏼".localized
            self.CreateBranchIOLink(type: DeeplinkType.userProfileShare.rawValue , id : userID, txt: text)
            
        }else {
            
            let vc = StoryboardScene.DiscoverPlayer.gameListViewController.instantiate()
            vc.playerId = model?._id
            pushVC(vc)
        }
    }
}
extension DiscoverPlayerViewController:FeedsCellDelegate{
    func actionFilterBtnPressed(senderTag: Int?) {
        print("actionFilterBtnPressed")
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
        
        Analytics.logEvent("player_ad_click", parameters: nil)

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
    
    
    
}
