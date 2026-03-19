//
//  NewDashboardTabVC.swift
//  Grintafy
//
//  Created by admin on 29/01/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import FirebaseRemoteConfig
import ContactsUI
import Foundation
import ZIPFoundation
import SideMenu
import ObjectMapper

enum DiscoverType: String {
    case userData = "userData"
    case battles = "battles"
    case ad = "ad"
    case lookingFor = "lookingFor"
    case spl = "spl"
    case leagues = "leagues"
    case games = "games"
    case tryouts = "tryouts"
    case challengesV2 = "challengesV2"
    case videos = "videos"
    case players = "players"
    case successStory = "successStory"
    case eyesonyou = "eyesOnYou"
    case totm = "totm"
    case totw = "totw"
}

enum DiscoverEyesOnYouType: String {
    case tryout = "tryout"
    case battle = "battle"
    case challenge = "challenge"
    case gamesForYou = "gamesForYou"
    case uploadYourVideo = "uploadYourVideo"
}

var remoteConfig: RemoteConfig!
var moveOneTime = false
class NewDashboardTabVC: UIViewController, ChallengeDetailDelegate {
    func voteCoinUpdate() {
        
    }
    
    @IBOutlet weak var viewTopHeader: UIView!
    @IBOutlet weak var dashTV: UITableView!
    @IBOutlet weak var lblCoins: UILabel!
    @IBOutlet weak var chatRedDotImgView: UIImageView!
    @IBOutlet weak var notificationRedDotImgView: UIImageView!
    @IBOutlet weak var lblHeaderTxt: UILabel!
    
    var discoverTabResults = [DiscoverTabData]()
    var pageNo: Int = 1
    var chatMeDot = false
    var isContactSynced:Bool = false
    var observerPushFixtureTab: NSObjectProtocol?
    var observerPushEditGameTab: NSObjectProtocol?
    var observerPushHighlightTab: NSObjectProtocol?
    var observerPushPlaySection: NSObjectProtocol?
    var observerPushPredictionSection: NSObjectProtocol?
    var observerOpenGame: NSObjectProtocol?
    var observerOpenLeagueNotification: NSObjectProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
    //   print(UserSingleton.shared.loggedInUser?.data?._id)
        let showBranchLoader = UserDefaults.standard.value(forKey: "showBranchLoader") as? Bool
        if showBranchLoader == true{
            DispatchQueue.main.async {
                GIFLoader.shared.showGIFLoaderXib()
            }
        }

        
        setTabBarIcon()
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        lblHeaderTxt?.text = "DiscoverDash".localized
        getHomeDiscoverData(isLoader: false)
        getDailyStreaxData()
        setupRemoteConfig()
        if isContactSynced == false{
            self.syncContacts()
        }
        //        print(coinData)
        if #available(iOS 15, *) {
            let tabBarAppearance = UITabBarAppearance()
            tabBarAppearance.backgroundColor = .clear
            tabBarAppearance.backgroundEffect = UIBlurEffect(style: .dark)
            tabBarAppearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(hexString: "42C55A"), .font: UIFont(name: "CircularStd-Book", size: 12) as Any]
            tabBarAppearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.white, .font: UIFont(name: "CircularStd-Book", size: 10) as Any]
            tabBarAppearance.stackedLayoutAppearance.selected.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 5)  // Example vertical offset
            tabBarAppearance.stackedLayoutAppearance.normal.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 5)  // Example vertical offset

            self.tabBarController?.tabBar.standardAppearance = tabBarAppearance
            self.tabBarController?.tabBar.scrollEdgeAppearance = tabBarAppearance
            self.tabBarController?.tabBar.itemPositioning = .fill
            self.tabBarController?.tabBar.itemSpacing = 20  // Increase this value to add spacing between items

        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfReceivedDotNotification(notification:)), name: Notification.Name("NotificationDotApi"), object: nil)
        
        
        viewTopHeader.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
        
        
        if let observer = observer1234 {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observer1234 = NotificationCenter.default.addObserver(forName: .packageUpdate, object: nil, queue: .main) { [weak self] notification in
           
        }
        
        
        if let observer = observerPushFixtureTab {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerPushFixtureTab = NotificationCenter.default.addObserver(forName: .updateFixtureTabNotification, object: nil, queue: .main) { [weak self] notification in
            self?.tabBarController?.selectedIndex = 1
        }
        
        
        if let observer = observerPushEditGameTab {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerPushEditGameTab = NotificationCenter.default.addObserver(forName: .updateEditGameNotification, object: nil, queue: .main) { [weak self] notification in
            
            if let userInfo = notification.userInfo,
                 let stringValue = userInfo["data"] as? String {
                  print("Received string: \(stringValue)")
                  // Use stringValue as needed
                let comeFrom = userInfo["data1"] as? Comefrom
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    if moveOneTime == false{
                        moveOneTime = true
                        self?.openEditGame(gameId: stringValue, comeFrom: comeFrom ?? .createGame)
                    }
                }
              }
            
        }
        
        if let observer = observerOpenLeagueNotification {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerOpenLeagueNotification = NotificationCenter.default.addObserver(
            forName: .openLeagueNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            
            guard let self = self else { return }
            
            if let userInfo = notification.userInfo,
               let productId = userInfo["productId"] as? String {

                // All "leagues" type items
                let leaguesItems = self.discoverTabResults.filter { $0.type == "leagues" }

                let emptyItems = leaguesItems.filter { ($0.leagues ?? []).isEmpty }
                let containsItems = leaguesItems.filter { ($0.leagues ?? []).contains(productId) }
                let notContainItems = leaguesItems.filter {
                    !($0.leagues ?? []).isEmpty &&
                    !($0.leagues ?? []).contains(productId)
                }

                // ---------- Condition 1 ----------
                if !emptyItems.isEmpty {
                    print("Condition 1 → EMPTY leagues")

                    if Utility.shared.guestLogin() {
                        Utility.shared.showGuestLoginPopUp()
                        return
                    }

                    print("Prediction Matches")

                    let vc = PredictionMatchVC()
                    vc.leagueID = nil
                    vc.modalPresentationStyle = .overFullScreen

                    // 🔥 UPDATE leagueId of the correct item
                    vc.clouserLeagueId = { id in
                        emptyItems.forEach { item in
                            item.leagueId = id   // <-- FIXED
                        }
                    }

                    self.pushVC(vc)
                }

                // ---------- Condition 2 ----------
                else if !containsItems.isEmpty {
                    print("Condition 2 → CONTAINS productId")
                    
                    if Utility.shared.guestLogin() {
                        Utility.shared.showGuestLoginPopUp()
                        return
                    }
                    
                    print("Prediction Matches")
                    
                    let vc = PredictionMatchVC()
                    vc.leagueID = productId
                    vc.modalPresentationStyle = .overFullScreen
                    
                    // 🔥 UPDATE leagueId of the correct item
                    vc.clouserLeagueId = { id in
                        containsItems.forEach { item in
                            item.leagueId = id   // ✅ update only matched items
                        }
                    }
                    
                    self.pushVC(vc)
                    
                }

                // ---------- Condition 3 ----------
                else if !notContainItems.isEmpty {
                    print("Condition 3 → NOT CONTAIN productId")
                    
                    if Utility.shared.guestLogin() {
                          Utility.shared.showGuestLoginPopUp()
                          return
                      }

                      print("Prediction Matches")

                      let vc = PredictionMatchVC()
                      vc.leagueID = notContainItems.first?.leagueId
                      vc.deeplinkLeagueID = productId
                      vc.modalPresentationStyle = .overFullScreen
                      vc.clouserLeagueId = { id in
                          notContainItems.forEach { item in
                              item.leagueId = id    // update those items only
                          }
                      }
                      self.pushVC(vc)
                }
            }
        }
        
        
        if let observer = observerPushHighlightTab {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerPushHighlightTab = NotificationCenter.default.addObserver(forName: .pushHighlightTabNotification, object: nil, queue: .main) { [weak self] notification in
            self?.tabBarController?.selectedIndex = 0
        }
        
        observerPushPlaySection = NotificationCenter.default.addObserver(forName: .pushPlayScreenNotification, object: nil, queue: .main) { [weak self] notification in
            let vc = StoryboardScene.Play.newPlayViewController.instantiate()
            self?.pushVC(vc)
        }
        
        if let observer = observerPushPredictionSection {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
      /*  observerPushPredictionSection = NotificationCenter.default.addObserver(forName: .pushPredictionNotification, object: nil, queue: .main) { [weak self] notification in
            let vc = PredictionMatchVC()
            vc.modalPresentationStyle = .overFullScreen
            vc.openNotification = true
            self?.pushVC(vc)
        }*/
        
        observerPushPredictionSection = NotificationCenter.default.addObserver(
            forName: .pushPredictionNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            
            // Get leagueId
            let leagueId = notification.userInfo?["leagueId"] as? String
            print("Received leagueId:", leagueId ?? "")
            let vc = PredictionMatchVC()
            vc.modalPresentationStyle = .overFullScreen
            vc.openNotification = true
            vc.leagueID = leagueId     // <-- pass to next VC
            self?.pushVC(vc)
        }
        
//        if let observer = observerOpenGame {
//            NotificationCenter.default.removeObserver(observer)
//          //  observer1234 = nil // Clear the reference
//        }
        
        observerOpenGame = NotificationCenter.default.addObserver(
            forName: .openGameNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            guard let self = self else { return }

            // Extract your string from userInfo
            if let userInfo = notification.userInfo,
               let productId = userInfo["id"] as? String {
                UserDefaults.standard.removeObject(forKey: "showBranchLoader")
                UserDefaults.standard.synchronize()
                DispatchQueue.main.async {
                    GIFLoader.shared.hideGIFLoaderXib()
                }
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                vc.gameId = productId
                ez.topMostVC?.presentVC(vc)
            }
        }

        
        updateUI()
    }
    
    @objc func methodOfReceivedDotNotification(notification: Notification) {
        
        getNotificationDot()
    }
    
    func openEditGame(gameId: String?,comeFrom : Comefrom) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: nil, isCreator: nil, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if comeFrom == .addTryout {
                    let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                    vc.isGameEdit = true
                    vc.isFromTryout = true
                    vc.gameDetailModel = response
                    ez.topMostVC?.presentVC(vc)
                    
                } else {
                    let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                    vc.isGameEdit = true
                    vc.gameDetailModel = response
                    ez.topMostVC?.pushVC(vc)
                }
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    

    override func awakeFromNib() {
        super.awakeFromNib()
        
        setTabBarIcon()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if chatMeDot == true{
            meChatDotApi()
            updateUI()
        }
        chatMeDot = true
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
              keyWindow?.backgroundColor = UIColor(hexString: "1A1A1A")
          
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = UIColor(hexString: "1A1A1A")
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = UIColor(hexString: "1A1A1A")
                keyWindow?.addSubview(statusBarView)
                
            }
            
        }else{
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = UIColor(hexString: "1A1A1A")
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.tabBarItem.setTitleTextAttributes([.foregroundColor: UIColor.white, .font: UIFont(name: "CircularStd-Book", size: 11) as Any], for: .normal)
    }
    
    func setTabBarIcon(){
        self.tabBarController?.tabBar.backgroundColor = .clear
        self.tabBarController?.tabBar.layer.borderWidth = 0
        self.tabBarController?.tabBar.clipsToBounds = true
        self.tabBarController?.tabBar.shadowImage = UIImage.image(with: UIColor.clear)
       //self.view.backgroundColor = UIColor.black
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "NewDashTabIcon".localized
        let selectedNImageName = "DiscoverSelectedTabNewIcon".localized
        self.tabBarItem.image = UIImage(named: normalImageName)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
        self.tabBarItem.selectedImage = UIImage(named: selectedNImageName)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
        
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        
        let attributesUnselected = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 10),NSAttributedString.Key.foregroundColor: UIColor.white]
        self.tabBarItem.setTitleTextAttributes(attributesUnselected as [NSAttributedString.Key : Any], for: .normal)
        
        self.tabBarItem.title = "Discover".localized
        
    }
    
    func updateUI(){
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
        let sepearteValue = coinsValue?.delimiter
        lblCoins.text = "\(sepearteValue ?? "0")"
        registerCell()
    }
    
    func registerCell(){
        dashTV.register(UINib(nibName: "UsernameAndSubscriptionTVCell", bundle: nil), forCellReuseIdentifier: "UsernameAndSubscriptionTVCell")
        
        dashTV.register(UINib(nibName: "PredictionMatchSelectionTVCell", bundle: nil), forCellReuseIdentifier: "PredictionMatchSelectionTVCell")
        
     //   dashTV.register(UINib(nibName: "DiscoverBattleTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverBattleTVCell")
        dashTV.register(UINib(nibName: "PlayPostFeedTVCell", bundle: nil), forCellReuseIdentifier: "PlayPostFeedTVCell")
        
        dashTV.register(UINib(nibName: "DiscoverGamesTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverGamesTVCell")
        dashTV.register(UINib(nibName: "DiscoverBestVideoTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverBestVideoTVCell")
        dashTV.register(UINib(nibName: "DiscoverTryoutTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverTryoutTVCell")
        dashTV.register(UINib(nibName: "DiscoverChallengeTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverChallengeTVCell")
  //      dashTV.register(UINib(nibName: "EyesonyouTVCell", bundle: nil), forCellReuseIdentifier: "EyesonyouTVCell")
        dashTV.register(UINib(nibName: "DiscoverAdsNewTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverAdsNewTVCell")
        dashTV.register(UINib(nibName: "SuccessStoriesTVCell", bundle: nil), forCellReuseIdentifier: "SuccessStoriesTVCell")
        
        dashTV.register(UINib(nibName: "DiscoverPlayersNewTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverPlayersNewTVCell")
        dashTV.register(UINib(nibName: "TOTMTVCell", bundle: nil), forCellReuseIdentifier: "TOTMTVCell")

        
        dashTV.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getHomeDiscoverData(isLoader: false)
          /*  self?.dashTV.es.addInfiniteScrolling {
                self?.pageNo += 1
                if self?.pageNo ?? 0 > 2{
                    self?.dashTV.es.stopLoadingMore()
                    self?.dashTV.es.removeRefreshFooter()
                    return
                }
                self?.getHomeDiscoverData(isLoader: false)
            }*/
        }
        
      /*  dashTV.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            if self?.pageNo ?? 0 > 2{
                self?.dashTV.es.stopLoadingMore()
                self?.dashTV.es.removeRefreshFooter()
                return
            }
            self?.getHomeDiscoverData(isLoader: false)
        }*/
    }
    
    func searchVC(){
        let vc = StoryboardScene.Home2.newSearchViewController.instantiate()
        vc.fromTag = .hash
        ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)
    }
    
    func messageVC(){
        let vc = StoryboardScene.Chat.chatLogsNewViewController.instantiate()
        ez.topMostVC?.pushVC(vc)
    }
    
    func notificationVC(){
        let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
        vc.isNeedBackButton = true
        vc.clouserNotificationDotDisable = {
            self.notificationRedDotImgView.isHidden = true
        }
        self.pushVC(vc)
    }
    
    //MARK: IBActions
    @IBAction func coinsClicked(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
        self.pushVC(vc)
    }
    
    @IBAction func TopHeaderAllClicked(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        switch sender.tag {
        case 0: //Search Cicked
            searchVC()
        case 1: //Chat Clicked
            messageVC()
        case 2: //Notification Cicked
            notificationVC()
        default:
            break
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
        
      //  Analytics.logEvent("field_ad_click", parameters: nil)

        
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
    
    func redirectToGallery(str:String,isFromClub:Bool=false) {
        let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
        vc.blockPostCreated = { [weak self] (isVideoUploaded) in
            guard let _ = self else {return}
          //  self?.postCreated = true
            NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
        }
        if isFromClub {
            vc.isFromCreatePost = true
            vc.isFromPostChallenge = false
        } else {
            vc.isFromCreatePost =  str == "feed.createnewpost".localized ? true : false
            vc.isFromPostChallenge = str == "feed.createnewpost".localized ? false : true
        }
        self.pushVC(vc)
    }
    
     func setupRemoteConfig() {
        remoteConfig = RemoteConfig.remoteConfig()
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0//0//3600 // Change for production
        remoteConfig.configSettings = settings
        
        // Start listening for updates
        remoteConfig.addOnConfigUpdateListener { configUpdate, error in
            if let error = error {
                print("Error listening for config updates: \(error)")
                return
            }
            
            print("Updated keys: \(configUpdate?.updatedKeys)")
            
            // Activate the fetched values
            remoteConfig.activate { changed, error in
                if let error = error {
                    print("Error activating config: \(error)")
                } else {
                    print("Config activated: \(changed)")
                    // Notify the app to refresh UI or functionality
                    DispatchQueue.main.async {
                        let jsonString = remoteConfig["coin_data"].stringValue
                      //  let rushBoolean = self.remoteConfig["rush_game_enabled"].boolValue
                        let jsonGameString = remoteConfig["game_data"].stringValue
                           // rushGameEnabled = rushBoolean
                        print("Fetched JSON: \(jsonString)")
                        self.parseCoinData(jsonString)
                        self.parseGameData(jsonGameString, listnerCall: true)
                        
                        let jsonWhiteString = remoteConfig["white_listed_urls"].stringValue
                        if let data = jsonWhiteString.data(using: .utf8) {
                            do {
                                let domainArray = try JSONDecoder().decode([String].self, from: data)
                                print(domainArray)  // ["grintafy.com", "grintafyapp.com", "cdn-assets.grintafy.com"]
                                whiteListedUrls = domainArray
                            } catch {
                                print("Failed to decode: \(error)")
                            }
                        }
                        
                    }
                }
            }
        }
        
        
        fetchRemoteConfig()
    }
    
    private func fetchRemoteConfig() {
        remoteConfig.fetch { status, error in
            if status == .success {
                remoteConfig.activate { changed, error in
                   // let rushBoolean = self.remoteConfig["rush_game_enabled"].boolValue
                      //  rushGameEnabled = rushBoolean
                let jsonString = remoteConfig["coin_data"].stringValue
                        print("Fetched JSON: \(jsonString)")
                    let jsonGameString = remoteConfig["game_data"].stringValue
                        self.parseCoinData(jsonString)
                    self.parseGameData(jsonGameString, listnerCall: false)
                    
                    let jsonWhiteString = remoteConfig["white_listed_urls"].stringValue
                    
                    if let data = jsonWhiteString.data(using: .utf8) {
                        do {
                            let domainArray = try JSONDecoder().decode([String].self, from: data)
                            print(domainArray)  // ["grintafy.com", "grintafyapp.com", "cdn-assets.grintafy.com"]
                            whiteListedUrls = domainArray
                        } catch {
                            print("Failed to decode: \(error)")
                        }
                    }
//                    } else {
//                        print("Failed to fetch coin_data as string")
//                    }
                }
            } else {
                print("Remote Config fetch failed: \(error?.localizedDescription ?? "No error")")
            }
        }
    }
    
    private func parseCoinData(_ jsonString: String) {
        guard let jsonData = jsonString.data(using: .utf8) else {
            print("Failed to convert JSON string to Data")
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let coinData1 = try decoder.decode(CoinData.self, from: jsonData)
            print("Parsed Coin Data: \(coinData1)")
            coinData = coinData1
            DispatchQueue.main.async {
               // self.handleLocalization()
            }
            print("Parsed Coin model Data: \(coinData)")

        } catch {
            print("JSON decoding failed: \(error.localizedDescription)")
        }
    }
    
    private func parseGameData(_ jsonString: String,listnerCall:Bool) {
        guard let jsonData = jsonString.data(using: .utf8) else {
            print("Failed to convert JSON string to Data")
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let gameData1 = try decoder.decode(GamePlayData.self, from: jsonData)
            print("Parsed Coin Data: \(gameData1)")
            gamePlayData = gameData1
            UserDefaults.standard.set(gamePlayData?.enableSkipButton, forKey: "enableSkipButton")
            UserDefaults.standard.synchronize()
            DispatchQueue.main.async {
               // self.handleLocalization()
            }
            if listnerCall == true{
                NotificationCenter.default.post(name: .updateGameTabNotification, object: nil)
            }
            print("Parsed game model Data: \(gamePlayData)")

        } catch {
            print("JSON decoding failed: \(error.localizedDescription)")
        }
    }
    
    func pushToPlayController(){
        let vc = StoryboardScene.Play.newPlayViewController.instantiate()
        self.pushVC(vc)
    }
}

// MARK: - Table View Methods
extension NewDashboardTabVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return discoverTabResults.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if discoverTabResults.count > 0 {
            let dataDiscover = discoverTabResults[indexPath.item]
            let type = dataDiscover.type
            let typeData = DiscoverType(rawValue: type ?? "")
            switch typeData {
            case .userData:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "UsernameAndSubscriptionTVCell", for: indexPath) as? UsernameAndSubscriptionTVCell{
                    cell.selectionStyle = .none
                    cell.data = dataDiscover
                    return cell
                }
            case .battles:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverBattleTVCell", for: indexPath) as? DiscoverBattleTVCell{
                    cell.selectionStyle = .none
                    cell.lblBattlesTitle?.text = dataDiscover.title
                    cell.data = dataDiscover
                    cell.clouserArrowClick = {
                        UserDefaults.standard.setValue(true, forKey: "battleDeepLinkSwitch")
                        UserDefaults.standard.synchronize()
                        self.tabBarController?.selectedIndex = 0
                      //  NotificationCenter.default.post(name: .battleNotification, object: nil)
                    }
                    cell.clouserDidSelectClick = { value11 in
                        self.postDetailVC(id: value11)
                    }
                    return cell
                }
            case .leagues:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "PredictionMatchSelectionTVCell", for: indexPath) as? PredictionMatchSelectionTVCell{
                    cell.selectionStyle = .none
                     let url = URL(string: dataDiscover.url ?? "")
                      // SDWebImage handles GIF decoding & animating automatically
                    cell.imgViewSplGif.sd_setImage(with: url)
                    if UIScreen.main.nativeBounds.height >= 2796 {
                        cell.imgviewSplHeightConstraint?.constant = 45
                    }
                  //  cell.imgViewSplGif.contentMode = .scaleAspectFit
                    return cell
                }
            case .lookingFor:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "PlayPostFeedTVCell", for: indexPath) as? PlayPostFeedTVCell{
                    cell.lblTitle?.text = dataDiscover.title
                    cell.selectionStyle = .none
                    cell.postPlayClouser = { [self] tag in
                        switch tag {
                        case 0: // Play Click
                            pushToPlayController()
                            
//                          let vc = RejectGameWithdrawNewPopUpVC()
//                            vc.modalPresentationStyle = .overFullScreen
//                            self.presentVC(vc)
                            
//                            let vc = StoryboardScene.Play.attendenceNoShowVC.instantiate()
//
//                            self.pushVC(vc)
                            
                           /* let vc = PayLaterPopUpVC()
                             vc.modalPresentationStyle = .overFullScreen
                             self.presentVC(vc)*/
                            
                           /* let vc = GameWithdrawBefore1HourPopUp()
                            vc.modalPresentationStyle = .overFullScreen
                            self.presentVC(vc)*/
                        case 1: // Tryouts Click
                            UserDefaults.standard.setValue(true, forKey: "pushtotryout")
                            UserDefaults.standard.synchronize()
                            self.tabBarController?.selectedIndex = 3
                        case 2: // Feed Click
                            self.tabBarController?.selectedIndex = 0
                        case 3: // Players Click
                            print("Players Click")
                            let vc = StoryboardScene.SideMenu.discoverPlayerListNewViewController.instantiate()
                           /* vc.updateFollowClouser = {[self] id,value,value1 in
                                print("")
                                
                                if let collectionView = discoverPlayerCV {
                                    for cell in collectionView.visibleCells {
                                        if let indexPath = collectionView.indexPath(for: cell),
                                           let customCell = cell as? DiscoverPlayersNewCVCell {
                                            let model = playerData?[indexPath.item]
                                            if model?._id == id {
                                                // Add any other updates here
                                                playerData?[indexPath.item].isFollowing = value1
                                                customCell.updateFollowBtn(following: value1)
                                               // followClouser?(id,value)
                                            }
                                        }
                                    }
                                }
                            }*/
                            self.pushVC(vc)
                        default:
                            break
                        }
                    }
                    return cell
                }
            case .successStory:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "SuccessStoriesTVCell", for: indexPath) as? SuccessStoriesTVCell{
                    cell.selectionStyle = .none
                    cell.lblTitle?.text = dataDiscover.title
                    cell.modelSuccess = dataDiscover.successStory
                    return cell
                }
            case .games:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverGamesTVCell", for: indexPath) as? DiscoverGamesTVCell{
                    cell.selectionStyle = .none
                    cell.lblTitle?.text = dataDiscover.title
                    cell.data = dataDiscover
                    cell.clouserArrowClick = {
                      //  self.tabBarController?.selectedIndex = 1
                        self.pushToPlayController()
                    }
                    return cell
                }
            case .tryouts:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverTryoutTVCell", for: indexPath) as? DiscoverTryoutTVCell{
                    cell.selectionStyle = .none
                    cell.lblTitle?.text = dataDiscover.title
                    cell.data = dataDiscover
                    cell.clouserArrowClick = {
                        UserDefaults.standard.setValue(true, forKey: "pushtotryout")
                        UserDefaults.standard.synchronize()
                        self.tabBarController?.selectedIndex = 3
                    }
                    return cell
                }
            case .challengesV2:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverChallengeTVCell", for: indexPath) as? DiscoverChallengeTVCell{
                    cell.selectionStyle = .none
                    cell.lblTitle?.text = dataDiscover.title
                    cell.data = dataDiscover
                    cell.clouserArrowClick = {
                        UserDefaults.standard.setValue(true, forKey: "pushtoChallenge")
                        UserDefaults.standard.synchronize()
                        self.tabBarController?.selectedIndex = 3
                    }
                    return cell
                }
            case .videos:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverBestVideoTVCell", for: indexPath) as? DiscoverBestVideoTVCell{
                    cell.selectionStyle = .none
                    cell.lblTitle?.text = dataDiscover.title
                    cell.data = dataDiscover
                    return cell
                }
            case .ad:
                
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverAdsNewTVCell", for: indexPath) as? DiscoverAdsNewTVCell{
                    cell.modelAds = dataDiscover.ad
                    cell.selectionStyle = .none
                    return cell
                }
               /* if let cell = tableView.dequeueReusableCell(withIdentifier: "EyesonyouTVCell", for: indexPath) as? EyesonyouTVCell{
                    cell.selectionStyle = .none
                    cell.data = dataDiscover
                    cell.updateTimerCallBack = { [weak self] seconds in
                        guard let weakSelf = self else{return}
                        dataDiscover.rightTop?.challenge?.seconds = seconds
                    }
                    cell.clouserTryout = {
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        UserDefaults.standard.setValue(true, forKey: "pushtotryout")
                        UserDefaults.standard.synchronize()
                        self.tabBarController?.selectedIndex = 3
                    }
                    cell.clouserChallenge = {
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        UserDefaults.standard.setValue(true, forKey: "pushtoChallenge")
                        UserDefaults.standard.synchronize()
                        self.tabBarController?.selectedIndex = 3
                    }
                    cell.clouserAds = { [self] value in
                        if Utility.shared.guestLogin(){
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        actionViewMore(model: value)
                    }
                    
                    cell.clouserGame = {
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        self.tabBarController?.selectedIndex = 1
                    }
                    
                    cell.clouserUpload = {
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        
                        if (UserSingleton.isClubAccount){
                            self.redirectToGallery(str: "club",isFromClub: true)
                            return
                        }
                        
                        self.redirectToGallery(str: "feed.createnewpost",isFromClub: true)
              
                       /* let arrayShowOptions = ["feed.createnewpost".localized,"feed.createnewchallenge".localized]
                        let vc = StoryboardScene.Chat.chatLogsPlusViewController.instantiate()
                        vc.clouserCreateApi = { [self] value in
                           
                            self.redirectToGallery(str: value)
                        }
                        vc.comeFrom = "feeds"
                        vc.modalPresentationStyle = .overCurrentContext
                        self.presentVC(vc)*/

                    }
                    
                    cell.clouserBattle = { [self] value in
                        if Utility.shared.guestLogin(){
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        if value.feedType == "Challenge" || value.feedType == "challenge" {
                            
                            if let alreadyJoin = value.alreadyJoined, alreadyJoin {
                                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: value.alreadyJoinedMessage ?? "", type: .info)
                                return
                            }
                            
                            postDetailVC(id: value._id ?? "")
                            
                      /*      let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
                            vc.blockPostCreated = { (isVideoUploaded) in
                                NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
                            }
                            vc.isFromCreatePost = true
                            vc.comeFrom = .acceptChallenge
                            vc.feed = value
                            ez.topMostVC?.pushVC(vc)*/
                            
                        }else{
                            
                            let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
                            vc.feedID = value._id
                            vc.openFromFeedBattle = false
                            
                            vc.delegate = self
                            ez.topMostVC?.pushVC(vc)
                        }
                    }
                    
                    return cell
                }*/
            case .players:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverPlayersNewTVCell", for: indexPath) as? DiscoverPlayersNewTVCell{
                    cell.selectionStyle = .none
                    cell.lblTitle?.text = dataDiscover.title
                    cell.playerData = dataDiscover.players
                    cell.followClouser = {[self] id,follow in
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        apiFollow(isFollow: follow, id: id)
                    }
                    
                    cell.inviteClouser = {[self] id in
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        
                        let vc = StoryboardScene.DiscoverPlayer.gameListViewController.instantiate()
                        vc.playerId = id
                        pushVC(vc)
                    }
                    return cell
                }
            case .totm:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "TOTMTVCell", for: indexPath) as? TOTMTVCell{
                    cell.selectionStyle = .none
                    cell.lblTotmTxt?.text = dataDiscover.title
                 //   cell.lblTotmTxt.text = "TOTM".localized
                    cell.typeTow = "TOTM"
                    cell.data = dataDiscover
                    cell.selectedAgeGroup = [0]
                    cell.setUpPlayers()
                    return cell
                }
            case .totw:
                if let cell = tableView.dequeueReusableCell(withIdentifier: "TOTMTVCell", for: indexPath) as? TOTMTVCell{
                    cell.selectionStyle = .none
                    cell.lblTotmTxt?.text = dataDiscover.title
                    //cell.lblTotmTxt.text = "TOTW".localized
                    cell.typeTow = "TOTW"
                    cell.data = dataDiscover
                    cell.selectedAgeGroup = [0]
                    cell.setUpPlayers()
                    return cell
                }
            default:
                break
            }
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if discoverTabResults.count > 0 {
            let dataDiscover = discoverTabResults[indexPath.item]
            let type = dataDiscover.type
            let typeData = DiscoverType(rawValue: type ?? "")
            if typeData == .leagues{
                if Utility.shared.guestLogin() {
                    Utility.shared.showGuestLoginPopUp()
                    return
                }
                print("Prediction Matches")
                let vc = PredictionMatchVC()
                vc.leagueID = dataDiscover.leagueId
                vc.modalPresentationStyle = .overFullScreen
                vc.clouserLeagueId = {[self] id in
                    dataDiscover.leagueId = id
                }
                self.pushVC(vc)
            }
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if discoverTabResults.count > 0 {
            let dataDiscover = discoverTabResults[indexPath.item]
            let type = dataDiscover.type
            let typeData = DiscoverType(rawValue: type ?? "")
            switch typeData {
            case .userData:
                return 57
//                if dataDiscover.gplus == true{
//                    return 57
//                }else{
//                    return 117
//                }
            case .battles:
                return 210
            case .games:
                return 370//229 + 40 + 40 + 50
            case .tryouts:
                return 290
            case .challengesV2:
                return 200
            case .spl:
                return 0
            case .leagues:
                if UIScreen.main.nativeBounds.height >= 2796 {
                    return 55 // Pro Max size devices
                }
                return 50
            case .videos:
                return 219
            case .eyesonyou:
                return 0//230
            case .totm:
                return 350
            case .totw:
                return 350
            case .ad:
                let totalWidthOfView = UIScreen.main.bounds.width - 32
                return ((dataDiscover.ad?.first?.media?.first?.ratio ?? 0.32) * totalWidthOfView) + 40
            case .lookingFor:
                return 181//204
            case .players:
                return 245
            case .successStory:
                return 224
            case nil:
                return 0
                
            }
        }
        return 0
    }
 
}

extension NewDashboardTabVC{
    func getHomeDiscoverData(isLoader:Bool){
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        let uniqueDeviceId = UIDevice.current.getUUID()
        APIManager.shared.request(with: DiscoverPlayerEndPoint.discoverNewTabV2(pageNo: pageNo, lat: lat, long: lng, deviceId: uniqueDeviceId), completion: { [weak self] (response) in
            self?.dashTV.es.stopPullToRefresh()
            DispatchQueue.main.async { [weak self] in
                
                self?.handleDiscoverDataResponse(response: response)
               // self?.shouldShowLoader = false
                
            }
        }, loader: isLoader)
    }
    
    func handleDiscoverDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            
            guard let homeDiscoverData = data as? DiscoverTabModel, let list = homeDiscoverData.data else {
                return
            }
            print(list.count)
            if pageNo == 1{
                discoverTabResults = list
                
               /* let hasPrediction = discoverTabResults.contains {
                       $0.type == DiscoverType.PredictionMatches.rawValue
                   }

                   if !hasPrediction,
                      let placeholder = DiscoverTabData(map: Map(mappingType: .fromJSON, JSON: [:])) {
                       placeholder.type  = DiscoverType.PredictionMatches.rawValue
                       placeholder.title = "Prediction Matches"

                       // ✅ always insert at index 2
                       discoverTabResults.insert(placeholder, at: 2)
                   }*/
                
                
                
                guard let menuModel: MenuUserData = list[0].defaultData else {return}
                UserSingleton.shared.menuModal = menuModel
                
                UserSingleton.shared.isTryoutEnabled = UserSingleton.shared.menuModal?.showTryOut
                UserSingleton.shared.isPhoneRequiredPopup = UserSingleton.shared.menuModal?.gamePopup ?? false

                if UserSingleton.shared.menuModal?.biometricPopup == true{
                    ez.runThisAfterDelay(seconds: 0.5) {
                        if (BioMetricAuthenticator.shared.faceIDAvailable() || BioMetricAuthenticator.shared.touchIDAvailable()){
                            let vc = StoryboardScene.Registration.bioMetricPopUpViewController.instantiate()
                            vc.modalPresentationStyle = .overCurrentContext
                            self.presentVC(vc)
                        }
                    }
                }
                
                if let dotChat = list[0].chatDot{
                    chatRedDotImgView.isHidden = dotChat ? false : true
                }
                
                if let dot1 = list[0].notificationDot{
                    notificationRedDotImgView.isHidden = dot1 ? false : true
                }
            }else{
                discoverTabResults = discoverTabResults + list
                
            }
            
            for (index11,value11) in self.discoverTabResults.enumerated(){
                if value11.type == "challenges"{
                    if let challenges = value11.challengesV2 {
                        let updateCallenges  = challenges
                        for i in 0..<updateCallenges.count {
                            let object =  updateCallenges[i]
                            let seconds = CLong((object.timer ?? 0)) / 1000
                            updateCallenges[i].seconds = seconds
                        }
                        value11.challengesV2 = updateCallenges
                    }
                }
                
                if value11.type == "eyesOnYou"{
                    if let challenges = value11.rightTop?.challenge {
                        let updateCallenges  = challenges
                        //for i in 0..<updateCallenges.count {
                           // let object =  updateCallenges[i]
                            let seconds = CLong((updateCallenges.timer ?? 0)) / 1000
                            updateCallenges.seconds = seconds
                      //  }
                        value11.rightTop?.challenge = updateCallenges
                    }
                }
                
            }
            
            for cell in self.dashTV.visibleCells {
                if let myCell = cell as? DiscoverChallengeTVCell {
                    for cell in myCell.challengeCV.visibleCells {
                        if let myCell = cell as? ClubChallengesCVC {
                          //  myCell.stopTimer()
                        }
                    }
                }
                
//                if let myCell = cell as? EyesonyouTVCell {
//                    myCell.stopTimer()
//                }
            }

            dashTV.reloadData()
            
            
            if list.isEmpty{
                dashTV.switchRefreshFooter(to: .noMoreData)
            }else{
                dashTV.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                dashTV.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    if self?.pageNo ?? 0 > 2{
                        self?.dashTV.es.stopPullToRefresh()
                        self?.dashTV.switchRefreshFooter(to: .noMoreData)
                        return
                    }
                    self?.getHomeDiscoverData(isLoader: false)
                }
            }
            
            self.dashTV.es.stopLoadingMore()
            
            DispatchQueue.main.asyncAfter(wallDeadline: .now() + 2, execute: {
                let showBranchLoader = UserDefaults.standard.value(forKey: "showBranchLoader") as? Bool
                if showBranchLoader == true{
                    UserDefaults.standard.removeObject(forKey: "showBranchLoader")
                    UserDefaults.standard.synchronize()
                    
                    let productId = UserDefaults.standard.value(forKey: "GameDeepLinkproductId") as? String
                    
                    DispatchQueue.main.async {
                        GIFLoader.shared.hideGIFLoaderXib()
                    }
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.gameId = productId
                    ez.topMostVC?.presentVC(vc)
                    
                    UserDefaults.standard.removeObject(forKey: "GameDeepLinkproductId")
                    UserDefaults.standard.synchronize()
                }
            })
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func getDailyStreaxData(){
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.dailyStreaxV2, completion: { [weak self] (response) in
            DispatchQueue.main.async { [weak self] in
                
                self?.handleDailyStreaxDataResponse(response: response)
               // self?.shouldShowLoader = false
                
            }
        }, loader: false)
    }
    
    
    func handleDailyStreaxDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            
            guard let dailyStreaxData = data as? HomeDailyDiscoverModel, let list = dailyStreaxData.data else {
                return
            }
            
            if list.count > 0 {
                self.showDailyStreakPopup(model: list)
            }
           
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func showDailyStreakPopup(model:[DailyStreak]?){
        
        if ^ez.topMostVC?.isKind(of: DailyStreakCoinVc.self){
            return
        }
        
        let vc = StoryboardScene.Coins.DailyStreakCoinVc.instantiate()
        vc.arrayDailyStreak = model
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
    }
    
    func getNotificationDot(){
        APIManager.shared.request(with: HomeEndPoint.chatDot, completion: { [weak self] (response) in
            self?.handleNotificationCountResponse(response: response)
            }, loader: false)
    }
    
    func handleNotificationCountResponse(response: Response) {
        switch response {
        case .success(let data):
//            guard let unreadCountData = data as? ChatCountData else { return }
//            UserSingleton.shared.unreadChatCount = unreadCountData.count
            guard let unreadCountData = data as? DotStatus else { return }
            notificationRedDotImgView.isHidden = unreadCountData.dot ? false : true
            print(unreadCountData.dot ? false : true)
        case .failure(let errorMsg, _):
            if errorMsg != "cancelled" { //not if cancelled
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            }
        }
    }
    
    func meChatDotApi(){
        APIManager.shared.request(with: HomeEndPoint.meDot, completion: { [weak self] (response) in
            self?.handleMeDotCountResponse(response: response)
            }, loader: false)
    }
    
    func handleMeDotCountResponse(response: Response) {
        switch response {
        case .success(let data):
//            guard let unreadCountData = data as? ChatCountData else { return }
//            UserSingleton.shared.unreadChatCount = unreadCountData.count
            guard let unreadCountData = data as? DotStatus else { return }
            chatRedDotImgView.isHidden = unreadCountData.dot ? false : true
            
        case .failure(let errorMsg, _):
            if errorMsg != "cancelled" { //not if cancelled
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            }
        }
    }
    
    func postDetailVC(id:String) {
        
        APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: id) , completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PostDetailModel else {return}
                guard let data = responses.data else {return}
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: { [weak self] in
                    
                    
                    let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                    vc.arrDataSource = [data]
                    vc.selectedIndex = 0
//                        vc.isComingFromVC = IsComingFrom.successStories
                    ez.topMostVC?.pushVC(vc)
                    
//                    let vc = StoryboardScene.Feed2.feedViewController.instantiate()
//                    vc.feed = data
//                    vc.pageType = .items
//                    vc.shouldBackBtnHide = false
//                    vc.isFromNotification = true
//                    self?.pushVC(vc)
                    
                })
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
        
        //        let vc = StoryboardScene.Home.postDetailViewController.instantiate()
        //        vc.postId = model.PostData?._id
        //        pushVC(vc)
    }
    
    func apiFollow (isFollow : String?,id:String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: id, notificationId: nil) , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                NotificationCenter.default.post(name: Notification.Name(rawValue: NotificationNames.playerFollowUnfollow.get()) , object: nil , userInfo: nil)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func syncContacts(){
        
        isContactSynced = true
        
        if Utility.shared.guestLogin() {
            return
        }
        
        debugPrint("synced contacts....................")
        
        var fetchedContacts = [ContactsData]()
        
        let contacts = self.getContactFromCNContact()
        for contact in contacts {
            
            //                print(contact.middleName)
            //                print(contact.familyName)
            //                print(contact.givenName)
            for ContctNumVar: CNLabeledValue in contact.phoneNumbers {
                if let fulMobNumVar  = ContctNumVar.value as? CNPhoneNumber {
                    //let countryCode = fulMobNumVar.value(forKey: "countryCode") get country code
                    if let MccNamVar = fulMobNumVar.value(forKey: "digits") as? String {
                        
                        
                        fetchedContacts.append(ContactsData(contact: MccNamVar, name: ^contact.givenName.isEmpty ? nil : ^contact.givenName))
                        
                    }
                }
            }
        }
        
        
        
        var newContacts = [ContactsData]()
        var deletedContacts = [ContactsData]()
        
        let oldSaveContactsList = UserSingleton.shared.contacts?.contacts ?? []
        
        var isNeedToSendContactsToServer = false
        fetchedContacts.forEachEnumerated { (index, contact) in
            
            if !(^oldSaveContactsList.contains(where: {$0.mobileNo == ^contact.mobileNo})){
                
                isNeedToSendContactsToServer = true
                
            }
            
            newContacts.append(contact)
            
        }
        
        oldSaveContactsList.forEachEnumerated({ (index, contact) in
            
            if !(^fetchedContacts.contains(where: {$0.mobileNo == ^contact.mobileNo})){
                
                isNeedToSendContactsToServer = true
                
            }
            
        })
        
        
        if (!isNeedToSendContactsToServer){
            return
        }
        //
        
        //
        //        let removedContacts = UtilityFunctions.convertArrayIntoJson(array: deletedContacts.map({/$0.mobileNo}) )
        //
        //        if (/removedContacts?.isEmpty && /newContacts.isEmpty){
        //            return
        //        }
        
//        guard let jsonData = newContacts.toJSONString()?.data(using: .utf8) else {
//            print("Invalid JSON string")
//            return
//        }
//        
//        let tempDir = FileManager.default.temporaryDirectory
//        let jsonURL = tempDir.appendingPathComponent("contacts.json")
//
//        do {
//            try jsonData.write(to: jsonURL)
//        } catch {
//            print("Failed to write JSON file:", error)
//            return
//        }
        
        if let zipFileURL = zipMinifiedJSON(newContacts.toJSONString() ?? "") {
            // Upload to server or inspect
            print("Ready to upload: \(zipFileURL)")
            apiUploadContact(contactZip: zipFileURL)
            if let size = getFileSizeInBytes(at: zipFileURL) {
                   print("✅ ZIP size: \(size) bytes")

                   // Optional: Convert to KB / MB
                   let sizeInKB = Double(size) / 1024.0
                   print("Approx: \(String(format: "%.2f", sizeInKB)) KB")
               }
        }
        
     /*   APIManager.shared.request(with: LoginEndpoint.syncContacts(removeContacts: nil, contacts: newContacts.toJSONString()), completion: { [weak self] (response) in
            DispatchQueue.main.async { [weak self] in
                self?.handleHomeDataResponse(response: response)
            }
        }, loader: false)*/
        
        
        UserSingleton.shared.contacts = Contacts(contacts: fetchedContacts)
        
    }
    
    func apiUploadContact(contactZip: URL?) {
        APIManager.shared.requestContactSynch(loaderNeeded:false,withContact: HomeEndPoint.syncV2Contacts, contactZip: contactZip, completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                guard let arrMedia = model.data else {return}
     
            case.failure(let str, let msg):
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }
    
    
    
    
    func zipMinifiedJSON(_ jsonString: String) -> URL? {
        guard let jsonData = jsonString.data(using: .utf8) else { return nil }

        let fileManager = FileManager()
        let tempDir = fileManager.temporaryDirectory
        let archiveURL = tempDir.appendingPathComponent("contacts.zip")

        do {
            // Remove old file if exists
            if fileManager.fileExists(atPath: archiveURL.path) {
                try fileManager.removeItem(at: archiveURL)
            }

            // Create archive
//            guard let archive = Archive(url: archiveURL, accessMode: .create) else {
//                print("❌ Failed to create archive")
//                return nil
//            }
            let archive = try Archive(url: archiveURL, accessMode: .create)

        /*    try archive.addEntry(
                with: "contacts.json",
                type: .file,
                uncompressedSize: UInt32(jsonData.count),
                compressionMethod: .deflate,
                provider: { position, size in
                    return jsonData.subdata(in: position..<position+size)
                }
            )*/
            try archive.addEntry(
                with: "contacts.json",
                type: .file,
                uncompressedSize: Int64(jsonData.count),
                compressionMethod: .deflate,
                bufferSize: 32 * 1024,
                provider: { (position, size) -> Data in
                    let start = Int(position)
                    let end = start + size
                    return jsonData.subdata(in: start..<end)
                }
            )

            return archiveURL
        } catch {
            print("❌ Zip creation failed:", error)
            return nil
        }
    }
    
    func getFileSizeInBytes(at url: URL) -> Int64? {
        do {
            let attributes = try FileManager.default.attributesOfItem(atPath: url.path)
            return attributes[.size] as? Int64
        } catch {
            print("❌ Failed to get file size:", error)
            return nil
        }
    }
    
    func zipJSONContacts(jsonString: String) -> URL? {
        // 1. Prepare temporary files
        let fileManager = FileManager()
        let tempDir = fileManager.temporaryDirectory
        let jsonURL = tempDir.appendingPathComponent("contacts.json")
        let zipURL = tempDir.appendingPathComponent("contacts.zip")

        // 2. Write JSON string to file
        do {
            try jsonString.write(to: jsonURL, atomically: true, encoding: .utf8)

            // 3. Remove existing ZIP if exists
            if fileManager.fileExists(atPath: zipURL.path) {
                try fileManager.removeItem(at: zipURL)
            }

            // 4. Create ZIP with contacts.json inside
            try fileManager.zipItem(at: jsonURL, to: zipURL, shouldKeepParent: false)

            print("✅ ZIP created at: \(zipURL.path)")
            return zipURL

        } catch {
            print("❌ Zipping failed:", error)
            return nil
        }
    }
    
    func handleHomeDataResponse(response: Response) {
        switch response {
        case .success(let data):
            break
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func getContactFromCNContact() -> [CNContact] {
        
        let contactStore = CNContactStore()
        let keysToFetch = [
            CNContactFormatter.descriptorForRequiredKeys(for: .fullName),
            CNContactGivenNameKey,
            CNContactMiddleNameKey,
            CNContactFamilyNameKey,
            CNContactEmailAddressesKey,
            CNContactPhoneNumbersKey
        ] as [Any]
        
        //Get all the containers
        var allContainers: [CNContainer] = []
        do {
            allContainers = try contactStore.containers(matching: nil)
        } catch {
            print("Error fetching containers")
        }
        
        var results: [CNContact] = []
        
        // Iterate all containers and append their contacts to our results array
        for container in allContainers {
            
            let fetchPredicate = CNContact.predicateForContactsInContainer(withIdentifier: container.identifier)
            
            do {
                let containerResults = try contactStore.unifiedContacts(matching: fetchPredicate, keysToFetch: keysToFetch as! [CNKeyDescriptor])
                results.append(contentsOf: containerResults)
                
            } catch {
                print("Error fetching results for container")
            }
        }
        
        return results
    }
    
}
