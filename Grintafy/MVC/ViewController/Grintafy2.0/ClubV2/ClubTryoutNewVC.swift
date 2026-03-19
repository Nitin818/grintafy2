//
//  ClubTryoutNewVC.swift
//  Grintafy
//
//  Created by admin on 21/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubTryoutNewVC: BaseTabViewController {
    
    // MARK: - Outlets
    //  @IBOutlet weak var textFieldSearch: UITextField!
    @IBOutlet weak var collectionViewClubTryout: UICollectionView!
    @IBOutlet weak var tableViewClubTryout: UITableView!
    @IBOutlet weak var labelNoDataFound: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    // MARK: - Properties
    let collectionViewHeaderFooterReuseIdentifier = "ClubCollectionHeader"
    let clubTryoutIdentifier = "ClubNewTryoutCollectionCVCell"
    
    var sectionArray = ["club.upcomingTryout".localized,"club.expiredTryout".localized]
    var clubHomeModel: ClubHomeModel?
    var index : Double  = 0.0
    var checkFirstMenuClubTab = true
    var arrayPastTryouts: [GameDetailData]?
    var successStory : [Feeds]?
    var arrayUpcomingTryouts: [GameDetailData]?
    var arrayTitles: titles?
    var pullControl = UIRefreshControl()
    var dataSource: GamesTableDataSource?//TableViewDataSource?
    var pageNo = 1
    var arrayTryouts: [GameDetailData]?
    var clouserTryoutPush:((String)->())?
    var pagination = false
    var indexTryoutClick = false
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        localizationSetup()
        registerCell()
      //  configureTryoutTableView()
  //     getAllTryouts(isLoader: false,tryOutType: "upcoming")
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
}

// MARK: - Custom Methods
extension ClubTryoutNewVC {
    
    func registerCell() {
      
      /*  collectionViewClubTryout.register(UINib(nibName: clubTryoutIdentifier, bundle: nil), forCellWithReuseIdentifier: clubTryoutIdentifier)
        if L102Language.isRTL{
            collectionViewClubTryout.semanticContentAttribute = .forceRightToLeft
        }
        collectionViewClubTryout.register(UINib(nibName: collectionViewHeaderFooterReuseIdentifier, bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier)
        collectionViewClubTryout.es.addPullToRefresh { [weak self] in
            self?.getAllTryoutsWithSection(isLoader: false)
        }*/
        
//        tableViewClubTryout.registerCell(TryoutTVCell.className)
        tableViewClubTryout.register(UINib(nibName: "DiscoverTryoutTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverTryoutTVCell")
        tableViewClubTryout.register(UINib(nibName: "SuccessStoriesTVCell", bundle: nil), forCellReuseIdentifier: "SuccessStoriesTVCell")

        tableViewClubTryout.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
        
//        let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
//        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
//   
//        pullControl.tintColor = .white
        //pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
       // tableViewClubTryout.addSubview(pullControl) // not required when using UITableViewController
        
       /* tableViewClubTryout.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            
            let selectedUpcoming = UserDefaults.standard.value(forKey: "selectedUpcoming") as? Int
            if selectedUpcoming == nil || selectedUpcoming == 0{
                self?.getAllTryouts(isLoader: false,tryOutType: "upcoming")
            }else{
                self?.getAllTryouts(isLoader: false,tryOutType: "past")
            }
        }*/
        
        self.getAllTryoutsWithSection(isLoader: false)
        
        tableViewClubTryout.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getAllTryoutsWithSection(isLoader: false)
        }
    }
    
    func localizationSetup() {

        labelNoDataFound.text = "alert.noDataAvailable".localized
        lblNoDataTxt?.text = "No Results Found".localized
    }
    
  /*  @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {
        let selectedUpcoming = UserDefaults.standard.value(forKey: "selectedUpcoming") as? Int
        if selectedUpcoming == nil || selectedUpcoming == 0{
            self.arrayTryouts?.removeAll()
            self.pageNo = 1
            self.getAllTryouts(isLoader: false,tryOutType: "upcoming")
        }else{
            self.arrayTryouts?.removeAll()
            self.pageNo = 1
            self.getAllTryouts(isLoader: false,tryOutType: "past")
        }
    }*/
    
    /*func configureTryoutTableView(){
        
        tableViewClubTryout?.separatorStyle = .none
//        dataSource = TableViewDataSource(items: playTryout111Results, tableView: tableViewTryoutDetail, cellIdentifier:TryoutTVCell.className , configureCellBlock: { [self] (cell, item, indexpath) in
        UserDefaults.standard.setValue("tryout", forKey: "checkFieldScreen0")
        UserDefaults.standard.synchronize()
        dataSource  = GamesTableDataSource.init(items: arrayTryouts, tableView: tableViewClubTryout, cellIdentifier: TryoutTVCell.className, configureCellBlock: { [weak self] (cell, item, indexpath) in
          
            if self?.arrayTryouts?.count ?? 0 > 0{
                let tryout = self?.arrayTryouts?[indexpath!.row]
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
                  //  cell?.delegate = self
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
            if arrayTryouts?.count ?? 0 > 0{
                let tryout = arrayTryouts?[index.row]
                if tryout?.advertisement == nil {
                  /* let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    vc.controllerTypee = "NewSearchResultsVC"
                    vc.titleText = "Tryout Detail".localized
                    vc.gameId = tryout?._id
                    self.pushVC(vc)*/
                    
                    self.clouserTryoutPush?(tryout?._id ?? "")
                    
                    
//                    UserDefaults.standard.setValue(tryout._id, forKey: "TryoutIdd")
//                    UserDefaults.standard.synchronize()
//                    
//                    NotificationCenter.default.post(name: Notification.Name("NotificationPushTryout"), object: nil)
                    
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
            let view = TryoutNewHeaderView.instanceFromNib()
            
            view.selectedBtn = { [self] value in
              //  self.selectedbtnTag = value
                  self.pageNo = 1
                  self.arrayTryouts?.removeAll()
                if value == 0 {
                    getAllTryouts(tryOutType: "upcoming")
                }else{
                  //  DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                        getAllTryouts(tryOutType: "past")
                   // }
                }
            }
            
            return view
        })
//        dataSource?.cellHeight = 187
        dataSource?.headerHeight = 50
        tableViewClubTryout?.delegate = dataSource
        tableViewClubTryout?.dataSource = dataSource
        tableViewClubTryout?.reloadData()
    }*/
}

// MARK: - Table View Methods
extension ClubTryoutNewVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0{
            if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverTryoutTVCell", for: indexPath) as? DiscoverTryoutTVCell{
                cell.selectionStyle = .none
                cell.lblTitle?.text = self.arrayTitles?.upcoming
                cell.comeFromClubTryout = true
                cell.tryouts =  self.arrayUpcomingTryouts
                cell.clouserArrowClick = {
                    let vc = StoryboardScene.ClubV2.allClubTryoutsVc.instantiate()
                    vc.tryOutType = "upcoming"
                    vc.comeFrom = .upcomingTryout
                    vc.userId = nil
                    ez.topMostVC?.pushVC(vc)
                }
                cell.clouserUploadClick = {
                    NotificationCenter.default.post(name: .pushPlayScreenNotification, object: nil)
                }
                return cell
            }
        }
        
        if indexPath.row == 1{
                if let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverTryoutTVCell", for: indexPath) as? DiscoverTryoutTVCell{
                    cell.selectionStyle = .none
                    cell.lblTitle?.text = self.arrayTitles?.expired
                    cell.comeFromClubTryout = true
                    cell.tryouts =  self.arrayPastTryouts
                    cell.clouserArrowClick = {
                        let vc = StoryboardScene.ClubV2.allClubTryoutsVc.instantiate()
                        vc.tryOutType = "past"
                        vc.comeFrom = .previousTryout
                        vc.userId = nil
                        ez.topMostVC?.pushVC(vc)
                    }
                    cell.clouserUploadClick = {
                        NotificationCenter.default.post(name: .pushPlayScreenNotification, object: nil)
                    }
                    return cell
                }
            
        }
     
        if let cell = tableView.dequeueReusableCell(withIdentifier: "SuccessStoriesTVCell", for: indexPath) as? SuccessStoriesTVCell{
            cell.selectionStyle = .none
            cell.lblTitle?.text = self.arrayTitles?.successStory
            cell.modelSuccess = self.successStory
            return cell
        }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 2{
            return 224
        }
        if indexPath.item == 0{
            if self.arrayUpcomingTryouts?.count ?? 0 == 0{
                return 200
            }else{
                return 290
            }
        }
        return 290
    }
 
}

// MARK: - Collectionview Delegate and Datasources
/*extension ClubTryoutNewVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return sectionArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {

        return section == 0 ? 1 : section == 1 ? 1 : 1
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.section == 0 {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutIdentifier, for: indexPath) as? ClubNewTryoutCollectionCVCell else {return UICollectionViewCell()}
            if arrayUpcomingTryouts?.count ?? 0 == 0 {
                cell.arrayTryouts = arrayPastTryouts
            }else{
                cell.arrayTryouts = arrayUpcomingTryouts
            }
            
            cell.registerCell()
            return cell
        }
        else if indexPath.section == 1 {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutIdentifier, for: indexPath) as? ClubNewTryoutCollectionCVCell else {return UICollectionViewCell()}
            cell.arrayTryouts = arrayPastTryouts
            cell.registerCell()
            return cell

        }
        return UICollectionViewCell()
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        switch kind {
            
        case UICollectionView.elementKindSectionHeader:
            guard  let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier, for: indexPath) as? ClubCollectionHeader else {return UICollectionReusableView()}
            headerView.labelClubHeaderTitle.text = sectionArray[indexPath.section]
            headerView.seeAllBlock = { [weak self] in
                if indexPath.section == 0 {
                    let vc = StoryboardScene.ClubV2.allClubTryoutsVc.instantiate()
                    vc.tryOutType = headerView.labelClubHeaderTitle.text == "club.expiredTryout".localized ? "past" : "upcoming"
                    if self?.sectionArray.count == 1{
                        vc.comeFrom = .previousTryout
                    }else{
                        vc.comeFrom = .upcomingTryout
                    }
                    vc.userId = nil
                    ez.topMostVC?.pushVC(vc)
                } else if indexPath.section == 1 {
                    let vc = StoryboardScene.ClubV2.allClubTryoutsVc.instantiate()
                    vc.tryOutType = headerView.labelClubHeaderTitle.text == "club.expiredTryout".localized ? "past" : "upcoming"
                    vc.comeFrom = .previousTryout
                    vc.userId = nil
                    ez.topMostVC?.pushVC(vc)
                }
            }
            return headerView
        default:
            assert(false, "Unexpected element kind")
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let cellWidth = self.view.frame.size.width

        return CGSize(width: cellWidth, height: 200)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: self.view.frame.size.width, height: 55)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
            return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.section == 0 {

        } else if indexPath.section == 1 {

        }
    }
}*/

// MARK: - Service Implementation
extension ClubTryoutNewVC {
    
    func getAllTryouts(isLoader:Bool=true,tryOutType:String) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: HomeEndPoint.getPlay(pageNo: pageNo, type: "tryout", lat: lat, long: lng, tryoutType: tryOutType, userId: nil,screen: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            weakSelf.pullControl.endRefreshing()
            weakSelf.pagination = false
            switch response {
            case .success(let responseValue):
//                let selectedUpcoming = UserDefaults.standard.value(forKey: "selectedUpcoming") as? Int
//                if self?.indexTryoutClick == true && selectedUpcoming == 0 || selectedUpcoming == nil {
//                   
//                }
                
                if let data =  responseValue as? SearchGameData {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayTryouts = data.list
                    } else {
                        data.list?.forEach({ detail in
                            weakSelf.arrayTryouts?.append(detail)
                        })
                    }
                    
                    weakSelf.dataSource?.items = weakSelf.arrayTryouts
                    weakSelf.tableViewClubTryout.reloadData()
                    
                    if data.list?.isEmpty == true{
                        weakSelf.tableViewClubTryout.switchRefreshFooter(to: .noMoreData)
                    }else{
                        weakSelf.tableViewClubTryout.switchRefreshFooter(to: .normal)
                    }
                    
                    if data.list?.isEmpty == false{
                        let footerRefreshView = Utility.GetRefreshFooterView()
                        weakSelf.tableViewClubTryout.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                            self?.pageNo += 1
                            self?.pagination = true
                            let selectedUpcoming = UserDefaults.standard.value(forKey: "selectedUpcoming") as? Int
                            if selectedUpcoming == nil || selectedUpcoming == 0{
                                self?.getAllTryouts(isLoader: false,tryOutType: "upcoming")
                            }else{
                                self?.getAllTryouts(isLoader: false,tryOutType: "past")
                            }
                        }
                    }
                    
                    
                    
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
//            weakSelf.collectionViewTryouts.es.stopPullToRefresh()
//            weakSelf.collectionViewTryouts.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func getAllTryoutsWithSection(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfileTryouts(userId: nil, lat: lat, lng: lng), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            weakSelf.tableViewClubTryout.es.stopPullToRefresh()
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    self?.arrayPastTryouts = data.data?.past
                    self?.arrayUpcomingTryouts = data.data?.upcoming
                    self?.successStory = data.data?.successStory
                    self?.arrayTitles = data.data?.titles
//                    if weakSelf.arrayUpcomingTryouts?.count ?? 0 == 0 {
//                        weakSelf.sectionArray = ["club.expiredTryout".localized]
//                    }else if weakSelf.arrayPastTryouts?.count ?? 0 == 0{
//                        weakSelf.sectionArray = ["club.upcomingTryout".localized]
//                    }
                   
                //    weakSelf.dataSource?.items = weakSelf.arrayUpcomingTryouts
                    self?.tableViewClubTryout.reloadData()
                    weakSelf.view.layoutIfNeeded()
                    weakSelf.view.layoutSubviews()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
        
    }
}
