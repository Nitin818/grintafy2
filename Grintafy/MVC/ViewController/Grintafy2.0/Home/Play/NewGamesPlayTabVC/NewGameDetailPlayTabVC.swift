//
//  NewGameDetailPlayTabVC.swift
//  Grintafy
//
//  Created by admin on 28/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

class NewGameDetailPlayTabVC: UIViewController {
    
    @IBOutlet weak var tableViewGameDetail: UITableView!
    @IBOutlet weak var imgViewRectangle: UIImageView!
    @IBOutlet weak var viewGameNoData: UIView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    @IBOutlet weak var lblBeFirstGameTxt: UILabel!
    @IBOutlet weak var lblOrganiseGameTxt: UILabel!
    @IBOutlet weak var btnCreateGameTxt: UIButton!
    
    let arrGame = ["1","2","3","4","5"]
    var dataSource:TableViewDataSource?
    var pagination = false
    var pageNo: Int = 1
    var countGame:Int = 0
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var playGameResults = [GameDetailData]()
    var playFieldResults = [DescriptionData]()
    var playTryoutResults = [GameDetailData]()
    var playFixtureResult = [fixtureListData]()
    var upcomingPastBookingsList = [MyBookingsList]()
    var totalCount: Int = 0
    var totalGameCount: Int = 0
    var type : NewPlayType = .fixture
    
    var index : Double  = 0.0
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
    var gameDate = ""
    var selectedDate = 0.0
    var gameMilliDate:String?
    var isFilterApplied = false
    var arrFilter  =  [LanguageHandlerString]()
    var arrAmenities = [LanguageHandlerString]()
    var pullControl = UIRefreshControl()
    var selectedbtnTag = 3
    var selectedClickFor = "elite"
    var genderType = ""
    var closserrCheck:(()->())?
   // var observerPushGameTab: NSObjectProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //tableViewGameDetail.registerCell(FixtureTVCell.className)
        UserDefaults.standard.removeObject(forKey: "SelectedForYouAll")
        UserDefaults.standard.synchronize()
        tableViewGameDetail.registerCell(GamesTVCell.className)
        tableViewGameDetail.registerCell(FieldTVCell.className)
        tableViewGameDetail.registerCell(TryoutTVCell.className)
        tableViewGameDetail.registerCell(AdsNewTVCell.className)
        tableViewGameDetail.separatorStyle = .none
        
        tableViewGameDetail.dataSource = self
        tableViewGameDetail.delegate = self
        tableViewGameDetail.backgroundColor = .clear
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationupdateDataIdentifier"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfUpdateDataNotification(notification:)), name: Notification.Name("NotificationupdateDataIdentifier"), object: nil)
        
       // getHomeData()
        self.tableViewGameDetail.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
        
        if gamePlayData?.eliteEnabled == false{
            self.selectedClickFor = "forYou"
        }
        let userData = UserSingleton.shared.loggedInUser?.data
        if let city = gamePlayData?.citiesForElite{
            if gamePlayData?.eliteEnabled == true{
                if !city.contains(userData?.city?._id ?? ""){
                    self.selectedClickFor = "forYou"
                }
            }
        }

       // tableViewGameDetail.registerCell(FixturerNewVotingTVCell.className)
       // tableViewGameDetail.registerCell(PastAndUpcomingTVCell.className)
     /*   let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
        pullControl.tintColor = .white
        pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
        tableViewGameDetail.addSubview(pullControl) */// not required when using UITableViewController
      //  let userData = UserSingleton.shared.loggedInUser?.data
       
//        
//        if let observer = observerPushGameTab {
//            NotificationCenter.default.removeObserver(observer)
//          //  observer1234 = nil // Clear the reference
//        }
        
       /* observerPushGameTab = NotificationCenter.default.addObserver(forName: .updateGameTabNotification, object: nil, queue: .main) { [weak self] notification in
            if let city = gamePlayData?.citiesForElite{
                if gamePlayData?.eliteEnabled == false && city.contains(userData?.city?._id ?? ""){
                    self?.selectedbtnTag = 0
                    self?.btnCreateGameTxt?.isHidden = false
                    self?.getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                }else{
                    self?.selectedbtnTag = 3
                    self?.btnCreateGameTxt?.isHidden = true
                    self?.getGamePlayApi(type: "game", pullRefreshh: false,screen: "elite")
                }
            }
        }*/
        
        self.tableViewGameDetail?.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.countGame = 0
            self?.pagination = false
            self?.totalCount = 0
           // self.dataSource?.items = []
    //        dataSource?.items = []
    //        tableViewGameDetail.reloadData()

            if self?.type == .games{
                if self?.isFilterApplied ?? false{
                    var selectedTypee = ""
                    if self?.selectedbtnTag == 0{
                        
                        selectedTypee = "forYou"
                        
//                        self?.getGameFilterPlayApi(type:"game", minPrice: Int(self?.minPrice ?? 0.0), maxPrice: Int(self?.maxPrice ?? 0.0), minAge: Int(self?.minAge ?? 0.0), maxAge: Int(self?.maxAge ?? 0.0), minDistance: Int(self?.minDistance ?? 0.0), maxDistance: Int(self?.maxDistance ?? 0.0), paymentType: self?.paymentType ?? "", gameType: self?.gameType ?? "", pullRefreshh: true,screen: "forYou",gender: self?.genderType ?? "")
                    }else if self?.selectedbtnTag == 1{
                        selectedTypee = "all"
//                        self?.getGameFilterPlayApi(type:"game", minPrice: Int(self?.minPrice), maxPrice: Int(self?.maxPrice), minAge: Int(minAge), maxAge: Int(self?.maxAge ), minDistance: Int(self?.minDistance), maxDistance: Int(self?.maxDistance), paymentType: self?.paymentType, gameType: self?.gameType, pullRefreshh: true,screen: "all",gender: self?.genderType)
                    }else if self?.selectedbtnTag == 2 {
                        selectedTypee = "grintaRush"
//                        self?.getGameFilterPlayApi(type:"game", minPrice: Int(self?.minPrice), maxPrice: Int(self?.maxPrice), minAge: Int(self?.minAge), maxAge: Int(self?.maxAge ), minDistance: Int(self?.minDistance), maxDistance: Int(self?.maxDistance), paymentType: self?.paymentType, gameType: self?.gameType, pullRefreshh: true,screen: "grintaRush",gender: self?.genderType)
                    }else{
                        selectedTypee = "elite"
                    }
                    
                    self?.getGameFilterPlayApi(type:"game", minPrice: Int(self?.minPrice ?? 0.0), maxPrice: Int(self?.maxPrice ?? 0.0), minAge: Int(self?.minAge ?? 0.0), maxAge: Int(self?.maxAge ?? 0.0), minDistance: Int(self?.minDistance ?? 0.0), maxDistance: Int(self?.maxDistance ?? 0.0), paymentType: self?.paymentType ?? "", gameType: self?.gameType ?? "", pullRefreshh: true,screen: selectedTypee,gender: self?.genderType ?? "",date:self?.gameMilliDate ?? nil)
                    
                }else{
                    if self?.selectedbtnTag == 0 {
                        self?.getGamePlayApi(type: "game", pullRefreshh: true,screen: "forYou")
                    }else if self?.selectedbtnTag == 1{
                        self?.getGamePlayApi(type: "game", pullRefreshh: true,screen: "all")
                    }else if self?.selectedbtnTag == 2{
                        self?.getGamePlayApi(type: "game", pullRefreshh: true,screen: "grintaRush")
                    }else{
                        self?.getGamePlayApi(type: "game", pullRefreshh: true,screen: "elite")
                    }
                }
            }
        }
        
        lblNoDataTxt?.text = "No Results Found".localized
        lblBeFirstGameTxt?.text = "Be the first game organizer in your area".localized
        lblOrganiseGameTxt?.text = "Organise a game and invite your friends!".localized
        btnCreateGameTxt?.setTitle("Create Game".localized, for: .normal)
        switch type {
        case .fixture:
           // configureFixtureTableView()
            break
        case .games:
            configureGameTableView()
            
            if let city = gamePlayData?.citiesForElite{
                if gamePlayData?.eliteEnabled == true && city.contains(userData?.city?._id ?? ""){
                    selectedbtnTag = 3
                    btnCreateGameTxt?.isHidden = true
                    self.getGamePlayApi(type: "game", pullRefreshh: false,screen: "elite")
                }else{
                    selectedbtnTag = 0
                    btnCreateGameTxt?.isHidden = false
                    self.getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                }
            }
           
        case .tryouts:
            configureTryoutTableView()
        case .fields:
            apiGetAmenitiesAndGrassType()
            configureFieldTableView()
        }
        //configureGameTableView()
    }
    
    @objc func methodOfUpdateDataNotification(notification: Notification) {
        
        self.pageNo = 1
        countGame = 0
        self.pagination = false
        self.totalCount = 0
        self.playGameResults.removeAll()
        // self.dataSource?.items = []
        //        dataSource?.items = []
        //        tableViewGameDetail.reloadData()
        
        if type == .fields{
            if isFilterApplied{
                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
            }else{
                getFieldPlayApi(type: "field", pullRefreshh: true)
            }
        }else if type == .games{
            if isFilterApplied{
                if selectedbtnTag == 0{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "forYou",gender: genderType,date:gameMilliDate ?? nil)
                }else if selectedbtnTag == 1{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "all",gender: genderType,date:gameMilliDate ?? nil)
                }else if selectedbtnTag == 2{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "grintaRush",gender: genderType,date:gameMilliDate ?? nil)
                }else{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "elite",gender: genderType,date:gameMilliDate ?? nil)
                }
            }else{
                if selectedbtnTag == 0 {
                    getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                }else if selectedbtnTag == 1{
                    getGamePlayApi(type: "game", pullRefreshh: false,screen: "all")
                }else  if selectedbtnTag == 2{
                   getGamePlayApi(type: "game", pullRefreshh: false,screen: "grintaRush")
                }else{
                    getGamePlayApi(type: "game", pullRefreshh: false,screen: "elite")
                }
            }
        }else if type == .tryouts{
            if isFilterApplied{
                self.getTryoutFilterPlayApi(type:"tryout", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true)
            }else{
                getTryoutPlayApi(type: "tryout", pullRefreshh: true)
            }
        }
        
        
        
//        if isFilterApplied{
//            self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true,screen: "elite",gender: genderType)
//        }else{
//            getGamePlayApi(type: "game", pullRefreshh: true,screen: "elite")
//        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        let screenBackCancel = UserDefaults.standard.value(forKey: "screenBackCancel") as? Bool
        if screenBackCancel == true{
            UserDefaults.standard.removeObject(forKey: "screenBackCancel")
            UserDefaults.standard.synchronize()
            self.pageNo = 1
            countGame = 0
            self.pagination = false
            self.totalCount = 0
            self.playGameResults.removeAll()
            // self.dataSource?.items = []
            //        dataSource?.items = []
            //        tableViewGameDetail.reloadData()
            
            if type == .fields{
                if isFilterApplied{
                    self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
                }else{
                    getFieldPlayApi(type: "field", pullRefreshh: true)
                }
            }else if type == .games{
                if isFilterApplied{
                    if selectedbtnTag == 0{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "forYou",gender: genderType,date:gameMilliDate ?? nil)
                    }else if selectedbtnTag == 1{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "all",gender: genderType,date:gameMilliDate ?? nil)
                    }else if selectedbtnTag == 2{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "grintaRush",gender: genderType,date:gameMilliDate ?? nil)
                    }else{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "elite",gender: genderType,date:gameMilliDate ?? nil)
                    }
                }else{
                    if selectedbtnTag == 0 {
                        getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                    }else if selectedbtnTag == 1{
                        getGamePlayApi(type: "game", pullRefreshh: false,screen: "all")
                    }else  if selectedbtnTag == 2{
                       getGamePlayApi(type: "game", pullRefreshh: false,screen: "grintaRush")
                    }else{
                        getGamePlayApi(type: "game", pullRefreshh: false,screen: "elite")
                    }
                }
            }else if type == .tryouts{
                if isFilterApplied{
                    self.getTryoutFilterPlayApi(type:"tryout", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true)
                }else{
                    getTryoutPlayApi(type: "tryout", pullRefreshh: true)
                }
            }
        }
    }
    
    //Footer Refresh to load paging
    func footerRefresh() {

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
              // self?.shouldShowLoader = false
               //self?.isFetching = false
           }
           
       }, loader: false)
       
   }
    
    func handleDiscoverDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            
            
            guard let sideMenuData = data  as? SideMenuModel else {return}
            
            guard let menuModel: MenuUserData = sideMenuData.data else {return}
            
        //    UserSingleton.shared.menuModal = menuModel
            
            guard let homeData = data as? DiscoverHomeData else {
                return
            }
            
//            if (self.pageNo == 1){
//                
//                self.discoverhomeData = homeData
//                UserSingleton.shared.discoverhomeData = self.discoverhomeData
//                
//               // self.isFirstTime = false
//                self.setConstants(homeData: homeData)
//              //  self.checkPopups()
//                
//            }
            
          //  self.setTableData(homeData: homeData)

            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
        
    }
    
    @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {
        self.pageNo = 1
        countGame = 0
        self.pagination = false
        self.totalCount = 0
       // self.dataSource?.items = []
//        dataSource?.items = []
//        tableViewGameDetail.reloadData()

        if type == .fields{
            if isFilterApplied{
                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
            }else{
                getFieldPlayApi(type: "field", pullRefreshh: true)
            }
        }else if type == .games{
            if isFilterApplied{
                if selectedbtnTag == 0{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true,screen: "forYou",gender: genderType,date:gameMilliDate ?? nil)
                }else if selectedbtnTag == 1{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true,screen: "all",gender: genderType,date:gameMilliDate ?? nil)
                }else if selectedbtnTag == 2{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true,screen: "grintaRush",gender: genderType,date:gameMilliDate ?? nil)
                }else{
                    self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true,screen: "elite",gender: genderType,date:gameMilliDate ?? nil)
                }
            }else{
                if selectedbtnTag == 0 {
                    getGamePlayApi(type: "game", pullRefreshh: true,screen: "forYou")
                }else if selectedbtnTag == 1{
                    getGamePlayApi(type: "game", pullRefreshh: true,screen: "all")
                }else if selectedbtnTag == 2{
                    getGamePlayApi(type: "game", pullRefreshh: true,screen: "grintaRush")
                }else{
                    getGamePlayApi(type: "game", pullRefreshh: true,screen: "elite")
                }
            }
        }else if type == .tryouts{
            if isFilterApplied{
                self.getTryoutFilterPlayApi(type:"tryout", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true)
            }else{
                getTryoutPlayApi(type: "tryout", pullRefreshh: true)
            }
        }
    }
    
    func configureGameTableView(){
        
    }
    
//    func configureGameTableView(){
//        tableViewGameDetail.dataSource = dataSource
//        tableViewGameDetail.delegate = self
//        footerRefresh()
//        tableViewGameDetail.separatorStyle = .none
//        
//        dataSource = TableViewDataSource(items: playGameResults, tableView: tableViewGameDetail, cellIdentifier:GamesTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
//            
//            let cell = cell as? GamesTVCell
//            let games = playGameResults[indexpath!.row]
//    
//           if games.friends?.count == 0 || games.friends == nil {
//                cell?.stackViewJoinee.isHidden = true
//                cell?.belowViewHeight.constant = 70
//                if games.captainVsCaptain == true || games.captainSet == true{
//                    self.dataSource?.cellHeight = 326
////                    cell?.viewMainCaptainVsCaptain.isHidden = false
////                    cell?.viewMainCaptainHeightConstraint.constant = 111
//                }else{
//                    self.dataSource?.cellHeight = 209
////                    cell?.viewMainCaptainVsCaptain.isHidden = true
////                    cell?.viewMainCaptainHeightConstraint.constant = 0
//                }
//            }else if games.joinedCount == 0{
//                cell?.stackViewJoinee.isHidden = true
//                cell?.belowViewHeight.constant = 70
//                if games.captainVsCaptain == true || games.captainSet == true{
//                    self.dataSource?.cellHeight = 326
////                    cell?.viewMainCaptainVsCaptain.isHidden = false
////                    cell?.viewMainCaptainHeightConstraint.constant = 111
//                }else{
//                    self.dataSource?.cellHeight = 209
////                    cell?.viewMainCaptainVsCaptain.isHidden = true
////                    cell?.viewMainCaptainHeightConstraint.constant = 0
//                }
//            }else{
//                cell?.stackViewJoinee.isHidden = false
//                cell?.belowViewHeight.constant = 104
//                if games.captainVsCaptain == true || games.captainSet == true{
//                    self.dataSource?.cellHeight = 360
////                    cell?.viewMainCaptainVsCaptain.isHidden = false
////                    cell?.viewMainCaptainHeightConstraint.constant = 111
//                }else{
//                    self.dataSource?.cellHeight = 243
////                    cell?.viewMainCaptainVsCaptain.isHidden = true
////                    cell?.viewMainCaptainHeightConstraint.constant = 0
//                }
//             
//            }
//            
//            cell?.item = games
//            
//        }, aRowSelectedListener: { [self] (index, cell) in
//            let games = playGameResults[index.row]
//            let vc = R.storyboard.play.gameDetailPlayerViewController()!
//            vc.controllerTypee = "NewSearchResultsVC"
//            vc.gameId = games._id
//            self.pushVC(vc)
//        }, willDisplayCell: { (index, cell, item) in
//            
//        }, viewforHeaderInSection:  { [self] (int) -> UIView? in
//            let view = GamesHeaderView.instanceFromNib()
//            //view.imgFilter.isHidden = false
//            view.lblTitle?.text = "\(totalCount)" + " Games found for you"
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
//            return view
//        })
//        dataSource?.cellHeight = 276
//        dataSource?.headerHeight = 50
//        tableViewGameDetail.delegate = dataSource
//        tableViewGameDetail.dataSource = dataSource
//        tableViewGameDetail.reloadData()
//    }
    
    func configureFieldTableView(){
        
        tableViewGameDetail.separatorStyle = .none
        dataSource = TableViewDataSource(items: playFieldResults, tableView: tableViewGameDetail, cellIdentifier:FieldTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
            
            let cell = cell as? FieldTVCell
            let fields = playFieldResults[indexpath!.row]
            cell?.item = fields
            
            
        }, aRowSelectedListener: { [self] (index, cell) in
            let fields = playFieldResults[index.row]
            let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
            vc.fieldDetailModel = fields
            vc.fieldDetailId = fields._id ?? ""
            vc.isFromDiscoverTab = true
            vc.isHideBottomBtn = true
            self.pushVC(vc)
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection:  { [self] (int) -> UIView? in
            let view = GamesHeaderView.instanceFromNib()
            view.lblTitle?.text = "\(totalGameCount) " +  "Fields found for you".localized
            view.redirectTofilter = { [weak self] in
                let vc = StoryboardScene.Play.fieldPlayFilterVC.instantiate()
                vc.delegate = self
                vc.type = NewPlayType.fields
                if let ff = self?.isFilterApplied{
                    vc.isFilterApplied = ff
                }
                vc.minPrice = self?.minPrice ?? 0.0
                vc.maxPrice = self?.maxPrice ?? 0.0
                vc.minDistance = self?.minDistance ?? 0.0
                vc.maxDistance = self?.maxDistance ?? 0.0
                vc.minSize = self?.minSize ?? 0.0
                vc.maxSize = self?.maxSize ?? 0.0
                vc.fieldType = self?.fieldtype ?? ""
                vc.fieldTypeID = self?.fieldtypeID ?? ""
                if let arrr = self?.arrFilter{
                    vc.arrFilter = arrr
                }
                self?.pushVC(vc)
            }
            return view
        })
        dataSource?.cellHeight = 187
        dataSource?.headerHeight = 50
        tableViewGameDetail.delegate = dataSource
        tableViewGameDetail.dataSource = dataSource
        tableViewGameDetail.reloadData()
    }
    
    /*func configureFixtureTableView(){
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
                cell?.lblFixtureDate.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "MMM dd YYYY EEEE")
                if games?.friends?.count == 0 || games?.friends == nil {
                    cell?.stackViewJoinee.isHidden = true
                    cell?.belowViewHeight.constant = 70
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
                    cell?.stackViewJoinee.isHidden = true
                    cell?.belowViewHeight.constant = 70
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
                    cell?.stackViewJoinee.isHidden = false
                    cell?.belowViewHeight.constant = 104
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
                cell?.item = games
                
            }else if fixture.type == "tryout"{
                let cell = cell as? TryoutTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "MMM dd YYYY EEEE")
                let tryout = playFixtureResult[indexpath!.row].tryOutId
                cell?.type = "fixture"
                cell?.item = tryout
                self.dataSource?.cellHeight = 217
            }else if fixture.type == "voting"{
                let cell = cell as? FixturerNewVotingTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "MMM dd YYYY EEEE")
                let fixture = playFixtureResult[indexpath!.row].gameId
                cell?.item = fixture
                dataSource?.cellHeight = 189
            }else if fixture.type == "upcomingBooking"{
                let cell = cell as? PastAndUpcomingTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "MMM dd YYYY EEEE")
                let item = playFixtureResult[indexpath!.row].bookingId
                cell?.configureCell(isPastBooking: false, item: item)
                cell?.delegate = self
            }else if fixture.type == "pastBooking"{
                let cell = cell as? PastAndUpcomingTVCell
                cell?.lblDateFixture.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "MMM dd YYYY EEEE")
                let item = playFixtureResult[indexpath!.row].bookingId
                cell?.configureCell(isPastBooking: true, item: item)
                cell?.delegate = self
            }else if fixture.type == "today"{
                let cell = cell as? FixtureTVCell
                cell?.lblDate.text = fixture.eventTime?.stringToFullDateFormat().toString(format: "MMM dd YYYY EEEE")
               // let fixture = playFixtureResult[indexpath!.row].gameId
                //cell?.item = fixture
                dataSource?.cellHeight = 133
            }
        }, aRowSelectedListener: { [self] (index, cell) in
            
            let games = playFixtureResult[index.row].gameId
            let vc = R.storyboard.play.gameDetailPlayerViewController()!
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
    }*/
    
    func configureTryoutTableView(){
        
     /*   tableViewGameDetail.separatorStyle = .none
        dataSource = TableViewDataSource(items: playTryoutResults, tableView: tableViewGameDetail, cellIdentifier:TryoutTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
            
            let cell = cell as? TryoutTVCell
            let tryout = playTryoutResults[indexpath!.row]
            cell?.item = tryout
            
            
        }, aRowSelectedListener: { [self] (index, cell) in
            let tryout = playTryoutResults[index.row]
            let vc = R.storyboard.play.gameDetailPlayerViewController()!
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = tryout._id
            self.pushVC(vc)
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection:  { [self] (int) -> UIView? in
            let view = GamesHeaderView.instanceFromNib()
          //  view.imgFilter.isHidden = false
            view.lblTitle?.text = "\(totalCount)" +  " Tryouts found for you"
            view.redirectTofilter = { [weak self] in
                let vc = StoryboardScene.Play.gamePlayerFilterVc.instantiate()
                vc.delegate = self
                vc.type = NewPlayType.tryouts
                if let ff = self?.isFilterApplied{
                    vc.isFilterApplied = ff
                }
                vc.minPrice = self?.minPrice ?? 0.0
                vc.maxPrice = self?.maxPrice ?? 0.0
                vc.minDistance = self?.minDistance ?? 0.0
                vc.maxDistance = self?.maxDistance ?? 0.0
                vc.minAge = self?.minAge ?? 0.0
                vc.maxAge = self?.maxAge ?? 0.0
                vc.paymentType = self?.paymentType ?? ""
                vc.gameType = self?.gameType ?? ""
                self?.pushVC(vc)
            }
            return view
        })
        dataSource?.cellHeight = 187
        dataSource?.headerHeight = 50
        tableViewGameDetail.delegate = dataSource
        tableViewGameDetail.dataSource = dataSource
        tableViewGameDetail.reloadData()*/
    }
    
    @IBAction func btnCreateGameClick(_ sender: UIButton) {
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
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
    
}

extension NewGameDetailPlayTabVC{
    
//    func getFixturePlayApi() {
//        if pagination == false{
//            if !playFixtureResult.isEmpty, totalCount <= playFixtureResult.count {
//                return
//            }
//            
//            APIManager.shared.request(with: HomeEndPoint.getFixturePlay(pageNo: pageNo), completion: { [weak self] (response) in
//                //  self?.isLoadingMoreData = false
//                self?.handleFixturePlayResponse(response: response)
//                
//            }, loader: (pageNo == 1))
//            
//        }else{
//            if pagination == true{
//                //                APIManager.shared.request(with: HomeEndPoint.getFixturePlay(pageNo: pageNo), completion: { [weak self] (response) in
//                //                    //  self?.isLoadingMoreData = false
//                //                    self?.handleFixturePlayResponse(response: response)
//                //
//                //                }, loader: (pageNo == 1))
//                //                }
//            }
//        }
//    }
        
//        func handleFixturePlayResponse(response: Response) {
//            switch response {
//            case .success(let data):
//                guard let fixtureData = data as? FixturePlayData, let list = fixtureData.list, let givenlist = fixtureData.given , let countLists = fixtureData.count else {
//                    if pageNo > 1 {
//                        pageNo -= 1
//                    }
//                    return
//                }
//                
//                
//                self.pagination = false
//                if pageNo == 1{
//                    //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//                    totalCount = list.count
//                
//                    playFixtureResult = list
//                    if list.isEmpty{
//                        var customTOdayData = fixtureListData()
//                        let date = Date().dateToString(format: Keys.datefullFormat.rawValue)
//                        customTOdayData?.eventTime = date
//                        customTOdayData?.type = "today"
//                        if let todayDateDataa = customTOdayData{
//                            playFixtureResult.append(todayDateDataa)
//                        }
//                    }
//                    dataSource?.items = playFixtureResult
//                    tableViewGameDetail.reloadData()
//                    //  }
//                }else{
//                    //   DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//                    totalCount = totalCount + list.count
//                    playFixtureResult = playFixtureResult + list
//                    dataSource?.items = playFixtureResult
//                    tableViewGameDetail.reloadData()
//                    //  }
//                }
//                
//          
//                
//                if playFixtureResult.count == 0{
//                    self.viewGameNoData.isHidden = false
//                }else{
//                    self.viewGameNoData.isHidden = true
//                }
//                if list.isEmpty{
//                    //    tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
//                }else{
//                    // tableViewGameDetail.switchRefreshFooter(to: .normal)
//                }
//                
//                let footerRefreshView = Utility.GetRefreshFooterView()
//                //            tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
//                //                self?.pageNo += 1
//                //                self?.pagination = true
//                //               // self?.getGamePlayApi(type: "game")
//                //            }
//                
//            case .failure(let str, _):
//                if pageNo > 1 {
//                    pageNo -= 1
//                }
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//            }
//        }
    
    func getGamePlayApi(type:String,pullRefreshh : Bool,screen:String) {
        if pagination == false{
            if pullRefreshh == false{
                if !playGameResults.isEmpty, totalCount <= playGameResults.count {
                    return
                }
            }
            self.index = 0
            APIManager.shared.request(with: HomeEndPoint.getPlay(pageNo: pageNo, type: type, lat: lat, long: lng, tryoutType: nil, userId: nil,screen: screen), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleGamePlayResponse(response: response,screen: screen)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getPlay(pageNo: pageNo, type: type, lat: lat, long: lng, tryoutType: nil, userId: nil,screen: screen), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleGamePlayResponse(response: response,screen: screen)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    
    func handleGamePlayResponse(response: Response,screen:String) {
        switch response {
        case .success(let data):
            tableViewGameDetail.es.stopPullToRefresh()
            guard let gameData = data as? SearchGameData, let list = gameData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            
        //  let coun  gameData.count ?? 0
            
            self.countGame = list.count +  self.countGame
            
            self.pagination = false
          
            if pageNo == 1{
                //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                playGameResults.removeAll()
                totalGameCount = gameData.count ?? 0
                totalCount = list.count
                playGameResults = list
              //  dataSource?.items = playGameResults
                //  }
            }else{
                //   DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playGameResults = playGameResults + list
               // dataSource?.items = playGameResults
            }
 
            if playGameResults.count > 0 {
                if playGameResults.count > 1 && gameData.ad != nil{
                    if let adsData = gameData.ad {
                        var startRange = 0
                        let adGameData = GameDetailData()
                        adGameData.advertisement = adsData
                        let presntArr = self.playGameResults.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            let lastObject = presntArr.last
                            let mArray = self.playGameResults as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playGameResults.count{
                            adPlacementIndex = self.playGameResults.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playGameResults.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playGameResults.insert(adGameData, at: adPlacementIndex)
                        }
                    }
                }
            }
            
            tableViewGameDetail.reloadData()
            pullControl.endRefreshing()

            if playGameResults.count == 0{
                self.viewGameNoData.isHidden = false
                self.viewNoData.isHidden = true
            }else{
                self.viewGameNoData.isHidden = true
                self.viewNoData.isHidden = true
            }
            if list.isEmpty{
                tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewGameDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    if self?.countGame == gameData.count{
                        self?.tableViewGameDetail.es.stopPullToRefresh()
                        self?.tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
                        return
                    }
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getGamePlayApi(type: "game", pullRefreshh: false,screen: screen)
                }
            }
            
        case .failure(let str, _):
            tableViewGameDetail.es.stopPullToRefresh()
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func getGameFilterPlayApi(type:String,minPrice:Int,maxPrice:Int,minAge:Int,maxAge:Int,minDistance:Int,maxDistance:Int,paymentType:String,gameType:String,pullRefreshh : Bool,screen:String,gender:String,date:String?) {
        if pagination == false{
            if pullRefreshh == false{
                if !playGameResults.isEmpty, totalCount <= playGameResults.count {
                    return
                }
            }
            self.index = 0
            APIManager.shared.request(with: HomeEndPoint.getFilterPlay(pageNo: pageNo, type: type, lat: lat, long: lng,minPrice: minPrice,maxPrice:maxPrice,minDistance:minDistance,maxDistance:maxDistance,paymentType:paymentType,screen: screen, date: date ?? nil), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleGameFilterPlayResponse(response: response, type: type, minPrice: minPrice, maxPrice: maxPrice, minAge: minAge, maxAge: maxAge, minDistance: minDistance, maxDistance: maxDistance, paymentType: paymentType, gameType: gameType,screen:screen,gender:gender)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getFilterPlay(pageNo: pageNo, type: type, lat: lat, long: lng,minPrice: minPrice,maxPrice:maxPrice,minDistance:minDistance,maxDistance:maxDistance,paymentType:paymentType,screen: screen, date: date ?? nil), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleGameFilterPlayResponse(response: response, type: type, minPrice: minPrice, maxPrice: maxPrice, minAge: minAge, maxAge: maxAge, minDistance: minDistance, maxDistance: maxDistance, paymentType: paymentType, gameType: gameType,screen:screen,gender: gender)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    func handleGameFilterPlayResponse(response: Response,type:String,minPrice:Int,maxPrice:Int,minAge:Int,maxAge:Int,minDistance:Int,maxDistance:Int,paymentType:String,gameType:String,screen:String,gender:String) {
        switch response {
        case .success(let data):
            tableViewGameDetail.es.stopPullToRefresh()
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
                totalGameCount = gameData.count ?? 0
                totalCount = list.count
                playGameResults = list
                dataSource?.items = playGameResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
                //  }
            }else{
                //   DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playGameResults = playGameResults + list
                dataSource?.items = playGameResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
                //  }
            }
//            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//                if searchPlayerResults.count == 0 {
//                   // usersSearchResultVC?.lblSearchCount.isHidden = true
//                    usersSearchResultVC?.viewNoData.isHidden = false
//                }else{
//                   // usersSearchResultVC?.lblSearchCount.isHidden = false
//                    usersSearchResultVC?.viewNoData.isHidden = true
//                }
//            }
            if playGameResults.count > 0 {
                if playGameResults.count > 1 && gameData.ad != nil{
                    if let adsData = gameData.ad {
                        var startRange = 0
                        let adGameData = GameDetailData()
                        adGameData.advertisement = adsData
                        let presntArr = self.playGameResults.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.playGameResults as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playGameResults.count{
                            adPlacementIndex = self.playGameResults.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playGameResults.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playGameResults.insert(adGameData, at: adPlacementIndex)
                        }
                    }
                }
            }
            tableViewGameDetail.reloadData()
            pullControl.endRefreshing()
            
            if playGameResults.count == 0{
                self.viewGameNoData.isHidden = true
                self.viewNoData.isHidden = false
            }else{
                self.viewGameNoData.isHidden = true
                self.viewNoData.isHidden = true
            }
            if list.isEmpty{
                tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewGameDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getGameFilterPlayApi(type:type, minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: screen,gender: gender,date:self?.gameMilliDate ?? nil)
                }
            }
            
        case .failure(let str, _):
            tableViewGameDetail.es.stopPullToRefresh()
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func getTryoutPlayApi(type:String,pullRefreshh : Bool) {
        if pagination == false{
            if pullRefreshh == false{
                if !playTryoutResults.isEmpty, totalCount <= playTryoutResults.count {
                    return
                }
            }
            self.index = 0
            APIManager.shared.request(with: HomeEndPoint.getPlayTryout(pageNo: pageNo, type: type, lat: lat, long: lng), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleTryoutPlayResponse(response: response)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getPlayTryout(pageNo: pageNo, type: type, lat: lat, long: lng), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleTryoutPlayResponse(response: response)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    
    func handleTryoutPlayResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let tryoutData = data as? SearchTryoutData, let list = tryoutData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            self.pagination = false
            if pageNo == 1{
               // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                playTryoutResults.removeAll()
                totalGameCount = tryoutData.count ?? 0
               totalCount = list.count
                playTryoutResults = list
                dataSource?.items = playTryoutResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
               // }
            }else{
               // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                if !list.isEmpty{
                    totalCount = totalCount + list.count
                    playTryoutResults = playTryoutResults + list
                    dataSource?.items = playTryoutResults
                }
//                    tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
               // }
            }
//            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//                if searchPlayerResults.count == 0 {
//                   // usersSearchResultVC?.lblSearchCount.isHidden = true
//                    usersSearchResultVC?.viewNoData.isHidden = false
//                }else{
//                   // usersSearchResultVC?.lblSearchCount.isHidden = false
//                    usersSearchResultVC?.viewNoData.isHidden = true
//                }
//            }
            if playTryoutResults.count > 0 {
                if playTryoutResults.count > 1 && tryoutData.ad != nil{
                    if let adsData = tryoutData.ad {
                        var startRange = 0
                        let adGameData = GameDetailData()
                        adGameData.advertisement = adsData
                        let presntArr = self.playTryoutResults.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.playTryoutResults as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playTryoutResults.count{
                            adPlacementIndex = self.playTryoutResults.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playTryoutResults.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playTryoutResults.insert(adGameData, at: adPlacementIndex)
                        }
                    }
                }
            }
            
            tableViewGameDetail.reloadData()
            pullControl.endRefreshing()
            
            if playTryoutResults.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
            
            if list.isEmpty{
                tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewGameDetail.switchRefreshFooter(to: .normal)
            }
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getTryoutPlayApi(type: "tryout", pullRefreshh: false)
                }
            }
            
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func getTryoutFilterPlayApi(type:String,minPrice:Int,maxPrice:Int,minAge:Int,maxAge:Int,minDistance:Int,maxDistance:Int,paymentType:String,gameType:String,pullRefreshh : Bool) {
        if pagination == false{
           if pullRefreshh == false{
                if !playTryoutResults.isEmpty, totalCount <= playTryoutResults.count {
                    return
                }
            }
            self.index = 0
            APIManager.shared.request(with: HomeEndPoint.getFilterTryoutPlay(pageNo: pageNo, type: type, lat: lat, long: lng,minPrice: minPrice,maxPrice:maxPrice,minAge:minAge,maxAge:maxAge,minDistance:minDistance,maxDistance:maxDistance,paymentType:paymentType), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleTryoutFilterPlayResponse(response: response, type: type, minPrice: minPrice, maxPrice: maxPrice, minAge: minAge, maxAge: maxAge, minDistance: minDistance, maxDistance: maxDistance, paymentType: paymentType, gameType: gameType)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getFilterTryoutPlay(pageNo: pageNo, type: type, lat: lat, long: lng,minPrice: minPrice,maxPrice:maxPrice,minAge:minAge,maxAge:maxAge,minDistance:minDistance,maxDistance:maxDistance,paymentType:paymentType), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleTryoutFilterPlayResponse(response: response, type: type, minPrice: minPrice, maxPrice: maxPrice, minAge: minAge, maxAge: maxAge, minDistance: minDistance, maxDistance: maxDistance, paymentType: paymentType, gameType: gameType)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    
    func handleTryoutFilterPlayResponse(response: Response,type:String,minPrice:Int,maxPrice:Int,minAge:Int,maxAge:Int,minDistance:Int,maxDistance:Int,paymentType:String,gameType:String) {
        switch response {
        case .success(let data):
            guard let tryoutData = data as? SearchTryoutData, let list = tryoutData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            self.pagination = false
            if pageNo == 1{
               // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                playTryoutResults.removeAll()
                totalGameCount = tryoutData.count ?? 0
               totalCount = list.count
                playTryoutResults = list
                dataSource?.items = playTryoutResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
               // }
            }else{
               // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                    playTryoutResults = playTryoutResults + list
                    dataSource?.items = playTryoutResults
//                    tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
               // }
            }
//            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//                if searchPlayerResults.count == 0 {
//                   // usersSearchResultVC?.lblSearchCount.isHidden = true
//                    usersSearchResultVC?.viewNoData.isHidden = false
//                }else{
//                   // usersSearchResultVC?.lblSearchCount.isHidden = false
//                    usersSearchResultVC?.viewNoData.isHidden = true
//                }
//            }
            if playTryoutResults.count > 0 {
                if playTryoutResults.count > 1 && tryoutData.ad != nil{
                    if let adsData = tryoutData.ad {
                        var startRange = 0
                        let adGameData = GameDetailData()
                        adGameData.advertisement = adsData
                        let presntArr = self.playTryoutResults.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.playTryoutResults as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playTryoutResults.count{
                            adPlacementIndex = self.playTryoutResults.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playTryoutResults.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playTryoutResults.insert(adGameData, at: adPlacementIndex)
                        }
                    }
                }
            }
            
            tableViewGameDetail.reloadData()
            pullControl.endRefreshing()
            
            if playTryoutResults.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
            
            if list.isEmpty{
                tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewGameDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getTryoutFilterPlayApi(type:type, minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false)
                }
            }
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func getFieldPlayApi(type:String,pullRefreshh : Bool) {
        if pagination == false{
            if pullRefreshh == false{
                if !playFieldResults.isEmpty, totalCount <= playFieldResults.count {
                    return
                }
            }
            
            APIManager.shared.request(with: HomeEndPoint.getPlayField(pageNo: pageNo, type: type, lat: lat, long: lng), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleFieldPlayResponse(response: response)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getPlayField(pageNo: pageNo, type: type, lat: lat, long: lng), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleFieldPlayResponse(response: response)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    
    func handleFieldPlayResponse(response: Response) {
        switch response {
        case .success(let data):
            tableViewGameDetail.es.stopPullToRefresh()
            guard let fieldData = data as? SearchFieldData, let list = fieldData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            self.pagination = false
            if pageNo == 1{
                // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                playFieldResults.removeAll()
                totalGameCount = fieldData.count ?? 0
                totalCount = list.count
                playFieldResults = list
                dataSource?.items = playFieldResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
                //  }
            }else{
                //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playFieldResults = playFieldResults + list
                dataSource?.items = playFieldResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
                //  }
            }
            
            if playFieldResults.count > 0 {
                if playFieldResults.count > 1 && fieldData.ad != nil{
                    if let adsData = fieldData.ad {
                        var startRange = 0
                        let adFieldData = DescriptionData()
                        adFieldData.advertisement = adsData
                        let presntArr = self.playFieldResults.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.playFieldResults as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playFieldResults.count{
                            adPlacementIndex = self.playFieldResults.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playFieldResults.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playFieldResults.insert(adFieldData, at: adPlacementIndex)
                        }
                    }
                }
            }
            
            tableViewGameDetail.reloadData()
            pullControl.endRefreshing()

            if playFieldResults.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
            if list.isEmpty{
                tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewGameDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getFieldPlayApi(type: "field", pullRefreshh: false)
                }
            }
        case .failure(let str, _):
            tableViewGameDetail.es.stopPullToRefresh()
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func getFieldFilterPlayApi(type:String,minPrice:Int,maxPrice:Int,minSize:Int,maxSize:Int,minDistance:Int,maxDistance:Int,groundType:String,pullRefreshh : Bool) {
        if pagination == false{
            if pullRefreshh == false{
                if !playFieldResults.isEmpty, totalCount <= playFieldResults.count {
                    return
                }
            }
            self.index = 0
            APIManager.shared.request(with: HomeEndPoint.getFilterFieldPlay(pageNo: pageNo, type: type, lat: lat, long: lng,minPrice: minPrice,maxPrice:maxPrice,minSize:minSize,maxSize:maxSize,minDistance:minDistance,maxDistance:maxDistance,groundType:groundType), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleFieldFilterPlayResponse(response: response, type: type, minPrice: minPrice,maxPrice:maxPrice,minSize:minSize,maxSize:maxSize,minDistance:minDistance,maxDistance:maxDistance,groundType:groundType)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getFilterFieldPlay(pageNo: pageNo, type: type, lat: lat, long: lng,minPrice: minPrice,maxPrice:maxPrice,minSize:minSize,maxSize:maxSize,minDistance:minDistance,maxDistance:maxDistance,groundType:groundType), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleFieldFilterPlayResponse(response: response, type: type, minPrice: minPrice,maxPrice:maxPrice,minSize:minSize,maxSize:maxSize,minDistance:minDistance,maxDistance:maxDistance,groundType:groundType)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    
    func handleFieldFilterPlayResponse(response: Response,type:String,minPrice: Int,maxPrice:Int,minSize:Int,maxSize:Int,minDistance:Int,maxDistance:Int,groundType:String) {
        switch response {
        case .success(let data):
            tableViewGameDetail.es.stopPullToRefresh()
            guard let fieldData = data as? SearchFieldData, let list = fieldData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            self.pagination = false
            
            if pageNo == 1{
                // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                playFieldResults.removeAll()
                totalGameCount = fieldData.count ?? 0
                totalCount = list.count
                playFieldResults = list
             //   dataSource?.items = playFieldResults
                tableViewGameDetail.reloadData()
                pullControl.endRefreshing()
                //  }
            }else{
                //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playFieldResults = playFieldResults + list
          //      dataSource?.items = playFieldResults
                tableViewGameDetail.reloadData()
                pullControl.endRefreshing()
                //  }
            }
            if playFieldResults.count > 0 {
                if playFieldResults.count > 1 && fieldData.ad != nil{
                    if let adsData = fieldData.ad {
                        var startRange = 0
                        let adFieldData = DescriptionData()
                        adFieldData.advertisement = adsData
                        let presntArr = self.playFieldResults.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.playFieldResults as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playFieldResults.count{
                            adPlacementIndex = self.playFieldResults.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playFieldResults.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playFieldResults.insert(adFieldData, at: adPlacementIndex)
                        }
                    }
                }
            }
            tableViewGameDetail.reloadData()
            pullControl.endRefreshing()
            
            if playFieldResults.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
            if list.isEmpty{
                tableViewGameDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewGameDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewGameDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getFieldFilterPlayApi(type: "field", minPrice: minPrice, maxPrice: maxPrice, minSize: minSize, maxSize: maxSize, minDistance: minDistance, maxDistance: maxDistance, groundType: groundType, pullRefreshh: false)
                }
            }
            
        case .failure(let str, _):
            tableViewGameDetail.es.stopPullToRefresh()
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func apiGetAmenitiesAndGrassType () {
//        arrFilter.removeAll()
//        arrAmenities.removeAll()
        
        if !arrFilter.isEmpty{
            return
        }
        
        APIManager.shared.request(with: BookAFieldEndPoint.getAmenitiesAndtypes , completion: { (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? Filtermodel else {return}
                guard let filterData = responses.data  else {return}
                
                
                if let groundType = filterData.groundtypes , let amenities = filterData.amenities {
                
                    self.arrFilter.append(contentsOf: groundType)
                    //self.arrAmenities = amenities
                    
                    //var arr = amenities
                    
                    let model : LanguageHandlerString = LanguageHandlerString.init()
                    model._id = "All"
                    model.ar  = "الكل"
                    model.en  = "All"
                    self.arrFilter.insert(model, at: 0)

                   // self.arrFilter.append(contentsOf: arr)
                }
                
               // self.filterDataSource?.items = self.arrFilter
                //self.TableViewFilters.reloadData()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
            }, loader: true)
    }
    
    
}

extension NewGameDetailPlayTabVC : DelegatePlayFilterImplemented{
    
    func fieldFilterApplied(minPrice: Double?, maxPrice: Double?, minSize: Double?, maxSize: Double?, minDistance: Double?, maxDistance: Double?, fieldtype: String?,fieldTypeID fieldTypeId:String?, isFilterApplied: Bool, type: NewPlayType) {
        totalCount = 0
        pagination = false
        pageNo = 1
        countGame = 0
        self.minPrice = minPrice ?? 0
        self.maxPrice = maxPrice ?? 0
        self.minSize = minSize ?? 0
        self.maxSize = maxSize ?? 0
        self.minDistance = minDistance ?? 0
        self.maxDistance = maxDistance ?? 0
        self.isFilterApplied = isFilterApplied
        self.fieldtype = fieldtype ?? ""
        self.fieldtypeID = fieldTypeId ?? ""
    
//        self.tableViewGameDetail.backgroundView = nil
        playFieldResults.removeAll()
        self.tableViewGameDetail?.reloadData()
            if isFilterApplied{
                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice ?? 0), maxPrice: Int(maxPrice ?? 0), minSize: Int(minSize ?? 0), maxSize: Int(maxSize ?? 0), minDistance: Int(minDistance ?? 0), maxDistance: Int(maxDistance ?? 0), groundType: fieldTypeId ?? "", pullRefreshh: false)
            }else{
                getFieldPlayApi(type: "field", pullRefreshh: false)
            }
    }
    
    func filterApplied(minPrice: Double?, maxPrice: Double?, minAge: Double?, maxAge: Double?, minDistance: Double?, maxDistance: Double?, gameType: String?, isFilterApplied: Bool, paymentType: String?,type:NewPlayType,genderType: String?, date: String?,selectedDate:Double?) {
        totalCount = 0
        pagination = false
        pageNo = 1
        countGame = 0
        self.minPrice = minPrice ?? 0
        self.maxPrice = maxPrice ?? 0
        self.minAge = minAge ?? 0
        self.maxAge = maxAge ?? 0
        self.minDistance = minDistance ?? 0
        self.maxDistance = maxDistance ?? 0
        self.gameType = gameType ?? ""
        self.paymentType = paymentType ?? ""
        self.genderType = genderType ?? ""
        self.isFilterApplied = isFilterApplied
        self.gameDate = date ?? ""
        self.selectedDate = selectedDate ?? 0.0
        
//        if let date = (date)?.stringToDateWithFormatWithLocale(format: Keys.dateFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue).millisecondsSince1970  {
//            let finalDate = date //+ Double(NSTimeZone.local.secondsFromGMT() * 1000)
//            gameMilliDate =  finalDate.abs.toString
//        }else{
//            gameMilliDate = nil
//        }
        
        
//        if let date = (date)?.stringToDateWithFormatWithLocale(format: Keys.dateFilterFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue).millisecondsSince1970  {
//            let finalDate = date //+ Double(NSTimeZone.local.secondsFromGMT() * 1000)
//            gameMilliDate =  finalDate.abs.toString
//        }else{
//            gameMilliDate = nil
//        }
        
        let locale = L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue//"en_US_POSIX"
        
//        if let date = (date)?.stringToDateWithFormatWithLocale(format: "dd-MMM-yyyy", locale: locale) {
//            let milliseconds = (date.timeIntervalSince1970 * 1000.0).rounded()
//            gameMilliDate = milliseconds.description
//        } else {
//            print("❌ Failed to parse date")
//            gameMilliDate = nil
//        }
        
     //   gameMilliDate = String(selectedDate ?? 0.0)
        
        if let dateee = selectedDate{
            gameMilliDate = String(dateee)
        }else{
            gameMilliDate = nil
        }
        
        if type == .games{
        playGameResults.removeAll()
        self.dataSource?.items = []
        self.tableViewGameDetail?.reloadData()
            if isFilterApplied{
                getGameFilterPlayApi(type: "game", minPrice: Int(minPrice ?? 0), maxPrice: Int(maxPrice ?? 0), minAge: Int(minAge ?? 0), maxAge: Int(maxAge ?? 0), minDistance: Int(minDistance ?? 0), maxDistance: Int(maxDistance ?? 0), paymentType: paymentType ?? "", gameType: gameType?.uppercased() ?? "", pullRefreshh: false,screen: selectedClickFor,gender: genderType ?? "",date:gameMilliDate ?? nil)
            }else{
                getGamePlayApi(type: "game", pullRefreshh: false,screen: selectedClickFor)
            }
        }else if type == .tryouts{
            playTryoutResults.removeAll()
            self.dataSource?.items = []
            self.tableViewGameDetail?.reloadData()
            if isFilterApplied{
                getTryoutFilterPlayApi(type: "tryout", minPrice: Int(minPrice ?? 0), maxPrice: Int(maxPrice ?? 0), minAge: Int(minAge ?? 0), maxAge: Int(maxAge ?? 0), minDistance: Int(minDistance ?? 0), maxDistance: Int(maxDistance ?? 0), paymentType: paymentType ?? "", gameType: gameType ?? "", pullRefreshh: false)
            }else{
                getTryoutPlayApi(type: "tryout", pullRefreshh: false)
            }
        }
    }
 
}

extension NewGameDetailPlayTabVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if type == .games{
            return playGameResults.count
        }else if type == .tryouts{
            return playTryoutResults.count
        }else if type == .fields{
            return playFieldResults.count
        }
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if type == .games{
            if playGameResults.count > 0{
                let gameData = playGameResults[indexPath.row]
                if gameData.advertisement == nil{
                    if let cell = tableView.dequeueReusableCell(withIdentifier: GamesTVCell.className, for: indexPath) as? GamesTVCell{
                        cell.selectionStyle = .none
                        //cell.confi()
                        cell.comeFromFixture = "Play Game"
                        let games = playGameResults[indexPath.row]
                        if games.friends?.count == 0 || games.friends == nil {
                            cell.stackViewJoinee.isHidden = true
                            cell.viewJoineeFriendHeghtConstraint.constant = 0
                            cell.stackJoineeBottomConstraint.constant = 10
                            cell.belowViewHeight.constant = 70 + 30 //+ 30
                            if games.captainVsCaptain == true || games.captainSet == true{
                                //self.dataSource?.cellHeight = 346
                            }else{
                               // self.dataSource?.cellHeight = 229
                            }
                        }else if games.joinedCount == 0{
                            cell.stackViewJoinee.isHidden = true
                            cell.viewJoineeFriendHeghtConstraint.constant = 0
                            cell.stackJoineeBottomConstraint.constant = 10
                            cell.belowViewHeight.constant = 70 + 30 //+ 30
                            if games.captainVsCaptain == true || games.captainSet == true{
                               // self.dataSource?.cellHeight = 346
                            }else{
                              //  self.dataSource?.cellHeight = 229
                            }
                        }else{
                            cell.stackViewJoinee.isHidden = false
                            cell.viewJoineeFriendHeghtConstraint.constant = 24
                            cell.stackJoineeBottomConstraint.constant = 16
                            cell.belowViewHeight.constant = 104 + 40 //+ 30
                            if games.captainVsCaptain == true || games.captainSet == true{
                               // self.dataSource?.cellHeight = 380
                            }else{
                              //  self.dataSource?.cellHeight = 263
                            }
                        }
                        cell.item = games
                        cell.btnShare.tag = indexPath.row
                        cell.clouserGameShare = {[self] tag in
                      //      guard let gameData = games else {return}
                            GIFLoader.shared.showGIFLoaderXib()
                            let gameData = playGameResults[tag]
                            let date = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                            
                            let time = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                            let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                            let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                            
                            let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
                            
                            let msg = self.getShareMessage(title: ^gameData.title, date: ^date, time: ^time,type:"")
                            
                            let text = L102Language.isSpanish ? spanishMsg : msg
                            
                    //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                            self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData._id, txt: ^text)
                        }
                        
                        
                        return cell
                    }
                }else{
                    if let cell = tableView.dequeueReusableCell(withIdentifier: AdsNewTVCell.className, for: indexPath) as? AdsNewTVCell{
                        cell.selectionStyle = .none
                        cell.modelAds = gameData.advertisement
                        //heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                        cell.delegate = self
                        cell.index = indexPath
                        cell.reloadBlock = {[weak self] in
                            //                        self?.tableViewFieldList?.beginUpdates()
                            //                        self?.tableViewFieldList?.endUpdates()
                        }
                        return cell
                    }
                }
            }
        }else if type == .tryouts{
            if playTryoutResults.count > 0{
                let tryout = playTryoutResults[indexPath.row]
                if tryout.advertisement == nil{
                    if let cell = tableView.dequeueReusableCell(withIdentifier: TryoutTVCell.className, for: indexPath) as? TryoutTVCell{
                        cell.selectionStyle = .none
                        cell.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell.item = tryout
                        
                        cell.clouserTryoutShare = {
                      //      guard let gameData = games else {return}
                            GIFLoader.shared.showGIFLoaderXib()
                            let date = tryout.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                            
                            let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                            let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                            
                            let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                            
                            let msg = self.getShareMessage(title: ^tryout.title, date: ^date, time: ^tryout.time,type:"tryout")
                            
                            let text = L102Language.isSpanish ? spanishMsg : msg
                            
                    //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                            self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryout._id, txt: ^text)
                        }
                        
                        
                        
                    }
                }else{
                    if let cell = tableView.dequeueReusableCell(withIdentifier: AdsNewTVCell.className, for: indexPath) as? AdsNewTVCell{
                        cell.selectionStyle = .none
                        cell.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell.modelAds = tryout.advertisement
                        //heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                        cell.delegate = self
                        cell.index = indexPath
                        cell.reloadBlock = {[weak self] in
                            //                        self?.tableViewFieldList?.beginUpdates()
                            //                        self?.tableViewFieldList?.endUpdates()
                        }
                        return cell
                    }
                }
            }
        }else if type == .fields{
            if playFieldResults.count > 0{
                let fields = playFieldResults[indexPath.row]
                if fields.advertisement == nil{
                    if let cell = tableView.dequeueReusableCell(withIdentifier: FieldTVCell.className, for: indexPath) as? FieldTVCell{
                        cell.selectionStyle = .none
                        cell.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell.item = fields
                    }
                }else{
                    if let cell = tableView.dequeueReusableCell(withIdentifier: AdsNewTVCell.className, for: indexPath) as? AdsNewTVCell{
                        cell.selectionStyle = .none
                        cell.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell.modelAds = fields.advertisement
                        //heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                        cell.delegate = self
                        cell.index = indexPath
                        cell.reloadBlock = {[weak self] in
                            //                        self?.tableViewFieldList?.beginUpdates()
                            //                        self?.tableViewFieldList?.endUpdates()
                        }
                        return cell
                    }
                }
            }
        }
        return UITableViewCell()

    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if type == .games{
            if playGameResults.count > 0 {
                let games = playGameResults[indexPath.row]
                if games.advertisement == nil {
                    
                  /*  let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    let vc = StoryboardScene.Play.gameDetailPlayerViewController.instantiate()
                    vc.controllerTypee = "NewSearchResultsVC"
                    vc.gameId = games._id
                    
                    navigationController.modalPresentationStyle = .fullScreen
                    navigationController.viewControllers = [vc]
                    ez.topMostVC?.presentVC(navigationController)*/
                    
                 //   StoryboardScene.Play.newGamePlayTabViewController.instantiate()
                    
//                    let vc = StoryboardScene.Play.gameDetailPlayerViewController.instantiate() //R.storyboard.play.gameDetailPlayerViewController()!
//                    vc.controllerTypee = "NewSearchResultsVC"
//                    vc.gameId = games._id
//                    
//                    self.pushVC(vc)
                    
                    UserDefaults.standard.setValue(games._id, forKey: "GameIdd")
                    UserDefaults.standard.synchronize()
                    
                    NotificationCenter.default.post(name: Notification.Name("NotificationPushGame"), object: nil)
                }
            }
        }else if type == .tryouts{
            if playTryoutResults.count > 0{
                let tryout = playTryoutResults[indexPath.row]
                if tryout.advertisement == nil {
                   // let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.controllerTypee = "NewSearchResultsVC"
                    vc.gameId = tryout._id
                    self.pushVC(vc)
                }
            }
        }else if type == .fields{
            if playFieldResults.count > 0{
                let fields = playFieldResults[indexPath.row]
                let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
                vc.fieldDetailModel = fields
                vc.fieldDetailId = fields._id ?? ""
                vc.isFromDiscoverTab = true
                vc.isHideBottomBtn = true
                self.pushVC(vc)
            }
        }
        
        
//        if playFixtureResult.count > 0 {
//            let dataaType = playFixtureResult[indexPath.row].type
//            if dataaType == "game" || dataaType == "tryout" || dataaType == "voting" {
//                let games = playFixtureResult[indexPath.row].gameId
//                let vc = R.storyboard.play.gameDetailPlayerViewController()!
//                vc.controllerTypee = "NewSearchResultsVC"
//                vc.gameId = games?._id
//                self.pushVC(vc)
//            }else if dataaType == "upcomingBooking"{
//                let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
//                vc.bookingData = playFixtureResult[indexPath.row].bookingId
//                vc.isPast = false
//                vc.delegate = self
//                self.pushVC(vc)
//                
//            }else if dataaType == "pastBooking"{
//                let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
//                vc.bookingData = playFixtureResult[indexPath.row].bookingId
//                vc.isPast = true
//                vc.delegate = self
//                self.pushVC(vc)
//            }
//        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if type == .games{
            if playGameResults.count > 0 {
                let dataaType = playGameResults[indexPath.row]
                if dataaType.advertisement == nil{
                    let games = playGameResults[indexPath.row]
                    if games.friends?.count == 0 || games.friends == nil {
                        if games.captainVsCaptain == true || games.captainSet == true{
                            return 326 + 40 + 40 //+ 23  //346
                        }else{
                            return 229 + 40 + 40 //+ 23
                        }
                    }else if games.joinedCount == 0{
                        if games.captainVsCaptain == true || games.captainSet == true{
                            return 326 + 40 + 40 //+ 23//346
                        }else{
                            return 229 + 40 + 40 //+ 23
                        }
                    }else{
                        if games.captainVsCaptain == true || games.captainSet == true{
                            return 360 + 40 + 40 //+ 23//380
                        }else{
                            return 263 + 40 + 40 //+ 23
                        }
                    }
                }else{
                   if dataaType.advertisement?.url == "" || dataaType.advertisement?.url == nil {
                        let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width)//103
                        return heightAdvertisement
                    }else{
                        let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 133 + 20
                        return heightAdvertisement
                    }
                }
            }
        }else if type == .tryouts{
            if playTryoutResults.count > 0{
                let dataaType = playTryoutResults[indexPath.row]
                if dataaType.advertisement == nil{
                    return 187
                }else{
                    if dataaType.advertisement?.url == "" || dataaType.advertisement?.url == nil {
                         let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 103
                         return heightAdvertisement
                     }else{
                         let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 133 + 20
                         return heightAdvertisement
                     }
                }
            }
        }
        else if type == .fields{
            if playFieldResults.count > 0{
                let dataaType = playFieldResults[indexPath.row]
                if dataaType.advertisement == nil{
                    return 187
                }else{
                    if dataaType.advertisement?.url == "" || dataaType.advertisement?.url == nil {
                         let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 103
                         return heightAdvertisement
                     }else{
                         let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 133 + 20
                         return heightAdvertisement
                     }
                }
            }
        }
        return UITableView.automaticDimension
    }
    
//     func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 100
//    }
    
}

extension NewGameDetailPlayTabVC: FeedsCellDelegate {
    
    func actionPostLikeCommentAndShare(indexpath: IndexPath?, tag: Int?) {
        
        guard let indexPath = indexpath else {return}
        
//        if let model = self.feedDataSource?.items?[indexPath.row] as? Feeds  {
//            
//            switch tag {
//                
//            case 1?:
//                self.handleFeedsLikeFeature(indexPath : indexPath , model : model)
//                
//            case 2?:
//                self.handleCommentFeature(indexPath : indexPath , model : model)
//                
//            case 3?:
//                self.handleShare(indexPath: indexPath, model: model)
//                
//            case 4?:
//                
//                let vc = StoryboardScene.SideMenu.followersListViewController.instantiate()
//                vc.feedId = model._id
//                vc.listCount = ^model.likes
////                self.pushVC(vc)
////                presentVC(vc)
//                let navigationController = UINavigationController.init()
//                navigationController.isNavigationBarHidden = true
//                navigationController.viewControllers = [vc]
//                navigationController.modalPresentationStyle = .fullScreen
//                ez.topMostVC?.presentVC(navigationController)
//
//            default: break
//            }
//        }
    }
    
    func actionViewProfile(id: String?) {
        
        guard let userId = id else {return}
        self.openOtherUserProfile(userId: userId)
    }

    
    func actionFilterBtnPressed(senderTag: Int?) {
        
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
    
    
    // MARK: - Handle Feeds Feature - Like , Comment , Share
    func handleFeedsLikeFeature (indexPath  : IndexPath , model : Feeds) {
        
//        let isLiked = model.isLikedPost == true ? "false" : "true"
//
//        if indexPath.row >= self.arrDataSource.count {
//            return
//        }
//
//        let model = self.arrDataSource[indexPath.row]
//        model.isLikedPost = isLiked.toBool()
//
//        if var countLike = model.likes {
//
//            countLike += (isLiked == "true") ? 1 : -1
//            model.likes = countLike
//        }
//        if let cell = tableViewFeeds.cellForRow(at: indexPath) as? FeedTableViewCell {
//            cell.likeCountUpdate(selected: isLiked == "true")
//        }
//        if let cell = tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell {
//            cell.likeCountUpdate(selected: isLiked == "true")
//        }
//
//        apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: model._id, isLike: isLiked))
//        //        tableViewFeeds.reloadRows(at: [indexPath], with: .none)
    }
    
    // comment Feature
    func handleCommentFeature (indexPath  : IndexPath , model : Feeds) {
        
//        let vc = StoryboardScene.Home.commentsViewController.instantiate()
//        vc.postId = model._id
//        vc.delegate = self
//        vc.indexPath = indexPath
//
//        pushVC(vc)
    }
    
    // post share feature
    func handleShare(indexPath  : IndexPath , model : Feeds) {
        
//        guard let postId = model._id else  {return}
//        GIFLoader.shared.showGIFLoaderXib()
//        EventsManager.logEvent(withNameString: "SharingFeed", infoDictionary: nil)
//
//        var type = DeeplinkType.postShared.rawValue
//        var textMsg = /model.textFeed
//        let arr = arrCityListing.filter({$0._id == /self.selectedCityId})
//        let selectedAgeGroupp = selectedAgeGroup.sorted(by: <)
//        let selectedAgeGroupArray = selectedAgeGroupp.map{"u \($0)"}
//        let str = selectedAgeGroupp.first != 0 ? self.convertArrayIntoJsonForFilterShare(array: selectedAgeGroupArray) : nil
//
//        if model.feedType == "TOTM" {
//            type = DeeplinkType.totm.rawValue
//            let cell = self.tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell
//            let image = cell?.getCardImage() ?? UIImage()
//            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed
//            textMsg = /IndividualFilterText(rawValue: /model.selectedFilter)?.tomMessage(city: L102Language.isRTL ?  /arr.first?.ar : /arr.first?.en, age: /str)
//            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)
//            return
//        } else if model.feedType == "TOTW" {
//            type = DeeplinkType.totw.rawValue
//            let cell = self.tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell
//            let image = cell?.getCardImage() ?? UIImage()
//            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed
//            textMsg = /IndividualFilterText(rawValue: /model.selectedFilter)?.towMessage(city: L102Language.isRTL ?  /arr.first?.ar : /arr.first?.en, age: /str)
//            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)
//            return
//        }
//
//        self.CreateBranchIOLink(type: type , id : postId, txt: textMsg)
    }

    func openOtherUserProfile(userId: String?) {
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if type == .games{
            let view = GamesNewHeaderView.instanceFromNib()
            //view.imgFilter.isHidden = false
           // view.lblTitle?.text = "\(totalGameCount) " + "Games found for you".localized
            view.redirectTofilter = { [weak self] in
                
                let navigationController = UINavigationController.init()
                navigationController.isNavigationBarHidden = true
                let vc = StoryboardScene.Play.gamePlayerFilterVc.instantiate()
                vc.delegate = self
                vc.type = NewPlayType.games
                if let ff = self?.isFilterApplied{
                    vc.isFilterApplied = ff
                }
                vc.minPrice = self?.minPrice ?? 0.0
                vc.maxPrice = self?.maxPrice ?? 0.0
                vc.minDistance = self?.minDistance ?? 0.0
                vc.maxDistance = self?.maxDistance ?? 0.0
                vc.minAge = self?.minAge ?? 0.0
                vc.maxAge = self?.maxAge ?? 0.0
                vc.paymentType = self?.paymentType ?? ""
                vc.gameType = self?.gameType ?? ""
                vc.gameDate = self?.gameDate ?? ""
                vc.selectedDate = self?.selectedDate ?? 0.0
                navigationController.modalPresentationStyle = .fullScreen
                navigationController.viewControllers = [vc]
                ez.topMostVC?.presentVC(navigationController)
                
                
                
                
              /*  let vc = StoryboardScene.Play.gamePlayerFilterVc.instantiate()
                vc.delegate = self
                vc.type = NewPlayType.games
                if let ff = self?.isFilterApplied{
                    vc.isFilterApplied = ff
                }
                vc.minPrice = self?.minPrice ?? 0.0
                vc.maxPrice = self?.maxPrice ?? 0.0
                vc.minDistance = self?.minDistance ?? 0.0
                vc.maxDistance = self?.maxDistance ?? 0.0
                vc.minAge = self?.minAge ?? 0.0
                vc.maxAge = self?.maxAge ?? 0.0
                vc.paymentType = self?.paymentType ?? ""
                vc.gameType = self?.gameType ?? ""
                self?.pushVC(vc)*/
            }
            
            view.selectedBtn = { [self] value in
                self.selectedbtnTag = value
                self.pageNo = 1
                countGame = 0
                self.pagination = false
                self.totalCount = 0
                self.playGameResults.removeAll()
                if value == 0 {
                    self.selectedClickFor = "forYou"
                    
                    if isFilterApplied{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "forYou",gender: genderType,date:gameMilliDate ?? nil)
                    }else{
                        self.getGamePlayApi(type: "game", pullRefreshh: false,screen: "forYou")
                    }
                    lblBeFirstGameTxt?.text = "Be the first game organizer in your area".localized
                    lblOrganiseGameTxt?.text = "Organise a game and invite your friends!".localized
                    btnCreateGameTxt?.setTitle("Create Game".localized, for: .normal)
                    btnCreateGameTxt?.isHidden = false
                }else if value == 1{
                    self.selectedClickFor = "all"
                   // self.closserrCheck?()
                    
                    if isFilterApplied{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "all",gender: genderType,date:gameMilliDate ?? nil)
                    }else{
                        self.getGamePlayApi(type: "game", pullRefreshh: false,screen: "all")
                    }
                    lblBeFirstGameTxt?.text = "Be the first game organizer in your area".localized
                    lblOrganiseGameTxt?.text = "Organise a game and invite your friends!".localized
                    btnCreateGameTxt?.setTitle("Create Game".localized, for: .normal)
                    btnCreateGameTxt?.isHidden = false
                }
                else if value == 2{
                    self.selectedClickFor = "grintaRush"
                   // self.closserrCheck?()
                    if isFilterApplied{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "grintaRush",gender: genderType,date:gameMilliDate ?? nil)
                    }else{
                        self.getGamePlayApi(type: "game", pullRefreshh: false,screen: "grintaRush")
                    }
                    lblBeFirstGameTxt?.text = "Hey Captain! No Rush games yet".localized
                    lblOrganiseGameTxt?.text = "Stay tuned for exciting matchups".localized
                    btnCreateGameTxt?.isHidden = true
                }else{
                    self.selectedClickFor = "elite"
                    if isFilterApplied{
                        self.getGameFilterPlayApi(type:"game", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: false,screen: "elite",gender: genderType,date:gameMilliDate ?? nil)
                    }else{
                        self.getGamePlayApi(type: "game", pullRefreshh: false,screen: "elite")
                    }
                    lblBeFirstGameTxt?.text = "Be the first game organizer in your area".localized
                    lblOrganiseGameTxt?.text = "Organise a game and invite your friends!".localized
                    btnCreateGameTxt?.setTitle("Create Game".localized, for: .normal)
                    btnCreateGameTxt?.isHidden = true
                    
                }
                
            }
            
            return view
        }else if type == .tryouts{
            let view = GamesHeaderView.instanceFromNib()
          //  view.imgFilter.isHidden = false
            view.lblTitle?.text = "\(totalGameCount) " +  "Tryouts found for you".localized
            view.redirectTofilter = { [weak self] in
                let vc = StoryboardScene.Play.gamePlayerFilterVc.instantiate()
                vc.delegate = self
                vc.type = NewPlayType.tryouts
                if let ff = self?.isFilterApplied{
                    vc.isFilterApplied = ff
                }
                vc.minPrice = self?.minPrice ?? 0.0
                vc.maxPrice = self?.maxPrice ?? 0.0
                vc.minDistance = self?.minDistance ?? 0.0
                vc.maxDistance = self?.maxDistance ?? 0.0
                vc.minAge = self?.minAge ?? 0.0
                vc.maxAge = self?.maxAge ?? 0.0
                vc.paymentType = self?.paymentType ?? ""
                vc.gameType = self?.gameType ?? ""
                self?.pushVC(vc)
            }
            return view
        }else if type == .fields{
            let view = GamesHeaderView.instanceFromNib()
            view.lblTitle?.text = "\(totalGameCount) " +  "Fields found for you".localized
            view.redirectTofilter = { [weak self] in
                let vc = StoryboardScene.Play.fieldPlayFilterVC.instantiate()
                vc.delegate = self
                vc.type = NewPlayType.fields
                if let ff = self?.isFilterApplied{
                    vc.isFilterApplied = ff
                }
                vc.minPrice = self?.minPrice ?? 0.0
                vc.maxPrice = self?.maxPrice ?? 0.0
                vc.minDistance = self?.minDistance ?? 0.0
                vc.maxDistance = self?.maxDistance ?? 0.0
                vc.minSize = self?.minSize ?? 0.0
                vc.maxSize = self?.maxSize ?? 0.0
                vc.fieldType = self?.fieldtype ?? ""
                vc.fieldTypeID = self?.fieldtypeID ?? ""
                if let arrr = self?.arrFilter{
                    vc.arrFilter = arrr
                }
                self?.pushVC(vc)
            }
            return view
        }
        
        else{
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 50
    }
    
}
