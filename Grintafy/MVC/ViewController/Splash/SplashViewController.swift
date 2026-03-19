//
//  SplashViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/4/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import CoreMedia
import Alamofire
import FirebaseCrashlytics
import EZSwiftExtensions
import AVKit
import AVFoundation

/*class SplashViewController: UIViewController, SponserListViewDelegate {
    
    @IBOutlet weak var btnSkipIntro: UIButton!
    @IBOutlet weak var loaderGif: UIImageView!
    func didDataLoaded(data: SponsorData?) {
        // func didDataLoaded() {

        guard let path = Bundle.main.path(forResource: "SPLASH SCREEN_KSA_1.6_1", ofType:"mp4") else {
            debugPrint("video.m4v not found")
            return
        }
        let player = AVPlayer(url: URL(fileURLWithPath: path))
        //        let playerController = AVPlayerViewController()
        //        playerController.player = player
        //        present(playerController, animated: true) {
        //            player.play()
        //        }
        
        // DispatchQueue.main.asyncAfter(deadline: .now() + 10) { [self] in
        //            let url11 = URL(fileURLWithPath: path)
        //            playSplashVideo(url: url11)
        // }
        // }
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            downloadVideo(url: data?.iosSplash ?? "https://grintafybucket.s3.us-west-2.amazonaws.com/splash/splash_test_3.mp4") { [unowned self] url in
                self.playSplashVideo(url: url)
            }
        }
    }


    
    
    func playSplashVideo(url:URL?){
        
        DispatchQueue.main.async {
            
            let appDelegate = UIApplication.shared.delegate as! AppDelegate

            guard let url = url else { return }
            
            self.loaderGif.stopAnimating()
            self.loaderGif.isHidden = true
            
            VideoBackground.shared.isMuted = false
            VideoBackground.shared.willLoopVideo = false
            VideoBackground.shared.delegate = self
            
            try? VideoBackground.shared.play(view: self.subViewVideo, url: url,willLoopVideo: false)

//            try? VideoBackground.shared.play(view: self.subViewVideo, videoName: "SplashScreen", videoType: "mp4",willLoopVideo: false)
            
            let interval = CMTime(seconds: Double(1), preferredTimescale: 100)

            self.checkUser()
            
            self.observer = VideoBackground.shared.playerLayer.player?.addPeriodicTimeObserver(forInterval: interval, queue: DispatchQueue.main, using: { [weak self] (progressTime) in
                
                let seconds = CMTimeGetSeconds(progressTime)
                
//                debugPrint("Video progress \(seconds)")
                
//                debugPrint(appDelegate.sponserList?.description)
                
                
                if (self?.isVideoComplete == false){//(seconds > 1 && self?.isVideoComplete == false) {
                    debugPrint("Hiding 1 seconds")
                    appDelegate.sponserList?.isHidden = !(^appDelegate.sponserList?.shouldShowList)
                    appDelegate.sponserList?.frame.y = Screen.HEIGHT - ((^appDelegate.sponserList?.isHaveChallengeLogo ? 150 : 150) +  UIApplication.shared.statusBarFrame.height + 28)
                    self?.view.layoutIfNeeded()

                }
                
                if seconds >= 4 {
                    debugPrint("called")
                }
            })

            appDelegate.sponserList?.frame = CGRect(x: 0, y: Screen.HEIGHT - (150 +  UIApplication.shared.statusBarFrame.height + 28), w: Screen.WIDTH, h: 156)
            if (appDelegate.sponserList != nil){
                self.view.addSubview(appDelegate.sponserList!)
                appDelegate.sponserList?.isHidden = false
            }
            
        }
    }

    @IBOutlet var subViewVideo: UIView!
    @IBOutlet var bgImageView: UIImageView!
    
    var observer: Any?
    
    static func presentVideoSplash(viewController: UIViewController) {
        let vc = UIStoryboard(name: "LoginAndSignup", bundle: nil).instantiateViewController(withIdentifier: "SplashViewController") as! SplashViewController
        vc.modalPresentationStyle = .overCurrentContext
        viewController.present(vc, animated: false, completion: nil)
    }
    
    static func instanceFromStoryboard() -> SplashViewController {
        let vc = UIStoryboard(name: "LoginAndSignup", bundle: nil).instantiateViewController(withIdentifier: "SplashViewController") as! SplashViewController
        return vc
    }
    
    var dispatchGroup:DispatchGroup?
    var isCheckUserApiCalled = false
    var isVideoComplete:Bool = false
    
    deinit {
        
        debugPrint("deinit called for splash view controller")
        VideoBackground.shared.playerLayer.player = nil
        VideoBackground.shared.playerLayer.removeFromSuperlayer()
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        loaderGif.image = UIImage.gifImageWithName(AppMode.isDarkMode ? "lgog_majdi" : "lgog_majdi_old")
//        loaderGif.startAnimating()
        self.btnSkipIntro.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 14)
        self.loaderGif.stopAnimating()
        self.loaderGif.isHidden = true
        
        let appDelegate = UIApplication.shared.delegate as! AppDelegate

        appDelegate.sponserList?.delegate = self
        
        guard let path = Bundle.main.path(forResource: "SPLASH SCREEN_KSA_1.6_1", ofType:"mp4") else {
            debugPrint("video.m4v not found")
            return
        }
        let player = AVPlayer(url: URL(fileURLWithPath: path))
//        let playerController = AVPlayerViewController()
//        playerController.player = player
//        present(playerController, animated: true) {
//            player.play()
//        }
        
//        let url11 = URL(fileURLWithPath: path)
//        
//        playSplashVideo(url: url11)
        
        
        
        dispatchGroup = DispatchGroup()
        
        
        dispatchGroup?.enter()
        dispatchGroup?.enter()
              
        dispatchGroup?.notify(queue: .main, execute: { [weak self] in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self?.moveToNextScreen()
            }
        })
        
        
      
        
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        bgImageView.frame = UIScreen.main.bounds
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bgImageView.frame = UIScreen.main.bounds
    }

    
    func moveToNextScreen() {
        
        debugPrint("Moved to next screen")
        
        if let model : PlayerLoginData = UserSingleton.shared.loggedInUser?.data {
            self.checkUserLogin(isLogin: model.accessToken != nil && model.profileSetUpStep == "3" && ^model.userName != "")
            
        } else {
           // self.coinsAppLaunch()
            self.normalAppLaunch()
        }
    }
    func coinsAppLaunch() {
        
        guard let appDelegate: AppDelegate = UIApplication.shared.delegate as? AppDelegate, let window = appDelegate.window else { return}

        let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
        let navigationController = UINavigationController(rootViewController: vc)
        
        navigationController.navigationBar.isTranslucent = false
        navigationController.navigationBar.isHidden = true
        navigationController.viewControllers = [vc]
        
        self.setWindowRoot(window : window , rootViewController : navigationController , statusBarColor : UIColor.black)
  
    }
    
    //Check Version
    func checkUser() {
        
        if (self.isCheckUserApiCalled){
            return
        }
        
        guard let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String else {return}
        
        self.isCheckUserApiCalled = true
        //Then just cast the object as a String, but be careful, you may want to double check for nil
        APIManager.shared.request(with:  NotificationEndPoint.versionCheck(appType: "1", version:  getDoubleValue(str: version) , deviceType: "IOS") , completion: {
            [weak self] (response) in
            
            
            self?.handleCheckUserApi(response: response)
            
            }, loader: false)
    }
    
    func handleCheckUserApi(response: Response) {
        
        switch response {
            
        case .success(let responseValue):
            
            guard let model = responseValue  as? AppVersionModel else {return}
            guard let version = model.data?.appVersion  else {return}

            UserSingleton.shared.unifonic = model.data?.unfonic
            UserSingleton.shared.saudi = model.data?.saudi
            UserSingleton.shared.saudiCountries = model.data?.saudiCountries
            UserSingleton.shared.outsideSaudi = model.data?.outsideSaudi
            
            switch version {
                
            case 1 :
                
                UtilityFunctions.showWithCancelAction(alert: Alert.alert.getLocalised(), message: "alert.normalUpdate".localized, buttonText: L102Language.isRTL ? "تحديث" : "update".localized   , buttonOk: {[weak self]  (value) in
                    
                    if value {
                        (UIApplication.shared.delegate as? AppDelegate)?.openAppUrl()
                        self?.handleCheckUserApi(response: response)
                    }else{
                        self?.dispatchGroup?.leave()
                    }
                    
                })
                
            case 2:
                
                UtilityFunctions.showWithOk(alert: Alert.alert.getLocalised(), message: "alert.forceUpdate".localized , buttonTitle: L102Language.isRTL ? "تحديث" : "update".localized  , buttonOk: { [weak self] () in
                    (UIApplication.shared.delegate as? AppDelegate)?.openAppUrl()
                    self?.handleCheckUserApi(response: response)
                })
                
            default:
                
                DispatchQueue.main.async {
                    self.dispatchGroup?.leave()
                }
                
                
                break
            }
            
        case.failure(_):
            
            self.isCheckUserApiCalled = false
            if !Alamofire.NetworkReachabilityManager()!.isReachable {
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
            }
            else {
                self.checkUser()
            }
            
            break
        }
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
    
    
    func checkUserLogin (isLogin : Bool) {
        guard let appDelegate: AppDelegate = UIApplication.shared.delegate as? AppDelegate, let window = appDelegate.window else { return}
        
        if(isLogin) {
            
//            appDelegate.apiAdsInFeeds(type: 4.0, fieldId: nil)
            
            let vc = StoryboardScene.Home.customNavigationController.instantiate()
            
            if let vc1 = vc.topViewController as? LMRootViewController {
                vc1.istwitterAnimationEnable = true
            }
            
            self.setWindowRoot(window : window , rootViewController : vc , statusBarColor : UIColor.black)//.black
            
        } else {
            
            
            let vc = StoryboardScene.Registration.registerLandingPageViewController.instantiate()
            let navigationController = UINavigationController(rootViewController: vc)
            
            navigationController.navigationBar.isTranslucent = false
            navigationController.navigationBar.isHidden = true
            
            self.setWindowRoot(window : window , rootViewController : navigationController , statusBarColor : UIColor.black)
            
        }
    }
    
    
    @IBAction func skipClicked(_ sender: UIButton) {
         self.checkUser()
        //self.moveToNextScreen()
    }
    
    /* func checkUserLogin (isLogin : Bool) {
    guard let appDelegate: AppDelegate = UIApplication.shared.delegate as? AppDelegate, let window = appDelegate.window else { return}
    
    if(isLogin) {
        
//            appDelegate.apiAdsInFeeds(type: 4.0, fieldId: nil)
        
        let vc = StoryboardScene.Home.customNavigationController.instantiate()
        
        if let vc1 = vc.topViewController as? LMRootViewController {
            vc1.istwitterAnimationEnable = true
        }
        
        self.setWindowRoot(window : window , rootViewController : vc , statusBarColor : AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1))//.black
        
    } else {
        
        
        let  vc = StoryboardScene.LoginAndSignup.LandingScreenViewController.instantiate()
        let navigationController = UINavigationController(rootViewController: vc)
        
        navigationController.navigationBar.isTranslucent = false
        navigationController.navigationBar.isHidden = true
        
        self.setWindowRoot(window : window , rootViewController : navigationController , statusBarColor : UIColor.clear)
        
    }
}*/
    
    func normalAppLaunch() {
        
        guard let appDelegate: AppDelegate = UIApplication.shared.delegate as? AppDelegate, let window = appDelegate.window else { return}

        let vc = StoryboardScene.Registration.registerLandingPageViewController.instantiate()
        let navigationController = UINavigationController(rootViewController: vc)
        
        navigationController.navigationBar.isTranslucent = false
        navigationController.navigationBar.isHidden = true
        navigationController.viewControllers = [vc]
        
        self.setWindowRoot(window : window , rootViewController : navigationController , statusBarColor : UIColor.black)
  
    }
    
    
    
//    func normalAppLaunch() {
//        
//        guard let appDelegate: AppDelegate = UIApplication.shared.delegate as? AppDelegate, let window = appDelegate.window else { return}
//        
//        let launchedBefore = UserDefaults.standard.bool(forKey: "showTutorial")
//        
//        let landingVC = StoryboardScene.LoginAndSignup.LandingScreenViewController.instantiate()
//
//        
////        if launchedBefore  {
//            
//            if UserDefaults.standard.object(forKey: "firsttimeEntering") != nil {
//                if UserDefaults.standard.object(forKey: "firsttimeEntering") as! Bool == true {
//                    let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
////                    vc.isShowAnimation = true
//                    
//                    let navigationController = UINavigationController(rootViewController: landingVC)
//                    
//                    navigationController.navigationBar.isTranslucent = false
//                    navigationController.navigationBar.isHidden = true
//                    navigationController.viewControllers = [landingVC]
//                    
//                    self.setWindowRoot(window : window , rootViewController : navigationController , statusBarColor : UIColor.clear)
//                }else{
//                    let  vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
//                    vc.isShowAnimation = true
//                    
//                    let navigationController = UINavigationController(rootViewController: landingVC)
//                    
//                    navigationController.navigationBar.isTranslucent = false
//                    navigationController.navigationBar.isHidden = true
//                    navigationController.viewControllers = [landingVC]
//                    
//                    self.setWindowRoot(window : window , rootViewController : navigationController , statusBarColor : UIColor.clear)
//                }
//            }else{
//                let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
////                vc.isShowAnimation = true
//                
//                let navigationController = UINavigationController(rootViewController: landingVC)
//                
//                navigationController.navigationBar.isTranslucent = false
//                navigationController.navigationBar.isHidden = true
//                navigationController.viewControllers = [landingVC,vc]
//                
//                self.setWindowRoot(window : window , rootViewController : navigationController , statusBarColor : UIColor.clear)
//            }
//
//            
//            
////        } else {
////            UserDefaults.standard.set(true, forKey: "showTutorial")
////            let  vc = StoryboardScene.LoginAndSignup.initialScene.instantiate()
////            self.setWindowRoot(window : window , rootViewController : vc , statusBarColor : UIColor.clear)
////        }
//    }
    
    
    func setWindowRoot(window : UIWindow , rootViewController : UIViewController , statusBarColor : UIColor) {
//        if #available(iOS 13.0, *) {
//                  let tag = 3848245
//
//                  let keyWindow = UIApplication.shared.connectedScenes
//                      .map({$0 as? UIWindowScene})
//                      .compactMap({$0})
//                      .first?.windows.first
//
//                  if let statusBar = keyWindow?.viewWithTag(tag) {
//                      statusBar.backgroundColor = UIColor(hexString: "#1A1A1A")
//                  } else {
//                      let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
//                      let statusBarView = UIView(frame: height)
//                      statusBarView.tag = tag
//                      statusBarView.layer.zPosition = 999999
//                      statusBarView.backgroundColor = statusBarColor
//                      keyWindow?.addSubview(statusBarView)
//
//                  }
//
//        }else{
//            UIApplication.shared.statusBarStyle = .lightContent
//                   let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
//                   statusBar.backgroundColor = statusBarColor
//        }
       
        
        window.rootViewController = rootViewController
    }
    
    func clearAllFile() {
        let fileManager = FileManager.default
        let myDocuments = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        do {
            try fileManager.removeItem(at: myDocuments)
        } catch {
            return
        }
    }
    
    func downloadVideo(url:String,completion:@escaping (URL?)->()){
        
        clearAllFile()
        
        let documentsUrl:URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!

        let destinationFileUrl = documentsUrl.appendingPathComponent("splash.mp4")
        
        //Create URL to the source file you want to download
        if let fileURL = URL(string: url){
            
            let sessionConfig = URLSessionConfiguration.default
            let session = URLSession(configuration: sessionConfig)
            
            let request = URLRequest(url:fileURL)
            
            let task = session.downloadTask(with: request) { (tempLocalUrl, response, error) in
                
                if let tempLocalUrl = tempLocalUrl, error == nil {
                    
                    // Success
                    if let statusCode = (response as? HTTPURLResponse)?.statusCode {
                        print("Successfully downloaded. Status code: \(statusCode)")
                    }
                    
                    do {
                        try FileManager.default.copyItem(at: tempLocalUrl, to: destinationFileUrl)
                        completion(destinationFileUrl)
                    } catch (let writeError) {
                        print("Error creating a file \(destinationFileUrl) : \(writeError)")
                    }
                    
                } else {
                    
                    completion(nil)
                    print("Error took place while downloading a file. Error description: %@", error?.localizedDescription);
                    
                }
            }
            
            task.resume()
            
        }
        
//        do {
//
//            try FileManager.default.removeItem(atPath: destinationFileUrl.absoluteString)
//
//
//
//        }catch{
//            //Create URL to the source file you want to download
//            if let fileURL = URL(string: url){
//
//                let sessionConfig = URLSessionConfiguration.default
//                let session = URLSession(configuration: sessionConfig)
//
//                let request = URLRequest(url:fileURL)
//
//                let task = session.downloadTask(with: request) { (tempLocalUrl, response, error) in
//
//                    if let tempLocalUrl = tempLocalUrl, error == nil {
//
//                        // Success
//                        if let statusCode = (response as? HTTPURLResponse)?.statusCode {
//                            print("Successfully downloaded. Status code: \(statusCode)")
//                        }
//
//                        do {
//                            try FileManager.default.copyItem(at: tempLocalUrl, to: destinationFileUrl)
//                            completion(destinationFileUrl)
//                        } catch (let writeError) {
//                            print("Error creating a file \(destinationFileUrl) : \(writeError)")
//                        }
//
//                    } else {
//
//                        completion(nil)
//                        print("Error took place while downloading a file. Error description: %@", error?.localizedDescription);
//
//                    }
//                }
//
//                task.resume()
//
//            }
//        }

    }
    
}

extension SplashViewController:VideoBackgroudDelegate{
    
    func videoBackgroundD(didEndPlay: Bool) {
        
        let appDelegate = UIApplication.shared.delegate as! AppDelegate

        self.isVideoComplete = true
        VideoBackground.shared.removeEnterForeGroundObserver()
        VideoBackground.shared.playerLayer.player?.pause()
//        self.subViewVideo.isHidden = true
        debugPrint("*********************************************")
        if let observer = self.observer {
            VideoBackground.shared.playerLayer.player?.removeTimeObserver(observer)
            debugPrint("Observer removed")
        }
//        VideoBackground.shared.playerLayer.player = nil
//        VideoBackground.shared.playerLayer.removeFromSuperlayer()
        _ = UIApplication.shared.delegate as! AppDelegate
        
        debugPrint("Completed")
        
        if (appDelegate.sponserList?.isHidden == false){
            appDelegate.sponserList?.isHidden = false
        }
        
        dispatchGroup?.leave()
    }
    
}*/

import UIKit
import CoreMedia
import Alamofire
import FirebaseCrashlytics
import EZSwiftExtensions
import AVKit
import AVFoundation

class SplashViewController: UIViewController, SponserListViewDelegate {

    // MARK: - Outlets
    @IBOutlet weak var btnSkipIntro: UIButton!
    @IBOutlet weak var loaderGif: UIImageView!
    @IBOutlet weak var subViewVideo: UIView!
    @IBOutlet weak var bgImageView: UIImageView!
    @IBOutlet weak var lblSkip: UILabel!
    @IBOutlet weak var imgviewSkipForward: UIImageView!
    
    @IBOutlet weak var viewSkip: UIView!

    // MARK: - Variables
    var observer: Any?
    var dispatchGroup = DispatchGroup()
    var isCheckUserApiCalled = false
    var isVideoComplete = false
    
    static func presentVideoSplash(viewController: UIViewController) {
        let vc = UIStoryboard(name: "LoginAndSignup", bundle: nil).instantiateViewController(withIdentifier: "SplashViewController") as! SplashViewController
        vc.modalPresentationStyle = .overCurrentContext
        viewController.present(vc, animated: false, completion: nil)
    }
    
    static func instanceFromStoryboard() -> SplashViewController {
        let vc = UIStoryboard(name: "LoginAndSignup", bundle: nil).instantiateViewController(withIdentifier: "SplashViewController") as! SplashViewController
        return vc
    }
    

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

//        btnSkipIntro.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 14)
//        btnSkipIntro.setTitle("buttonTitle.Skip".localized, for: .normal)
        
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
        if tutorialMenu == nil{
            apiGuestLogin()
        }
        
        let enableSkipButton = UserDefaults.standard.value(forKey: "enableSkipButton") as? Bool
        if enableSkipButton == true{
            viewSkip?.isHidden = false
        }else{
            viewSkip?.isHidden = true
        }
        
        lblSkip.font = UIFont(name: "CircularStd-Book", size: 14)
        lblSkip.text = "buttonTitle.Skip".localized
        
        if L102Language.isRTL{
            imgviewSkipForward.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        
        loaderGif.isHidden = true

        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.sponserList?.delegate = self

        dispatchGroup.enter() // version check
        dispatchGroup.enter() // video

        dispatchGroup.notify(queue: .main) { [weak self] in
           // DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                self?.moveToNextScreen()
            //}
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bgImageView.frame = UIScreen.main.bounds
    }

    deinit {
        VideoBackground.shared.playerLayer.player = nil
        VideoBackground.shared.playerLayer.removeFromSuperlayer()
        print("Splash deinit")
    }

    // MARK: - Sponsor Delegate
    func didDataLoaded(data: SponsorData?) {
        downloadVideo(
            url: data?.iosSplash ?? "https://grintafybucket.s3.us-west-2.amazonaws.com/splash/splash_test_3.mp4"
        ) { [weak self] url in
            if self?.skipCheck == false{
                self?.playSplashVideo(url: url)
            }
        }
    }

    // MARK: - Video
    func playSplashVideo(url: URL?) {
        guard let url = url else {
            finishSplashVideo()
            return
        }

        loaderGif.isHidden = true

        VideoBackground.shared.isMuted = false
        VideoBackground.shared.willLoopVideo = false
        VideoBackground.shared.delegate = self

        try? VideoBackground.shared.play(
            view: subViewVideo,
            url: url,
            willLoopVideo: false
        )

        checkUser()

        let interval = CMTime(seconds: 1, preferredTimescale: 600)
        observer = VideoBackground.shared.playerLayer.player?.addPeriodicTimeObserver(
            forInterval: interval,
            queue: .main
        ) { [weak self] time in
            let seconds = CMTimeGetSeconds(time)
            if seconds >= 4 {
                print("Splash running \(seconds)")
            }
        }
    }

    private func finishSplashVideo() {

        guard !isVideoComplete else { return }
        isVideoComplete = true

        print("Finishing splash video")

        VideoBackground.shared.removeEnterForeGroundObserver()

        // 🔥 Capture exact player reference
        guard let player = VideoBackground.shared.playerLayer.player else {
            dispatchGroup.leave()
            return
        }

        // 1️⃣ Remove observer from THIS exact player
        if let observer = observer {
            player.removeTimeObserver(observer)
            self.observer = nil
        }

        // 2️⃣ Stop playback
        player.pause()

        // 3️⃣ Remove current item
        player.replaceCurrentItem(with: nil)

        // 4️⃣ Now detach player from layer
        VideoBackground.shared.playerLayer.player = nil

        // 5️⃣ Remove layer
        VideoBackground.shared.playerLayer.removeFromSuperlayer()

        dispatchGroup.leave()
    }
    
    var skipCheck = false


    // MARK: - Skip
    @IBAction func skipClicked(_ sender: UIButton) {
        sender.isEnabled = false
        skipCheck = true
        checkUser()
        finishSplashVideo()
    }

    // MARK: - Version Check
    func checkUser() {
        guard !isCheckUserApiCalled else { return }
        isCheckUserApiCalled = true

        guard let version = Bundle.main.object(
            forInfoDictionaryKey: "CFBundleShortVersionString"
        ) as? String else {
            dispatchGroup.leave()
            return
        }

        APIManager.shared.request(
            with: NotificationEndPoint.versionCheck(
                appType: "1",
                version: getDoubleValue(str: version),
                deviceType: "IOS"
            ),
            completion: { [weak self] response in
                self?.handleCheckUserApi(response: response)
            },
            loader: false
        )
    }

    func handleCheckUserApi(response: Response) {
        switch response {

        case .success(let value):
            guard
                let model = value as? AppVersionModel,
                let version = model.data?.appVersion
            else {
                dispatchGroup.leave()
                return
            }

            switch version {
            case 1:
                UtilityFunctions.showWithCancelAction(
                    alert: Alert.alert.getLocalised(),
                    message: "alert.normalUpdate".localized,
                    buttonText: "Update",
                    buttonOk: { [weak self] value in
                        if value {
                            (UIApplication.shared.delegate as? AppDelegate)?.openAppUrl()
                        } else {
                            self?.dispatchGroup.leave()
                        }
                    }
                )

            case 2:
                UtilityFunctions.showWithOk(
                    alert: Alert.alert.getLocalised(),
                    message: "alert.forceUpdate".localized,
                    buttonTitle: "Update",
                    buttonOk: {
                        (UIApplication.shared.delegate as? AppDelegate)?.openAppUrl()
                    }
                )

            default:
                dispatchGroup.leave()
            }

        case .failure:
            isCheckUserApiCalled = false
            dispatchGroup.leave()
        }
    }

    // MARK: - Navigation
    func moveToNextScreen() {
        print("Moving to next screen")
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool

        if let model = UserSingleton.shared.loggedInUser?.data {
            checkUserLogin(
                isLogin: model.accessToken != nil &&
                model.profileSetUpStep == "3" &&
                ^model.userName != ""
            )
        }else if tutorialMenu == nil{
            UserDefaults.standard.set(false, forKey: "TutorialMenu")
            EventsManager.logEvent(withNameString: "GuestLogin", infoDictionary: nil)
            UserDefaults.standard.set(false, forKey: "newUser")
            UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed
            UserDefaults.standard.synchronize()
            guard
                let appDelegate = UIApplication.shared.delegate as? AppDelegate,
                let window = appDelegate.window
            else { return }
            let vc = StoryboardScene.Home.customNavigationController.instantiate()
            self.setWindowRoot(window: window, rootViewController: vc)
        } else {
            normalAppLaunch()
        }
    }
    
    func apiGuestLogin() {
        
        APIManager.shared.request(with: LoginEndpoint.guestLogin, completion: {[weak self] (response) in
            switch response {
                
            case .success(_):
//                EventsManager.logEvent(withNameString: "GuestLogin", infoDictionary: nil)
                UserDefaults.standard.set(false, forKey: "newUser")
//                
//                UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed
              

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                //                self?.showError(message: ^str)
            }
        }, loader: false)
    }

    func checkUserLogin(isLogin: Bool) {
        guard
            let appDelegate = UIApplication.shared.delegate as? AppDelegate,
            let window = appDelegate.window
        else { return }
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
        if isLogin {
            UserDefaults.standard.set(false, forKey: "TutorialMenu")
            EventsManager.logEvent(withNameString: "GuestLogin", infoDictionary: nil)
            UserDefaults.standard.set(false, forKey: "newUser")
            UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed
            UserDefaults.standard.synchronize()
            let vc = StoryboardScene.Home.customNavigationController.instantiate()
            setWindowRoot(window: window, rootViewController: vc)
        }else if tutorialMenu == nil{
//            apiGuestLogin()
            UserDefaults.standard.set(false, forKey: "TutorialMenu")
            EventsManager.logEvent(withNameString: "GuestLogin", infoDictionary: nil)
            UserDefaults.standard.set(false, forKey: "newUser")
            UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed
            UserDefaults.standard.synchronize()
            guard
                let appDelegate = UIApplication.shared.delegate as? AppDelegate,
                let window = appDelegate.window
            else { return }
            let vc = StoryboardScene.Home.customNavigationController.instantiate()
            self.setWindowRoot(window: window, rootViewController: vc)
        }else {
            normalAppLaunch()
        }
    }

    func normalAppLaunch() {
        guard
            let appDelegate = UIApplication.shared.delegate as? AppDelegate,
            let window = appDelegate.window
        else { return }

        let vc = StoryboardScene.Registration.registerLandingPageViewController.instantiate()
        let nav = UINavigationController(rootViewController: vc)
        nav.navigationBar.isHidden = true

        setWindowRoot(window: window, rootViewController: nav)
    }

    func setWindowRoot(window: UIWindow, rootViewController: UIViewController) {
        window.rootViewController = rootViewController
        window.makeKeyAndVisible()
    }

    // MARK: - Helpers
    func getDoubleValue(str: String) -> Double? {
        NumberFormatter().number(from: str)?.doubleValue
    }

    func downloadVideo(url: String, completion: @escaping (URL?) -> ()) {
        let docURL = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        ).first!

        let destURL = docURL.appendingPathComponent("splash.mp4")

        guard let sourceURL = URL(string: url) else {
            completion(nil)
            return
        }

        URLSession.shared.downloadTask(with: sourceURL) { tempURL, _, _ in
            guard let tempURL = tempURL else {
                completion(nil)
                return
            }

            try? FileManager.default.removeItem(at: destURL)
            try? FileManager.default.copyItem(at: tempURL, to: destURL)

            DispatchQueue.main.async {
                completion(destURL)
            }
        }.resume()
    }
}

// MARK: - Video Delegate
extension SplashViewController: VideoBackgroudDelegate {
    func videoBackgroundD(didEndPlay: Bool) {
        finishSplashVideo()
    }
}




