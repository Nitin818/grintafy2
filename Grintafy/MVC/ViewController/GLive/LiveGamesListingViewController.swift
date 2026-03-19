//
//  LiveGamesListingViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 3/1/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class LiveGamesListingViewController: BaseViewController, UITableViewDelegate, UITableViewDataSource, DelegateShareGamePlayer,CheckInPlacePickerViewControllerDelegate {
    
    @IBOutlet var lblCityName: UILabel!
    @IBOutlet var tableViewGames: UITableView!
    @IBOutlet weak var vwHeader: UIView!

    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var limit = 20
    var gamesList = [DiscoverGameData]()
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        imgUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        txtViewPost.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        lblUserLoaction.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :  #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , for: .normal)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.editProfileTextColor }, to: (lblUserName.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (txtViewPost.rx.textColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//                .bind({ $0.postFeedSelectBtnColor }, to: (btnSelectCameraOrLibrary.rx.backgroundColor))

            .disposed(by: self.disposeBag)


    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        
        
        if lat == 0.0 && lng == 0.0 {
            self.lblCityName.text = "Select location".localized
            
        } else {
            Utility.shared.calculateAddress(lat: lat, long: lng) { [weak self] (coordinates, address, _, _, _, _) in
                self?.lblCityName.text = address
            }
        }
        
        tableViewFooterRefresh()
        getGamesList(skip: 0)
    }
    
    //MARK: - Header Refresh for Table View for footer
    func tableViewFooterRefresh() {
        
        let footer = tableViewGames?.setUpFooterRefresh { [weak self] in
            
            self?.getGamesList(skip: ^self?.gamesList.count)
            
            ez.dispatchDelay(0.8, closure: {
                self?.tableViewGames?.endFooterRefreshing()})
            
            }.SetUp { (footer) in
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
                footer.setText("".localized, mode: .noMoreData)
        }
        footer?.refreshMode = .scroll
        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    @IBAction func selectCity(_ sender: Any) {
        self.view.endEditing(true)
        
        ez.runThisInMainThread {
            
            guard let vc = R.storyboard.pickupGame.checkInPlacePickerViewController() else{return}
            vc.delegate = self
            ez.topMostVC?.presentVC(vc)
            
            
        }
        
//        Utility.shared.getPlacePicker {[weak self] (coordinates, address, name, _,_,_) in
//            self?.lblCityName?.text = address
//            self?.lat = coordinates.latitude
//            self?.lng = coordinates.longitude
//            self?.getGamesList(skip: 0)
//        }
    }
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
                    self.lblCityName?.text = address
                    self.lat = coordinates.latitude
                    self.lng = coordinates.longitude
                    self.getGamesList(skip: 0)
    }
    
    //MARK: - Tableview datasource and delegate
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gamesList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.liveGameCell.rawValue, for: indexPath) as! LiveGameCell
        let item = gamesList[indexPath.row]
        cell.indexPath  = indexPath
        cell.item = item
        cell.delegate = self
        cell.configureMapViewGameCell(model: item, indexPath: indexPath)
        let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
        cell.btnGameOption?.setTitle(title, for: .normal)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 212
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let model = self.gamesList[indexPath.row]
        self.apiGetGameDetails(gameId: model._id , gameType: self.getGameType(keyType : model.keyType) , isCreator: ^model.isCreator ? "true" : "false")
    }
    
    // Collection Handling
    func setTableViewBgView () {
        
        if (gamesList.isEmpty) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = "LabelTitle.noGames".localized
            emptyLabel.textAlignment = .center
            self.tableViewGames.backgroundView = emptyLabel
            self.tableViewGames.reloadData()
            
        } else {
            self.tableViewGames.backgroundView = nil
        }
    }
    
    //MARK: - APIs
    func getGamesList(skip: Int) {
        APIManager.shared.request(with: GLiveEndPoint.upcomingLiveGames(lat: self.lat, lng: self.lng, limit: limit, skip: skip), completion: {[weak self] (response) in
            self?.handleUpcomingGamesResponse(response: response, skip: skip)
        }, loader: (skip == 0))
    }
    
    func handleUpcomingGamesResponse(response: Response, skip: Int) {
        
        tableViewGames.endFooterRefreshing()
        
        switch response {
        case .success(let data):
            guard let gameData = data as? GLiveUpcomingGames else { return }
            if skip == 0 {
                gamesList.removeAll()
                tableViewGames.reloadData()
            }
            gamesList = gamesList + (gameData.games ?? [])
            tableViewGames.reloadData()
            setTableViewBgView()
            
        case .failure(let str, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    // APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        //MARK:- Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                //    let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    self.pushVC(vc)
                    
                } else {
                    //let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                  //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                   // vc.gameId = response.data?._id
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    self.pushVC(vc)
                }
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: - DelegateShareGamePlayer
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, gameData: DiscoverGameData?) {
        guard self.gamesList.count > ^indexPath?.row else { return }
        let gameData = self.gamesList[^indexPath?.row]
        GIFLoader.shared.showGIFLoaderXib()
        
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
//        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        self.CreateBranchIOLink(type: ^type?.rawValue , id : ^gameData._id, txt: ^text)
    }
}
