//
//  LiveGameStreamingViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 2/27/19.
//  Copyright © 2019 com.example. All rights reserved.


import UIKit
import WebKit
import SDWebImage
import MXSegmentedPager
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
//import Branch
import BranchSDK
//import THEOplayerSDK

class LiveGameStreamingViewController: MXSegmentedPagerController, WKNavigationDelegate, UIGestureRecognizerDelegate,UIScrollViewDelegate {
   
   
    @IBOutlet var viewHeader: UIView!
    @IBOutlet var vwHeader: UIView!
    @IBOutlet weak var lcConstraintsHeaderTop: NSLayoutConstraint!
    @IBOutlet weak var subViewPlayer: UIView!
    @IBOutlet weak var btn1: UIButton!
    @IBOutlet weak var btn2: UIButton!
    @IBOutlet weak var btn3: UIButton!
    @IBOutlet weak var btn4: UIButton!
    @IBOutlet weak var lblGameName: UILabel!
    @IBOutlet weak var lblTimeAndVenue: UILabel!
    @IBOutlet weak var gradientLayer: UIView?
    @IBOutlet weak var btnShare: UIButton!
    @IBOutlet weak var subViewLive: UIView!
    @IBOutlet weak var stackViewCameras: UIStackView!
    @IBOutlet weak var lblSponsoredBy: UILabel!
    @IBOutlet weak var imgSponsor: UIImageView!
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var lblLiveMembersCount: UILabel!

    /*
    var theoplayer: THEOplayer!
    var listeners: [String: EventListener] = [:]
    var webView: WKWebView?
    var hasSetupPlayer = false
    var tabViewControllers = [UIViewController]()
    var gameDataObj: LiveGameData? {
        didSet {
            urlStr1 = getStreamUrl(daCastId: gameDataObj?.daCastId, channelId: gameDataObj?.cameraDetail?.first?.channelId)
            urlStr2 = getStreamUrl(daCastId: gameDataObj?.daCastId, channelId: /gameDataObj?.cameraDetail?.count >= 2 ? gameDataObj?.cameraDetail?[1].channelId : nil)
            urlStr3 = getStreamUrl(daCastId: gameDataObj?.daCastId, channelId: /gameDataObj?.cameraDetail?.count >= 3 ? gameDataObj?.cameraDetail?[2].channelId : nil)
            urlStr4 = getStreamUrl(daCastId: gameDataObj?.daCastId, channelId: /gameDataObj?.cameraDetail?.count >= 4 ? gameDataObj?.cameraDetail?[3].channelId : nil)
            
            setupCameraThumbnails(cameras: gameDataObj?.cameraDetail ?? [])
        }
    }
    var gameId: String?
    var fieldId: String?
    var dcastPlayer:DacastPlayer?
    var urlStr4: String? {
        didSet {
            //if btn4.isHidden , let stream = urlStr4 { loadLiveStream(urlStr: stream) }
            btn4.isHidden = urlStr4 == nil
        }
    }
    var urlStr3: String? {
        didSet {
            //if btn3.isHidden , let stream = urlStr3 { loadLiveStream(urlStr: stream) }
            btn3.isHidden = urlStr3 == nil
        }
    }
    var urlStr2: String? {
        didSet {
            //if btn2.isHidden , let stream = urlStr2 { loadLiveStream(urlStr: stream) }
            btn2.isHidden = urlStr2 == nil
        }
    }
    var urlStr1: String? {
        didSet {
            if btn1.isHidden , let stream = urlStr1 { loadLiveStream(urlStr: stream) }
        }
    }
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        }

    
    override func viewDidLoad() {
        
        btnShare.addTarget(self, action: #selector(self.btnShareCliecked), for: .touchUpInside)
        
        if let liveCommentsViewController  =  R.storyboard.gLive.liveCommentsViewController(), let liveRatePlayersViewController =  R.storyboard.gLive.liveRatePlayersViewController(), let liveGameDetailsViewController =  R.storyboard.gLive.liveGameDetailsViewController() {
            liveRatePlayersViewController.gameId = self.gameId
            liveCommentsViewController.gameId = self.gameId
            liveCommentsViewController.fieldId = self.fieldId
            tabViewControllers = [liveCommentsViewController, liveRatePlayersViewController, liveGameDetailsViewController]
        }
        
        super.viewDidLoad()
        setUpTheme()
        if L102Language.isRTL {
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        setupParallaxHeader()
        setupPlayer()
        getLiveGameDetails()
        lblSponsoredBy.isHidden = true
        imgSponsor.isHidden = true
        
        addGradient()
        self.stackViewCameras.isHidden = true
        
//        setupTheoPlayer()
    }
    
    func setStatusBar(isHide:Bool = false){
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                statusBar.layer.zPosition = isHide ? 0 : 999999

            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = isHide ? 0 : 999999
                statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                keyWindow?.addSubview(statusBarView)
                
            }
            
        }else{
            
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
            statusBar.layer.zPosition = isHide ? 0 : 999999

        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
       
        setStatusBar()
        self.view.endEditing(true)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
//        UIView.animate(withDuration: 2.0, delay: 4.0, options: .curveEaseOut, animations: {[weak self] in
//            self?.stackViewCameras.isHidden = true
//        })
//    }
//
//    override func viewDidLayoutSubviews() {
//        super.viewDidLayoutSubviews()
        webView?.frame = subViewPlayer.bounds
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        removeEventListeners()

    }
    
    func addGradient() {
        let gradient = CAGradientLayer()
        gradient.frame = gradientLayer?.bounds ?? .zero
        gradient.colors = [#colorLiteral(red: 0.1254901961, green: 0.1254901961, blue: 0.1254901961, alpha: 1).cgColor, UIColor.clear.cgColor]
        gradientLayer?.layer.insertSublayer(gradient, at: 0)
    }
    
    func setupGameData(gameData: LiveGameData) {
        lblGameName.text = gameData.title
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let dayName = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if L102Language.isRTL {
            lblTimeAndVenue.text = /date  +  " · "  + "\u{200E}" + /gameData.time  +  " · " + /dayName
            
        } else {
            lblTimeAndVenue.text = /date  +  " · "   + /gameData.time + " · " +  /dayName
        }
    }
    
    func showControls() {
        lblGameName.alpha = 1.0
        lblTimeAndVenue.alpha = 1.0
        btnShare.alpha = 1.0
        subViewLive.alpha = 1.0
        stackViewCameras.isHidden = false
        lblSponsoredBy.alpha = 1.0
        imgSponsor.alpha = 1.0
    }
    
    func hideControls() {
        lblGameName.alpha = 0.0
        lblTimeAndVenue.alpha = 0.0
        btnShare.alpha = 0.0
        subViewLive.alpha = 0.0
        stackViewCameras.isHidden = true
        lblSponsoredBy.alpha = 0.0
        imgSponsor.alpha = 0.0
    }
    
    func setupParallaxHeader() {
        // Parallax Header
        segmentedPager.parallaxHeader.view = viewHeader
        
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        lcConstraintsHeaderTop.constant = UIScreen.main.bounds.height >= 812 ? 44.0 : 20
        segmentedPager.parallaxHeader.mode = .fill
        
        var topMargin: CGFloat = 20.0
        if #available(iOS 11.0, *) {
            topMargin = self.view.safeAreaInsets.top
        }
        topMargin = topMargin == 0 ? 44.0 : topMargin
        let playerHeight = (UIScreen.main.bounds.width)*(9/16)
        let headerHeight: CGFloat = (playerHeight + 50 + topMargin)
        segmentedPager.parallaxHeader.height = headerHeight
        segmentedPager.parallaxHeader.minimumHeight = headerHeight
        
       // segmentedPager.parallaxHeader.minimumHeight = UIScreen.main.bounds.height >= 812 ? 96 : 64
        segmentedPager.bounces = false
        segmentedPager.delegate = self
        segmentedPager.setContentScrollable(true)
        
        segmentedPager.segmentedControl.selectionIndicatorHeight = 2.0
        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
        segmentedPager.segmentedControl.backgroundColor = .clear

        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : AppMode.isDarkMode ? #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44) : UIColor.KoyomiColor.unSelectedTitleColor , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : UIColor.KoyomiColor.selectedTitleColor , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
        segmentedPager.segmentedControl.selectionIndicatorColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : UIColor.KoyomiColor.selectedTitleColor
        segmentedPager.backgroundColor = UIColor.KoyomiColor.segmentBarBgColor
        
        if L102Language.isRTL {
            DispatchQueue.main.async{[weak self] in
                self?.segmentedPager.pager.showPage(at: (/self?.tabViewControllers.count - 1), animated: false)
            }
        }
    }
    
    func setupPlayer() {
        //        let player = DacastPlayer(contentIdStr: "104301_f_506288")
        //        player.frame = CGRect(x: 0, y: 0, width: 400, height: 400)
        //        player.addAsSubview(of: self.view)
        
//        let config = WKWebViewConfiguration()
//        config.allowsInlineMediaPlayback = true
//        webView = WKWebView(frame: subViewPlayer.bounds, configuration: config)
//        webView?.backgroundColor = .black
//        subViewPlayer.addSubview(webView!)
//        subViewPlayer.sendSubviewToBack(webView!)
//        webView?.navigationDelegate = self
//        let gesture = UITapGestureRecognizer(target: self, action: #selector(didTapPlayerView))
//        gesture.delegate = self
//        webView?.addGestureRecognizer(gesture)
        
        if let stream = urlStr1 { loadLiveStream(urlStr: stream) }
        btn1.isHidden = true
        btn2.isHidden = urlStr2 == nil
        btn3.isHidden = urlStr3 == nil
        btn4.isHidden = urlStr4 == nil
    }
    
    
    
    
//    func didTapOnRate(vc: UIViewController) {
//        if let liveCommentsViewController  =  R.storyboard.gLive.liveCommentsViewController(), let liveGameDetailsViewController =  R.storyboard.gLive.liveGameDetailsViewController() {
//            liveCommentsViewController.gameId = self.gameId
//            liveCommentsViewController.fieldId = self.fieldId
//            (vc as! PlayerRatingViewController).isFromLive = true
//            (vc as! PlayerRatingViewController).screenDelegate = self
//            tabViewControllers = [liveCommentsViewController, vc, liveGameDetailsViewController]
//            segmentedPager.reloadData()
//            getLiveGameDetails()
//            self.segmentedPager.pager.showPage(at: (/self.tabViewControllers.count - 2), animated: false)
//        }
//    }
//
//    func dismissRatingView() {
//        if let liveCommentsViewController  =  R.storyboard.gLive.liveCommentsViewController(), let liveRatePlayersViewController =  R.storyboard.gLive.liveRatePlayersViewController(), let liveGameDetailsViewController =  R.storyboard.gLive.liveGameDetailsViewController() {
//            liveRatePlayersViewController.gameId = self.gameId
//            liveRatePlayersViewController.screenDelegate = self
//            liveCommentsViewController.gameId = self.gameId
//            liveCommentsViewController.fieldId = self.fieldId
//            tabViewControllers = [liveCommentsViewController, liveRatePlayersViewController, liveGameDetailsViewController]
//               segmentedPager.reloadData()
//             getLiveGameDetails()
//            self.segmentedPager.pager.showPage(at: (/self.tabViewControllers.count - 2), animated: false)
//        }
//    }
//
    
    //MARK: - Set Camera Thumbnails
    func setupCameraThumbnails(cameras: [CameraDetails]) {
        
        let options:SDWebImageDownloaderOptions = SDWebImageDownloaderOptions(rawValue: 0)
        
        SDWebImageDownloader.shared.downloadImage(with: URL(string: /cameras.first?.pictures?.thumbnail), options: options, progress: nil) { [weak self] (image, _, _, _) in
            if let image = image { DispatchQueue.main.async { [weak self] in self?.btn1.setBackgroundImage(image, for: .normal) } }
            self?.btn1.setTitle("Camera1", for: .normal)
        }
        
        SDWebImageDownloader.shared.downloadImage(with: /cameras.count >= 2 ? URL(string: /cameras[1].pictures?.thumbnail) : nil, options: options, progress: nil) { [weak self] (image, _, _, _) in
            if let image = image { DispatchQueue.main.async { [weak self] in self?.btn2.setBackgroundImage(image, for: .normal) } }
            self?.btn2.setTitle("Camera2", for: .normal)
        }
        
        SDWebImageDownloader.shared.downloadImage(with: /cameras.count >= 3 ? URL(string: /cameras[2].pictures?.thumbnail) : nil, options: options, progress: nil) { [weak self] (image, _, _, _) in
            if let image = image { DispatchQueue.main.async { [weak self] in self?.btn3.setBackgroundImage(image, for: .normal) } }
            self?.btn3.setTitle("Camera3".localized, for: .normal)
        }
        
        SDWebImageDownloader.shared.downloadImage(with: /cameras.count >= 4 ? URL(string: /cameras[3].pictures?.thumbnail) : nil, options: options, progress: nil) { [weak self] (image, _, _, _) in
            if let image = image { DispatchQueue.main.async { [weak self] in self?.btn4.setBackgroundImage(image, for: .normal) } }
            self?.btn4.setTitle("Camera4".localized, for: .normal)
        }
    }
    
    //MARK: - Load Live Stream
    func loadLiveStream(urlStr: String) {
        
        
        if dcastPlayer != nil{
            
//            dcastPlayer?.reload(contentIdStr: urlStr)
            
            dcastPlayer?.view.removeFromSuperview()
            removeEventListeners()
            
            dcastPlayer = DacastPlayer(contentIdStr: urlStr , adUrl: nil)
            dcastPlayer?.frame = subViewPlayer.bounds//CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.width * 9 / 16)
            dcastPlayer?.addAsSubview(of: self.subViewPlayer)
            
            theoplayer = dcastPlayer?.getTHEOplayer()
            subViewPlayer.sendSubviewToBack((dcastPlayer?.view)!)
            
            theoplayer.autoplay = true
            
            let gesture = UITapGestureRecognizer(target: self, action: #selector(didTapPlayerView))
            gesture.delegate = self
            dcastPlayer?.view.addGestureRecognizer(gesture)
            //        theoplayer.play()
            
            attachEventListeners()
            
        }else{
            
            setupTheoPlayer()
            
        }
        
//        let htmlStr = "<html><style> * { margin: 0; padding: 0; } html, body { width: 100%; height: 100%; }</style><body><iframe src=\"\(urlStr)\" width='100%' height='100%' frameborder=\"0\" scrolling=\"no\" allow=\"autoplay\" allowfullscreen webkitallowfullscreen mozallowfullscreen oallowfullscreen msallowfullscreen></iframe></body></html>"
//
//        webView?.loadHTMLString(htmlStr, baseURL: nil)
        
        
        
    }
    
    //MARK: - Get Stream URL
    func getStreamUrl(daCastId:String?, channelId:Int?) -> String? {
        guard let daCastId = daCastId, let channelId = channelId else { return nil }
        //return "https://iframe.dacast.com/b/130363/f/748092?playsinline=1"

        return "\(daCastId)_c_\(channelId)"//"https://iframe.dacast.com/b/\(daCastId)/c/\(channelId)?playsinline=1"
    }
    
    @objc func didTapPlayerView() {
        //Toggle the stage forcefully on touch but if it's last stage is visible then it should hide itself after 4 seconds.
        stackViewCameras.isHidden = !stackViewCameras.isHidden
        if !stackViewCameras.isHidden {
            ez.runThisAfterDelay(seconds: 4) { [weak self] in
                self?.stackViewCameras.isHidden = true
            }
        }
    }
    
    //MARK: -  Delegate Methods Pager
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        
        var arr = [String]()
        arr  = ["Live comments".localized, "Rate players".localized, "Game details".localized]
        return L102Language.isRTL ? arr[(arr.count - 1) - index] : arr[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {

    }

    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        return 3
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {
        tabViewControllers[0].view.endEditing(true)
        return L102Language.isRTL ? tabViewControllers[(tabViewControllers.count - 1) - index] : tabViewControllers[index]
    }
    
    @IBAction func backAction() {
        if let gameId = gameId, let fieldId = gameDataObj?.fieldId {
            let sendMessageParam : [String : Any] = [SocketKeys.gameId.rawValue : gameId, SocketKeys.fieldId.rawValue : fieldId]
            SocketIOManager.sharedInstance.leaveLiveStreaming(data: sendMessageParam)
        }
        
        self.popVC()
    }
    
    @objc func btnShareCliecked() {
        guard let gameData = gameDataObj else {return}
        GIFLoader.shared.showGIFLoaderXib()
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

        
        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(/gameData.title) \n التاريخ و الوقت: \(/date) \(/gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(/gameData.title) \n Date & Time: \(/date) \(/gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: /gameData.title, date: /date, time: /gameData.time)
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
//        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        
        
        self.CreateBranchIOLink(type: DeeplinkType.liveStream.rawValue , id : /gameData._id, txt: /text,expiryTime: String(/gameData.expiryTime))
    }
    
    //MARK: - BranchIO Func
    func CreateBranchIOLink(type: String , id : String , txt : String,expiryTime:String) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        branchUniversalObject.contentDescription =  "Checkout this link".localized
        //branchUniversalObject.addMetadataKey("type", value: type)
        //branchUniversalObject.addMetadataKey("productId", value: id)
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")
        branchUniversalObject.contentMetadata.customMetadata.setValue(expiryTime, forKey: "expiryTime")
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
        
        
        //        linkProperties.addControlParam("$uri_redirect_mode", withValue: "2")
        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        //
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                // Sonu:- Check Type to call share API
                switch type {
                case DeeplinkType.appShare.rawValue, DeeplinkType.userProfileShare.rawValue :
                    self?.apiShare(type: ShareType.AppShare.rawValue)
                    
                case DeeplinkType.feedPage.rawValue, DeeplinkType.postShared.rawValue :
                    self?.apiShare(type: ShareType.FeedShare.rawValue)
                    
                case DeeplinkType.gameShared.rawValue :
                    self?.apiShare(type: ShareType.GameShare.rawValue)
                    
                default:
                    break
                }
                
                var isTxtNeeded = txt != "" ? txt + "\n" : ""
                self?.openShareSheet2(url : isTxtNeeded + url! )
                isTxtNeeded = ""
            }
        }
    }
    
    func openShareSheet2(url : String) {
        
        let feedToShare = [url]
        let activityViewController = UIActivityViewController(activityItems: feedToShare , applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = self.view // so that iPads won't crash
        
        // exclude some activity types from the list (optional)
        activityViewController.excludedActivityTypes = [UIActivity.ActivityType.airDrop, UIActivity.ActivityType.postToFacebook]
        
        ez.runThisInMainThread {
            // present the view controller
            ez.topMostVC?.present(activityViewController, animated: true, completion: nil)
        }
    }
    
//    //MARK:- API Share // Sonu
//    func apiShare(type: String) {
//
//        APIManager.shared.request(with: LoginEndpoint.updateShares(type: type), completion:  { [weak self] (response) in
//
//            switch response {
//            case .success(let responseValue):
//                print(responseValue)
//
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: /str, type: .info)
//            }
//
//        }, loader: false)
//    }
    
    //MARK: - Seelct Stream
    @IBAction func selectedStream(_ sender: UIButton) {
        
        switch sender {
        case btn1: //Camera 1
            guard let stream = urlStr1 else { return }
            loadLiveStream(urlStr: stream)
            
        case btn2: //Camera 2
            guard let stream = urlStr2 else { return }
            loadLiveStream(urlStr: stream)
            
        case btn3: //Camera 3
            guard let stream = urlStr3 else { return }
            loadLiveStream(urlStr: stream)
            
        case btn4: //Camera 4
            guard let stream = urlStr4 else { return }
            loadLiveStream(urlStr: stream)
            
        default: break
             
        }
        
        btn1.isHidden = sender == btn1
        btn2.isHidden = urlStr2 == nil ? true : sender == btn2
        btn3.isHidden = urlStr3 == nil ? true : sender == btn3
        btn4.isHidden = urlStr4 == nil ? true : sender == btn4
    }
    
    //MARK: - WKNavigationDelegate
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        print(error.localizedDescription)
    }
    
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        print("Strat to load")
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("finish to load")
        //activityIndicator.stopAnimating()
    }
    
    //MARK: - GestureRecognizerDelegate
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return true
    }
    
    func getLiveGameDetails() {
        guard let gameId = self.gameId else { return }
        APIManager.shared.request(with: GLiveEndPoint.getLiveGameDetails(gameId: gameId), completion: { [weak self] (response) in
            self?.handleLiveGameDetails(response: response)
        }, loader: false)
        
        
        SocketIOManager.sharedInstance.liveMembersHandler = { [weak self] membersCount in
            debugPrint("\(membersCount)")
            self?.lblLiveMembersCount.text = membersCount.toString
        }
    }
    
    func handleLiveGameDetails(response: Response) {
        switch response {
        case .success(let data):
            guard let gameData = data as? LiveGameData else { return }
            
            gameDataObj = gameData
            
            self.setupGameData(gameData: gameData)
            showControls()
            if let detailsVC = tabViewControllers.last as? LiveGameDetailsViewController {
                detailsVC.setupGameAndFieldData(gameData: gameData)
            }
            if let ratingVC = tabViewControllers[1] as? LiveRatePlayersViewController {
                ratingVC.liveGameData = gameDataObj
            }
            if let commentsVC = tabViewControllers.first as? LiveCommentsViewController {
                commentsVC.fieldId = gameData.fieldId
                commentsVC.gameLiked = gameData.selfLike
            }
            if let gameId = gameId, let fieldId = gameDataObj?.fieldId {
                let sendMessageParam : [String : Any] = [SocketKeys.gameId.rawValue : gameId, SocketKeys.fieldId.rawValue : fieldId]
                SocketIOManager.sharedInstance.joinLiveStreaming(data: sendMessageParam)
            }
            
        case .failure(let str, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
        }
    }
}

extension LiveGameStreamingViewController{
    
    func setupTheoPlayer() {
        
        
        dcastPlayer = DacastPlayer(contentIdStr: urlStr1 ?? "", adUrl: nil)
        dcastPlayer?.frame = subViewPlayer.bounds//CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.width * 9 / 16)
        dcastPlayer?.addAsSubview(of: self.subViewPlayer)
        
        theoplayer = dcastPlayer?.getTHEOplayer()
        subViewPlayer.sendSubviewToBack((dcastPlayer?.view)!)
        
        theoplayer.autoplay = true

        let gesture = UITapGestureRecognizer(target: self, action: #selector(didTapPlayerView))
        gesture.delegate = self
        dcastPlayer?.view.addGestureRecognizer(gesture)
//        theoplayer.play()
        
//
        theoplayer.fullscreen.setSupportedInterfaceOrientations(supportedInterfaceOrientations: .landscape)

        attachEventListeners()
    }
    
    
    func attachEventListeners() {
        
        self.listeners["play"] = self.theoplayer.addEventListener(type: PlayerEventTypes.PLAY, listener: onPlay)
        self.listeners["pause"] = self.theoplayer.addEventListener(type: PlayerEventTypes.PAUSE, listener: onPause)
        self.listeners["presentationmodechange"] = theoplayer.addEventListener(type: PlayerEventTypes.PRESENTATION_MODE_CHANGE, listener: onPresentationModeChange)

    }
    
    func removeEventListeners() {
        self.theoplayer.removeEventListener(type: PlayerEventTypes.PLAY, listener: listeners["play"]!)
        self.theoplayer.removeEventListener(type: PlayerEventTypes.PAUSE, listener: listeners["pause"]!)
    }
    
    func onPlay(event: PlayEvent) {
        print("Play event occured")
    }
    
    func onPause(event: PauseEvent) {
        print("Pause event occured")
    }
    
    private func onPresentationModeChange(event: PresentationModeChangeEvent) {
//        os_log("onPresentationModeChange: %@", event.presentationMode.rawValue)
        // Set device to portrait when theoplayer exit from fullscreen mode. This is added to handle the case when user uses THEOplayer UI to exit full screen mode when device remains in landscape
        if event.presentationMode == .inline {
            UIDevice.current.setValue(UIInterfaceOrientation.portrait.rawValue, forKey: "orientation")
            setStatusBar(isHide: false)
        }else{
            
            setStatusBar(isHide: true)
        }
    }
    */
}
