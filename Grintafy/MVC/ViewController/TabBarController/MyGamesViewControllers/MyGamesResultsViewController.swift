//
//  CreatedViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 22/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol MyGamesResultsViewControllerDelegate {
    func updateGameListModel()
}

extension Bool {
    var intValue: Int {
        return self ? 1 : 0
    }
}

class MyGamesResultsViewController: BaseViewController , MyGamesCreatedDelegate , MyGamesTableDelegate , GameDetailViewControllerDelegate {
    
    //MARK: - Outlets
    @IBOutlet weak var tblViewMyGamesCreated: UITableView!
    @IBOutlet weak var viewMyGamesHeader: UIView!
    
    @IBOutlet weak var lblVCTitle: UILabel!
    @IBOutlet weak var viewBackgroundPlaceholder: UIView!
    @IBOutlet weak var lblPlaceholderText: UILabel!
    @IBOutlet weak var btnDiscoverGame: UIButton!
    @IBOutlet weak var btnCreateGame: UIButton!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    @IBOutlet weak var tableViewUpcominGame: UITableView!
    
    //MARK: - Properties
    var createdGamesModel   : (isCreatedGames   : Bool? , createdGamesModel   : [DiscoverGameData]?)
    var upcomingGamesModel  : (isUpcomingGames  : Bool? , upcomingGamesModel  : [DiscoverGameData]?)
    var requestedGamesModel : (isRequestedGames : Bool? , requestedGamesModel : [DiscoverGameData]?)
    var requestGamesModel   : (isRequestGames   : Bool? , requestGamesModel   : [DiscoverGameData]?)
    var playedGamesModel    : (isPlayedGames    : Bool? , playedGamesModel    : [DiscoverGameData]?)
    
    var gameSectionType : GameSectionType?
    var myGamesDataSource : TableViewDataSource?
    var arrMyGames = [Any]()
    var delegate : MyGamesResultsViewControllerDelegate?
    var titleVC = String()
    var gametype = String()
    var isFromProfile = false
    var playerId = ""
    var pageNo = 1.0
    var totalCount = 0
    var isTryout = false
    var isExpiredTryouts = false
    var isFromFDL = false
    var clubId:String?
    
    var pagination = false
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var playGameResults = [GameDetailData]()
    var pullControl = UIRefreshControl()
    
        let disposeBag = DisposeBag()

         func setUpTheme() {

          /*  AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
            btnDiscoverGame.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            btnCreateGame.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)

            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))

                //            .bind({ $0.editProfileButtonTitleColor }, to: (lblAnyQuery.rx.textColor))
    //            .bind({ $0.editProfileButtonTitleColor }, to: (lblConnectWithUs.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblPlaceholderText.rx.textColor))

                .disposed(by: self.disposeBag) */


        }

    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
      //  setUpTheme()

        lblVCTitle.text = "Upcoming".localized //^titleVC
        lblNoDataTxt?.text = "No Results Found".localized
        tableViewUpcominGame.registerCell(GamesTVCell.className)
        
        let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
        pullControl.tintColor = .white
        pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
        tableViewUpcominGame.addSubview(pullControl) // not required when using UITableViewController
        
      //  self.viewMyGamesHeader.frame.size.height = 0.0
   //     self.headerRefresh()
      
    /*    switch gameSectionType {
        case .PlayedTryoutClubs:
          //  self.footerRefresh()
        //    apiTryoutHistory()
            
        default:
            
            if isFromProfile{
               // getUpcomingGamesData()
            }
            else{
                self.footerRefresh()
              //  getMyGamesData(pageNo: pageNo,shouldLoad: true)
                
            }
        }*/
        
       
     //   configureMyGamesCreatedTable(arr : arrMyGames)
        gamesTableViewSetup(arr: playGameResults)
        getGamePlayApi(type: "game")
    }
    
    @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {
        self.pageNo = 1
        self.pagination = false
        self.totalCount = 0
       // self.dataSource?.items = []
      //  myGamesDataSource?.items = []
        playGameResults.removeAll()
//        tableViewGameDetail.reloadData()
        self.getGamePlayApi(type: "game")

    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.tblViewMyGamesCreated.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            guard let self = self else{return}
            
            
            switch self.gameSectionType{
                
            case .PlayedTryoutClubs:
                
                //MARK:- Change title pullToRefresh
                print(self.totalCount)
                if self.arrMyGames.count < self.totalCount{
                    self.pageNo += 1.0
                }else{
                    self.tblViewMyGamesCreated.switchRefreshFooter(to: .normal)
                    return
                }
               
                self.apiTryoutHistory()
                
            default:
                
                //MARK:- Change title pullToRefresh
                print(self.totalCount)
                if self.arrMyGames.count < self.totalCount{
                    self.pageNo += 1.0
                }else{
                    self.tblViewMyGamesCreated.switchRefreshFooter(to: .normal)
                    return
                }
               
                self.getMyGamesData(pageNo: self.pageNo,shouldLoad:false)
            }
            
            
           
        }

    }
    
    //MARK: - Custom's Methods
    func openGameDetail (indexPath : IndexPath?  , item : Any?, gametype: String)  {
        
        
        if let gameType = gameSectionType , let indexPath = indexPath {
            
            switch gameType {
                
            case .Created :
                guard let item = item else {return}
                self.apiGetGameDetails(gameId: ^(item as? DiscoverGameData)?._id , gameType: gameType , isCreator: nil , viewController : self)
                
            case .Upcoming:
                guard let item = item else { return }
                let type = self.getGameType(keyType: ^(item as? DiscoverGameData)?.keyType)
                self.apiGetGameDetails(gameId: ^(item as? DiscoverGameData)?._id , gameType: ^gametype == "" ? type : gameType , isCreator: ^(item as? DiscoverGameData)?.isCreator ? "true" : "false" , viewController : self)
                
            case .Requested:
                guard let item = item else {return}
                self.apiGetGameDetails(gameId: ^(item as? GamesListData)?._id , gameType: gameType , isCreator: nil , viewController : self)
                
            case .Request:
                guard let item = item else {return}
                self.apiGetGameDetails(gameId: ^(item as? GamesListData)?._id , gameType: gameType , isCreator: nil , viewController : self)
                
            case .Played:
                guard let item = item else {return}
                self.apiGetGameDetails(gameId: ^(item as? DiscoverGameData)?._id , gameType: gameType , isCreator: nil , viewController : self)
                
            case .SendRequest:
                guard let item = item else {return}
                
                let type = self.getGameType(keyType: ^(item as? GamesListData)?.keyType)
                self.apiGetGameDetails(gameId: ^(item as? GamesListData)?._id , gameType: type , isCreator: nil , viewController : self)
                
            case .PendingPayment:
                
                guard let item = item else {return}
                self.apiGetGameDetails(gameId: ^(item as? GamesListData)?._id , gameType: nil , isCreator: nil , viewController : self)
                
                break
                
            case .PlayedTryoutClubs:
                guard let item = item else {return}
                self.apiGetGameDetails(gameId: ^(item as? DiscoverGameData)?._id , gameType: .Played , isCreator: nil , viewController : self)
                
            }
        }    
    }
    
    @IBAction func didTapDiscoverGames(_ sender: UIButton) {
        
//        let navVC = UINavigationController()
//        navVC.setNavigationBarHidden(true, animated: false)
//        
//        let vc = StoryboardScene.DiscoverGamesFields.discoverGamesViewController.instantiate()
//        vc.isTryout = false
//        
//        navVC.viewControllers = [vc]
//        navVC.modalPresentationStyle = .fullScreen
//        ez.topMostVC?.presentVC(navVC)
        
    }
    
    @IBAction func didTapCreateAGame(_ sender: Any) {
        
        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
        
        if (clubAccount){

            let navVC = UINavigationController()
            navVC.setNavigationBarHidden(true, animated: false)
            
            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
            vc.isFromTryout = true
            vc.isFromMyGamePlaceHolder = true
            navVC.viewControllers = [vc]
            navVC.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(navVC)
            
        }else{
            
            openCreateGame()
            
        }
    }
    
//    func openCreateGame(){
//
//        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
//
//        if (clubAccount){
//            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
//            vc.isFromTryout = true
//            self.pushVC(vc)
//
//        }else{
//
//            let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
//            self.pushVC(vc)
//
//        }
//    }
    
    //MARK: - Configure MyGamesCreated TableView
    func configureMyGamesCreatedTable(arr : [Any]?) {
        
        tblViewMyGamesCreated.contentInset = .init(top: 0, left: 0, bottom: 8, right: 0)
        
        myGamesDataSource = TableViewDataSource.init(items: arr, tableView: tblViewMyGamesCreated, cellIdentifier: CellIdentifiers.UpcomingGameDetailTableCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            guard let type  = self.gameSectionType else {return}
            
            switch type {
                
                
            case .SendRequest:
                
                guard let item = item as? GamesListData else{return}
                
                let cellObj = cell as? MyGamesTableViewCell
                self.viewMyGamesHeader.frame.size.height = 0.0
                cellObj?.item = item
                cellObj?.delegateShare = self
                let model = item
                
                //                cellObj?.btnGameAction?.isHidden = model.isCreator == 1
                
                if model.isCreator == 1{
                    cellObj?.btnGameAction?.setTitle("Details".localized, for: .normal)
                }
                else{
                    cellObj?.btnGameAction?.setTitle("Join".localized, for: .normal)
                }
                
                cellObj?.btnGameAction?.backgroundColor = .clear
                cellObj?.btnGameAction?.setTitleColor(UIColor.white, for: .normal)
                cellObj?.btnGameAction?.borderColor = .white
                
                
                
                
            case .Created :
                
                self.viewMyGamesHeader.frame.size.height = 0.0

                guard let cell = cell as? MyGamesCreatedTableViewCell else {return}
                
                cell.delegate = self
                themeService.rx
                    .disposed(by: self.disposeBag)

                cell.gameData = item as? DiscoverGameData
                
                cell.playerCountView?.maxValue = CGFloat(^(item as? DiscoverGameData)?.playersNeeded)
                cell.playerCountView?.selectedMaxValue = CGFloat(^(item as? DiscoverGameData)?.joined)
                
                
            case .Upcoming :
                
                self.viewMyGamesHeader.frame.size.height = 0.0

                guard let cell = cell as? UpcomingGameDetailTableCell , let item  = item as? DiscoverGameData else {return}
 
                cell.indexPath  = indexpath
                cell.item = item
                cell.delegateUpcoming = self
                cell.configureMapViewGameCell(model: item, indexPath: indexpath!)
                let title = (^(item.isCreator)) ? "Details".localized : item.keyType != 1 ? "Join".localized : "Withdraw".localized
                
                cell.btnGameOption?.setTitle(title, for: .normal)
//                cell.btnGameOption?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)

//                themeService.rx
//                    .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOption?.rx.borderColor)!))
//                    .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOption?.rx.backgroundColor)!))
//                    .disposed(by: self.disposeBag)
                
            case .Requested :
                
                guard let item = item as? GamesListData else{return}

                let cellObj = cell as? MyGamesTableViewCell
                self.viewMyGamesHeader.frame.size.height = 0.0
                cellObj?.delegateShare = self
                cellObj?.item = item
                cellObj?.gametype = self.gametype
                if item.status == "Pending"{
                    cellObj?.btnGameAction?.setTitle("Pending".localized, for: .normal)
                }else{
                    cellObj?.btnGameAction?.setTitle(item.status, for: .normal)
                }
                cellObj?.btnGameAction?.backgroundColor = .clear
                cellObj?.btnGameAction?.setTitleColor(UIColor.white, for: .normal)
                cellObj?.btnGameAction?.borderColor = .white
                
            case .Request,.PendingPayment :
            
                
                guard let item = item as? GamesListData else{return}

                let cellObj = cell as? MyGamesTableViewCell
                self.viewMyGamesHeader.frame.size.height = 0.0
                cellObj?.delegateShare = self
                cellObj?.gametype = self.gametype
                cellObj?.item = item
                cellObj?.btnGameAction?.setTitle("NeedAction".localized, for: .normal)
                cellObj?.btnGameAction?.backgroundColor = .clear
                cellObj?.btnGameAction?.setTitleColor(UIColor.white, for: .normal)
                cellObj?.btnGameAction?.borderColor = .white
                
            case .Played :
                
                self.viewMyGamesHeader.frame.size.height = 0.0

                guard let cell = cell as? UpcomingGameDetailTableCell , let item  = item as? DiscoverGameData else {return}
  
                cell.indexPath  = indexpath
                cell.item = item
                cell.delegateUpcoming = self
                (cell).btnGameOption?.isHidden = false
                (cell).btnShare?.isHidden = true
                cell.configureMapViewGameCell(model: item, indexPath: indexpath!)
                let title = L102Language.isRTL ? "قيم" : "Rate".localized
                
                cell.btnGameOption?.setTitle(title, for: .normal)
                
//                (cell).btnGameOption?.titleLabel?.textColor = .white
//                (cell).btnGameOption?.borderColor = .white
                
                (cell).btnGameOption?.isEnabled = false
                
            case .PlayedTryoutClubs:
                
                self.viewMyGamesHeader.frame.size.height = 0.0

                guard let cell = cell as? UpcomingGameDetailTableCell , let item  = item as? DiscoverGameData else {return}
  
                cell.isFromFDL = self.isFromFDL
                cell.imgGame.alpha = ^self.isExpiredTryouts ? (AppMode.isDarkMode ? 0.2 : 0.5) : 1
                cell.indexPath  = indexpath
                cell.item = item
                cell.delegateUpcoming = self
                (cell).btnGameOption?.isHidden = false
                (cell).btnShare?.isHidden = true
                cell.configureMapViewGameCell(model: item, indexPath: indexpath!)
                let title = L102Language.isRTL ? "قيم" : "Rate".localized
                
                cell.btnGameOption?.setTitle(title, for: .normal)
                
//                (cell).btnGameOption?.titleLabel?.textColor = .white
//                (cell).btnGameOption?.borderColor = .white
                cell.viewLabel.isHidden = true
                cell.viewPastLabel.isHidden = false
                (cell).btnGameOption?.isHidden = item.isPartOf == false
                
            default: break

            }
            
        }, aRowSelectedListener: {(indexPath, cell) in
            
            let item =  self.arrMyGames[indexPath.row]
            
            let model = item
            
            
            
            if !((model as? GamesListData)?.isPrivate ?? ^(model as? DiscoverGameData)?.isPrivate) || ((model as? GamesListData)?.isCreator ?? ^(model as? DiscoverGameData)?.isCreator?.intValue) == 1 || self.gametype == "My Games" {
                //self.openGameDetail (indexPath : indexPath, item: item, gametype: self.gametype)
              //  self.tblViewMyGamesCreated.isUserInteractionEnabled = false
            }
            else {
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "privateGame".localized, type: .info)
            }
            
            
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        
        tblViewMyGamesCreated.delegate   = myGamesDataSource
        tblViewMyGamesCreated.dataSource = myGamesDataSource
    }
    
    
    func gamesTableViewSetup(arr:[GameDetailData]?){
        myGamesDataSource = TableViewDataSource(items: arr, tableView: tableViewUpcominGame, cellIdentifier:GamesTVCell.className , configureCellBlock: { [weak self] (cell, item, indexpath) in
            let cell = cell as? GamesTVCell

            let games = self?.playGameResults[indexpath?.row ?? 0]
            if games?.friends?.count == 0  || games?.friends == nil {
                cell?.stackViewJoinee.isHidden = true
               cell?.viewJoineeFriendHeghtConstraint.constant = 0
               cell?.stackJoineeBottomConstraint.constant = 10
                cell?.belowViewHeight.constant = 70 + 30 //+ 30
                if games?.captainVsCaptain == true || games?.captainSet == true{
                    self?.myGamesDataSource?.cellHeight = 326 + 40 + 40// + 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = false
//                    cell?.viewMainCaptainHeightConstraint.constant = 111
                }else{
                    self?.myGamesDataSource?.cellHeight = 209 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = true
//                    cell?.viewMainCaptainHeightConstraint.constant = 0
                }
            }else if games?.joinedCount == 0{
                cell?.stackViewJoinee.isHidden = true
                cell?.viewJoineeFriendHeghtConstraint.constant = 0
                cell?.stackJoineeBottomConstraint.constant = 10
                cell?.belowViewHeight.constant = 70 + 30 //+ 30
                if games?.captainVsCaptain == true || games?.captainSet == true{
                    self?.myGamesDataSource?.cellHeight = 326 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = false
//                    cell?.viewMainCaptainHeightConstraint.constant = 111
                }else{
                    self?.myGamesDataSource?.cellHeight = 209 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = true
//                    cell?.viewMainCaptainHeightConstraint.constant = 0
                }
            }else{
                cell?.stackViewJoinee.isHidden = false
                cell?.viewJoineeFriendHeghtConstraint.constant = 24
                cell?.stackJoineeBottomConstraint.constant = 16
                cell?.belowViewHeight.constant = 104 + 40 //+ 30
                if games?.captainVsCaptain == true || games?.captainSet == true{
                    self?.myGamesDataSource?.cellHeight = 360 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = false
//                    cell?.viewMainCaptainHeightConstraint.constant = 111
                }else{
                    self?.myGamesDataSource?.cellHeight = 243 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = true
//                    cell?.viewMainCaptainHeightConstraint.constant = 0
                }
             
            }
            cell?.configureViewGameCell()
            cell?.item = games
           // self?.item11 = games
            cell?.btnShare.tag = indexpath?.row ?? 0
            let gameData = self?.playGameResults[indexpath!.row]
            cell?.clouserGameShare = {[self] tag in
          //      guard let gameData = games else {return}
                GIFLoader.shared.showGIFLoaderXib()
                let gameData = self?.playGameResults[tag]
                let date = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                
                let time = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                
                let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData?.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData?.title) \n التاريخ و الوقت: \(^date) \(^gameData?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                
                let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData?.title) \n Date & Time: \(^date) \(^gameData?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                
                let msg = self?.getShareMessage(title: ^gameData?.title, date: ^date, time: ^time,type:"")
                
                let text = L102Language.isSpanish ? spanishMsg : msg
                
        //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                self?.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData?._id, txt: ^text)
            }
            
            
            
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            let games = self?.playGameResults[indexPath.row]
          //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = games?._id
            self?.pushVC(vc)
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection:  { (int) -> UIView? in
//            let view = SearchNewHeaderView.instanceFromNib()
//            view.lblTitle.text = "4 Games found for you"
            return nil
        })

        
        tableViewUpcominGame.delegate   = myGamesDataSource
        tableViewUpcominGame.dataSource = myGamesDataSource
        tableViewUpcominGame.reloadData()
        
    }
    
    //MARK: - Header Refresh
    func headerRefresh () {
        
//        let header = ElasticRefreshHeader()
//        _ = self.tblViewMyGamesCreated.setUpHeaderRefresh(header) { [weak self] in
//            self?.getMyGamesData(pageNo: 1.0,shouldLoad: false)
//            self?.delegate?.updateGameListModel()
//            
//        }
        
    }
    
    //MARK: - Setup Empty header
    func setupEmptySearchHeader() {
        
        self.viewBackgroundPlaceholder.isHidden = false
        self.myGamesDataSource?.items = []
        self.tblViewMyGamesCreated.reloadData()
        
        if let gameType = gameSectionType {
            
            switch gameType {
                
            case .Created :
                lblPlaceholderText.text = L102Language.isRTL ?  "هنا عالم تمارينك‫!‬ جميع التمارين الخاصه بك تظهر هنا" : "created_game_placeholder".localized
                btnDiscoverGame.isHidden = true
                
            case .Upcoming:
                lblPlaceholderText.text =  L102Language.isRTL ?   "‬ جميع التمارين المنشأة منك والتمارين الاخرى المشارك فيها تجدها هنا، لا يوجد اي تمرين الان..." : "upcoming_game_placeholder".localized
                
            case .Requested:
                lblPlaceholderText.text = L102Language.isRTL ?  "جميع طلباتك للانضمام للتمارين تظهر هنا" :  "requestedGamePlaceholder".localized
                btnCreateGame.isHidden = true
                
            case .Request:
                lblPlaceholderText.text = L102Language.isRTL ? "الطلبات المرسله لك للانضمام لتمارين الاخرين تظهر هنا" : "invitesGamePlaceholder".localized
                btnCreateGame.isHidden = true
                
            case .PendingPayment:
                lblPlaceholderText.text = "You have no pending payments".localized
                btnCreateGame.isHidden = true
                
            case .Played:
                lblPlaceholderText.text = L102Language.isRTL ? "جميع تمارينك المنتهيه تظهر هنا" : "playedGamePlaceholder".localized
                
            default:
                break
            }
        }
    }
    
    //MARK: - Delegate From table Cell
    func btnMyGamesPressed(indexpath : IndexPath?) {
        
    }
    func btnInvitePressed(indexpath : IndexPath?) {
        
    }
    
    //MARK: - GameDetailViewControllerDelegate
    func updateGameListModel(gameIdFromDiscoverGame: String?) {
        
        if isFromProfile{
          //  getUpcomingGamesData()
        }else{
            
//getMyGamesData(pageNo: pageNo,shouldLoad: true)
          ///  delegate?.updateGameListModel()
        }
    }
    
    //MARK: - Action PlaceHolder Btn's Action
    @IBAction func actionDiscoverOrCreateGame(_ sender: UIButton) {
        
        if sender.tag == 2 {
            
            let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
            vc.isGames = true
            ez.topMostVC?.pushVC(vc)
            
        } else {
            
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            
            
            
            let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
            
            if (clubAccount){
//                let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
//                let vc = StoryboardScene.PickupGame.createPickupGameViewController.instantiate()
//                self.pushVC(vc)
                
                let navVC = UINavigationController()
                navVC.setNavigationBarHidden(true, animated: false)
                
                let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
                vc.isFromTryout = true
                vc.isFromMyGamePlaceHolder = true
                navVC.viewControllers = [vc]
                navVC.modalPresentationStyle = .fullScreen
                ez.topMostVC?.presentVC(navVC)
                
            }else{
                
                if !(^UserSingleton.shared.menuModal?.dataEnter){
                    
                    // Add your desired action here
                    let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                    vc.modalPresentationStyle = .fullScreen
                    vc.block = { [weak self] in
                        self?.openCreateGame()
                    }
                    self.present(vc, animated: false)
                    
                }else{
                    openCreateGame()
                }
                
            }
            
        }
    }
    func openCreateGame(){
        
        let navVC = UINavigationController()
        navVC.setNavigationBarHidden(true, animated: false)
        
        let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
        vc.isFromMyGamePlaceHolder = true
        navVC.viewControllers = [vc]
        navVC.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navVC)
    }
    
}

extension MyGamesResultsViewController {
    
    func apiTryoutHistory(){
        
        let router = GameEndPoint.tryoutHistoryList(pageNo: self.pageNo.toInt, clubId: clubId, fdl: self.isFromFDL)
        
        APIManager.shared.request(with: router , completion: { (response) in
            
            self.handleTryoutHistoryDataResponse(response: response)

        }, loader: pageNo == 1 ? true : false)
        
    }
    
    func setMyGameListData (model : [Any]? , id : String?) {
        
        if (^model?.count == 0) || (model == nil) {
            if self.pageNo == 1{
                self.viewBackgroundPlaceholder.isHidden = false
              //  self.setupEmptySearchHeader()
             //   self.tblViewMyGamesCreated.endHeaderRefreshing()
            }
        } else {
            
            if self.pageNo == 1{
                self.arrMyGames.removeAll()
            }
            
            self.viewBackgroundPlaceholder.isHidden = true
            self.arrMyGames = self.arrMyGames + (model ?? [])
            self.myGamesDataSource?.cellIdentifier = id
            self.myGamesDataSource?.items = self.arrMyGames //model ?? []
          //  self.tblViewMyGamesCreated.reloadData()
          //  self.tblViewMyGamesCreated.endHeaderRefreshing()
        }
    }
    
    func getMyGamesData(pageNo:Double,shouldLoad:Bool) {
        guard let type = self.gameSectionType  else {return}
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        APIManager.shared.request(with: GameEndPoint.getGameListingV2(offset: String(format:"%i", dateOffset), type: type.getString(),pageNo:pageNo, tryOut: isTryout), completion: { [weak self] (response) in
            self?.handleMyGameDataResponse(response: response)
            }, loader: shouldLoad)
    }
    
    func getUpcomingGamesData() {
        guard let type = self.gameSectionType  else {return}
        APIManager.shared.request(with: GameEndPoint.getUpcomingGamesFromProfileStats(playerId: playerId), completion: { [weak self]  (response) in
            switch response {
            case .success(let responseValue):
                
                if let self = self {
                    guard let model = responseValue  as? MyGamesModel , let type = self.gameSectionType  else {return}
                    
                    self.tblViewMyGamesCreated?.registerCell(CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
                    self.setMyGameListData(model: model.dataStatsNew, id: CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
            }, loader: true)
        
    }
    
    func handleTryoutHistoryDataResponse(response: Response) {
        
        
        
        switch response {
        case .success(let responseValue):
            
            guard let model = responseValue  as? MyGamesModel , let type = self.gameSectionType  else {return}
            self.totalCount = model.data?.count ?? 0
            
            switch type {
   
            case .PlayedTryoutClubs :
                self.tableDatasource?.cellHeight = 180.0

                tblViewMyGamesCreated?.registerCell(CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
                self.setMyGameListData(model: model.data?.tryoutHistoryList, id: CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
                
            default: break
            }
            
            self.tblViewMyGamesCreated.switchRefreshFooter(to: .normal)
            
        case.failure(let str, let msg):
            
            self.tblViewMyGamesCreated?.switchRefreshFooter(to: .normal)
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    
    }
    
    func handleMyGameDataResponse(response: Response) {
        
        
        
        switch response {
        case .success(let responseValue):
            
            guard let model = responseValue  as? MyGamesModel , let type = self.gameSectionType  else {return}
            self.totalCount = model.data?.count ?? 0
            
            
            
            switch type {
            case .Created :
                
                self.tableDatasource?.cellHeight = 180.0
                tblViewMyGamesCreated?.registerCell(CellIdentifiers.MyGamesCreatedTableViewCell.rawValue)
                self.setMyGameListData(model: model.data?.gameDataNew, id: CellIdentifiers.MyGamesCreatedTableViewCell.rawValue)
                
            case .Upcoming :
                
                self.tableDatasource?.cellHeight = 180.0

                tblViewMyGamesCreated?.registerCell(CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
                self.setMyGameListData(model: model.data?.gameDataNew, id: CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
                
            case .Requested : self.setMyGameListData(model: model.data?.gameData, id: CellIdentifiers.MyGamesTableViewCell.rawValue)
            case .Request,.PendingPayment : self.setMyGameListData(model: model.data?.gameData, id: CellIdentifiers.MyGamesTableViewCell.rawValue)
            case .Played :
                self.tableDatasource?.cellHeight = 180.0

                tblViewMyGamesCreated?.registerCell(CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
                self.setMyGameListData(model: model.data?.gameDataNew, id: CellIdentifiers.UpcomingGameDetailTableCell.rawValue)
            default: break
            }
            
            self.tblViewMyGamesCreated.switchRefreshFooter(to: .normal)
            
        case.failure(let str, let msg):
            
            self.tblViewMyGamesCreated?.switchRefreshFooter(to: .normal)
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func getGamePlayApi(type:String) {
        if pagination == false{
           
            APIManager.shared.request(with: HomeEndPoint.getPlayUpcoming(pageNo: Int(pageNo), type: type, userId: playerId), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleGamePlayResponse(response: response)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getPlayUpcoming(pageNo: Int(pageNo), type: type, userId: playerId), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleGamePlayResponse(response: response)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    
    func handleGamePlayResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let gameData = data as? SearchGameData, let list = gameData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            self.pagination = false
          
            if pageNo == 1{
                //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                playGameResults.removeAll()
                totalCount = list.count
                playGameResults = list
                myGamesDataSource?.items = playGameResults
                //  }
            }else{
                //   DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playGameResults = playGameResults + list
                myGamesDataSource?.items = playGameResults
            }
            
            tableViewUpcominGame.reloadData()
            pullControl.endRefreshing()

            if playGameResults.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            if list.isEmpty{
                tableViewUpcominGame.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewUpcominGame.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewUpcominGame.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getGamePlayApi(type: "game")
                }
            }
            
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
}

extension MyGamesResultsViewController : DelegateShareGame {
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, id: String?, gameDate: String?, time: String?, title: String?) {
        
        guard let gameId = id , let type = type  else {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let date = gameDate?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
      let spanishMsg = "Quieres jugar a un increíble juego🔥🔥🔥? ?\n•\n\(^title)\nOn \(^date) \(^time)\n Haz clic en el enlace y ver \nQuién está jugando 👥 \nUbicación 🗺 \nCompartir 💵 \nDespués del juego, puedes ... \nPuntuar a los jugadores con los que jugaste ⭐ \nVotar por el jugador del partido 🥇 \nSubir la tarjeta de puntuación del juego y las estadísticas ⚽ \nSubir videos de tus goles o imágenes 🎥📸 \n • \n • \nMuéstranos tu Grinta 🔥 "
        
        let arabicMsg = "جاهز لمباراة رهيبة ؟ 🔥\n اسم التمرين: \(^title) \n التاريخ والوقت : \(^date) \(^time) \n  اضغط على الرابط للتفاصيل !\nقرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date & Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^title, date: ^date, time: ^time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
        //"سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/title)\n\(/date) \(/time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/title)\nOn \(/date) \(/time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        
        
        
        self.CreateBranchIOLink(type: type.rawValue , id : gameId, txt: ^text)
        
    }
}
