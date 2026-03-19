//
//  NewTryoutDetailPlayTabVC.swift
//  Grintafy
//
//  Created by admin on 14/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import AVKit
import EZSwiftExtensions

class NewTryoutDetailPlayTabVC: UIViewController {
    
    @IBOutlet weak var tableViewTryoutDetail: UITableView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
 //   var tryoutListDataSource : TryoutNewTableDataSource?
    let arrGame = ["1","2","3","4","5"]
    var dataSource: GamesTableDataSource?//TableViewDataSource?
    var pagination = false
    var pageNo: Int = 1
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var playGameResults = [GameDetailData]()
    var playFieldResults = [DescriptionData]()
    var playTryoutResults = [GameDetailData]()
    
    var playTryout111Results = [GameDetailData]()
    var playFixtureResult = [fixtureListData]()
    var upcomingPastBookingsList = [MyBookingsList]()
    var totalCount: Int = 0
    var totalTryoutCount: Int = 0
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
    var genderType = ""
    var fieldtype = ""
    var fieldtypeID = ""
    var isFilterApplied = false
    var arrFilter  =  [LanguageHandlerString]()
    var arrAmenities = [LanguageHandlerString]()
    var pullControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //tableViewGameDetail.registerCell(FixtureTVCell.className)
//        tableViewTryoutDetail.registerCell(GamesTVCell.className)
////        tableViewTryoutDetail.registerCell(FieldTVCell.className)
        tableViewTryoutDetail.registerCell(FieldTVCell.className)
        tableViewTryoutDetail.registerCell(TryoutTVCell.className)
        tableViewTryoutDetail.registerCell(AdsNewTVCell.className)
        tableViewTryoutDetail.separatorStyle = .none
        self.tableViewTryoutDetail.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)

     //   tableViewTryoutDetail.dataSource = self//tryoutListDataSource
        //tableViewTryoutDetail.delegate = self//tryoutListDataSource
      //  tableViewGameDetail.backgroundColor = .clear
        
       // tableViewGameDetail.registerCell(FixturerNewVotingTVCell.className)
       // tableViewGameDetail.registerCell(PastAndUpcomingTVCell.className)
        
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name(rawValue: "NotificationRefreshTryout"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(methodOfRefreshTryoutNotification(notification:)), name: Notification.Name("NotificationRefreshTryout"), object: nil)
        
        
        
        let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
        if type == .tryouts{
            lblNoDataTxt?.text = "Be ready tryout is coming".localized
        }else{
            lblNoDataTxt?.text = "No Results Found".localized
        }
        pullControl.tintColor = .white
        pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
        tableViewTryoutDetail.addSubview(pullControl) // not required when using UITableViewController
         
        switch type {
        case .fixture:
           // configureFixtureTableView()
            break
        case .games:
            break
           // configureGameTableView()
        case .tryouts:
           // break
           configureTryoutTableView()
            if UserSingleton.isClubAccount == true{
                self.pageNo = 1
                self.pagination = false
                self.totalCount = 0
                // self.dataSource?.items = []
                //        dataSource?.items = []
                //        tableViewGameDetail.reloadData()
                
                //        if type == .fields{
                //            if isFilterApplied{
                //                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
                //            }else{
                //                getFieldPlayApi(type: "field", pullRefreshh: true)
                //            }
                //        }else if type == .games{
                //
                //        }else if type == .tryouts{
                if isFilterApplied{
                    self.getTryoutFilterPlayApi(type:"tryout", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true)
                }else{
                    //  playTryout111Results.removeAll()
                    //   tableViewTryoutDetail.clearsContextBeforeDrawing
                    //   tableViewTryoutDetail.backgroundColor = .red
                    //    tableViewTryoutDetail.reloadInputViews()
                    // tableViewTryoutDetail.reloadData()
                    // tableViewTryoutDetail.backgroundView?.backgroundColor = UIColor.clear
                    //  tableViewTryoutDetail.reloadDataAndKeepOffset()
                    //  tableViewTryoutDetail.reloadRows(at: 0, with: .automatic)
                    // pullControl.endRefreshing()
                    getTryoutPlayApi(type: "tryout", pullRefreshh: true)
                }
            }
        case .fields:
            
            apiGetAmenitiesAndGrassType()
            configureFieldTableView()
        }
        //configureGameTableView()
    }

    
    //Footer Refresh to load paging
    func footerRefresh() {

    }
    
    @objc func methodOfRefreshTryoutNotification(notification: Notification) {
        self.pageNo = 1
        self.pagination = false
        self.totalCount = 0
        // self.dataSource?.items = []
        //        dataSource?.items = []
        //        tableViewGameDetail.reloadData()
        
        //        if type == .fields{
        //            if isFilterApplied{
        //                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
        //            }else{
        //                getFieldPlayApi(type: "field", pullRefreshh: true)
        //            }
        //        }else if type == .games{
        //
        //        }else if type == .tryouts{
        if isFilterApplied{
            self.getTryoutFilterPlayApi(type:"tryout", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true)
        }else{
            //  playTryout111Results.removeAll()
            //   tableViewTryoutDetail.clearsContextBeforeDrawing
            //   tableViewTryoutDetail.backgroundColor = .red
            //    tableViewTryoutDetail.reloadInputViews()
            // tableViewTryoutDetail.reloadData()
            // tableViewTryoutDetail.backgroundView?.backgroundColor = UIColor.clear
            //  tableViewTryoutDetail.reloadDataAndKeepOffset()
            //  tableViewTryoutDetail.reloadRows(at: 0, with: .automatic)
            // pullControl.endRefreshing()
            getTryoutPlayApi(type: "tryout", pullRefreshh: true)
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        let screenBackCancel = UserDefaults.standard.value(forKey: "screenBackCancel") as? Bool
        if screenBackCancel == true{
            UserDefaults.standard.removeObject(forKey: "screenBackCancel")
            UserDefaults.standard.synchronize()
            self.pageNo = 1
            self.pagination = false
            self.totalCount = 0
           // self.dataSource?.items = []
    //        dataSource?.items = []
    //        tableViewGameDetail.reloadData()

    //        if type == .fields{
    //            if isFilterApplied{
    //                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
    //            }else{
    //                getFieldPlayApi(type: "field", pullRefreshh: true)
    //            }
    //        }else if type == .games{
    //
    //        }else if type == .tryouts{
                if isFilterApplied{
                    self.getTryoutFilterPlayApi(type:"tryout", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true)
                }else{
                  //  playTryout111Results.removeAll()
                 //   tableViewTryoutDetail.clearsContextBeforeDrawing
                 //   tableViewTryoutDetail.backgroundColor = .red
                //    tableViewTryoutDetail.reloadInputViews()
                   // tableViewTryoutDetail.reloadData()
                   // tableViewTryoutDetail.backgroundView?.backgroundColor = UIColor.clear
                  //  tableViewTryoutDetail.reloadDataAndKeepOffset()
                  //  tableViewTryoutDetail.reloadRows(at: 0, with: .automatic)
                   // pullControl.endRefreshing()
                   getTryoutPlayApi(type: "tryout", pullRefreshh: true)
                }
        }
    }
    
    @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {
        self.pageNo = 1
        self.pagination = false
        self.totalCount = 0
       // self.dataSource?.items = []
//        dataSource?.items = []
//        tableViewGameDetail.reloadData()
        
        //        if type == .fields{
        //            if isFilterApplied{
        //                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
        //            }else{
        //                getFieldPlayApi(type: "field", pullRefreshh: true)
        //            }
        //        }else if type == .games{
        //
        //        }else
        if type == .tryouts{
            if isFilterApplied{
                self.getTryoutFilterPlayApi(type:"tryout", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minAge: Int(minAge), maxAge: Int(maxAge ), minDistance: Int(minDistance), maxDistance: Int(maxDistance), paymentType: paymentType, gameType: gameType, pullRefreshh: true)
            }else{
                //  playTryout111Results.removeAll()
                //   tableViewTryoutDetail.clearsContextBeforeDrawing
                //   tableViewTryoutDetail.backgroundColor = .red
                //    tableViewTryoutDetail.reloadInputViews()
                // tableViewTryoutDetail.reloadData()
                // tableViewTryoutDetail.backgroundView?.backgroundColor = UIColor.clear
                //  tableViewTryoutDetail.reloadDataAndKeepOffset()
                //  tableViewTryoutDetail.reloadRows(at: 0, with: .automatic)
                // pullControl.endRefreshing()
                getTryoutPlayApi(type: "tryout", pullRefreshh: true)
            }
        }else if type == .fields{
            if isFilterApplied{
                self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice), maxPrice: Int(maxPrice), minSize: Int(minSize), maxSize: Int(maxSize), minDistance: Int(minDistance), maxDistance: Int(maxDistance), groundType: fieldtypeID, pullRefreshh: true)
            }else{
                getFieldPlayApi(type: "field", pullRefreshh: true)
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
    
  //  func configureFieldTableView(){
        
    /*    tableViewGameDetail.separatorStyle = .none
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
            view.lblTitle?.text = "\(totalCount)" +  " Fields found for you"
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
        tableViewGameDetail.reloadData()*/
   // }
    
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
    
    
   /* func configureTryoutTableView() {
        
        tryoutListDataSource = TryoutNewTableDataSource.init(items: playTryout111Results, tableView: tableViewTryoutDetail, cellIdentifier: TryoutTVCell.className, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            guard let self = self else { return }
           // guard let item:GameDetailData = item as? GameDetailData else {return}
            if playTryout111Results.count > 0{
                let tryout = playTryout111Results[indexpath!.row]
                
                if tryout.advertisement == nil{
                    let cell = cell as? TryoutTVCell
                    
                    cell?.item = tryout
                    cell?.selectionStyle = .none
                    //                cell?.isFromFDL = self.isFromFDL
                    //                cell?.delegate = self
                    //                cell?.item = item
                    //                themeService.rx
                    //                    //                            .bind({ $0.myGamesVwDateTimeColor }, to: ((cell?.vwDateTime.rx.backgroundColor)!))
                    //                    //                               .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
                    //                    .disposed(by: self.disposeBag)
                    //
                    //                cell?.configureMapViewGameCell(model: item, indexPath: indexpath!)
                    //
                    //                cell?.playerCountView?.maxValue = CGFloat(^(item).playersNeeded)
                    //                cell?.playerCountView?.selectedMaxValue = CGFloat(^(item).joined)
                    //                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
                    //                cell?.btnGameOptions?.setTitle(title, for: .normal)
                }else{
                    let cell = cell as? AdsNewTVCell
                    
                    cell?.delegate = self
                    cell?.modelAds = tryout.advertisement
                    cell?.index = indexpath
                    cell?.selectionStyle = .none
                    cell?.reloadBlock = {  [weak self] in
                        
                        //                   self?.tableViewGamesList?.beginUpdates()
                        //                    self?.tableViewGamesList?.endUpdates()
                        
                        //                    self?.tableViewGamesList?.reloadRows(at: [indexpath!], with: .none)
                        
                        //                    self?.tableViewGamesList?.reloadData()
                    }
                }
            }
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            guard let self = self else { return }
            
            let tryout = playTryout111Results[indexPath.row]
            let vc = R.storyboard.play.gameDetailPlayerViewController()!
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = tryout._id
            self.pushVC(vc)
            
//            if let model = self.gamesListDataSource?.items?[indexPath.row]  as?  DiscoverGameData{
//                if model.advertisement == nil{
//                    var key = self.getGameType(keyType : model.keyType)
//                    if ^model.isCreator {
//                        key = .Created
//                    }
//                    
//                    self.apiGetGameDetails(gameId: model._id , gameType: key, isCreator: ^model.isCreator ? "true" : "false" )
//                }
//            }
            
        }, willDisplayCell: { [weak self] (indexPath,cell,item) in
            
            guard let self = self else { return }
//            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
//            if let cell = cell as? GamesListTableViewCell{
//                cell.delegate = self
//                cell.item = item as? DiscoverGameData
//                themeService.rx
//                    //                    .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
//                    //                    .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
//                    .disposed(by: self.disposeBag)
//                
//                guard let item:DiscoverGameData = item as? DiscoverGameData else {return}
//                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
//                cell.btnGameOptions?.setTitle(title, for: .normal)
//                
//                
//            }
//            
//            if let mCell = cell as? FieldsAdsCell{
//                
//                mCell.collectionViewOffset = self.storedOffset[indexPath.row] ?? 0
//                //  mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
//                mCell.collapsedIndices = self.collapsedIndices
//                // self.tableViewFeeds.reloadData()
//            }
        }, didEndDisplayCell: {
            [weak self] (indexPath,cell,item) in
            
//            guard let self = self else { return }
//            guard let mItem = item as? DiscoverGameData else{return}
//            if let mCell = cell as? FieldsAdsCell{
//                if mItem.advertisement != nil{
//                    self.storedOffset[indexPath.row] = mCell.collectionViewOffset
//                    self.collapsedIndices[indexPath.row] = mCell.showMoreCollapsed
//                    mCell.collapsedIndices = self.collapsedIndices
//                }
//            }
        }, viewforHeaderInSection: { [self] (int) -> UIView? in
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
        
        tableViewTryoutDetail?.delegate   = tryoutListDataSource
        tableViewTryoutDetail?.dataSource = tryoutListDataSource
        tryoutListDataSource?.headerHeight = 50
        tableViewTryoutDetail.reloadData()
    }*/
    
    
//    func configuretryout(){
//        dataSource = GamesTableDataSource.init(items: playTryout111Results, tableView: tableViewTryoutDetail, cellIdentifier: TryoutTVCell.cla, configureCellBlock: { [weak self] (cell, item, indexpath) in
//            
////            guard let self = self else { return }
////            guard let item:DiscoverGameData = item as? DiscoverGameData else {return}
//            
//            if item.advertisement == nil{
//                let cell = cell as? GamesListTableViewCell
//                
//                cell?.isFromFDL = self.isFromFDL
//                cell?.delegate = self
//                cell?.item = item
//                themeService.rx
//                    //                            .bind({ $0.myGamesVwDateTimeColor }, to: ((cell?.vwDateTime.rx.backgroundColor)!))
//                    //                               .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
//                    .disposed(by: self.disposeBag)
//                
//                cell?.configureMapViewGameCell(model: item, indexPath: indexpath!)
//                
//                cell?.playerCountView?.maxValue = CGFloat(^(item).playersNeeded)
//                cell?.playerCountView?.selectedMaxValue = CGFloat(^(item).joined)
//                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
//                cell?.btnGameOptions?.setTitle(title, for: .normal)
//            }else{
//                let cell = cell as? FieldsAdsCell
//        
//                cell?.delegate = self
//                cell?.modelAds = item.advertisement
//                cell?.index = indexpath
//                cell?.reloadBlock = {  [weak self] in
//                    
//                   self?.tableViewGamesList?.beginUpdates()
//                    self?.tableViewGamesList?.endUpdates()
//                    
////                    self?.tableViewGamesList?.reloadRows(at: [indexpath!], with: .none)
//                    
////                    self?.tableViewGamesList?.reloadData()
//                }
//            }
//            
//            
//        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
//            
//            guard let self = self else { return }
//            
//            if let model = self.gamesListDataSource?.items?[indexPath.row]  as?  DiscoverGameData{
//                if model.advertisement == nil{
//                    var key = self.getGameType(keyType : model.keyType)
//                    if ^model.isCreator {
//                        key = .Created
//                    }
//                    
//                    self.apiGetGameDetails(gameId: model._id , gameType: key, isCreator: ^model.isCreator ? "true" : "false" )
//                }
//            }
//            
//        }, willDisplayCell: { [weak self] (indexPath,cell,item) in
//            
//            guard let self = self else { return }
////            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
//            if let cell = cell as? GamesListTableViewCell{
//                cell.delegate = self
//                cell.item = item as? DiscoverGameData
//                themeService.rx
//                    //                    .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
//                    //                    .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
//                    .disposed(by: self.disposeBag)
//                
//                guard let item:DiscoverGameData = item as? DiscoverGameData else {return}
//                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
//                cell.btnGameOptions?.setTitle(title, for: .normal)
//                
//                
//            }
//            
//            if let mCell = cell as? FieldsAdsCell{
//                
//                mCell.collectionViewOffset = self.storedOffset[indexPath.row] ?? 0
//                //  mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
//                mCell.collapsedIndices = self.collapsedIndices
//                // self.tableViewFeeds.reloadData()
//            }
//        }, didEndDisplayCell: {
//            [weak self] (indexPath,cell,item) in
//            
//            guard let self = self else { return }
//            guard let mItem = item as? DiscoverGameData else{return}
//            if let mCell = cell as? FieldsAdsCell{
//                if mItem.advertisement != nil{
//                    self.storedOffset[indexPath.row] = mCell.collectionViewOffset
//                    self.collapsedIndices[indexPath.row] = mCell.showMoreCollapsed
//                    mCell.collapsedIndices = self.collapsedIndices
//                }
//            }
//        }, viewforHeaderInSection: { (int) -> UIView? in
//            return nil
//        })
//        
//        tableViewGamesList?.delegate   = gamesListDataSource
//        tableViewGamesList?.dataSource = gamesListDataSource
//    }
    
    func configureFieldTableView(){
        
      tableViewTryoutDetail.separatorStyle = .none
//        dataSource = TableViewDataSource(items: playTryout111Results, tableView: tableViewTryoutDetail, cellIdentifier:TryoutTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
        UserDefaults.standard.setValue("field", forKey: "checkFieldScreen0")
        UserDefaults.standard.synchronize()
        dataSource  = GamesTableDataSource.init(items: playFieldResults, tableView: tableViewTryoutDetail, cellIdentifier: FieldTVCell.className, configureCellBlock: { [weak self] (cell, item, indexpath) in
          
            if self?.playFieldResults.count ?? 0 > 0{
            let fieldData = self?.playFieldResults[indexpath!.row]
                if fieldData?.advertisement == nil{
                       let cell = cell as? FieldTVCell
                        cell?.selectionStyle = .none
                      //  cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                    if let dataa = fieldData{
                        cell?.item = dataa
                    }
                  //  self?.dataSource?.cellHeight = 187
                }else{
                    let cell = cell as? AdsNewTVCell
                    cell?.selectionStyle = .none
                   // cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                    cell?.modelAds = fieldData?.advertisement
                    //heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                    cell?.delegate = self
                    cell?.index = indexpath
                    cell?.reloadBlock = {[weak self] in
                        //                        self?.tableViewFieldList?.beginUpdates()
                        //                        self?.tableViewFieldList?.endUpdates()
                    }
                    //self?.dataSource?.cellHeight = 300
                    
                    if fieldData?.advertisement?.url == "" || fieldData?.advertisement?.url == nil {
                        let heightAdvertisement = ((fieldData?.advertisement?.media?.first?.ratio ?? 0.32) * (cell?.bounds.width ?? 0)) //+ 133 + 20
                      //  self?.dataSource?.cellHeight = heightAdvertisement + 113
                     }else{
                         let heightAdvertisement = ((fieldData?.advertisement?.media?.first?.ratio ?? 0.32) * (cell?.bounds.width ?? 0)) //+ 133 + 20
                     //    self?.dataSource?.cellHeight = heightAdvertisement + 153
                     }
                    
                    cell?.layoutIfNeeded()
                    
//                    let heightAdvertisement = ((fieldData?.advertisement?.media?.first?.ratio ?? 0.32) * (cell?.bounds.width ?? 0)) //+ 133 + 20
//                    self?.dataSource?.cellHeight = heightAdvertisement + 153
                
                }
                
            }
            
            
          /*  if self?.playTryout111Results.count ?? 0 > 0{
                
                let tryout = self?.playTryout111Results[indexpath!.row]
                
                if tryout?.advertisement == nil{
                       let cell = cell as? TryoutTVCell
                        cell?.selectionStyle = .none
                        cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell?.item = tryout
                    dataSource?.cellHeight = 187
                }else{
                        let cell = cell as? AdsNewTVCell
                        cell?.selectionStyle = .none
                        cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell?.modelAds = tryout?.advertisement
                        //heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                        cell?.delegate = self
                        cell?.index = indexpath
                        cell?.reloadBlock = {[weak self] in
                            //                        self?.tableViewFieldList?.beginUpdates()
                            //                        self?.tableViewFieldList?.endUpdates()
                        }
                    
                        
                    let heightAdvertisement = ((tryout?.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 133 + 20
                    dataSource?.cellHeight = heightAdvertisement
                        
                    
                    }
                }*/
     
            
            
        }, aRowSelectedListener: { [self] (index, cell) in
            if playFieldResults.count > 0{
                let fields = playFieldResults[index.row]
                if fields.advertisement == nil{
                  /*  let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
                    vc.fieldDetailModel = fields
                    vc.fieldDetailId = fields._id ?? ""
                    vc.isFromDiscoverTab = true
                    vc.isHideBottomBtn = true
                    self.pushVC(vc)*/
                    
                    UserDefaults.standard.setValue(fields._id ?? "", forKey: "FieldIdd")
                   // UserDefaults.standard.setValue(fields, forKey: "FieldDatta")
                    UserDefaults.standard.synchronize()
                    
                    NotificationCenter.default.post(name: Notification.Name("NotificationPushField"), object: nil)
                    
                    
//                    let navigationController = UINavigationController.init()
//                    navigationController.isNavigationBarHidden = true
//                    let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
//                    vc.fieldDetailModel = fields
//                    vc.fieldDetailId = fields._id ?? ""
//                    vc.isFromDiscoverTab = true
//                    vc.isHideBottomBtn = true
//                    navigationController.modalPresentationStyle = .fullScreen
//                    navigationController.viewControllers = [vc]
//                    ez.topMostVC?.presentVC(navigationController)
                    
                    
                }
            }
        }, willDisplayCell: { [weak self] (indexPath,cell,item) in
            
            guard let self = self else { return }
//            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
          /*  if let cell = cell as? GamesListTableViewCell{
                cell.delegate = self
                cell.item = item as? DiscoverGameData
                themeService.rx
                    //                    .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
                    //                    .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
                    .disposed(by: self.disposeBag)
                
                guard let item:DiscoverGameData = item as? DiscoverGameData else {return}
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
                cell.btnGameOptions?.setTitle(title, for: .normal)*/
                
                
         //   }
            
          /*  if let mCell = cell as? FieldsAdsCell{
                
                mCell.collectionViewOffset = self.storedOffset[indexPath.row] ?? 0
                //  mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
                mCell.collapsedIndices = self.collapsedIndices
                // self.tableViewFeeds.reloadData()
            }*/
        }, didEndDisplayCell: {
            [weak self] (indexPath,cell,item) in
            
          /*  guard let self = self else { return }
            guard let mItem = item as? DiscoverGameData else{return}
            if let mCell = cell as? FieldsAdsCell{
                if mItem.advertisement != nil{
                    self.storedOffset[indexPath.row] = mCell.collectionViewOffset
                    self.collapsedIndices[indexPath.row] = mCell.showMoreCollapsed
                    mCell.collapsedIndices = self.collapsedIndices
                }
            }*/
        }, viewforHeaderInSection: { [self] (int) -> UIView? in
            let view = GamesHeaderView.instanceFromNib()
            view.lblTitle?.text = "\(totalTryoutCount) " +  "Fields found for you".localized
            view.redirectTofilter = { [weak self] in
                let navigationController = UINavigationController.init()
                navigationController.isNavigationBarHidden = true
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
               
                navigationController.modalPresentationStyle = .fullScreen
                navigationController.viewControllers = [vc]
                ez.topMostVC?.presentVC(navigationController)
                
                //self?.pushVC(vc)
            }
            return view
        })
//        dataSource?.cellHeight = 187
        dataSource?.headerHeight = 50
        tableViewTryoutDetail.delegate = dataSource
        tableViewTryoutDetail.dataSource = dataSource
        tableViewTryoutDetail.reloadData()
    }
    
    
    
    func configureTryoutTableView(){
        
      tableViewTryoutDetail?.separatorStyle = .none
//        dataSource = TableViewDataSource(items: playTryout111Results, tableView: tableViewTryoutDetail, cellIdentifier:TryoutTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
        UserDefaults.standard.setValue("tryout", forKey: "checkFieldScreen0")
        UserDefaults.standard.synchronize()
        dataSource  = GamesTableDataSource.init(items: playTryout111Results, tableView: tableViewTryoutDetail, cellIdentifier: TryoutTVCell.className, configureCellBlock: { [weak self] (cell, item, indexpath) in
          
            if self?.playTryout111Results.count ?? 0 > 0{
            let tryout = self?.playTryout111Results[indexpath!.row]
                if tryout?.advertisement == nil{
                       let cell = cell as? TryoutTVCell
                        cell?.selectionStyle = .none
                       // cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                    if let dattaa = tryout{
                        cell?.item = dattaa
                    }
                    
                    cell?.clouserTryoutShare = {
                  //      guard let gameData = games else {return}
                        GIFLoader.shared.showGIFLoaderXib()
                        let date = tryout?.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                        
                        let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                        let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                        
                        let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                        
                        let msg = self?.getShareMessage(title: ^tryout?.title, date: ^date, time: ^tryout?.time,type:"tryout")
                        
                        let text = L102Language.isSpanish ? spanishMsg : msg
                        
                //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                        self?.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryout?._id, txt: ^text)
                    }
                    
                    
                  //  self?.dataSource?.cellHeight = 187
                }else{
                    let cell = cell as? AdsNewTVCell
                    cell?.selectionStyle = .none
                  //  cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                    cell?.modelAds = tryout?.advertisement
                    //heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                    cell?.delegate = self
                    cell?.index = indexpath
                    cell?.reloadBlock = {[weak self] in
                        //                        self?.tableViewFieldList?.beginUpdates()
                        //                        self?.tableViewFieldList?.endUpdates()
                    }
                    //self?.dataSource?.cellHeight = 300
                    
                    if tryout?.advertisement?.url == "" || tryout?.advertisement?.url == nil {
                        let heightAdvertisement = ((tryout?.advertisement?.media?.first?.ratio ?? 0.32) * (cell?.bounds.width ?? 0)) //+ 133 + 20
                     //   self?.dataSource?.cellHeight = heightAdvertisement + 113
                     }else{
                         let heightAdvertisement = ((tryout?.advertisement?.media?.first?.ratio ?? 0.32) * (cell?.bounds.width ?? 0)) //+ 133 + 20
                      //   self?.dataSource?.cellHeight = heightAdvertisement + 153
                     }
                    
                    cell?.layoutIfNeeded()
                    
//                    let heightAdvertisement = ((tryout?.advertisement?.media?.first?.ratio ?? 0.32) * (cell?.bounds.width ?? 0)) //+ 133 + 20
//                    self?.dataSource?.cellHeight = heightAdvertisement + 153
                
                }
                
            }
            
            
          /*  if self?.playTryout111Results.count ?? 0 > 0{
                
                let tryout = self?.playTryout111Results[indexpath!.row]
                
                if tryout?.advertisement == nil{
                       let cell = cell as? TryoutTVCell
                        cell?.selectionStyle = .none
                        cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell?.item = tryout
                    dataSource?.cellHeight = 187
                }else{
                        let cell = cell as? AdsNewTVCell
                        cell?.selectionStyle = .none
                        cell?.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell?.modelAds = tryout?.advertisement
                        //heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                        cell?.delegate = self
                        cell?.index = indexpath
                        cell?.reloadBlock = {[weak self] in
                            //                        self?.tableViewFieldList?.beginUpdates()
                            //                        self?.tableViewFieldList?.endUpdates()
                        }
                    
                        
                    let heightAdvertisement = ((tryout?.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 133 + 20
                    dataSource?.cellHeight = heightAdvertisement
                        
                    
                    }
                }*/
     
            
            
        }, aRowSelectedListener: { [self] (index, cell) in
            if playTryout111Results.count > 0{
                let tryout = playTryout111Results[index.row]
                if tryout.advertisement == nil {
                  /*  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    vc.controllerTypee = "NewSearchResultsVC"
                    vc.titleText = "Tryout Detail".localized
                    vc.gameId = tryout._id*/
                   //self.pushVC(vc)
                    
                    
                    UserDefaults.standard.setValue(tryout._id, forKey: "TryoutIdd")
                    UserDefaults.standard.synchronize()
                    
                    NotificationCenter.default.post(name: Notification.Name("NotificationPushTryout"), object: nil)
                    
//                    let navigationController = UINavigationController.init()
//                    navigationController.isNavigationBarHidden = true
//                    let vc = R.storyboard.play.gameDetailPlayerViewController()!
//                    vc.controllerTypee = "NewSearchResultsVC"
//                    vc.titleText = "Tryout Detail".localized
//                    vc.gameId = tryout._id
//                    navigationController.modalPresentationStyle = .fullScreen
//                    navigationController.viewControllers = [vc]
//                    ez.topMostVC?.presentVC(navigationController)
  
                    
                }
            }
        }, willDisplayCell: { [weak self] (indexPath,cell,item) in
            
            guard let self = self else { return }
//            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
          /*  if let cell = cell as? GamesListTableViewCell{
                cell.delegate = self
                cell.item = item as? DiscoverGameData
                themeService.rx
                    //                    .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
                    //                    .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
                    .disposed(by: self.disposeBag)
                
                guard let item:DiscoverGameData = item as? DiscoverGameData else {return}
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
                cell.btnGameOptions?.setTitle(title, for: .normal)*/
                
                
         //   }
            
          /*  if let mCell = cell as? FieldsAdsCell{
                
                mCell.collectionViewOffset = self.storedOffset[indexPath.row] ?? 0
                //  mCell.showMoreCollapsed = self.collapsedIndices[indexPath.row] ?? false
                mCell.collapsedIndices = self.collapsedIndices
                // self.tableViewFeeds.reloadData()
            }*/
        }, didEndDisplayCell: {
            [weak self] (indexPath,cell,item) in
            
          /*  guard let self = self else { return }
            guard let mItem = item as? DiscoverGameData else{return}
            if let mCell = cell as? FieldsAdsCell{
                if mItem.advertisement != nil{
                    self.storedOffset[indexPath.row] = mCell.collectionViewOffset
                    self.collapsedIndices[indexPath.row] = mCell.showMoreCollapsed
                    mCell.collapsedIndices = self.collapsedIndices
                }
            }*/
        }, viewforHeaderInSection: { [self] (int) -> UIView? in
            let view = GamesHeaderView.instanceFromNib()
              view.imgFilter.isHidden = false
            view.lblTitle?.text = "\(totalTryoutCount) " +  "Tryouts found for you".localized
              view.redirectTofilter = { [weak self] in
                  
                  let navigationController = UINavigationController.init()
                  navigationController.isNavigationBarHidden = true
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
                  navigationController.modalPresentationStyle = .fullScreen
                  navigationController.viewControllers = [vc]
                  ez.topMostVC?.presentVC(navigationController)
                 // self?.pushVC(vc)
              }
              return view
        })
//        dataSource?.cellHeight = 187
        dataSource?.headerHeight = 50
        tableViewTryoutDetail?.delegate = dataSource
        tableViewTryoutDetail?.dataSource = dataSource
        tableViewTryoutDetail?.reloadData()
    }
    
    @IBAction func btnCreateGameClick(_ sender: UIButton) {
        let vc = StoryboardScene.CreateGame.createGameDetailsAndSettingsViewController.instantiate()
        ez.topMostVC?.pushVC(vc)
    }
    /*  let view = GamesHeaderView.instanceFromNib()
      view.imgFilter.isHidden = false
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
      return view*/
}

extension NewTryoutDetailPlayTabVC{
    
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
    
    
    func getTryoutPlayApi(type:String,pullRefreshh : Bool) {
        if pagination == false{
            if pullRefreshh == false{
                if !playTryout111Results.isEmpty, totalCount <= playTryout111Results.count {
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
                playTryout111Results.removeAll()
                totalTryoutCount = tryoutData.count ?? 0
                 totalCount = list.count
                playTryout111Results = list
             //   tryoutListDataSource?.items = playTryout111Results
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
               // }
            }else{
               // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
              //  if !list.isEmpty{
                    totalCount = totalCount + list.count
                    playTryout111Results = playTryout111Results + list
                
             //   }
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
            if playTryout111Results.count > 0{
                if playTryout111Results.count > 1 && tryoutData.ad != nil{
                    if let adsData = tryoutData.ad {
                        var startRange = 0
                        let adGameData = GameDetailData()
                        adGameData.advertisement = adsData
                        let presntArr = self.playTryout111Results.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.playTryout111Results as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playTryout111Results.count{
                            adPlacementIndex = self.playTryout111Results.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playTryout111Results.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playTryout111Results.insert(adGameData, at: adPlacementIndex)
                        }
                    }
                }
            }
            dataSource?.items = playTryout111Results
            tableViewTryoutDetail?.reloadData()
            pullControl.endRefreshing()
            
            if playTryout111Results.count == 0{
                self.viewNoData?.isHidden = false
            }else{
                self.viewNoData?.isHidden = true
            }
            
            
            if list.isEmpty{
             tableViewTryoutDetail?.switchRefreshFooter(to: .noMoreData)
            }else{
             tableViewTryoutDetail?.switchRefreshFooter(to: .normal)
            }
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewTryoutDetail?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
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
                if !playTryout111Results.isEmpty, totalCount <= playTryout111Results.count {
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
                playTryout111Results.removeAll()
                totalTryoutCount = tryoutData.count ?? 0
                totalCount = list.count
                playTryout111Results = list
               // tryoutListDataSource?.items = playTryout111Results
//                DispatchQueue.main.async {
//                    self.tableViewTryoutDetail.reloadInputViews()
//                }
           
//                pullControl.endRefreshing()
               // }
            }else{
               // DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playTryout111Results = playTryout111Results + list
                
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
            if playTryout111Results.count > 0{
                if playTryout111Results.count > 1 && tryoutData.ad != nil{
                    if let adsData = tryoutData.ad {
                        var startRange = 0
                        let adGameData = GameDetailData()
                        adGameData.advertisement = adsData
                        let presntArr = self.playTryout111Results.filter({$0.advertisement != nil})
                        if presntArr.count > 0 {
                            
                            let lastObject = presntArr.last
                            let mArray = self.playTryout111Results as NSArray
                            startRange =  mArray.index(of: lastObject!)
                        }
                        
                        let position = ^adsData.position
                        var adPlacementIndex = Int(^self.index + 10) - (10 - position) - 1
                        if adPlacementIndex >= self.playTryout111Results.count{
                            adPlacementIndex = self.playTryout111Results.count
                        }
                        let randomIndex = Int.random(within: startRange..<(self.playTryout111Results.count ))
                        if adPlacementIndex >= 0{
                            totalCount = totalCount + 1
                            self.playTryout111Results.insert(adGameData, at: adPlacementIndex)
                        }
                    }
                }
            }
            dataSource?.items = playTryout111Results
           // DispatchQueue.main.async {
                self.tableViewTryoutDetail.reloadData()
          //  }
       
            pullControl.endRefreshing()
            
            if playTryout111Results.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
            
            if list.isEmpty{
                tableViewTryoutDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewTryoutDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewTryoutDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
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
                totalTryoutCount = fieldData.count ?? 0
                totalCount = list.count
                playFieldResults = list
             //   dataSource?.items = playFieldResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
                //  }
            }else{
                //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playFieldResults = playFieldResults + list
               // dataSource?.items = playFieldResults
//                tableViewGameDetail.reloadData()
//                pullControl.endRefreshing()
                //  }
            }
            if playFieldResults.count > 0{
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
            dataSource?.items = playFieldResults
            tableViewTryoutDetail.reloadData()
            pullControl.endRefreshing()

            if playFieldResults.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
            if list.isEmpty{
                tableViewTryoutDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewTryoutDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewTryoutDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getFieldPlayApi(type: "field", pullRefreshh: false)
                }
            }
        case .failure(let str, _):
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
                totalTryoutCount = fieldData.count ?? 0
                totalCount = list.count
                playFieldResults = list
             //   dataSource?.items = playFieldResults
              //  tableViewTryoutDetail.reloadData()
            //    pullControl.endRefreshing()
                //  }
            }else{
                //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playFieldResults = playFieldResults + list
          //      dataSource?.items = playFieldResults
             //   tableViewTryoutDetail.reloadData()
             //   pullControl.endRefreshing()
                //  }
            }
            if playFieldResults.count > 0{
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
            dataSource?.items = playFieldResults
            tableViewTryoutDetail.reloadData()
            pullControl.endRefreshing()
            
            if playFieldResults.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
            if list.isEmpty{
                tableViewTryoutDetail.switchRefreshFooter(to: .noMoreData)
            }else{
                tableViewTryoutDetail.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                tableViewTryoutDetail.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getFieldFilterPlayApi(type: "field", minPrice: minPrice, maxPrice: maxPrice, minSize: minSize, maxSize: maxSize, minDistance: minDistance, maxDistance: maxDistance, groundType: groundType, pullRefreshh: false)
                }
            }
            
        case .failure(let str, _):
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

extension NewTryoutDetailPlayTabVC : DelegatePlayFilterImplemented{
    
    func fieldFilterApplied(minPrice: Double?, maxPrice: Double?, minSize: Double?, maxSize: Double?, minDistance: Double?, maxDistance: Double?, fieldtype: String?,fieldTypeID fieldTypeId:String?, isFilterApplied: Bool, type: NewPlayType) {
        totalCount = 0
        pagination = false
        pageNo = 1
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
        dataSource?.items = []
        self.tableViewTryoutDetail?.reloadData()
        if isFilterApplied{
            self.getFieldFilterPlayApi(type: "field", minPrice: Int(minPrice ?? 0), maxPrice: Int(maxPrice ?? 0), minSize: Int(minSize ?? 0), maxSize: Int(maxSize ?? 0), minDistance: Int(minDistance ?? 0), maxDistance: Int(maxDistance ?? 0), groundType: fieldTypeId ?? "", pullRefreshh: false)
        }else{
            getFieldPlayApi(type: "field", pullRefreshh: false)
        }
    }
    
    func filterApplied(minPrice: Double?, maxPrice: Double?, minAge: Double?, maxAge: Double?, minDistance: Double?, maxDistance: Double?, gameType: String?, isFilterApplied: Bool, paymentType: String?,type:NewPlayType,genderType: String?,date:String?,selectedDate:Double?) {
        totalCount = 0
        pagination = false
        pageNo = 1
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
       if type == .tryouts{
           playTryout111Results.removeAll()
            self.dataSource?.items = []
         //  DispatchQueue.main.async {
               self.tableViewTryoutDetail.reloadData()
         //  }
      
          //  self.tableViewTryoutDetail?.reloadData()
            if isFilterApplied{
                getTryoutFilterPlayApi(type: "tryout", minPrice: Int(minPrice ?? 0), maxPrice: Int(maxPrice ?? 0), minAge: Int(minAge ?? 0), maxAge: Int(maxAge ?? 0), minDistance: Int(minDistance ?? 0), maxDistance: Int(maxDistance ?? 0), paymentType: paymentType ?? "", gameType: gameType ?? "", pullRefreshh: false)
            }else{
                getTryoutPlayApi(type: "tryout", pullRefreshh: false)
            }
        }
    }
 
}

/*extension NewTryoutDetailPlayTabVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return playTryout111Results.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            if playTryout111Results.count > 0{
                let tryout = playTryout111Results[indexPath.row]
                if tryout.advertisement == nil{
                    if let cell = tableView.dequeueReusableCell(withIdentifier: TryoutTVCell.className, for: indexPath) as? TryoutTVCell{
                        cell.selectionStyle = .none
                        cell.backgroundColor = UIColor(hexString: "0F0F0F")
                        cell.item = tryout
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

        return UITableViewCell()

    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
      if type == .tryouts{
            if playTryout111Results.count > 0{
                let tryout = playTryout111Results[indexPath.row]
                if tryout.advertisement == nil {
                    let vc = R.storyboard.play.gameDetailPlayerViewController()!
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
   //  if type == .tryouts{
            if playTryout111Results.count > 0{
                let dataaType = playTryout111Results[indexPath.row]
                if dataaType.advertisement == nil{
                    return 187
                }else{
                    let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 133 + 20
                    return heightAdvertisement
                }
            }
        return 0
        }
    
     
 //   }
    
//     func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 100
//    }
    
}*/

extension NewTryoutDetailPlayTabVC: FeedsCellDelegate {
    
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
    
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//            let view = GamesHeaderView.instanceFromNib()
//          //  view.imgFilter.isHidden = false
//            view.lblTitle?.text = "\(totalCount)" +  " Tryouts found for you"
//            view.redirectTofilter = { [weak self] in
//                let vc = StoryboardScene.Play.gamePlayerFilterVc.instantiate()
//                vc.delegate = self
//                vc.type = NewPlayType.tryouts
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
//       
//    }
//    
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//        return 50
//    }
    
}

