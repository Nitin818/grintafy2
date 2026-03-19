//
//  NewGameFixtureDetailPlayTabVC.swift
//  Grintafy
//
//  Created by admin on 29/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions
import SideMenu

class NewGameFixtureDetailPlayTabVC: UIViewController {
    
    @IBOutlet weak var tableViewGameDetail: UITableView!
    @IBOutlet weak var imgViewRectangle: UIImageView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblfixtureGameTypeTxt: UILabel!
    @IBOutlet weak var lblFixtureUpcomingTypeTxt: UILabel!
    @IBOutlet weak var lblRequest: UILabel!
    @IBOutlet weak var lblInvite: UILabel!
    @IBOutlet weak var lblPayment: UILabel!
    @IBOutlet weak var viewGameUpcomingFilterTopHeightConstraint: NSLayoutConstraint! //124 // 78
    @IBOutlet weak var viewGameUpcomingFilterTop: UIView!
    
    @IBOutlet weak var stackRequestViewHeightConstraint: NSLayoutConstraint! //26
    @IBOutlet weak var stackRequestView: UIStackView!
    @IBOutlet weak var btnCalender: UIButton!
    @IBOutlet weak var btnCalenderWidthConstraint: NSLayoutConstraint! // 40
    @IBOutlet weak var btnCalenderLeadingConstraint: NSLayoutConstraint! //30
    @IBOutlet weak var lblNoResultTxt: UILabel!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    @IBOutlet weak var lblFixtureTxt: UILabel!
    @IBOutlet weak var btnBck: UIButton!
    
    let arrGame = ["1","2","3","4","5"]
    var dataSource:TableViewDataSource?
    var pagination = false
    var pageNo: Int = 1
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var playGameResults = [GameDetailData]()
    var playFieldResults = [DescriptionData]()
    var playTryoutResults = [GameDetailData]()
    var playFixtureResult = [fixtureListData]()
    var upcomingPastBookingsList = [MyBookingsList]()
    var manOfTheMatchResult = [GameDetailData]()
    var discoverhomeData:DiscoverHomeData?
    
    var totalCount: Int = 0
    var type : NewPlayType = .fixture
    var alreadyPlaceholderAdded = false
    
    var totalRequestCount: Int = 0
    var totalInviteCount: Int = 0
    var totalPaymentCount: Int = 0
    
    var minPrice = 0.0
    var maxPrice = 0.0
    var minAge = 0.0
    var maxAge = 0.0
    var minDistance = 0.0
    var maxDistance = 0.0
    var minSize = 0.0
    var maxSize = 0.0
    var gameType = ""
    var paymentType = ""
    var fieldtype = ""
    var fieldtypeID = ""
    var isFilterApplied = false
    var arrFilter  =  [LanguageHandlerString]()
    var arrAmenities = [LanguageHandlerString]()
    var totalUpcoming: Int = 0
    var totalPast: Int = 0

    //count of received items
    var upcomingReceived: Int = 0
    var pastReceived: Int = 0

    //count of remaining items
    var upcomingRemaining: Int = 0
    var pastRemaining: Int = 0
    
    var firstTimeApi = false
    var pullControl = UIRefreshControl()
    
    var shouldShowLoader = true
    var checkGame:((Int)->())?
    var backBtnShow = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if Utility.shared.guestLogin() {
          //  Utility.shared.showGuestLoginPopUp()
            
            return
        }
        setTabBarIcon()
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        UserDefaults.standard.removeObject(forKey: "FixtureGameType")
        UserDefaults.standard.removeObject(forKey: "FixtureUpcomingType")
        UserDefaults.standard.removeObject(forKey: "FixtureGameType1")
        UserDefaults.standard.removeObject(forKey: "FixtureUpcomingType1")
        UserDefaults.standard.synchronize()
        lblNoDataTxt?.text = "No Results Found".localized
        lblFixtureTxt?.text = "ActivitesMenu".localized
     //   getHomeData()
        tableViewGameDetail.registerCell(FixtureTVCell.className)
        tableViewGameDetail.registerCell(GamesTVCell.className)
        tableViewGameDetail.registerCell(TryoutTVCell.className)
        tableViewGameDetail.registerCell(FixturerNewVotingTVCell.className)
        tableViewGameDetail.registerCell(PastAndUpcomingTVCell.className)
        tableViewGameDetail.registerCell(CampFixtureTVCell.className)
        if backBtnShow == true {
            btnBck.isHidden = false
        }
        
        
        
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
        
   //     tableViewGameDetail.contentInsetAdjustmentBehavior = .never
        //self.tableViewGameDetail.contentInset = UIEdgeInsets(top: -20, left: 0, bottom: 0, right: 0);
//        if #available(iOS 15.0, *) {
//            self.tableViewGameDetail.sectionHeaderTopPadding = 0
//        } else {
//            // Fallback on earlier versions
//        }
//        self.contentInsetAdjustmentBehavior = false
//        tableViewGameDetail.tableHeaderView = UIView(frame: CGRect(x: 0.0, y: 0.0, width: 0.0, height: Double.leastNormalMagnitude))

        
        tableViewGameDetail.separatorStyle = .singleLine
        let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
        pullControl.tintColor = .white
        pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
        tableViewGameDetail.addSubview(pullControl) // not required when using UITableViewController
        lblfixtureGameTypeTxt?.text = "All".localized
        lblFixtureUpcomingTypeTxt?.text = "All".localized
        
        firstTimeApi = false
         totalUpcoming = 0
         totalPast = 0

        //count of received items
         upcomingReceived = 0
         pastReceived = 0

        //count of remaining items
         upcomingRemaining = 0
         pastRemaining = 0
        self.pageNo = 1
        self.totalCount = 0
        self.pagination = false
        self.playFixtureResult.removeAll()
        getFixturePlayApi()
        
        if L102Language.isRTL{
            lblfixtureGameTypeTxt?.textAlignment = .right
            lblFixtureUpcomingTypeTxt?.textAlignment = .right
            btnBck?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }else{
            lblfixtureGameTypeTxt?.textAlignment = .left
            lblFixtureUpcomingTypeTxt?.textAlignment = .left
        }
        
        if UserSingleton.isClubAccount == true{
            viewGameUpcomingFilterTop?.isHidden = true
            viewGameUpcomingFilterTopHeightConstraint?.constant = 0
        }else{
            stackRequestViewHeightConstraint.constant = 26
            stackRequestView.isHidden = false
            btnCalender.isHidden = false
            btnCalenderWidthConstraint.constant = 40
            btnCalenderLeadingConstraint.constant = 30
            viewGameUpcomingFilterTopHeightConstraint.constant = 124
        }
        
        getManOfTheMatchList()
    }
    
    override func viewWillAppear(_ animated: Bool) {
     //   self.tabBarController?.tabBar.isTranslucent = false
        let screenBackCancel = UserDefaults.standard.value(forKey: "screenBackCancel") as? Bool
        if screenBackCancel == true{
            UserDefaults.standard.removeObject(forKey: "screenBackCancel")
            UserDefaults.standard.synchronize()
            firstTimeApi = false
             totalUpcoming = 0
             totalPast = 0

            //count of received items
             upcomingReceived = 0
             pastReceived = 0

            //count of remaining items
             upcomingRemaining = 0
             pastRemaining = 0
            self.pageNo = 1
            self.totalCount = 0
            self.pagination = false
            self.playFixtureResult.removeAll()
            getFixturePlayApi()
        }
        
        /*if #available(iOS 13.0, *) {
            
            let tag = 3848245
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                keyWindow?.addSubview(statusBarView)
            }

        }else{
            
            UIApplication.shared.statusBarStyle = .lightContent
                   let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
                   statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)  //UIColor.black
        }*/
        
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setTabBarIcon()
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.tabBarItem.setTitleTextAttributes([.foregroundColor: UIColor.white, .font: UIFont(name: "CircularStd-Book", size: 11) as Any], for: .normal)
    }
    
    func selectedPreviousIndex(index:Int){
        self.tabBarController?.selectedIndex = index
    }
    
    func setTabBarIcon(){
        self.tabBarController?.tabBar.backgroundColor = .clear
        self.tabBarController?.tabBar.layer.borderWidth = 0
        self.tabBarController?.tabBar.clipsToBounds = true
        self.tabBarController?.tabBar.shadowImage = UIImage.image(with: UIColor.clear)
       //self.view.backgroundColor = UIColor.black
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "myactivityTabIconUnselected".localized
        let selectedNImageName = "myactivityTabIcon".localized
        self.tabBarItem.image = UIImage(named: normalImageName)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
        self.tabBarItem.selectedImage = UIImage(named: selectedNImageName)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
        
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        
        let attributesUnselected = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 10),NSAttributedString.Key.foregroundColor: UIColor.white]
        self.tabBarItem.setTitleTextAttributes(attributesUnselected as [NSAttributedString.Key : Any], for: .normal)
        
        self.tabBarItem.title = "ActivitesMenu".localized
        
    }
    
    @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {

        firstTimeApi = false
         totalUpcoming = 0
         totalPast = 0

        //count of received items
         upcomingReceived = 0
         pastReceived = 0

        //count of remaining items
         upcomingRemaining = 0
         pastRemaining = 0
        self.pageNo = 1
        self.totalCount = 0
        self.pagination = false
        self.playFixtureResult.removeAll()
        getFixturePlayApi()
    }
    
    func configureFixtureTableView(){
        tableViewGameDetail.separatorStyle = .singleLine
        dataSource = TableViewDataSource(items: playFixtureResult, tableView: tableViewGameDetail, cellIdentifier:GamesTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
            
            //            let cell = cell as? FixtureTVCell
            //            let fixture = playFixtureResult[indexpath!.row]
            //            cell?.item = fixture
            
            let fixture = playFixtureResult[indexpath!.row]
            
            if fixture.type == "game"{
                let cell = cell as? GamesTVCell
                cell?.type = "fixture"
                let games = playFixtureResult[indexpath!.row].gameId
                cell?.lblFixtureDate.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "dd-mm-YYYY EEEE")
                if games?.friends?.count == 0 || games?.friends == nil {
                    cell?.stackViewJoinee.isHidden = true
                    cell?.viewJoineeFriendHeghtConstraint.constant = 0
                    cell?.stackJoineeBottomConstraint.constant = 10
                    cell?.belowViewHeight.constant = 70 + 30 //+ 30
                    if games?.captainVsCaptain == true || games?.captainSet == true{
                        self.dataSource?.cellHeight = 346 + 40
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                    }else{
                        self.dataSource?.cellHeight = 229 + 40
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                    }
                }else if games?.joinedCount == 0{
                    cell?.stackViewJoinee.isHidden = true
                    cell?.viewJoineeFriendHeghtConstraint.constant = 0
                    cell?.stackJoineeBottomConstraint.constant = 10
                    cell?.belowViewHeight.constant = 70 + 30 //+ 30
                    if games?.captainVsCaptain == true || games?.captainSet == true{
                        self.dataSource?.cellHeight = 346 + 40
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                    }else{
                        self.dataSource?.cellHeight = 229 + 40
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                    }
                }else{
                    cell?.stackViewJoinee.isHidden = false
                    cell?.viewJoineeFriendHeghtConstraint.constant = 24
                    cell?.stackJoineeBottomConstraint.constant = 16
                    cell?.belowViewHeight.constant = 104 + 40 //+ 30
                    if games?.captainVsCaptain == true || games?.captainSet == true{
                        self.dataSource?.cellHeight = 380 + 40
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                    }else{
                        self.dataSource?.cellHeight = 263 + 40
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                    }
                }
                cell?.item = games
                let gameData = playFixtureResult[indexpath!.row].gameId
                cell?.btnShare.tag = indexpath?.row ?? 0
                cell?.clouserGameShare = {[self] tag in
              //      guard let gameData = games else {return}
                    GIFLoader.shared.showGIFLoaderXib()
                    let gameData = playFixtureResult[tag].gameId
                    let date = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let time = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData?.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                    let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData?.title) \n التاريخ و الوقت: \(^date) \(^gameData?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                    
                    let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData?.title) \n Date & Time: \(^date) \(^gameData?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                    
                    let msg = self.getShareMessage(title: ^gameData?.title, date: ^date, time: ^time,type:"")
                    
                    let text = L102Language.isSpanish ? spanishMsg : msg
                    
            //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                    self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData?._id, txt: ^text)
                }
                
            }else if fixture.type == "tryout"{
                let cell = cell as? TryoutTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "dd-mm-YYYY EEEE")
                let tryout = playFixtureResult[indexpath!.row].tryOutId
                cell?.type = "fixture"
                cell?.item = tryout
                
                cell?.clouserTryoutShare = {
              //      guard let gameData = games else {return}
                    GIFLoader.shared.showGIFLoaderXib()
                    let date = tryout?.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                    let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                    
                    let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                    
                    let msg = self.getShareMessage(title: ^tryout?.title, date: ^date, time: ^tryout?.time,type:"tryout")
                    
                    let text = L102Language.isSpanish ? spanishMsg : msg
                    
            //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                    self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryout?._id, txt: ^text)
                }
                
                
                
                
                self.dataSource?.cellHeight = 217
            }else if fixture.type == "voting"{
                let cell = cell as? FixturerNewVotingTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "dd-mm-YYYY EEEE")
                let fixture = playFixtureResult[indexpath!.row].gameId
                cell?.item = fixture
                dataSource?.cellHeight = 189
            }else if fixture.type == "upcomingBooking"{
                let cell = cell as? PastAndUpcomingTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "dd-mm-YYYY EEEE")
                let item = playFixtureResult[indexpath!.row].bookingId
                cell?.configureCell(isPastBooking: false, item: item)
                cell?.delegate = self
            }else if fixture.type == "pastBooking"{
                let cell = cell as? PastAndUpcomingTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "dd-mm-YYYY EEEE")
                let item = playFixtureResult[indexpath!.row].bookingId
                cell?.configureCell(isPastBooking: true, item: item)
                cell?.delegate = self
            }else if fixture.type == "today"{
                let cell = cell as? FixtureTVCell
                cell?.lblDate.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "dd-mm-YYYY EEEE")
               
               // let fixture = playFixtureResult[indexpath!.row].gameId
                //cell?.item = fixture
                dataSource?.cellHeight = 133
            }
        }, aRowSelectedListener: { [self] (index, cell) in
            
            let games = playFixtureResult[index.row].gameId
           // let vc = R.storyboard.play.gameDetailPlayerViewController()!
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = games?._id
            self.pushVC(vc)
            
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection:  { (int) -> UIView? in
            return nil
        })
//        dataSource?.cellHeight = 133
        tableViewGameDetail.delegate = dataSource
        tableViewGameDetail.dataSource = dataSource
        tableViewGameDetail.reloadData()
    }
    
    
    
    @IBAction func btnCreateGameClick(_ sender: UIButton) {
        let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
        ez.topMostVC?.pushVC(vc)
    }
    
    
    @IBAction func gameUpcomingTypeClick(_ sender: UIButton) {
        switch sender.tag {
        case 0:
            //Game Type
            openFixtureFilterVC(categoryTxt: "Select category".localized)
            break
        case 1:
            openFixtureFilterVC(categoryTxt: "Select activity".localized)
            //Upcoming Type
            break
        default:
            break
        }
    }
    
    
    @IBAction func requestInvitePaymentClick(_ sender: UIButton) {
        switch sender.tag {
        case 0:
            if totalRequestCount == 0 || totalRequestCount == 1  {
                openInviteRequestVC(selectedTitle: "Request", selectedTab: "Request")
            }else{
                openInviteRequestVC(selectedTitle: "Requests", selectedTab: "Request")
            }
            //Request
        case 1:
            if totalInviteCount == 0 || totalInviteCount == 1  {
                openInviteRequestVC(selectedTitle: "Invite", selectedTab: "Invite")
            }else{
                openInviteRequestVC(selectedTitle: "Invitess", selectedTab: "Invite")
            }
            //Invite
        case 2:
            if totalPaymentCount == 0 || totalPaymentCount == 1  {
                openInviteRequestVC(selectedTitle: "Pending payment", selectedTab: "Payment")
            }else{
                openInviteRequestVC(selectedTitle: "Pending payments", selectedTab: "Payment")
            }
            //Payment
        default:
            break
        }
    }
    
    @IBAction func gameCalenderClick(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }
        
        let vc = StoryboardScene.MyGames.gameCalenderViewController.instantiate()
        pushVC(vc)
    }
    
    func openInviteRequestVC(selectedTitle :String,selectedTab:String){
        let vc  = StoryboardScene.Play.fixtureInviteRequestViewController.instantiate()
        vc.selectedTitle = selectedTitle
        vc.selectedTab = selectedTab
        self.pushVC(vc)
    }
    
    func openFixtureFilterVC(categoryTxt:String){
        let vc  = StoryboardScene.Play.newGameFixtureFilterViewController.instantiate()
        vc.categoryTxt = categoryTxt
        vc.clouserBack = { [self] value in
            let gameType = UserDefaults.standard.value(forKey: "FixtureGameType") as? String
            if gameType == "" || gameType == nil {
                lblfixtureGameTypeTxt?.text = "All".localized
            }else{
                
                if categoryTxt == "Select category".localized{
                    lblfixtureGameTypeTxt?.text = value.localized
                }
            }
            
            let upcomingType = UserDefaults.standard.value(forKey: "FixtureUpcomingType") as? String
            if upcomingType == "" || upcomingType == nil {
                lblFixtureUpcomingTypeTxt?.text = "All".localized
            }else{
                if categoryTxt == "Select activity".localized{
                    lblFixtureUpcomingTypeTxt?.text = value.localized
                }
            }
            
             firstTimeApi = false
             totalUpcoming = 0
             totalPast = 0

            //count of received items
             upcomingReceived = 0
             pastReceived = 0

            //count of remaining items
             upcomingRemaining = 0
             pastRemaining = 0
            self.pageNo = 1
            self.totalCount = 0
            self.pagination = false
            self.playFixtureResult.removeAll()
            getFixturePlayApi()
        }
        
        vc.clouserHideGamesFilter = { [self] value in
            if value == "Games"{
                stackRequestViewHeightConstraint.constant = 26
                stackRequestView.isHidden = false
                btnCalender.isHidden = false
                btnCalenderWidthConstraint.constant = 40
                btnCalenderLeadingConstraint.constant = 30
                viewGameUpcomingFilterTopHeightConstraint.constant = 124
            }else{
                stackRequestViewHeightConstraint.constant = 26
                stackRequestView.isHidden = false
                btnCalender.isHidden = false
                btnCalenderWidthConstraint.constant = 40
                btnCalenderLeadingConstraint.constant = 30
                viewGameUpcomingFilterTopHeightConstraint.constant = 124
//                stackRequestViewHeightConstraint.constant = 0
//                stackRequestView.isHidden = true
//                btnCalender.isHidden = true
//                btnCalenderWidthConstraint.constant = 0
//                btnCalenderLeadingConstraint.constant = 0
//                viewGameUpcomingFilterTopHeightConstraint.constant = 78
                
            }
            
        }
        
        vc.modalPresentationStyle = .overCurrentContext
        self.presentVC(vc)
    }
    
    func openFieldRatingVc (isFromMyBooking : Bool? ,model : MyBookingsList?) {
    
        let vc = StoryboardScene.MyGames.fieldRatingViewController.instantiate()
        vc.isFromMyBooking = true
        vc.delegate = self
        vc.bookingModel = model
        
        pushVC(vc)
    }
    
    @IBAction func backkClickedd(_ sender: Any) {
        self.popVC()
    }
}

extension NewGameFixtureDetailPlayTabVC{
    
    func getManOfTheMatchList() {

       APIManager.shared.request(with: DiscoverPlayerEndPoint.votingPopup, completion: { [weak self] (response) in
           
           DispatchQueue.main.async { [weak self] in
               self?.handlManOfTheMatchResponse(response: response)
               self?.shouldShowLoader = false
               //self?.isFetching = false
           }
           
       }, loader: shouldShowLoader)
       
   }
    
    func handlManOfTheMatchResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let gameData = data as? ManOfMatchDetailModel, let list = gameData.data else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
               // totalCount = list.count
            manOfTheMatchResult = list
            
            if list.count > 0 {
                
                let vc = StoryboardScene.Play.manOfTheMatchNewViewController.instantiate()
                vc.modalPresentationStyle = .custom
                vc.manOfTheMatchResult = manOfTheMatchResult
                ez.topMostVC?.presentVC(vc)
            }
            
  
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
           // Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
     func getHomeData() {
        
//        
//        if isContactSynced == false{
//            
//            self.syncContacts()
//            
//        }
        
        
//        isFetching = true
//        
//        if pageNo == 1 && Utility.shared.guestLogin() == false && isFromNewUserSignUp == false {
//            _ = await apiProfileForcePopupCheck()
//        }
        
        self.view.viewWithTag(9)?.removeFromSuperview()
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
      
       // let json = convertArrayIntoJson(array: page)
         let uniqueDeviceId = UIDevice.current.getUUID()
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        APIManager.shared.request(with: DiscoverPlayerEndPoint.appDefaultData(deviceId: uniqueDeviceId), completion: { [weak self] (response) in
            
            DispatchQueue.main.async { [weak self] in
                self?.handleDiscoverDataResponse(response: response)
                self?.shouldShowLoader = false
                //self?.isFetching = false
            }
            
        }, loader: false)
        
    }
    
    func handleDiscoverDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            
            
            guard let sideMenuData = data  as? SideMenuModel else {return}
            
            guard let menuModel: MenuUserData = sideMenuData.data else {return}
            
            UserSingleton.shared.menuModal = menuModel
            
            guard let homeData = data as? DiscoverHomeData else {
                return
            }
            
            if (self.pageNo == 1){
                
                self.discoverhomeData = homeData
                UserSingleton.shared.discoverhomeData = self.discoverhomeData
                
               // self.isFirstTime = false
                self.setConstants(homeData: homeData)
                self.checkPopups()
                
            }
            
          //  self.setTableData(homeData: homeData)

            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
        
    }
    
    func checkPopups(){
        
        debugPrint("came from notification",UserSingleton.shared.isCameFromNotification)
        debugPrint("is show promo",UserSingleton.shared.isShowPromo)
        
        if (UserSingleton.shared.isCardChangedFromEditProfile){
            UserSingleton.shared.isCardChangedFromEditProfile = false
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = .cardChangedSuccess
          //  vc.delegate = self
            ez.topMostVC?.presentVC(vc)
            
        }else if (UserSingleton.shared.subcribtionBrought != nil){
            
           // openSubscribtionCongratulations()
            UserSingleton.shared.subcribtionBrought = nil

            
        }else if (UserSingleton.shared.confirmProfilePopupData != nil){
            
            let vc = StoryboardScene.MarketPlace.profileForcePopupViewController.instantiate()
            vc.popUpType = .campRegisterConfirmDetails
         //   vc.delegate = self
            vc.profilePopupData = UserSingleton.shared.confirmProfilePopupData
            ez.topMostVC?.presentVC(vc)
            UserSingleton.shared.confirmProfilePopupData = nil

        }else if (self.discoverhomeData?.survey?._id != nil && UserSingleton.shared.isShowSurvey){
            
            UserSingleton.shared.isShowSurvey = false
           // self.openSurvay(survey: self.discoverhomeData?.survey)
            
            
        }else if (self.discoverhomeData?.promo?._id != nil && UserSingleton.shared.isCameFromNotification == false && UserSingleton.shared.isShowPromo){
            
            UserSingleton.shared.isShowPromo = false

          //  self.openPromo(data: self.discoverhomeData?.promo)
            
        }else if (UserSingleton.shared.popupVoteData != nil && UserSingleton.shared.isShowVoteManOfMatch && ^UserSingleton.shared.popupVoteData?.count > 0) && UserSingleton.shared.isCameFromNotification == false{
            
            UserSingleton.shared.isShowVoteManOfMatch = false
           // self.openVoteManOfTheMatch(games: UserSingleton.shared.popupVoteData ?? [])
            
        }
        
        UserSingleton.shared.isCameFromNotification = false
    }
    
    func setConstants(homeData:DiscoverHomeData){
        
//        UserSingleton.shared.adsViewedId = [:] //caching list of discover ads viewed ids here we are resetting again on every discover api hit
      //  gameCount = ^homeData.constants?.gameCount
      //  self.isWorkoutEnabled = ^homeData.constants?.showWorkouts
       // self.btnLiveGames?.isHidden = !(GLiveConstants.isGliveEnabled && ^self.discoverhomeData?.gliveGames)
        UserSingleton.shared.expandLookingFor = ^homeData.constants?.expandLookingFor
        UserSingleton.shared.isGliveEnabled = ^homeData.constants?.gliveGames
        UserSingleton.shared.isWorkOutEnabled = ^homeData.constants?.showWorkouts
        UserSingleton.shared.isTryoutEnabled = true//homeData.showTryOut
        UserSingleton.shared.isPhoneRequiredPopup = ^homeData.constants?.gamePopup
        UserSingleton.shared.isConfirmDetails = ^homeData.constants?.skip
        UserSingleton.shared.isHideRating = ^homeData.constants?.hideRating
        UserSingleton.shared.isSummaryRating = ^homeData.constants?.summaryRating
        UserSingleton.shared.vatPercent = ^homeData.constants?.vatPercent
        UserSingleton.shared.isAcademiesEnabled = ^homeData.constants?.showAcademy
        UserSingleton.shared.isShowFieldsInDiscover = ^homeData.constants?.showFields
        UserSingleton.shared.isShowMarketPlaceInDiscover = ^homeData.constants?.showMarket
        UserSingleton.shared.sampleSummarCampVideo = ^homeData.constants?.sampleVideoSummerCamp
     //   self.showAcademy = ^homeData.constants?.showAcademy
     //   self.redDotChatSupport.isHidden = (^homeData.constants?.firstSupport) == false
        UserSingleton.shared.isShowSurvey = homeData.survey?._id != nil
        UserSingleton.shared.isShowPromo = homeData.promo?._id != nil
     //   self.grintaPlusIconDiscover.isHidden = UserSingleton.shared.isGrintafyPlus == false
    }
    
    
    
    func getFixturePlayApi() {
        if firstTimeApi == false{
            firstTimeApi = true
            if pagination == false{
                if !playFixtureResult.isEmpty, totalCount <= playFixtureResult.count {
                    return
                }
                var apiRouter :Router?
                let gameType = UserDefaults.standard.value(forKey: "FixtureGameType") as? String
                let upcomingType = UserDefaults.standard.value(forKey: "FixtureUpcomingType") as? String
                if gameType == nil && upcomingType == nil || gameType == "" && upcomingType == "" {
                    apiRouter = HomeEndPoint.getFixturePlay(pageNo: pageNo, type: "", subType: "")
                }else if gameType != "" && upcomingType != ""{
                    apiRouter = HomeEndPoint.getFixturePlay(pageNo: pageNo, type: gameType ?? "", subType: upcomingType ?? "")
                }else if gameType != ""{
                    apiRouter = HomeEndPoint.getFixturePlay(pageNo: pageNo, type: gameType ?? "", subType: "")
                }else if upcomingType != ""{
                    apiRouter = HomeEndPoint.getFixturePlay(pageNo: pageNo, type: "", subType: upcomingType ?? "")
                }
                if let routerr = apiRouter{
                    APIManager.shared.request(with: routerr, completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleFixturePlayResponse(response: response)
                        
                    }, loader: (pageNo == 1))
                }
                
            }else{
                if pagination == true{
                    //                APIManager.shared.request(with: HomeEndPoint.getFixturePlay(pageNo: pageNo), completion: { [weak self] (response) in
                    //                    //  self?.isLoadingMoreData = false
                    //                    self?.handleFixturePlayResponse(response: response)
                    //
                    //                }, loader: (pageNo == 1))
                    //                }
                }
            }
        }
    }
    
    func getFixtureNextPlayApi() {
        
        var apiRouter :Router?
        let gameType = UserDefaults.standard.value(forKey: "FixtureGameType") as? String
        let upcomingType = UserDefaults.standard.value(forKey: "FixtureUpcomingType") as? String
        if gameType == nil && upcomingType == nil{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: 10, type: "", subType: "")
        }else if gameType != "" && upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: 10, type: gameType ?? "", subType: upcomingType ?? "")
        }else if gameType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: 10, type: gameType ?? "", subType: "")
        }else if upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: 10, type: "", subType: upcomingType ?? "")
        }
        
        if let routerr = apiRouter{
            APIManager.shared.request(with: routerr, completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleFixtureNextPlayResponse(response: response)
                
            }, loader: (pageNo == 1))
        }
            
       
    }
    
    
    func getFixtureNextUpcomingPastPlayApi() {
        
        var apiRouter :Router?
        let gameType = UserDefaults.standard.value(forKey: "FixtureGameType") as? String
        let upcomingType = UserDefaults.standard.value(forKey: "FixtureUpcomingType") as? String
        if gameType == nil && upcomingType == nil{
            apiRouter = HomeEndPoint.getFixturePlayNext1(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, pastReceived: pastReceived, pastWant: 10 - upcomingRemaining, type: "", subType: "")
        }else if gameType != "" && upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext1(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, pastReceived: pastReceived, pastWant: 10 - upcomingRemaining, type: gameType ?? "", subType: upcomingType ?? "")
        }else if gameType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext1(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, pastReceived: pastReceived, pastWant: 10 - upcomingRemaining, type: gameType ?? "", subType: "")
        }else if upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext1(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, pastReceived: pastReceived, pastWant: 10 - upcomingRemaining, type: "", subType: upcomingType ?? "")
        }
        
        if let routerr = apiRouter{
            APIManager.shared.request(with: routerr, completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleFixtureNextPlayResponse(response: response)
            }, loader: (pageNo == 1))
        }
    }
    
    func getFixtureNextUpcomingWantPlayApi() {
        var apiRouter :Router?
        let gameType = UserDefaults.standard.value(forKey: "FixtureGameType") as? String
        let upcomingType = UserDefaults.standard.value(forKey: "FixtureUpcomingType") as? String
        if gameType == nil && upcomingType == nil{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, type: "", subType: "")
        }else if gameType != "" && upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, type: gameType ?? "", subType: upcomingType ?? "")
        }else if gameType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, type: gameType ?? "", subType: "")
        }else if upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext(upcomingReceived: upcomingReceived, upcomingWant: upcomingRemaining, type: "", subType: upcomingType ?? "")
        }
        
        if let routerr = apiRouter{
            APIManager.shared.request(with: routerr, completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleFixtureNextPlayResponse(response: response)
                
            }, loader: (pageNo == 1))
        }
       
    }
    
    
    func getFixturePastRecievePlayApi() {
        
        var apiRouter :Router?
        let gameType = UserDefaults.standard.value(forKey: "FixtureGameType") as? String
        let upcomingType = UserDefaults.standard.value(forKey: "FixtureUpcomingType") as? String
        if gameType == nil && upcomingType == nil{
            apiRouter = HomeEndPoint.getFixturePlayNext2(pastReceived: pastReceived, pastWant: 10, type: "", subType: "")
        }else if gameType != "" && upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext2(pastReceived: pastReceived, pastWant: 10, type: gameType ?? "", subType: upcomingType ?? "")
        }else if gameType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext2(pastReceived: pastReceived, pastWant: 10, type: gameType ?? "", subType: "")
        }else if upcomingType != ""{
            apiRouter = HomeEndPoint.getFixturePlayNext2(pastReceived: pastReceived, pastWant: 10, type: "", subType: upcomingType ?? "")
        }
        if let routerr = apiRouter{
            APIManager.shared.request(with: routerr, completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleFixtureNextPlayResponse(response: response)
                
            }, loader: (pageNo == 1))
        }
    }
        
        func handleFixturePlayResponse(response: Response) {
            switch response {
            case .success(let data):
                guard let fixtureData = data as? FixturePlayData, let list = fixtureData.list, let givenlist = fixtureData.given , let countLists = fixtureData.count else {
                    if pageNo > 1 {
                        pageNo -= 1
                    }
                    return
                }
               
                upcomingReceived += givenlist.upcoming ?? 0
                pastReceived +=  givenlist.past ?? 0

                self.pagination = false
                if pageNo == 1{
                    //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                    totalCount = list.count
                    totalUpcoming = countLists.upcoming ?? 0
                    totalPast = countLists.past ?? 0
                    
                    totalInviteCount = countLists.invited ?? 0
                    totalRequestCount = countLists.requested ?? 0
                    totalPaymentCount = countLists.paymentPending ?? 0
                    
                    if countLists.invited ?? 0 == 0 || countLists.invited ?? 0 == 1  {
                        lblInvite?.text = "Invite".localized + " \(countLists.invited ?? 0)"
                    }else{
                        lblInvite?.text = "Invitess".localized + " \(countLists.invited ?? 0)"
                    }
                    
                    if countLists.requested ?? 0 == 0 || countLists.requested ?? 0 == 1  {
                        lblRequest?.text = "Request".localized + " \(countLists.requested ?? 0)"
                    }else{
                        lblRequest?.text = "Requests".localized + " \(countLists.requested ?? 0)"
                    }
                    
                    if countLists.paymentPending ?? 0 == 0 || countLists.paymentPending ?? 0 == 1  {
                        lblPayment?.text = "Payment".localized + " \(countLists.paymentPending ?? 0)"
                    }else{
                        lblPayment?.text = "Payments".localized + " \(countLists.paymentPending ?? 0)"
                    }

                    if list.isEmpty{
                        if alreadyPlaceholderAdded == false{
                            alreadyPlaceholderAdded = true
                            let customTOdayData = fixtureListData()
                            let date = Date().dateToString(format: Keys.datefullFormat.rawValue)
                            customTOdayData?.eventTime = date
                            customTOdayData?.type = "today"
                            if let todayDateDataa = customTOdayData{
                                playFixtureResult.append(todayDateDataa)
                            }
                        }
                    }else{
                        let date = Date().dateToString(format: Keys.dateFormat.rawValue)
                        
                        let date12 = date.stringToFullDateFormat()
                        
                        
                        playFixtureResult = playFixtureResult + list

                        var containCurrentDate = false
                        var insertPosition = -1
                        
                        for (index11 , value11) in list.enumerated(){
                            if date == list[index11].eventTime?.stringToFullDateFormat().dateToString(format: Keys.dateFormat.rawValue){
                                containCurrentDate = true
                                break
                            }
                            
                            guard let dateGetServer = list[index11].eventTime?.stringToFullDateFormat() else { return }
                            
                            if dateGetServer < date12 {
                                insertPosition = index11
                                break
                            }
                            
                        }
                        
                        if containCurrentDate == false && insertPosition != -1{
                            let customTOdayData = fixtureListData()
                            let date1 = Date().dateToString(format: Keys.datefullFormat.rawValue)
                            customTOdayData?.eventTime = date1
                            customTOdayData?.type = "today"
                            if let todayDateDataa = customTOdayData{
                                if alreadyPlaceholderAdded == false{
                                    alreadyPlaceholderAdded = true
                                    playFixtureResult.insert(todayDateDataa, at: insertPosition)
                                    
                                }
                               // playFixtureResult.append(todayDateDataa)
                            }
                        }
                        
                     /*   if date != list[0].eventTime?.stringToFullDateFormat().toString(format: Keys.dateFormat.rawValue){
                            let customTOdayData = fixtureListData()
                            let date1 = Date().dateToString(format: Keys.datefullFormat.rawValue)
                            customTOdayData?.eventTime = date1
                            customTOdayData?.type = "today"
                            if let todayDateDataa = customTOdayData{
                                playFixtureResult.append(todayDateDataa)
                            }
                        } */
                    }

                 //   dataSource?.items = playFixtureResult
                    
                    upcomingRemaining = totalUpcoming - upcomingReceived
                    pastRemaining = totalPast - pastReceived
                    
                    tableViewGameDetail.reloadData()
                    pullControl.endRefreshing()
                    //  }
                }else{
                    totalCount = totalCount + list.count
                    upcomingRemaining = totalUpcoming - upcomingReceived
                    pastRemaining = totalPast - pastReceived
                    
                    let date = Date().dateToString(format: Keys.dateFormat.rawValue)
                    
                    let date12 = date.stringToFullDateFormat()
                    
                    
                    playFixtureResult = playFixtureResult + list

                    var containCurrentDate = false
                    var insertPosition = -1
                    
                    for (index11 , value11) in list.enumerated(){
                        
                        if date == list[index11].eventTime?.stringToFullDateFormat().dateToString(format: Keys.dateFormat.rawValue){
                            containCurrentDate = true
                            break
                        }
                        
                        guard let dateGetServer = list[index11].eventTime?.stringToFullDateFormat() else { return }
                        
                        if dateGetServer < date12 {
                            insertPosition = index11
                            break
                        }
                        
                    }
                    
                    if containCurrentDate == false && insertPosition != -1{
                        if alreadyPlaceholderAdded == false{
                            let customTOdayData = fixtureListData()
                            let date1 = Date().dateToString(format: Keys.datefullFormat.rawValue)
                            customTOdayData?.eventTime = date1
                            customTOdayData?.type = "today"
                            if let todayDateDataa = customTOdayData{
                                self.alreadyPlaceholderAdded = true
                                playFixtureResult.insert(todayDateDataa, at: insertPosition)
                                
                                // playFixtureResult.append(todayDateDataa)
                            }
                        }
                    }
 
                  //  playFixtureResult = playFixtureResult + list
                    tableViewGameDetail.reloadData()
                    pullControl.endRefreshing()
               }
                
                
                if (upcomingRemaining == 0 && pastRemaining == 0){
                    tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
                }else{
                    tableViewGameDetail.switchRefreshFooter(to: .normal)
                }
                
//                if list.isEmpty{
//                    //    tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
//                }else{
//                   //tableViewGameDetail.switchRefreshFooter(to: .normal)
//                }
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                        self?.pageNo += 1
                        self?.pagination = true
                        if (self?.upcomingRemaining ?? 0 >= 10) {
                            self?.getFixtureNextPlayApi()
                        }else if self?.upcomingRemaining ?? 0 > 0 && self?.upcomingRemaining ?? 0 < 10{
                            if (self?.pastRemaining ?? 0 > 0){
                                self?.getFixtureNextUpcomingPastPlayApi()
                            }else{
                                self?.getFixtureNextUpcomingWantPlayApi()
                            }
                        }else  if (self?.pastRemaining ?? 0 > 0){
                            self?.getFixturePastRecievePlayApi()
                        }else{
                            self?.tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
                        }
                        
                        //                                    if(upcomingRemaining > 0 && upcomingRemaining < 10 ){
                        //                                          if(pastRemaining > 0){
                        //                //                             GET /player/v2/fixture?upcomingReceived=10&upcomingWant=10&pastReceived=0&pastWant=10
                        //                //                                 response: { list:[..past], given:{upcoming:5,past:5} }
                        //                                          }else{
                        //                                            // GET /player/v2/fixture?upcomingReceived=10&upcomingWant=upcomingRemaining
                        //                                          }
                        //                                        }
                        //
                        //                                    if(upcomingRemaining <= 0 && pastRemaining > 0){
                        //                //                            GET /player/v2/fixture?pastReceived=5&pastWant=10
                        //                //                                    response: { list:[..past], given:{upcoming:0,past:10} }
                        //      }
                        
                        
                        
                        
                        
                        
                        
                    }
                }
                
            case .failure(let str, _):
                if pageNo > 1 {
                    pageNo -= 1
                }
             //   Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }
    
    func handleFixtureNextPlayResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let fixtureData = data as? FixturePlayData, let list = fixtureData.list, let givenlist = fixtureData.given else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            upcomingReceived += givenlist.upcoming ?? 0
            pastReceived +=  givenlist.past ?? 0

                totalCount = totalCount + list.count
                upcomingRemaining = totalUpcoming - upcomingReceived
                pastRemaining = totalPast - pastReceived
                playFixtureResult = playFixtureResult + list
                tableViewGameDetail.reloadData()
           
            
            
            if (upcomingRemaining == 0 && pastRemaining == 0){
                tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewGameDetail.switchRefreshFooter(to: .normal)
            }
            
//                if list.isEmpty{
//                    //    tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
//                }else{
//                   //tableViewGameDetail.switchRefreshFooter(to: .normal)
//                }
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    if (self?.upcomingRemaining ?? 0 >= 10) {
                        self?.getFixtureNextPlayApi()
                    }else if self?.upcomingRemaining ?? 0 < 1 && self?.upcomingRemaining ?? 0 < 9{
                        if (self?.pastRemaining ?? 0 > 0){
                            self?.getFixtureNextUpcomingPastPlayApi()
                        }else{
                            self?.getFixtureNextUpcomingWantPlayApi()
                        }
                    }else  if (self?.pastRemaining ?? 0 > 0){
                        self?.getFixturePastRecievePlayApi()
                    }
                    
                    //                                    if(upcomingRemaining > 0 && upcomingRemaining < 10 ){
                    //                                          if(pastRemaining > 0){
                    //                //                             GET /player/v2/fixture?upcomingReceived=10&upcomingWant=10&pastReceived=0&pastWant=10
                    //                //                                 response: { list:[..past], given:{upcoming:5,past:5} }
                    //                                          }else{
                    //                                            // GET /player/v2/fixture?upcomingReceived=10&upcomingWant=upcomingRemaining
                    //                                          }
                    //                                        }
                    //
                    //                                    if(upcomingRemaining <= 0 && pastRemaining > 0){
                    //                //                            GET /player/v2/fixture?pastReceived=5&pastWant=10
                    //                //                                    response: { list:[..past], given:{upcoming:0,past:10} }
                    //      }
                    
                    
                    
                    
                    
                    
                    
                }
            }
            
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
           // Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
}



extension NewGameFixtureDetailPlayTabVC:UpComingBookingViewControllerDelegate,myBookingTableViewCellDelegate,fieldRatingViewControllerDelegate{
    
    func openRatingFieldVc(model: MyBookingsList?) {
        
        self.openFieldRatingVc(isFromMyBooking: true, model: model)
        
    }
    
    func UpdateBookingModel(model: MyBookingsList?) {
        
        if (self.dataSource?.items?.firstIndex(where: {($0 as? MyBookingsList)?._id == model?._id})) != nil{
            
            self.dataSource?.items?.forEach({ item in
                
                if (^(item as? MyBookingsList)?.fieldId == ^model?._id){
                    
                    (item as? MyBookingsList)?.rating = model?.rating
                  
                }
                
            })
            
            self.tableViewGameDetail?.reloadData()
            
            
        }
        
    }
    
    func UpdateBookingModel() {
//        self.apiMyBookings()
    }
    
    func updatedBookingFieldData() {
        
//        self.apiMyBookings()
        
    }
    
    func updatedBookingFieldData(model: MyBookingsList?) {
        
        if let index = self.dataSource?.items?.firstIndex(where: {($0 as? MyBookingsList)?._id == model?._id}){
            
            self.dataSource?.items?[index] = model as Any
            //self.tableViewGameDetail?.reloadItems(at: [IndexPath.init(item: index, section: 0)])
            self.tableViewGameDetail?.reloadRows(at: [IndexPath.init(item: index, section: 0)], with: .automatic)
            
        }
        
    }
    
    func cancelBooking(model: MyBookingsList?) {
        
        if let index = self.dataSource?.items?.firstIndex(where: {($0 as? MyBookingsList)?._id == model?._id}){
            
            self.dataSource?.items?.remove(at: index)
            self.tableViewGameDetail?.reloadData()
            
        }
        
    }
    
}

extension NewGameFixtureDetailPlayTabVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return playFixtureResult.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if playFixtureResult.count > 0{
            let fixture = playFixtureResult[indexPath.row]
            let dataaType = playFixtureResult[indexPath.row].type
            
            if dataaType == "game"{
                if let cell = tableView.dequeueReusableCell(withIdentifier: GamesTVCell.className, for: indexPath) as? GamesTVCell{
                    cell.type = "fixture"
                    cell.selectionStyle = .none
                    cell.comeFromFixture = "fixture"
                    let games = playFixtureResult[indexPath.row].gameId
                    cell.lblFixtureDate.text = fixture.eventTime?.stringToFullDateFormatForChat().toString(format: "dd-MM-YYYY EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)//stringToFullDateFormat().toString(format: "dd-MM-YYYY EEEE")
                    if games?.friends?.count == 0 || games?.friends == nil {
                        cell.stackViewJoinee.isHidden = true
                        cell.viewJoineeFriendHeghtConstraint.constant = 0
                        cell.stackJoineeBottomConstraint.constant = 10
                        cell.belowViewHeight.constant = 70 + 30
                        if games?.captainVsCaptain == true || games?.captainSet == true{
                            self.dataSource?.cellHeight = 346
                            //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                            //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                        }else{
                            self.dataSource?.cellHeight = 229
                            //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                            //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                        }
                    }else if games?.joinedCount == 0{
                        cell.stackViewJoinee.isHidden = true
                        cell.viewJoineeFriendHeghtConstraint.constant = 0
                        cell.stackJoineeBottomConstraint.constant = 10
                        cell.belowViewHeight.constant = 70 + 30
                        if games?.captainVsCaptain == true || games?.captainSet == true{
                            self.dataSource?.cellHeight = 346
                            //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                            //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                        }else{
                            self.dataSource?.cellHeight = 229
                            //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                            //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                        }
                    }else{
                        cell.stackViewJoinee.isHidden = false
                        cell.viewJoineeFriendHeghtConstraint.constant = 24
                        cell.stackJoineeBottomConstraint.constant = 16
                        cell.belowViewHeight.constant = 104 + 40
                        if games?.captainVsCaptain == true || games?.captainSet == true{
                            self.dataSource?.cellHeight = 380
                            //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                            //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                        }else{
                            self.dataSource?.cellHeight = 263
                            //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                            //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                        }
                    }
                    cell.item = games
                    
                    let gameData = playFixtureResult[indexPath.row].gameId
                    cell.btnShare.tag = indexPath.row
                    cell.clouserGameShare = {[self] tag in
                  //      guard let gameData = games else {return}
                        GIFLoader.shared.showGIFLoaderXib()
                        let gameData = playFixtureResult[tag].gameId
                        let date = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        let time = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        
                        let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData?.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData?.title) \n التاريخ و الوقت: \(^date) \(^gameData?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                        
                        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData?.title) \n Date & Time: \(^date) \(^gameData?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                        
                        let msg = self.getShareMessage(title: ^gameData?.title, date: ^date, time: ^time,type:"tryout")
                        
                        let text = L102Language.isSpanish ? spanishMsg : msg
                        
                //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                        self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData?._id, txt: ^text)
                    }
                    
                    
                    return cell
                }
            }else if dataaType == "upcomingBooking"{
                if let cell = tableView.dequeueReusableCell(withIdentifier: PastAndUpcomingTVCell.className, for: indexPath) as? PastAndUpcomingTVCell{
                    cell.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormatForChat().toString(format: "dd-MM-YYYY EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)//stringToFullDateFormat().toString(format: "dd-MM-YYYY EEEE")
                    cell.selectionStyle = .none
                    let item = playFixtureResult[indexPath.row].bookingId
                    cell.configureCell(isPastBooking: false, item: item)
                    cell.delegate = self
                    return cell
                }
            }else if dataaType == "pastBooking"{
                if let cell = tableView.dequeueReusableCell(withIdentifier: PastAndUpcomingTVCell.className, for: indexPath) as? PastAndUpcomingTVCell{
                    cell.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormatForChat().toString(format: "dd-MM-YYYY EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)//stringToFullDateFormat().toString(format: "dd-MM-YYYY EEEE")
                    cell.selectionStyle = .none
                    let item = playFixtureResult[indexPath.row].bookingId
                    cell.configureCell(isPastBooking: true, item: item)
                    cell.delegate = self
                    return cell
                }
            }else if dataaType == "tryout"{
                if let cell = tableView.dequeueReusableCell(withIdentifier: TryoutTVCell.className, for: indexPath) as? TryoutTVCell{
                    cell.selectionStyle = .none
                    cell.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormatForChat().toString(format: "dd-MM-YYYY EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)//stringToFullDateFormat().toString(format: "dd-MM-YYYY EEEE")
                    let tryout = playFixtureResult[indexPath.row].tryOutId
                    cell.type = "fixture"
                    cell.item = tryout
                    
                    cell.clouserTryoutShare = {
                  //      guard let gameData = games else {return}
                        GIFLoader.shared.showGIFLoaderXib()
                        let date = tryout?.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        
                        let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                        let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                        
                        let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                        
                        let msg = self.getShareMessage(title: ^tryout?.title, date: ^date, time: ^tryout?.time,type:"tryout")
                        
                        let text = L102Language.isSpanish ? spanishMsg : msg
                        
                //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                        self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryout?._id, txt: ^text)
                    }
                    
                    
                    
                    return cell
                }
            }else if dataaType == "camp"{
                if let cell = tableView.dequeueReusableCell(withIdentifier: CampFixtureTVCell.className, for: indexPath) as? CampFixtureTVCell{
                    cell.selectionStyle = .none
                    cell.lblCampFixtureDate.text = fixture.eventTime?.stringToFullDateFormatForChat().toString(format: "dd-MM-YYYY EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)//stringToFullDateFormat().toString(format: "dd-MM-YYYY EEEE")
                    let campData = playFixtureResult[indexPath.row].campId
                    cell.object = campData
                    return cell
                }
            }else if dataaType == "voting"{
                if let cell = tableView.dequeueReusableCell(withIdentifier: FixturerNewVotingTVCell.className, for: indexPath) as? FixturerNewVotingTVCell{
                    cell.selectionStyle = .none
                    cell.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormatForChat().toString(format: "dd-MM-YYYY EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)//stringToFullDateFormat().toString(format: "dd-MM-YYYY EEEE")
                    let fixture = playFixtureResult[indexPath.row].gameId
                    cell.item = fixture
                    return cell
                }
            }else if dataaType == "today"{
                if let cell = tableView.dequeueReusableCell(withIdentifier: FixtureTVCell.className, for: indexPath) as? FixtureTVCell{
                    cell.selectionStyle = .none
                    cell.lblDate.text = fixture.eventTime?.stringToFullDateFormatForChat().toString(format: "dd-MM-YYYY EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)//stringToFullDateFormat().toString(format: "dd-MM-YYYY EEEE")
                    cell.checkGameAction = { tag in
                        //self.checkGame?(value)
                        if UserSingleton.isClubAccount == false{
                            
                            if Utility.shared.guestLogin() {
                                Utility.shared.showGuestLoginPopUp()
                                return
                            }
                            if tag == 0 {
                                let vc = StoryboardScene.Play.newPlayViewController.instantiate()
                                self.pushVC(vc)
                            }else{
                                if !(^UserSingleton.shared.menuModal?.dataEnter){
                                    
                                    // Add your desired action here
                                    let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
                                    vc.block = { [weak self] in
                                        let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                                        ez.topMostVC?.pushVC(vc)
                                    }
                                    ez.topMostVC?.pushVC(vc)
                                    
                                }else{
                                    let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
                                    ez.topMostVC?.pushVC(vc)
                                }
                            }
                        }else{
                            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                            vc.isFromTryout = true
                            vc.modalPresentationStyle = .fullScreen
                            ez.topMostVC?.presentVC(vc)
                           // self.pushVC(vc)
                        }
                    }
                    // let fixture = playFixtureResult[indexpath!.row].gameId
                    //cell?.item = fixture
                    return cell
                }
            }
        }
        
        //        if let cell = tableView.dequeueReusableCell(withIdentifier: GamesTVCell.className, for: indexPath) as? GamesTVCell{
        //            return cell
        //        }
        return UITableViewCell()
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if playFixtureResult.count > 0 {
            var idManaged = ""
            let dataaType = playFixtureResult[indexPath.row].type
            if dataaType == "game" || dataaType == "tryout" || dataaType == "voting" {
             //   let vc = R.storyboard.play.gameDetailPlayerViewController()!
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                let games = playFixtureResult[indexPath.row].gameId
                idManaged = games?._id ?? ""
                vc.titleText = "Game Detail".localized
                if dataaType == "tryout"{
                    let tryoutt = playFixtureResult[indexPath.row].tryOutId
                    idManaged = tryoutt?._id ?? ""
                    vc.titleText = "Tryout Detail".localized
                }
                vc.controllerTypee = "NewSearchResultsVC"
                vc.gameId = idManaged
                self.pushVC(vc)
            }else if dataaType == "upcomingBooking"{
                let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
                vc.bookingData = playFixtureResult[indexPath.row].bookingId
                vc.isPast = false
                vc.delegate = self
                self.pushVC(vc)
                
            }else if dataaType == "pastBooking"{
                let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
                vc.bookingData = playFixtureResult[indexPath.row].bookingId
                vc.isPast = true
                vc.delegate = self
                self.pushVC(vc)
            }else if dataaType == "camp"{
                let vc = StoryboardScene.ClubV2.clubCampDetailVc.instantiate()
                vc.campId = playFixtureResult[indexPath.row].campId?._id
                ez.topMostVC?.pushVC(vc)
            }
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if playFixtureResult.count > 0 {
            let dataaType = playFixtureResult[indexPath.row].type
            if dataaType == "game"{
                let games = playFixtureResult[indexPath.row].gameId
                if games?.friends?.count == 0 || games?.friends == nil {
                    if games?.captainVsCaptain == true || games?.captainSet == true{
                        return 346 + 40 + 40
                    }else{
                        return 229 + 40 + 40
                    }
                }else if games?.joinedCount == 0{
                    if games?.captainVsCaptain == true || games?.captainSet == true{
                        return 346 + 40 + 40
                    }else{
                        return 229 + 40 + 40
                    }
                }else{
                    if games?.captainVsCaptain == true || games?.captainSet == true{
                        return 380 + 40 + 40
                    }else{
                        return 263 + 40 + 40
                    }
                }
            }else if dataaType == "upcomingBooking" || dataaType == "pastBooking"{
                return 268
            }else if dataaType == "tryout"{
                return 257//217
            }else if dataaType == "camp"{
                return 250
            }else if dataaType == "voting"{
                return 189
            }else if dataaType == "today"{
                return 161
            }
        }
        return 0
    }
    
    
 /*   func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
            let view = GameFixtureHeaderView.instanceFromNib()
            //view.imgFilter.isHidden = false
        //    view.lblTitle?.text = "\(totalCount)" + " Games found for you"
//            view.redirectTofilter = { [weak self] in
//                let vc = StoryboardScene.Play.gamePlayerFilterVc.instantiate()
//                vc.delegate = self
//                vc.type = NewPlayType.games
//                if let ff = self?.isFilterApplied{
//                    vc.isFilterApplied = ff
//                }
//                vc.minPrice = self?.minPrice ?? 0.0
//                vc.maxPrice = self?.maxPrice ?? 0.0
//                vc.minDistance = self?.minDistance ?? 0.0
//                vc.maxDistance = self?.maxDistance ?? 0.0
//                vc.minAge = self?.minAge ?? 0.0
//                vc.maxAge = self?.maxAge ?? 0.0
//                vc.paymentType = self?.paymentType ?? ""
//                vc.gameType = self?.gameType ?? ""
//                self?.pushVC(vc)
//            }
            return view
       
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 124
    } */
    
}
