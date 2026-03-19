
//  AppDelegate.swift
//  Grintafy
//
//  Created by Sierra 4 on 13/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift
import GoogleMaps
import GooglePlaces
import Alamofire
import Firebase
import UserNotifications
import UserNotificationsUI
import FirebaseMessaging
//import Fabric
//import Crashlytics
//import Branch
import BranchSDK
import EZSwiftExtensions
import FBSDKCoreKit
import AppsFlyerLib
import EasyTipView
import GoogleSignIn
import FBSDKLoginKit
import FirebaseCore
import AdjustSdk
//import FirebaseRemoteConfig
//import FirebaseInstanceID
//import THEOplayerSDK

extension Notification.Name {
    
    public static let handleInActivePushNotification =  Notification.Name(rawValue: NotificationNames.hanldeInActivePushNotification.get())
    
    public static let handleActivePushNotification   =  Notification.Name(rawValue: NotificationNames.hanldeActivePushNotification.get())
    
    public static let checkUnreadNotificationCount   =  Notification.Name(rawValue: NotificationNames.checkUnreadNotificationCount.get())
    
    public static let RefreshMyBookingScreen   =  Notification.Name(rawValue: NotificationNames.refreshMyBookingScreen.get())
    
    public static let RefreshMyGameScreen   =  Notification.Name(rawValue: NotificationNames.refreshMyGameScreen.get())
    
    public static let postFeedCreated = Notification.Name(rawValue: NotificationNames.postFeedCreated.get())
    
}

var coinData : CoinData?
var gamePlayData : GamePlayData?
var whiteListedUrls = [String]()
var rushGameEnabled = false
let navDelegate = NavigationDelegateHandler()

@UIApplicationMain


class AppDelegate : UIResponder , UIApplicationDelegate {
    
    var orientation: UIInterfaceOrientationMask = .portrait
    var isTokenUpdated = false

    var window: UIWindow?
    var deviceToken : String?
//    var remoteConfig: RemoteConfig!
    var sponserList:SponserListView? = nil
    var devToken : String?
    var easyTip: EasyTipView?
    //=> This Bool is added to avoid the pop up appears to rate the recent played games which are not rated yet.
    var isLangaugeChangePerformed: Bool = false
    var audioPlayer: AVAudioPlayer?
    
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
            print("Parsed Coin model Data: \(coinData)")

        } catch {
            print("JSON decoding failed: \(error.localizedDescription)")
        }
    }
    
/*    private func setupRemoteConfig() {
        remoteConfig = RemoteConfig.remoteConfig()
          let settings = RemoteConfigSettings()
          settings.minimumFetchInterval = 600//0//3600 // Change for production
          remoteConfig.configSettings = settings
        
        remoteConfig.addOnConfigUpdateListener { configUpdate, error in
         /* guard let configUpdate, error == nil else {
            print("Error listening for config updates: \(error)")
          }*/

       //   print("Updated keys: \(configUpdate.updatedKeys)")

          self.remoteConfig.activate { changed, error in
         /*   guard error == nil else { return self.displayError(error) }
            DispatchQueue.main.async {
              self.displayWelcome()
            }*/
          }
        }

          // Set default values
//          remoteConfig.setDefaults([
//              "welcome_message" : "Welcome to the app!" as NSObject
//          ])
        fetchRemoteConfig()
      }
    
  /*  private func fetchRemoteConfig() {
        
        let welcomeMessageValue = remoteConfig.configValue(forKey: "coin_data")
        let welcomeMessage = welcomeMessageValue.stringValue
        
        print(welcomeMessage)
        
           remoteConfig.fetch { status, error in
               if status == .success {
                   self.remoteConfig.activate { changed, error in
                       if let message = self.remoteConfig["coin_data"].stringValue {
                           print("Fetched value: \(message)")
                       }
                   }
               } else {
                   print("Remote Config fetch failed: \(error?.localizedDescription ?? "No error")")
               }
           }
       }*/
    
    private func fetchRemoteConfig() {
        remoteConfig.fetch { status, error in
            if status == .success {
                self.remoteConfig.activate { changed, error in
                   let jsonString = self.remoteConfig["coin_data"].stringValue
                        print("Fetched JSON: \(jsonString)")
                        self.parseCoinData(jsonString)
//                    } else {
//                        print("Failed to fetch coin_data as string")
//                    }
                }
            } else {
                print("Remote Config fetch failed: \(error?.localizedDescription ?? "No error")")
            }
        }
    }*/
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
//        let time = TimeZone.current
//        let identifier = time.identifier
        VideoPreloadManager.shared.preloadByteCount = 1 * 1024 * 1024

        UserDefaults.standard.removeObject(forKey: "NotiKillState")
        UserDefaults.standard.synchronize()
//        
        let appToken = "wkedewh59uyo" // Get this from your Adjust dashboard
        var environment = ""
        if APIConstants.basePath == .dev{
            environment = ADJEnvironmentSandbox
        }else{
           environment = ADJEnvironmentProduction
        }
        
        environment = ADJEnvironmentSandbox//ADJEnvironmentProduction//ADJEnvironmentSandbox
   //     let adjustConfig = ADJConfig(appToken: appToken,
                                //     environment: environment)
        
            let adjustConfig = ADJConfig(
                appToken: appToken,
                environment: environment)
            adjustConfig?.logLevel = ADJLogLevel.verbose
        
        
//        let adjustConfig = ADJConfig(
//                 appToken: appToken,
//                 environment: environment,
//                 suppressLogLevel: true)
//             adjustConfig?.logLevel = ADJLogLevel.verbose
//        
        
        Adjust.initSdk(adjustConfig)
        
//        let idfv = UIDevice.current.identifierForVendor?.uuidString
//     
//        print(idfv) //077E990A-F4EA-4B7F-AC9A-FA4CCBB66655
        
      /*  let deviceID = UIDevice.current.identifierForVendor?.uuidString ?? "Unknown"
        print("Device ID: \(deviceID)") *///4BF7ACDB-A7F3-49B4-931C-8A87098FAE57
        
//        let event = ADJEvent(eventToken: "test adjust event") // Replace with your real event token
//        Adjust.trackEvent(event)
     //  adid - be5942553412f57876353f34ab930142
        
     /*   let event = ADJEvent(eventToken: "testevent") // Use real token
        event?.addCallbackParameter("debug", value: "true")
        Adjust.trackEvent(event)*/
        
        
   /*     DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            let event = ADJEvent(eventToken: "jp1bcl")
//            Adjust.trackEvent(event)
            
            let event = ADJEvent(eventToken: "jrc7f7")

            // Add custom name (key-value)
            event?.addCallbackParameter("user_name", value: "Nitin")
            event?.addCallbackParameter("debug", value: "true")
            Adjust.trackEvent(event)
            
        }*/

        
//        let settings = RemoteConfigSettings()
//         settings.minimumFetchInterval = 0
//         remoteConfig.configSettings = settings
        
//        remoteConfig = RemoteConfig.remoteConfig()
//        let settings = RemoteConfigSettings()
//        settings.minimumFetchInterval = 0
//        remoteConfig.configSettings = settings
        
        UserDefaults.standard.set(true, forKey: "checkMiddleTab")
//        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
//        if tutorialMenu == false{
//             UserDefaults.standard.set(true, forKey: "checkChildTab")
//        }
        UserDefaults.standard.removeObject(forKey: "pushtotryout")
        UserDefaults.standard.removeObject(forKey: "pushtoChallenge")
        UserDefaults.standard.removeObject(forKey: "battleDeepLinkSwitch")
        UserDefaults.standard.removeObject(forKey: "showAnimationOneTime")
        UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
        UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
        UserDefaults.standard.removeObject(forKey:  "checkIndexx")
        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
        UserDefaults.standard.removeObject(forKey: "MenuButtonSelected")
        UserDefaults.standard.removeObject(forKey: "MenuButtonFirstSelected")
        UserDefaults.standard.removeObject(forKey: "setCenterTabButton")
        UserDefaults.standard.removeObject(forKey: "checkFirstMenuProfileTab")
        UserDefaults.standard.removeObject(forKey: "changeFixtureTab")
        UserDefaults.standard.removeObject(forKey: "PurchaseDataGrintafyy")
        UserDefaults.standard.removeObject(forKey: "ChangeCardDataGrintafyy")
        UserDefaults.standard.removeObject(forKey: "comeFromRush")
        UserDefaults.standard.removeObject(forKey: "adscreen")
        UserDefaults.standard.synchronize()
            //simulator run code
//        let providerFactory = AppCheckDebugProviderFactory()
//        AppCheck.setAppCheckProviderFactory(providerFactory)
 //       edit scheme
    //    FIRAAppCheckDebugToken - 2B02341B-CFD0-4FEC-A363-5A3B797B3BC8
        
        FirebaseApp.configure()
        
        sponserList = SponserListView.instanceFromNib()
        
        if #available(iOS 14.0, *) {
             //TO DO
            var bgConfig = UIBackgroundConfiguration.listPlainCell()
            bgConfig.backgroundColor = UIColor.clear
            UITableViewHeaderFooterView.appearance().backgroundConfiguration = bgConfig
//            For cell use: UITableViewCell.appearance().backgroundConfiguration = bgConfig
        }
        
        let locationAuthStatus = CLLocationManager.authorizationStatus()
        if (locationAuthStatus == .authorizedAlways || locationAuthStatus == .authorizedWhenInUse){
            
            LocationManager.shared.updateUserLocation()
            
        }
        
        UserSingleton.shared.isShowGrintafyPlusActiveLabel = false
        UserSingleton.shared.isAppOpenedInRTL = L102Language.isRTL

        FirebaseCore.FirebaseVersion()
        application.setMinimumBackgroundFetchInterval(10)
        
//        KochavaTracker.shared.configure(withParametersDictionary: [kKVAParamAppGUIDStringKey: "kogrintafy-chwg3w"], delegate: nil)
        
//        KVATracker.shared.start(withAppGUIDString: "kogrintafy-chwg3w")
        
       // GIDSignIn.sharedInstance.clientID = "13986785309-kk14iotnu2k9274ho763mkuboetm2atq.apps.googleusercontent.com"
        
      //  GIDSignIn.sharedInstance.configuration?.clientID = "13986785309-kk14iotnu2k9274ho763mkuboetm2atq.apps.googleusercontent.com"
        
        AppsFlyerLib.shared().appsFlyerDevKey = "zmFegZ8bZRUY2QTDd3QoYa"
        AppsFlyerLib.shared().appleAppID = "1278333539"
        
        UserDefaults.standard.set(false, forKey: "isGLiveEnabled")
        
        if UserDefaults.standard.object(forKey: "firsttimeEntering") == nil {
            UserDefaults.standard.set(true, forKey: "firsttimeEntering")
        }
        
        UserDefaults.standard.removeObject(forKey: "SelectedForYouAll")
        UserDefaults.standard.removeObject(forKey: "selectedUpcoming")
        UserDefaults.standard.removeObject(forKey: "selectedChallengeUpcoming")
        UserDefaults.standard.removeObject(forKey: "contollerCountt1")
        UserDefaults.standard.removeObject(forKey: "SelectedFeedTap")
        UserDefaults.standard.removeObject(forKey: "checkPlayerBattle")
        UserDefaults.standard.removeObject(forKey: "playerScreenshowww")
        UserDefaults.standard.removeObject(forKey: "PostProfileScreens")
        UserDefaults.standard.removeObject(forKey: "PostDeleteScreen")
        UserDefaults.standard.removeObject(forKey: "SaveotherUserId")
        UserDefaults.standard.removeObject(forKey: "showBranchLoader")
        UserDefaults.standard.removeObject(forKey: "GameDeepLinkproductId")
        UserDefaults.standard.synchronize()
        L102Localizer.DoTheMagic()
        
        IQKeyboardManager.shared.enable = true
        
        GMSServices.provideAPIKey(HelperNames.googleMapsApiKey.get())
        GMSPlacesClient.provideAPIKey(HelperNames.googleMapsApiKey.get())
//        setupRemoteConfig()
        if (APIConstants.basePath == BasePath.dev){
            
//            IAPManager.shared.startWith(arrayOfIds: ["com.goat.grintafy","com.grintafy.goatyearly","com.dreamer.grintafy","com.organizer.grintafy","com.grintafy.dreameryearly","com.grintafy.organizeryearly","com.dreamer.grintafytest"], sharedSecret: "22328c7c60c14a2da1c711be38dadea5")
            IAPManager.shared.startWith(arrayOfIds: ["com.goat.grintafy","com.grintafy.goatyearly","com.dreamer.grintafy","com.organizer.grintafy","com.grintafy.dreameryearly","com.grintafy.organizeryearly","coins_first","coins_second","coins_third","coins_fourth","coins_fifth","coins_sixth"], sharedSecret: "22328c7c60c14a2da1c711be38dadea5")

            
        }else{
            
            IAPManager.shared.startWith(arrayOfIds: ["com.goat.grintafy","com.grintafy.goatyearly","com.dreamer.grintafy","com.organizer.grintafy","com.grintafy.dreameryearly","com.grintafy.organizeryearly","coins_first","coins_second","coins_third","coins_fourth","coins_fifth","coins_sixth"], sharedSecret: "22328c7c60c14a2da1c711be38dadea5")
        }
        
        self.normalAppLaunch() //todo registration
        
        NotificationCenter.default.addObserver(self, selector: #selector(openLoginPopUp), name: NSNotification.Name.init("OpenGuestLoginFromObjcClass"), object: nil)
        
        
        //BranchIO
        
        let branch: Branch = Branch.instance
        //branch.validateSDKIntegration()
        
        branch.initSession(launchOptions: (((launchOptions ?? [:]) as NSDictionary) as! [AnyHashable : Any]), andRegisterDeepLinkHandler: { [weak self] (params, error) in
            debugPrint("BRANCH.IO- \(params ?? [:])")
            
            if error == nil {
                
                debugPrint("launch options",launchOptions ?? [:])
                guard let type = params?["type"] as? String else {return}
                
                
                
            /*    if (^type.toInt() > 9 && ^type.toInt() <= 20){
                    
                    let expiryTime = params?["expiryTime"] as? String
                    
                    if UserSingleton.shared.loggedInUser?.data?.accessToken == nil {
                        
                        return
                    }
                    
                    if ^(self?.window?.rootViewController is SplashViewController) {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 7, execute: { [weak self] in
                            self?.handleBranchLink(type: type, productId: "", expiryTime: expiryTime)
                        })
                    } else {
                        
                        self?.handleBranchLink(type: type, productId: "", expiryTime: expiryTime)
                        
                    }
                    
                }else{ */
                    
                    let productId = ^(params?["productId"] as? String)
                    
                    let expiryTime = params?["expiryTime"] as? String
                    let challengeId = params?["challengeId"] as? String
                    let categoryId = params?["categoryId"] as? String
                    
                    debugPrint("***********************************",params)

                    if UserSingleton.shared.loggedInUser?.data?.accessToken == nil {
                        return
                    }
                    
                    if ^(self?.window?.rootViewController is SplashViewController) {
                        if (type == DeeplinkType.gameShared.rawValue) {
                            UserDefaults.standard.set(true, forKey: "showBranchLoader")
                            UserDefaults.standard.set(productId, forKey: "GameDeepLinkproductId")
                            UserDefaults.standard.synchronize()
                        }else{
                            DispatchQueue.main.asyncAfter(deadline: .now() + 7, execute: { [weak self] in
                                self?.handleBranchLink(type: type, productId: productId, expiryTime: expiryTime,challengeId: challengeId,categoryId: categoryId)
                            })
                        }
                        
                    } else {
                        
                        self?.handleBranchLink(type: type, productId: productId, expiryTime: expiryTime,challengeId: challengeId,categoryId: categoryId)
                        
                    }
                    
             //  }
            }else{
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error?.localizedDescription, type: .info)
            }
        })
        
        
//
        
        // Configure Notifications
        if #available(iOS 10.0, *) {
            
            let authOptions : UNAuthorizationOptions = [.alert, .badge, .sound]
            
            UNUserNotificationCenter.current().requestAuthorization(
                options: authOptions,
                completionHandler: {_,_ in })
            
            // For iOS 10 display notification (sent via APNS)
            UNUserNotificationCenter.current().delegate = self
            // For iOS 10 data message (sent via FCM)
            Messaging.messaging().delegate = self
            
        } else {
            
            let settings: UIUserNotificationSettings =
                UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            
            application.registerUserNotificationSettings(settings)
        }
        
        UIApplication.shared.registerForRemoteNotifications()
        
        // Add observer for InstanceID token refresh callback.
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(self.tokenRefreshNotification),
                                               name: .MessagingRegistrationTokenRefreshed,
                                               object: nil)
        
        UIApplication.shared.applicationIconBadgeNumber = 0
        
        
        ApplicationDelegate.shared.application(application, didFinishLaunchingWithOptions: launchOptions)
        AppLinkUtility.fetchDeferredAppLink { (url, error) in
            
            if let url = url {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }
        handleAudioFile()
        // KIll State
        guard let remoteNotif = launchOptions?[UIApplication.LaunchOptionsKey.remoteNotification] else { return true }
        UserDefaults.standard.set(remoteNotif, forKey: "NotiKillState")
        UserDefaults.standard.synchronize()
        return true
    }
    

    func normalAppLaunch() {
        guard let window = self.window else { return }
        let splash = SplashViewController.instanceFromStoryboard() //StoryboardScene.LoginAndSignup.verifyViewController.instantiate() //
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = .clear
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = .clear
                keyWindow?.addSubview(statusBarView)
                
            }
            
        } else {
            // ADD THE STATUS BAR AND SET A CUSTOM COLOR
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            if statusBar.responds(to:#selector(setter: UIView.backgroundColor)) {
                statusBar.backgroundColor = .clear
            }
            UIApplication.shared.statusBarStyle = .lightContent
        }
        //        UIApplication.shared.statusBarStyle = .lightContent
        //        let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
        //        statusBar.backgroundColor = UIColor.clear
        window.rootViewController = splash
    }
    
//    func printAdjustID() async {
//        if let adid = await Adjust.adid() {
//            print("Adjust Device ID: \(adid)")
//        }
//    }
//    
    @objc func openLoginPopUp() {
        Utility.shared.showGuestLoginPopUp()
    }
    
    func handleBranchLink(type: String, productId: String,expiryTime:String?,challengeId:String? = nil,categoryId:String? = nil) {
        
        let wait:Double = 0
        
      // if (UserSingleton.shared.discoverhomeData == nil){
        if (UserSingleton.shared.menuModal == nil){
            UserSingleton.shared.blockDataUpdate = { [weak self] in
                self?.handleBranchLink(type: type, productId: productId, expiryTime: expiryTime,challengeId:challengeId,categoryId: categoryId)
                UserSingleton.shared.blockDataUpdate = nil
            }
            return
        }
        
//        if (UserSingleton.shared.isTryoutEnabled == nil) && ^type.toInt() > 9 && ^type.toInt() <= 20{
//
//            UserSingleton.shared.blockDataUpdate = { [weak self] in
//
//                self?.handleBranchLink(type: type, productId: productId, expiryTime: expiryTime)
//                UserSingleton.shared.blockDataUpdate = nil
//            }
//
//            return
//        }
        
        if type == DeeplinkType.postShared.rawValue {
            UserSingleton.shared.isCameFromNotification = true

            self.openPostDetailVC(productId: productId)
        } else if (type == DeeplinkType.fieldShared.rawValue) {
            UserSingleton.shared.isCameFromNotification = true

            self.getFieldDetail(fieldId : productId)
        } else if (type == DeeplinkType.gameShared.rawValue) {
            UserSingleton.shared.isCameFromNotification = true
            NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
            //            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            //                self.apiPlayerStatusInGame(gameId: productId)
            //            }
            //   DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            //  self.apiPlayerStatusInGame(gameId: productId)
            //    }
            (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 2
            DispatchQueue.main.asyncAfter(deadline: .now()) {
                NotificationCenter.default.post(
                    name: .openGameNotification,
                    object: nil,
                    userInfo: ["id": productId] // your string value here
                )
            }

        } else if(type == DeeplinkType.userProfileShare.rawValue) {
            UserSingleton.shared.isCameFromNotification = true
            NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
            self.showUserProfile(productId)
        } else if type == DeeplinkType.totm.rawValue {
            UserSingleton.shared.isCameFromNotification = true

            self.openTopRanking(postId: productId, isForMonth: true)
        } else if type == DeeplinkType.totw.rawValue {
            UserSingleton.shared.isCameFromNotification = true

            self.openTopRanking(postId: productId, isForMonth: false)
        } else if type == DeeplinkType.liveStream.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openLiveStream(gameId: productId,expiryTime: ^expiryTime)
        } else if type == DeeplinkType.academy.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.getAcademyDetails(isFromDiscoverTab: true, id: productId)
        }else if type == DeeplinkType.createPost.rawValue{
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            UserSingleton.shared.isCameFromNotification = true
            NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
            openCreatePost()
        } else if type == DeeplinkType.gamePage.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            ez.runThisAfterDelay(seconds: wait) {
               // self.moveToGames()
//                if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
//                    if  let tabBarController = appDelegate.window?.rootViewController as? UITabBarController{
//                        tabBarController.selectedIndex = 1
//                    }
//                }
                DispatchQueue.main.async {
                    let vc = StoryboardScene.Play.newPlayViewController.instantiate()
                    ez.topMostVC?.pushVC(vc)
                   // (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 1
                }
            }
            
        } else if type == DeeplinkType.tryoutPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            
            ez.runThisAfterDelay(seconds: wait) {
                
                // self.moveToTryout()
                
                
                DispatchQueue.main.async {
                    UserDefaults.standard.setValue(true, forKey: "pushtotryout")
                    UserDefaults.standard.synchronize()

                    (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 3
                }
                
            }
        } else if type == DeeplinkType.fieldPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            ez.runThisAfterDelay(seconds: wait) {

           // self.moveToFields()
            }
        } else if type == DeeplinkType.playerPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            ez.runThisAfterDelay(seconds: wait) {

                let vc = StoryboardScene.SideMenu.discoverPlayerListNewViewController.instantiate()
                ez.topMostVC?.pushVC(vc)
            }
        } else if type == DeeplinkType.academyPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            ez.runThisAfterDelay(seconds: wait) {

           // self.moveToAcademy()
            }
        }else if type == DeeplinkType.elitePage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            //self.moveToElite()
            
        }else if type == DeeplinkType.promotionPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
            self.moveToPromotions()
            
        }else if type == DeeplinkType.topRankingPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

           // self.moveToTopRanking()
            
        }else if type == DeeplinkType.feedPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.moveToFeedPage()
            
        }else if type == DeeplinkType.messagePage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.moveToMessagePage()
            
        }else if type == DeeplinkType.playerProfileInfoPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.moveToProfileInfoPage()
            
        }else if type == DeeplinkType.chatGameGroup.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.initiateGrpChat(productId, name: nil, img: nil, nil, chatType: .gameGroup)
            
        }else if type == DeeplinkType.chatCustomGroup.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.initiateGrpChat(productId, name: nil, img: nil, nil, chatType: .customGroup)
            
        }else if type == DeeplinkType.challenges.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            ez.runThisAfterDelay(seconds: wait) {
                DispatchQueue.main.async {
                    UserDefaults.standard.setValue(true, forKey: "pushtoChallenge")
                    UserDefaults.standard.synchronize()
                    
                    (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 3
                }
            }
            
         //   self.openChallenges(challengeId: challengeId)
            
        }else if type == DeeplinkType.submissions.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openSubmissions(challengeId: challengeId)
            
        }else if type == DeeplinkType.votes.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openVotes(challengeId: challengeId)
            
        }else if type == DeeplinkType.votesCategory.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openVotesCategory(categoryId: categoryId, challengeId: challengeId)
            
        }else if type == DeeplinkType.challengeCategory.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openChallengeCategory(categoryId: categoryId, challengeId: challengeId)
            
        }else if type == DeeplinkType.challengeWinners.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openChallengeWinners(challengeId: challengeId)
            
        }else if type == DeeplinkType.challengeQualified.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openChallengeQualified()
            
        }else if type == DeeplinkType.grintaDorLandingPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openGrintaDorLandingPage(challengeId: challengeId)
            
        }else if type == DeeplinkType.grintaDorWinners.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openGrintaDorWinnersPage(challengeId: challengeId)
            
        }else if type == DeeplinkType.grintaDorChallenge.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openChallengeCategory(categoryId: categoryId, challengeId: challengeId)
            
        }else if type == DeeplinkType.grintaDorVotingChallenge.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openVotesCategory(categoryId: categoryId, challengeId: challengeId)
            
        }else if type == DeeplinkType.fdlLandingPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

          //  self.openFDLLandingPage(challengeId: challengeId)
            
        }else if type == DeeplinkType.fdlTryoutsPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openFDLTryoutPage()
            
        }else if type == DeeplinkType.fdlClubsPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openFDLClubsPage()
            
        }else if type == DeeplinkType.fdlAacademiesPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openFDLAcademiesPage()
            
        }else if type == DeeplinkType.marketPlaceLandingPage.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.moveToMarketPlace()
            
        }else if type == DeeplinkType.campsListing.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.moveToCampListing()
            
        }else if type == DeeplinkType.summerCampDetail.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.moveToCampDetailPage(campId: productId)
            
        }else if type == DeeplinkType.promotions.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.moveToPromotions()
            
        }else if type == DeeplinkType.TDC_challenge_list.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openChallenges(challengeId: challengeId)
            
        }else if type == DeeplinkType.TDC_votes_list.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openVotes(challengeId: challengeId)
            
        }
        else if type == DeeplinkType.GRINTAFY_PLUS_PACKAGES.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            openGrintafyPlusPackages()
        }else if type == DeeplinkType.CHANGE_CARD_POPUP.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            moveToChangeCardPopup()

        }else if type == DeeplinkType.PROFILE_MISSING_INFORMATION.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            self.moveToProfileNotSetPage()

        }else if type == DeeplinkType.WHO_VIEWED_PROFILE.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            self.moveToWhoVisit()
            
        }else if type == DeeplinkType.CLUB_CHAT.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            initiateChat(productId, "", "")
            
        }else if type == DeeplinkType.ORGANIZER_SPIDER_CHART.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            moveToProfileOrganizerSpiderChart()
            
        }else if type == DeeplinkType.CHALLENGES_NEW_PAGE.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            moveToNewChallengePage(type: productId)
            
        }else if type == DeeplinkType.BRANCH_CLUB_PROFILE.rawValue{
            UserSingleton.shared.isCameFromNotification = true

            self.openClubProfile(clubId: productId)
            
        } else if type == DeeplinkType.CLUB_CHALLENGE_DETAIL.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            self.openChallengeDetail(challengeId: productId)
            
        }else if type == DeeplinkType.CLUB_CHALLENGE_DETAIL_MAIN.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            self.openChallengeSubDetail(challengeId: productId)
            
        }else if type == DeeplinkType.SHARE_BATTLE_FEED.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            self.openChallengeBattleDetail(feedId: productId)
            
        } else if type == DeeplinkType.SHARE_SURVEY_FEED.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            self.openPostDetailVC(productId: productId,feed:false)
            
        } else if type == DeeplinkType.BRANCH_BUY_COINS.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            self.walletCoin()
        }else if type == DeeplinkType.FEED_BATTLE_PAGE.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            ez.runThisAfterDelay(seconds: wait) {
                DispatchQueue.main.async {
//                    UserDefaults.standard.setValue(true, forKey: "battleDeepLinkSwitch")
//                    UserDefaults.standard.synchronize()
                    (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 0
                    NotificationCenter.default.post(name: .battleNotification, object: nil)
              }
            }
        }else if type == DeeplinkType.BRANCH_FEED_PAGE.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            ez.runThisAfterDelay(seconds: wait) {
                DispatchQueue.main.async {
                    (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 0
              }
            }
        }else if type == DeeplinkType.BRANCH_GRINTA_RUSH.rawValue{
            UserSingleton.shared.isCameFromNotification = true
            ez.runThisAfterDelay(seconds: wait) {
                DispatchQueue.main.async {
                    UserDefaults.standard.set(true, forKey: "comeFromRush")
                    UserDefaults.standard.synchronize()
                  //  (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 1
                    let vc = StoryboardScene.Play.newPlayViewController.instantiate()
                    ez.topMostVC?.pushVC(vc)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        NotificationCenter.default.post(name: .rushNotification, object: nil)
                    }
                }
            }
        }else if type == DeeplinkType.BRANCH_LEAGUES.rawValue{
            print("productId",productId)
            ez.runThisAfterDelay(seconds: 1) { [self] in
                (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 2
                NotificationCenter.default.post(name: .openLeagueNotification, object: nil, userInfo: ["productId": productId])
                
            }
        }else if type == DeeplinkType.Quiz_Data.rawValue{
            ez.runThisAfterDelay(seconds: 0) { [self] in
                openQuizUI(quizId: productId)
            }

        }
       /* else if type == DeeplinkType.BRANCH_SPL.rawValue{
            ez.runThisAfterDelay(seconds: 1) { [self] in
                openSpl()
            }
        }*/
    }
    
    func openQuizUI(quizId:String?){
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.isComingFromVC = IsComingFrom.clubVideoFeed
     //   vc.arrDataSource = dataSource
     //   vc.selectedIndex = indexPath.row
        vc.comeFrom = .comeFromQuizDeepLink
        vc.pageNo = 1
        vc.quizId = quizId
        vc.comeFromQuiz = true
      //  vc.userId = self.comeFrom == .profileSection ? self.userId : self.clubId
       // vc.profileScreen = self.profileScreen
        ez.topMostVC?.pushVC(vc)
        ez.runThisAfterDelay(seconds: 1) {
//            vc.itemsPageVC?.controllers.forEach({ vc in
//              //  (vc as? FeedViewController)?.delegate = self
//            })
            
        }
    }
    
    ///MARK:- TO Start Chat with other user
    func initiateChat(_ userId : String ,_  name : String ,_ profilePicURL : String? , _ delegate : DelegateMsgRead? = nil , _ indexPath :  IndexPath? = nil) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.delegate = delegate
        vc.indexPath = indexPath
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        ez.topMostVC?.pushVC(vc)
    }
    
    func openGrintafyPlusPackages(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        if (UserSingleton.shared.isGrintafyPlus){
            let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubsibedViewController.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.presentVC(vc)
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
    }
    
    func moveToWhoVisit(){
        
        let vc = StoryboardScene.PremiumAccount.profileVisitListViewController.instantiate()
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func moveToNewChallengePage(type:String){
        
        let vc = StoryboardScene.Challenge.challengesV2ViewController.instantiate()
        vc.type = type
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func moveToPromotions(){
        
        let vc = StoryboardScene.New.promotionsNewViewController.instantiate()
        vc.isFromDeepLink = true
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func moveToCampDetailPage(campId:String){
        let vc = StoryboardScene.ClubV2.clubCampDetailVc.instantiate()
        vc.campId = campId
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func moveToMarketPlace(){
        
        EventsManager.logEvent(withNameString: "discover_marketplace", infoDictionary: nil)
        
        let vc = StoryboardScene.MarketPlace.marketPlaceLandingViewController.instantiate()
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func moveToCampListing(){
        
        let vc = StoryboardScene.MarketPlace.marketPlaceSummerCampViewController.instantiate()
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    //********* SAFF challenge deep link handling *********
    
    func openFDLAcademiesPage(){
        
        let vc = StoryboardScene.DiscoverGamesFields.fdlListMainViewController.instantiate()
        vc.isOpenFDLAcademies = true

        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func openFDLClubsPage(){
        
        let vc = StoryboardScene.Challenge.fdlClubsViewController.instantiate()

        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func openFDLTryoutPage(){
        
        let vc = StoryboardScene.DiscoverGamesFields.fdlListMainViewController.instantiate()
        vc.isOpenFDLTryout = true

        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func openFDLLandingPage(challengeId:String?){
        
        let vc = StoryboardScene.Challenge.fdlLandingViewController.instantiate()
        vc.challenge = Challenge(_id: ^challengeId)
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func openGrintaDorLandingPage(challengeId:String?){
        
        let vc = StoryboardScene.Challenge.grintafyChallengeLandingViewController.instantiate()
        vc.challenge = Challenge(_id: ^challengeId)
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func openGrintaDorWinnersPage(challengeId:String?){
        let vc = StoryboardScene.Challenge.challengeWinnersViewController.instantiate()
        vc.challengeId = challengeId
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func openChallenges(challengeId:String?){
        
        let vc = StoryboardScene.Challenge.challengeListViewController.instantiate()
        vc.challenge = Challenge(_id: ^challengeId)
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
    
    func openChallengeWinners(challengeId:String?){
        
        let vc = StoryboardScene.Challenge.challengeWinnersViewController.instantiate()
        vc.challengeId = challengeId
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
    
    func openChallengeQualified(){
        
        let vc = StoryboardScene.Challenge.challengeQualifiedViewController.instantiate()
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
    
    func openSubmissions(challengeId:String?){
        
        let vc = StoryboardScene.Challenge.challengesMainFeedViewController.instantiate()
        vc.challenge = Challenge(_id: ^challengeId)
        vc.isComingFromVC = IsComingFrom.challengeMainFeed
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func openVotes(challengeId:String?){
       
        let vc = StoryboardScene.Challenge.votesChallengeListViewController.instantiate()
        vc.challenge = Challenge(_id: ^challengeId)
        vc.isFromVotingList = true
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func openClubProfile(clubId:String){
        
        let vc = StoryboardScene.ClubV2.clubProfileVc.instantiate()
        vc.clubId = clubId
        vc.comeFrom = .clubHome
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func openChallengeDetail(challengeId:String){
        
        let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.challengeId = challengeId
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func openChallengeSubDetail(challengeId:String){
        let vc = StoryboardScene.ClubV2.clubChallengeSubDetailVc.instantiate()
        vc.challengeId = challengeId
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func openChallengeBattleDetail(feedId:String){
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
        vc.isFromDeepLink = true
        vc.feedID = feedId
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func walletCoin(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
//        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.pushVC(vc)
    }
    
    func openSpl(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = PredictionMatchVC()
        vc.modalPresentationStyle = .overFullScreen
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
//        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.pushVC(vc)
    }
    
    func openVotesCategory(categoryId:String?,challengeId:String?){
        
        func handleData(challengeFeed:ChallengeFeed?){
            
            
            if let challenge = challengeFeed?.challenge,let weekChallenge = challengeFeed?.challenge?.category,let category = challengeFeed?.challenge?.category?.categoryId{
                
                let isChallengeEnded = weekChallenge.timeLeft <= 0
                
                if (^category.feedForVote == 0 && isChallengeEnded == false){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "No videos added to vote".localized, type: .info)
                    return
                }else if (^category.feedForVote == 0 && isChallengeEnded){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Voting is Ended".localized, type: .info)
                    return
                }
                
                if (^category.isVoted || isChallengeEnded){
                    
                    let vc = StoryboardScene.Challenge.challengeResultViewController.instantiate()
                    vc.challenge = challenge
                    vc.category = category
                    vc.isFromChallengeResult = true
                    vc.isResultDeclared = isChallengeEnded
                    vc.isFromChallengeResult = true
                    vc.data = challengeFeed
                    
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    navigationController.viewControllers = [vc]
                    navigationController.modalPresentationStyle = .fullScreen
                    ez.topMostVC?.presentVC(navigationController)
                    
                    
                }else{
                    
                    let vc = StoryboardScene.Challenge.challengeVotingViewController.instantiate()
                    
                    vc.challenge = challenge
                    vc.category = category
                    vc.presentFrom = ez.topMostVC
                    
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    navigationController.viewControllers = [vc]
                    navigationController.modalPresentationStyle = .fullScreen
                    ez.topMostVC?.presentVC(navigationController)
                    
                }
                
            }
            
            
        }
        
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getFeedForVote(challengeId: challengeId, categoryId: categoryId, pageNo: 1,forVote: true), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ChallengeFeed else {
                    return
                }
                
                handleData(challengeFeed: responses)
                
                
                
            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
        
    }
    
    func openChallengeCategory(categoryId:String?,challengeId:String?){
        
        let vc = StoryboardScene.Challenge.selectedChallengeFeedViewController.instantiate()
        
        vc.challenge = Challenge(_id: ^challengeId)
        vc.weekChallengeCategory = FeedCategories(_id: ^categoryId)
        vc.isComingFromVC = IsComingFrom.challengeMainFeed
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    //**************************
    
    ///MARK:- TO Start Grop Chat with Player in A game
    func initiateGrpChat(_ groupId : String? , name : String? , img : String? , _ model : GameDetailData? , _ isFromDetails : Bool? = false, chatType: ChatType) {
        
        self.getGroupDetails(groupId: groupId, chatType: chatType)
        
    }
    
    func getGroupDetails(groupId:String?,chatType: ChatType) {
        guard let groupId = groupId else { return }
        
        APIManager.shared.request(with: HomeEndPoint.getGroupDetails(groupId: groupId), completion: {[weak self] (response) in
            
            self?.handleGroupDetailsApi(response: response,groupId: groupId,chatType: chatType)
            
        }, loader: true)
    }
    
    func handleGroupDetailsApi(response: Response,groupId:String?,chatType: ChatType) {
        switch response {
            
        case .success(let responseValue):
            guard let groupDetails = responseValue as? ChatGroupDetails else { return }
            
            let isMemeberOfThisGroup = ^groupDetails.members?.contains(where: {$0._id == ^UserSingleton.shared.loggedInUser?.data?._id}) || ^groupDetails.creator?._id == ^UserSingleton.shared.loggedInUser?.data?._id
            
            if (^isMemeberOfThisGroup){
                
                DispatchQueue.main.async {
                    
                    guard let vc = R.storyboard.chat.chatViewController() else {return}
                    
                    vc.chatType = chatType
                    vc.isGameDetailOpen = false
                    vc.recieverData = (id : groupId , name : nil, profilePicURL : nil)
                    
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    navigationController.viewControllers = [vc]
                    navigationController.modalPresentationStyle = .fullScreen
                    ez.topMostVC?.presentVC(navigationController)
                    
                }
                
            }else{
                
                APIManager.shared.request(with: HomeEndPoint.addGroupMember(groupId: ^groupId, members: nil,deepLink: true), completion: {[weak self] (response) in
                    
                    DispatchQueue.main.async {
                        
                        guard let vc = R.storyboard.chat.chatViewController() else {return}
                        
                        vc.chatType = chatType
                        vc.isGameDetailOpen = false
                        vc.recieverData = (id : groupId , name : nil, profilePicURL : nil)
                        
                        let navigationController = UINavigationController.init()
                        navigationController.isNavigationBarHidden = true
                        navigationController.viewControllers = [vc]
                        navigationController.modalPresentationStyle = .fullScreen
                        ez.topMostVC?.presentVC(navigationController)
                        
                    }
                    
                }, loader: true)
                
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You are not the member of this group".localized, type: .info)
                
            }
            
        case.failure(let str, let _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
        }
    }
    
    
    func moveToFeedPage(){
        DispatchQueue.main.async {
            (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 0
        }
    
    }
    
    func moveToMessagePage(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        DispatchQueue.main.async {
            (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 3
        }
    }
    
    func moveToProfileInfoPage(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.isMyprofile = true
        vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
        vc.isFromTryout = true
        vc.isOpenInfo = true
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToProfileOrganizerSpiderChart(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.isMyprofile = true
        vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
        vc.isFromTryout = true
        vc.isScrollToOrganizerSpiderChart = true
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToProfileNotSetPage(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.isMyprofile = true
        vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
        vc.isFromTryout = true
        vc.isOpenMissingSkillsPopup = true
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToChangeCardPopup(){
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.isMyprofile = true
        vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
        vc.isFromTryout = UserSingleton.isClubAccount
        vc.isOpenChangeCardPopup = true
        ez.topMostVC?.pushVC(vc)
    }
    
    
    func openCreatePost(){
        
        DispatchQueue.main.async {
            
            let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
           
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            navigationController.viewControllers = [vc]
            navigationController.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(navigationController)
            
        }
        
    }
    
    func moveToTopRanking(){
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        let vc = StoryboardScene.SideMenu.eliteViewController.instantiate()
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func moveToElite() {
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        if let vc = R.storyboard.sideMenu.topRatingsViewController() {
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            navigationController.viewControllers = [vc]
            ez.topMostVC?.presentVC(navigationController)
        }
        
    }
    
    func moveToPromotion(){
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        let vc  = StoryboardScene.SideMenu.promotionsViewController.instantiate()
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        ez.topMostVC?.presentVC(navigationController)
    }
 
    func moveToGames() {
        
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.isWorkoutEnabled = false
       
        vc.selectedIndex = 0
         
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func moveToTryout() {
        
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
        
        vc.selectedIndex = 1
         
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func moveToPlayers() {
        
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        if ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else{
            vc.selectedIndex = 2
        }
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }

    func moveToAcademy() {
        
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.selectedIndex = 5
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    func moveToFields() {
        
        if (UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
         if ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
        /*    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        
        
        // Make sure that URL scheme is identical to the registered one
        if url.scheme?.localizedCaseInsensitiveCompare(Config.urlScheme) == .orderedSame {
            // Send notification to handle result in the view controller.
            NotificationCenter.default.post(name: Notification.Name(rawValue: Config.asyncPaymentCompletedNotificationKey), object: nil)
            return true
        }
        
        let branchHandled = Branch.instance.application(app, open: url, options: options)
        if !branchHandled {
            return ApplicationDelegate.shared.application(app, open: url, options: options)
        }
        
        ApplicationDelegate.shared.application(
                   app,
                   open: url,
                   sourceApplication: options[UIApplication.OpenURLOptionsKey.sourceApplication] as? String,
                   annotation: options[UIApplication.OpenURLOptionsKey.annotation]
               )
        
        return true
    }*/
    
    func application(
        _ app: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey : Any] = [:]
    ) -> Bool {

        // 1️⃣ Custom scheme handling (your payment)
        if url.scheme?.localizedCaseInsensitiveCompare(Config.urlScheme) == .orderedSame {
            NotificationCenter.default.post(
                name: Notification.Name(rawValue: Config.asyncPaymentCompletedNotificationKey),
                object: nil
            )
            return true
        }

        // 2️⃣ Branch MUST handle first
        if Branch.getInstance().application(app, open: url, options: options) {
            return true
        }

        // 3️⃣ Facebook fallback
        return ApplicationDelegate.shared.application(app, open: url, options: options)
    }
    
    func applicationWillResignActive(_ application: UIApplication) {
        Adjust.trackSubsessionEnd()
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the game.
    }
    
    
    func applicationDidEnterBackground(_ application: UIApplication) {
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
//        Messaging.messaging().shouldEstablishDirectChannel = false
        
//        if Messaging.messaging().isDirectChannelEstablished {
//            // Direct channel is already established
//            // Add your logic here
//        } else {
//            // Direct channel is not established
//            // Add your logic here
//        }
        print("Disconnected from FCM.")
        SocketIOManager.sharedInstance.updateIsOnlineLastSeenStatus(LastSeenStatus(isOnline: false).toJSON())
    }
    
    func applicationWillEnterForeground(_ application: UIApplication) {
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
        
        DispatchQueue.main.asyncAfter(wallDeadline: .now() + 1.0) {
            SocketIOManager.sharedInstance.updateIsOnlineLastSeenStatus(LastSeenStatus(isOnline: true).toJSON())
            
        }
        
        //        NotificationCenter.default.post(name: .postFeedCreated , object: nil , userInfo: nil)
        NotificationCenter.default.post(name: .checkUnreadNotificationCount , object: nil , userInfo: nil)
    }
    
    func applicationDidBecomeActive(_ application: UIApplication) {
        Adjust.trackSubsessionStart()
        if(^UserSingleton.shared.loggedInUser?.data?.accessToken != "") {
            SocketIOManager.sharedInstance.createIfNotCreatedAndConnectSocket()
        }
        SocketIOManager.sharedInstance.updateIsOnlineLastSeenStatus(LastSeenStatus(isOnline: true).toJSON())
        AppEvents.activateApp()
        
//        AppEventsLogger.activate(application)
//        AppsFlyerTracker.shared().trackAppLaunch()
        AppsFlyerLib.shared().start()
    }
    
    //    func apiHomeSlideScreenData () {
    //
    //        APIManager.shared.request(with:  HomeEndPoint.homeSlideScreen(lat: LocationManager.shared.latitude , lng : LocationManager.shared.longitude) , completion: {
    //            [weak self] (response) in
    //
    //            switch response {
    //            case .success(let responseValue):
    //                guard let sideMenuData = responseValue  as? SideMenuModel else {return}
    //
    //                guard let menuModel: MenuUserData = sideMenuData.data else {return}
    //                self?.leftMenuModel = menuModel
    //                UserSingleton.shared.isGliveEnabled = menuModel.isGliveEnbled
    //                self?.setSideMenuData(model : sideMenuData.data)
    //                UserSingleton.shared.unreadChatCount = menuModel.unreadChats
    //                NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: menuModel.unreadChats)
    //
    //            case.failure(let str, let msg):
    //                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
    //            }
    //            }, loader: false)
    //    }
    
    func applicationWillTerminate(_ application: UIApplication) {
        SocketIOManager.sharedInstance.disconnectSocketOnLogout()
    }
    
    // Respond to URI scheme links
    func application(_ application: UIApplication, open url: URL, sourceApplication: String?, annotation: Any) -> Bool {
        // pass the url to the handle deep link call
        let branchHandled = Branch.instance.application(application,open: url,sourceApplication: sourceApplication, annotation: annotation)
        if (!branchHandled) {
            // If not handled by Branch, do other deep link routing for the Facebook SDK, Pinterest SDK, etc
        }
        
        // do other deep link routing for the Facebook SDK, Pinterest SDK, etc
        return true
    }
    
    // Respond to Universal Links
    func application(_ application: UIApplication,
                     continue userActivity: NSUserActivity,
                     restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void) -> Bool {
        // handler for Universal Links
        Branch.instance.continue(userActivity)
        return true
    }
    
    //MARK: - Check User Login
    
    func checkUserLogin (isLogin : Bool) {
        
        guard let window = self.window else { return}
        if(isLogin) {
            
            self.apiAdsInFeeds(type: 4.0, fieldId: nil)
            let vc = StoryboardScene.Home.customNavigationController.instantiate()
            
            if let vc1 = vc.topViewController as? LMRootViewController {
                vc1.istwitterAnimationEnable = true
            }
            
            self.setWindowAnimation(window : window , rootViewController : vc , statusBarColor : UIColor.black)//.black
            
        } else {
            
            if UserDefaults.standard.object(forKey: "firsttimeEntering") != nil {
                if UserDefaults.standard.object(forKey: "firsttimeEntering") as! Bool == true {
                    let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
                    let navigationController = UINavigationController(rootViewController: vc)
                    navigationController.navigationBar.isTranslucent = false
                    navigationController.navigationBar.isHidden = true
                    self.setWindowAnimation(window : window , rootViewController : navigationController , statusBarColor : UIColor.black)
                }else{
                    let  vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
                    let navigationController = UINavigationController(rootViewController: vc)
                    navigationController.navigationBar.isTranslucent = false
                    navigationController.navigationBar.isHidden = true
                    self.setWindowAnimation(window : window , rootViewController : navigationController , statusBarColor : UIColor.black)
                }
            }else{
                let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
                let navigationController = UINavigationController(rootViewController: vc)
                navigationController.navigationBar.isTranslucent = false
                navigationController.navigationBar.isHidden = true
                self.setWindowAnimation(window : window , rootViewController : navigationController , statusBarColor : UIColor.black)
            }
        }
    }
    
    func logout () {
        
        guard let window = self.window else { return}
        
        UserSingleton.shared.unreadNotificationCount = 0
        if let vc = ez.topMostVC?.navigationController?.viewControllers[0] as? LMRootViewController {
            
            NotificationCenter.default.removeObserver(vc)
            NotificationCenter.default.removeObserver(vc.leftVc as Any)
            NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC as Any)
            
            for index in  0...4 {
                NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC?.viewControllers?[index] as Any)
            }
            
            if  let bookVc = vc.leftVc?.homeTabVC?.viewControllers?[1] as? BookingViewController {
                NotificationCenter.default.removeObserver(bookVc.segmentedViewController)
            }
            
            if  let MyGameVc = vc.leftVc?.homeTabVC?.viewControllers?[3] as? BookingViewController {
                NotificationCenter.default.removeObserver(MyGameVc.segmentedViewController)
            }
            
            NotificationCenter.default.removeObserver(vc.leftVc?.settingVC as Any)
            NotificationCenter.default.removeObserver(vc.leftVc?.profileVC as Any)
            NotificationCenter.default.removeObserver(vc.leftVc?.promotionVC as Any)
            NotificationCenter.default.removeObserver(vc.leftVc?.LikedFiledVC as Any)
            vc.leftVc?.homeTabVC?.setViewControllers([], animated:false)
            vc.leftVc = nil
            vc.leftVc?.homeTabVC = nil
            vc.leftVc?.settingVC = nil
            vc.leftVc?.profileVC = nil
            vc.leftVc?.promotionVC = nil
            vc.leftVc?.LikedFiledVC = nil
            vc.contentViewController = nil
        }
        let landingVC = StoryboardScene.Registration.registerLandingPageViewController.instantiate()

        let navVC = UINavigationController()
        navVC.setNavigationBarHidden(true, animated: false)
        navVC.viewControllers = [landingVC]
        UserSingleton.shared.isConfirmDetails = false
        self.setWindowAnimation(window : window , rootViewController : navVC , statusBarColor : UIColor.clear)
    }
    
    
//    func logout () {
//
//        guard let window = self.window else { return}
//
//        UserSingleton.shared.unreadNotificationCount = 0
//        if let vc = ez.topMostVC?.navigationController?.viewControllers[0] as? LMRootViewController {
//
//            NotificationCenter.default.removeObserver(vc)
//            NotificationCenter.default.removeObserver(vc.leftVc as Any)
//            NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC as Any)
//
//            for index in  0...4 {
//                NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC?.viewControllers?[index] as Any)
//            }
//
//            if  let bookVc = vc.leftVc?.homeTabVC?.viewControllers?[1] as? BookingViewController {
//                NotificationCenter.default.removeObserver(bookVc.segmentedViewController)
//            }
//
//            if  let MyGameVc = vc.leftVc?.homeTabVC?.viewControllers?[3] as? BookingViewController {
//                NotificationCenter.default.removeObserver(MyGameVc.segmentedViewController)
//            }
//
//            NotificationCenter.default.removeObserver(vc.leftVc?.settingVC as Any)
//            NotificationCenter.default.removeObserver(vc.leftVc?.profileVC as Any)
//            NotificationCenter.default.removeObserver(vc.leftVc?.promotionVC as Any)
//            NotificationCenter.default.removeObserver(vc.leftVc?.LikedFiledVC as Any)
//            vc.leftVc?.homeTabVC?.setViewControllers([], animated:false)
//            vc.leftVc = nil
//            vc.leftVc?.homeTabVC = nil
//            vc.leftVc?.settingVC = nil
//            vc.leftVc?.profileVC = nil
//            vc.leftVc?.promotionVC = nil
//            vc.leftVc?.LikedFiledVC = nil
//            vc.contentViewController = nil
//        }
//        let landingVC = StoryboardScene.LoginAndSignup.LandingScreenViewController.instantiate()
//
//        let navVC = UINavigationController()
//        navVC.setNavigationBarHidden(true, animated: false)
//        let vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
//        navVC.viewControllers = [landingVC,vc]
//        UserSingleton.shared.isConfirmDetails = false
//        self.setWindowAnimation(window : window , rootViewController : navVC , statusBarColor : UIColor.clear)
//    }
    
    
    func setWindowAnimation(window : UIWindow , rootViewController : UIViewController , statusBarColor : UIColor) {
        
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = statusBarColor
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = statusBarColor
                keyWindow?.addSubview(statusBarView)
                
            }
            
        } else {
            // ADD THE STATUS BAR AND SET A CUSTOM COLOR
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            if statusBar.responds(to:#selector(setter: UIView.backgroundColor)) {
                statusBar.backgroundColor = statusBarColor
            }
            UIApplication.shared.statusBarStyle = .lightContent
        }
        
        //        UIApplication.shared.statusBarStyle = .lightContent
        //
        //        let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
        //        statusBar.backgroundColor = statusBarColor
        
        UIView.transition(with: window, duration: 0.1, options: .transitionCrossDissolve, animations: {
            window.rootViewController = rootViewController
        }, completion: { completed in
            // maybe do something here
        })
    }
    
    
    //MARK: - Notification Handling
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data){
        Messaging.messaging().apnsToken = deviceToken
    }
    
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        print("Did Fail to Register for Remote Notifications")
        print("\(error), \(error.localizedDescription)")
    }
    
    func handleCoinsAnimation(isAnimation:Bool=false) {
        if isAnimation {
            audioPlayer?.play()
        } else {
            audioPlayer?.stop()
        }
    }
    
    func handleAudioFile() {
        
        guard let path = Bundle.main.path(forResource: "STICKERSNOTIFICATIONSOUND", ofType:"wav") else {
            return }
        let url = URL(fileURLWithPath: path)
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.delegate = self
            
        } catch let error {
            print(error.localizedDescription)
        }
        
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any],
                     fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        // If you are receiving a notification message while your app is in the background,
        // this callback will not be fired till the user taps on the notification launching the application.
        // TODO: Handle data of notification
        
        Branch.instance.handlePushNotification(userInfo)
        // Print message ID.
//        print("Message ID: \(userInfo["gcm.message_id"]!)")
        
        // Print full message.
        print("%@", userInfo)
       
        //silent push in muted group case
        if let type = userInfo["type"]  as? String, let aps = userInfo["aps"] as? [AnyHashable: Any] {
            
            let contentAvailable = "\(aps["content-available"] as? CVarArg ?? "")"
            if contentAvailable == "1" {
                NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.getLatestChatCount.get()), object: nil)
                if (type == "GROUPMSG") {
                    NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.gameGroup])
                    
                } else if (type == "NEW_GROUP_MSG") {
                    NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.customGroup])
                    
                } else if type == "COINS_UPDATE" {
                    let coins = "\(userInfo["coins"] as? CVarArg ?? "")".toInt() ?? 0
                    print(coins)
                    
                    if let user = UserSingleton.shared.loggedInUser {
                        let savedCoins = "\(user.data?.coins as? CVarArg ?? "0")".toInt() ?? 0
                        let updatedCoins = savedCoins + coins
                        user.data?.coins = updatedCoins as AnyObject
                        UserSingleton.shared.loggedInUser = user
                        NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.updateCoins.get()), object: nil)
                        handleCoinsAnimation(isAnimation: true)
                    }
                }
            }
        }
        
        completionHandler(.noData)
    }
    
    // FCM Token Refresh
    @objc func tokenRefreshNotification(_ notification: Notification) {
        
        //todo firebase app check
//        InstanceID.instanceID().instanceID {[weak self] (result, error) in
//            if let error = error {
//                print("Error fetching remote instance ID: \(error)")
//            } else if let refreshedToken = result?.token {
//                print("Remote instance ID token: \(refreshedToken)")
//
//                if (refreshedToken != "") {
//                    self?.apiUpdateDeviceToken(deviceToken: refreshedToken)
//                }
//
//            }
//        }
    }
}

// MARK: - AudioPlayer Delegate
extension AppDelegate:AVAudioPlayerDelegate {
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        handleCoinsAnimation()
    }
    
}

@available(iOS 10, *)
extension AppDelegate : UNUserNotificationCenterDelegate {
    
    // Receive displayed notifications for iOS 10 devices.
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        UserDefaults.standard.setValue(true, forKey: "StopVideoplayy")
        UserDefaults.standard.synchronize()
        let userInfo = notification.request.content.userInfo
        // Print message ID.
        print("Message ID: \(userInfo["gcm.message_id"]!)")
        
        // Print full message.
        print("%@", userInfo)
//        NotificationCenter.default.post(name: .checkUnreadNotificationCount , object: nil , userInfo: nil)
        NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.getLatestChatCount.get()), object: nil)
        if let type = userInfo["type"]  as? String {
            
            if (type == "GROUPMSG" ||  type == "MESSAGE" || type == "NEW_GROUP_MSG" || type == "NEW_GROUP") {
                
//                NotificationCenter.default.post(name: NSNotification.Name(rawValue:NotificationNames.getLatestChatCount.get()), object: nil)
                
                if let topVC = ez.topMostVC as? ChatViewController {
                    let chatID =  userInfo["requestId"] as? String
                    if(^topVC.recieverData?.id == chatID){
                        return
                    } else {
                        if (type == "GROUPMSG") {
                            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.gameGroup])
                            
                        } else if (type == "NEW_GROUP_MSG" || type == "NEW_GROUP") {
                            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.customGroup])
                            
                        }
                        completionHandler([.alert, .badge, .sound])
                    }
                } else {
                    //                    if let(topVC = ez.topMostVC as? ChatList) {
                    
                    if (type == "GROUPMSG") {
                        NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.gameGroup])
                        
                    } else if (type == "NEW_GROUP_MSG" || type == "NEW_GROUP") {
                        NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.customGroup])
                        
                    } else {
                        NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.individual])
                    }
                    completionHandler([.alert, .badge, .sound])
                    //                    }
                }
            } else if (userInfo["type"] as? String == "TEAM_FINAL")  || (userInfo["type"] as? String == "TEAM_FORMATION"){
                guard let gameId = userInfo["requestId"] as? String else {return}
               // if let topVC = ez.topMostVC as? GameDetailViewController {
                //    if let topVC = ez.topMostVC as? GameDetailPlayerViewController {
                        if let topVC = ez.topMostVC as? GameDetailPlayerNewVC {
                    if ^topVC.gameDetailModel?.data?._id == gameId {
                        topVC.shouldRefreshTeam = true
                        if userInfo["type"] as? String == "TEAM_FORMATION"{
                            topVC.shouldShowTeamFormation = true
                        }
                        topVC.gameId = gameId
                        topVC.refreshGameDetails()
                    }
                }
                completionHandler([.alert,.sound,.badge])
                
            }
            
            else if (userInfo["type"] as? String == "ORG_RATE") {
                
                completionHandler([.alert,.sound,.badge])
                
            }else if (userInfo["type"] as? String == "JOIN_INVITE") || (userInfo["type"] as? String == "PAY_STC_TO_JOIN"){
                NotificationCenter.default.post(name: .notifyScreenUpdateNotification, object: nil)
            }else if (userInfo["type"] as? String == "NEARBY_INVITE"){
                let vc = StoryboardScene.Notifications.notificationsViewController.instantiate()
                vc.isNeedBackButton = true
                vc.clouserNotificationDotDisable = {
                 //  self.notificationRedDotImgView.isHidden = true
                }
                
                let navigationController = UINavigationController.init()
                navigationController.isNavigationBarHidden = true
                navigationController.viewControllers = [vc]
                navigationController.modalPresentationStyle = .fullScreen
                ez.topMostVC?.presentVC(navigationController)
            } else {
                NotificationCenter.default.post(name: NSNotification.Name(rawValue:"NotificationDotApi"), object: nil)
                completionHandler([.alert,.sound,.badge])
            }
        }else {
            completionHandler([.alert,.sound,.badge])
        }
    }
    
    @available(iOS 10, *)
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        UserDefaults.standard.setValue(true, forKey: "StopVideoplayy")
        UserDefaults.standard.synchronize()
        UserSingleton.shared.isCameFromNotification = true
        print("Userinfo \(response.notification.request.content.userInfo)")
        notificationActions(userInfo: response.notification.request.content.userInfo as! [String : Any])
        
        completionHandler()
    }
    
    //MARK::- HANDLE NOTIFICATIONS
    
    func notificationActions(userInfo: [String : Any]) {
        
        if UIApplication.shared.applicationState == .active || UIApplication.shared.applicationState == .background {
            NotificationCenter.default.post(name: .handleActivePushNotification , object: nil , userInfo: userInfo)
            
        }else if UIApplication.shared.applicationState == .inactive{
            NotificationCenter.default.post(name: .handleInActivePushNotification , object: nil , userInfo: userInfo)
        }
        NotificationCenter.default.post(name: .checkUnreadNotificationCount , object: nil , userInfo: nil)
    }
    
    func getDoubleValue(str: String) -> Double? {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US")
        if let num = formatter.number(from: str) {
            return num.doubleValue
        } else {
            return nil
        }
    }
    
    func openAppUrl () {
        
        if let url = URL(string: "https://itunes.apple.com/us/app/grintafy-%D9%82%D8%B1%D9%86%D8%AA%D8%A7%D9%81%D8%A7%D9%8A/id1278333539?ls=1&mt=8") {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
   
}

extension AppDelegate : MessagingDelegate {
    
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        
        devToken = fcmToken
        
        if (fcmToken != "") {
            apiUpdateDeviceToken(deviceToken: fcmToken)
        }
        
    }
    
//    public func messaging(_ messaging: Messaging, didReceive remoteMessage: MessagingRemoteMessage) {
//    }
//
//    public func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
//        devToken = fcmToken
//
//        if (fcmToken != "") {
//            apiUpdateDeviceToken(deviceToken: fcmToken)
//        }
//    }
}

//MARK:- Rating Options
import StoreKit
import FirebaseAppCheck
import GSPlayer
extension AppDelegate {
    
    func openOrgRatingDetail(ratingId:String) {
        
        let vc = StoryboardScene.SideMenu.organiserRatingDetailViewControler.instantiate()
        vc.ratingId = ratingId
        ez.topMostVC?.pushVC(vc)
        
    }
    
    func showUserProfile(_ userId : String?) {
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = ^userId
        //        ez.topMostVC?.pushVC(vc)
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func checkPendingRating() {
        
        if Utility.shared.guestLogin() { return }
        
        if isLangaugeChangePerformed { return }
        
        APIManager.shared.request(with: HomeEndPoint.pendingGameForVote, completion: { (response) in
            switch response {
            case .success(let data):
                if let games = data as? [GameForVoters] {
                    //                    ez.runThisAfterDelay(seconds: 2, after: {
                    UserSingleton.shared.isShowVoteManOfMatch = true
                    UserSingleton.shared.popupVoteData = games
                    //                        self.openAlert(games: games)
                    //                    })
                }
            case .failure(let msg, _):
                debugPrint(^msg)
            }
        }, loader: false)
    }
    
    private func openAlert(games: [GameForVoters]) {
        
        guard let vc = R.storyboard.loginAndSignup().instantiateVC(PopUpVoteVC.self),
              games.count > 0 else { return }
        vc.games = games
        vc.modalPresentationStyle = .overCurrentContext
        ez.topMostVC?.present(vc, animated: false, completion: nil)
        vc.popViewWithGameData = { (game) in
            let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
            vc.gameId =  ^game._id
            vc.isOwner = Utility.shared.isMe(game.createdBy)
            ez.topMostVC?.pushVC(vc)
        }
    }
    
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        
        if UIApplication.shared.keyWindow?.rootViewController?.presentedViewController?.debugDescription.contains("THEOplayerSDK.FullscreenViewController") ?? false{
            return [.portrait,.landscapeRight]
        }else{
            
            return [orientation]
        }
    }
}


struct CoinData: Codable {
    let gameEnabled: Bool
    let tryoutEnabled: Bool
    let valueForGame: Int
    let valueForTryout: Int
    let inAppCoinsEnabled: Bool
}

struct GamePlayData: Codable {
    let eliteEnabled: Bool
    let citiesForElite: [String]
    let fieldsEnabled:[String]
    let campsEnabled:[String]
    let grintaRushEnabled: Bool
    let mobileRequiredForElite: Bool
    let emailRequiredForOnlineGame: Bool
    let odooReceipt: OdooReceipt
    let gPlusForGame:Bool
    let showPaymentOptions:Bool
    let citiesForHidePaymentOptions: [String]
    let showRedeemTab:Bool
    let enableSkipButton:Bool
}

struct OdooReceipt: Codable {
    let status: Bool
    let time: Int
}
