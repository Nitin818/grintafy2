//
//  DiscoverGamesViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import AVKit
import AVFoundation
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable

class DiscoverTryoutsViewController: DiscoverGamesViewController{
    
   
    
    @IBOutlet weak var btnViewAllUpcoming: UIButton!
    //MARK: - Outlets
    @IBOutlet weak var viewUpcomingPlaceholder: UIView!
    @IBOutlet weak var collectionViewUpcomingTryouts: UICollectionView!
    var collectioDataSourceUpcoming: CollectionViewDataSource?
    var tableDatSourceHistoryTryout:TableViewDataSource?
    var tableDatSourceHistoryTryout2:TableViewDataSourceWithMultipleTypeCells2?
    var pageNo:Int = 1
    var isHistoryNoMoreData = false
    var arrayTableItems:[TableCellLayoutModel] = []
    var upcomingGamesModel:DiscoverGameAllData?
    var adsection:TableCellLayoutModel? = nil

    //MARK: - Life Cycle Function1
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        btnGlive.isHidden = isTryout
        
        setUpTheme()
        
//        initialSetUp()
        
        btnViewAllUpcoming.addTarget(self, action: #selector(didTapViewAll), for: .touchUpInside)
        

        
    }
 
    deinit {
        debugPrint("********* Deinit ********")
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
//        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }
    
    
    //MARK: - Initia Setup
   override func initialSetUp() {
       
//       apiTryoutHistory()
       
       rearrangeScreentoRTL()
       
       
       
       btnViewAllUpcoming.setImage(AppMode.isDarkMode ? (isFromFDL ?  #imageLiteral(resourceName: "ic_arrow_upcoming") : #imageLiteral(resourceName: "ic_next_discover_new")) : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
       btnViewAllUpcoming.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
       
        redDot.isHidden = true
       configureTryoutHistoryTableView()
//        configureHistoryTableView()
        configureCollectionViewForUpcoming()
//        configureBookTableView(arr: arrayGamesList)
     
        
        if !shouldRefreshData  {
            actionBtnAll(btnAll)
        }
        
        
        sortVC.delegate   = self
        filterVC.isTryout = self.isTryout
        filterVC.delegate = self
        mapVC.delegate    = self
        
        btnGlive?.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        btnGlive?.titleEdgeInsets = UIEdgeInsets(top: 0, left: L102Language.isRTL ? 8 : -8, bottom: 0, right: 0)
        btnGlive?.imageEdgeInsets  = UIEdgeInsets(top: 0, left: L102Language.isRTL ? -8 : 8, bottom: 0, right: 0)
        btnGlive?.setTitle("G Live".localized, for: .normal)
        var gliveCheckBox:UIImage?
        
        if AppMode.isDarkMode{
            gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0").tint(with: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1))
        }else{
            gliveCheckBox = ^isGliveFilterEnabled ? #imageLiteral(resourceName: "ic_check_1_wt").tint(with: #colorLiteral(red: 0.2901960784, green: 0.2901960784, blue: 0.2901960784, alpha: 1)) : #imageLiteral(resourceName: "ic_check_0")
        }
        
        btnGlive?.setImage(gliveCheckBox ?? #imageLiteral(resourceName: "ic_check_0"), for: .normal)
        self.footerRefresh()
        
        
    }
    
    override func setupSortFilterData() {
        self.collectioDataSourceUpcoming?.items = []
        self.arrayGamesList = []
        self.collectionViewUpcomingTryouts?.reloadData()
        self.index = 1.0
        self.apiDiscoverGamesListing(router: router)
    }
    
    @objc func didTapViewAll(){
        
        let tryOutVc = StoryboardScene.DiscoverGamesFields.discoverGamesViewController.instantiate()
        tryOutVc.isTryout = true
        tryOutVc.isFromFDL = self.isFromFDL
        tryOutVc.isFromTryoutMoreList = true
        ez.topMostVC?.pushVC(tryOutVc)
        
    }
    
    //MARK: - GameDetailViewControllerDelegate
    override func updateGameListModel(gameIdFromDiscoverGame: String?) {
        
        let value = self.gameTypeWentAhead
        
        let item = self.arrayGamesList.filter{($0._id == gameIdFromDiscoverGame)}
        
        
        switch value {
        case .Created? :
            print("efwefthw")
            
        case .Upcoming? :
            
            item.first?.keyType = 6
            
        case .Requested? :
            
            item.first?.keyType = 6
            
        case .Request? :
            
            item.first?.keyType = 6
            
        case .Played? :
            print("htyhyj")
            
        case .SendRequest?:
            item.first?.keyType = 2
            
        case .PendingPayment:
            break
            
        case .none:
            print("efwewf")
        default:
            break
        }
        
        self.collectioDataSourceUpcoming?.items = self.arrayGamesList
        self.collectionViewUpcomingTryouts?.reloadData()
        self.index = 1.0
        
    }
    
   override func footerRefresh() {
        
        let footer = tableViewGamesList?.setUpFooterRefresh { [weak self] in
            
            if (self?.isHistoryNoMoreData ?? false){
                self?.tableViewGamesList?.endFooterRefreshing()
                return
            }
            
            self?.pageNo += 1
            self?.apiTryoutHistory()
            
        }.SetUp { (footer) in
            
            footer.setText("", mode: .pullToRefresh)
            footer.setText("string.loading".localized, mode: .refreshing)
        }
        
        footer?.refreshMode = .scroll
        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
  
    
    //MARK: - Api's Discover and Book a Games Listing
   override func apiDiscoverGamesListing(router : Router) {
        
        APIManager.shared.request(with: router , completion: { (response) in
             
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? DiscoverGameModel else {return}
                guard let arr = responses.data?.games else {return}
               
                self.upcomingGamesModel = responses.data
                self.arrayGamesList = arr
                self.viewUpcomingPlaceholder.isHidden = !arr.isEmpty
                self.apiTryoutHistory()
                if arr.count == 0 {
                    self.index -= 1.0
                    
                    self.collectioDataSourceUpcoming?.items = self.arrayGamesList
                    self.collectionViewUpcomingTryouts?.reloadData()
                    return
                }

                if arr.count != 0 {
                    self.collectioDataSourceUpcoming?.items = self.arrayGamesList
                    self.collectionViewUpcomingTryouts?.reloadData()
                }

                ez.runThisAfterDelay(seconds: 0.2) {
                    self.rearrangeScreentoRTL()
                }
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: index == 1 ? true : false)
    }
    
   
    func apiTryoutHistory(){
        
        let router = GameEndPoint.tryoutHistory(pageNo: self.pageNo, clubId: nil,fdl: isFromFDL)
        
        APIManager.shared.request(with: router , completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? DiscoverGameModel else {return}
                guard let arrClubs = responses.data?.data else {return}
                debugPrint(arrClubs)
   
                if (arrClubs.count == 0){
                    
                    self.isHistoryNoMoreData = true
                }
                
                self.setTableData(array:arrClubs)
                

                
                self.tableViewGamesList?.endFooterRefreshing()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: pageNo == 1 ? true : false)
        
    }
    
    
    
    func configureTryoutHistoryTableView() {
        
        
        tableViewGamesList?.registerCell("DiscoverCollectionTableViewCell")
      

        tableDatSourceHistoryTryout2 = TableViewDataSourceWithMultipleTypeCells2(arrayItemsLayoutModel: [], tableView: tableViewGamesList, headerHeight: 32, configureCellBlock: { cell, item, indexpath in
            
            let layout = ((item as? [TableCellLayoutModel])?[^indexpath?.row] as? TableCellLayoutModel)
            
            switch (^layout?.identifier){
                
            
            case "DiscoverCollectionTableViewCell":
                
                (cell as? DiscoverCollectionTableViewCell)?.isFromFDL = self.isFromFDL
                (cell as? DiscoverCollectionTableViewCell)?.sectionData = layout?.cellData as? DiscoverSectionData
                (cell as? DiscoverCollectionTableViewCell)?.lblTitle.superview?.superview?.isHidden = true
                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = 0
                
                (cell as? DiscoverCollectionTableViewCell)?.isFromFDL = self.isFromFDL
                break
          
                
            default:
                
                
                if let cell: TryoutClubsTableViewCell = cell as? TryoutClubsTableViewCell{
                    
                    cell.isFromFDL = self.isFromFDL
                    cell.itemData = layout?.cellData as? TryoutClubs
                    
                }
                
                break
            }
            
            
        }, viewForHeader: nil, viewForFooter: nil, aRowSelectedListener: { indexPath, cell in
            
           
            
        })
        
        tableDatSourceHistoryTryout2?.viewforHeaderInSection = { [weak self] (section) -> UIView? in
            
            let view = SectionHeaderTitle.instanceFromNib()
            view.lblTitle.text = ^self?.arrayTableItems[section].headerTitle
            return view
        }
        
        tableDatSourceHistoryTryout2?.heightForHeaderInSection = { [weak self] (section)-> CGFloat in
            
            return 32.0
            
        }
        
        tableViewGamesList?.delegate = tableDatSourceHistoryTryout2
        tableViewGamesList?.dataSource = tableDatSourceHistoryTryout2
        tableViewGamesList?.reloadData()
    }
    
    func setTableData(array:[TryoutClubs]?){
                        

        if let ad = upcomingGamesModel?.ads, pageNo == 1{
            
            adsection = TableCellLayoutModel(arrayItems: [], headerName: "")
            adsection?.headerTitle = "Advertisements".localized
            
            let adSectionData = DiscoverSectionData.init()
            adSectionData.type = "advertisement"
            adSectionData.ads = [ad]
            
            let firstItem = TableCellLayoutModel(identifier: "DiscoverCollectionTableViewCell", cellHeight: 248, cellData: adSectionData)
            adsection?.arrayItemLayouts?.append(firstItem)
            
        }
        
        var section = TableCellLayoutModel(arrayItems: [], headerName: "")
        section.headerTitle = "Expired".localized
        
        if (arrayTableItems.first != nil){
            section = arrayTableItems.last!
        }
        
        array?.forEach({ item in
            
            let firstItem = TableCellLayoutModel(identifier: "TryoutClubsTableViewCell", cellHeight: 264, cellData: item)
            section.arrayItemLayouts?.append(firstItem)
            
        })
        
        arrayTableItems = adsection == nil ? [section] : [adsection!,section]
        
        tableDatSourceHistoryTryout2?.dataItems = arrayTableItems
        tableViewGamesList?.reloadData()
        
    }
}



//MARK:- Upcoming tryouts
extension DiscoverTryoutsViewController{
    
     func configureCollectionViewForUpcoming () {
        
//         let layout = (collectionViewUpcomingTryouts.collectionViewLayout as? UICollectionViewFlowLayout)
//         layout?.sectionInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 16)
                  
         collectionViewUpcomingTryouts?.register(UINib.init(nibName: "TryoutCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.TryoutCollectionViewCell.rawValue)
         
         collectioDataSourceUpcoming = CollectionViewDataSourceDiscover(items: nil, collectionView: collectionViewUpcomingTryouts, cellIdentifier: CellIdentifiers.TryoutCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 224, cellWidth: Screen.WIDTH - 48, configureCellBlock: {[weak self] (cell, item, indexPath) in
             
             if let cell: TryoutCollectionViewCell = cell as? TryoutCollectionViewCell, let item:DiscoverGameData = item as? DiscoverGameData {
 //                cell.indexPath = indexPath
                 cell.isFromFDL = ^self?.isFromFDL
                 cell.item = item
                 cell.delegate = self
             
                 //                playerView.selectedMaxValue = CGFloat(joined)
                 cell.playerCountView?.maxValue = CGFloat(^item.playersNeeded)
                 cell.playerCountView?.selectedMaxValue = CGFloat(^item.joined)
 //                cell.delegate = self
 //                cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
                 let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1 || ^item.keyType == 5) ? "Withdraw".localized : "Join".localized
                 
                 cell.btnGameOptions?.setTitle(title, for: .normal)
//                 cell.btnGameOptions?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)

//                 themeService.rx
//                     .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOptions?.rx.borderColor)!))
//                     .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOptions?.rx.backgroundColor)!))
//                     .disposed(by: self!.disposeBag)

             }
             
             }, aRowSelectedListener: {[weak self] (indexPath, item) in
                 
                 if let model = item as? DiscoverGameData {

                     var key: GameSectionType? = self?.getGameType(keyType : model.keyType)
                     if ^model.isCreator {
                         key = .Created
                     }
                     EventsManager.logEvent(withNameString: "ActiveGameTapped", infoDictionary: [ "gameName" : ^model.title])
                     
                     self?.apiGetGameDetails(gameId: model._id , gameType: key, isCreator: ^model.isCreator ? "true" : "false")
                 }
                 
             }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
         })
         
         collectioDataSourceUpcoming?.sizeForItemAt = { [weak self] (indexPath)-> CGSize in
             
             
             if self?.collectioDataSourceUpcoming?.items?[indexPath.row] as? DiscoverPlaceholderItem != nil {
                 
                 return CGSize(width: Screen.WIDTH - 56 , height: 236)
                 
             }else{
                 
                 return CGSize(width:Screen.WIDTH - 56 , height: 262)
                 
             }
             

         }
         
         
         
         collectionViewUpcomingTryouts?.delegate   = collectioDataSourceUpcoming
         collectionViewUpcomingTryouts?.dataSource = collectioDataSourceUpcoming
         
    }
    
    func rearrangeScreentoRTL() {
        if L102Language.isRTL {
            
            let offsetX1: CGFloat = (^collectionViewUpcomingTryouts?.contentSize.width - ^collectionViewUpcomingTryouts?.frame.size.width)
            //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
            collectionViewUpcomingTryouts?.setContentOffset(CGPoint.init(x: offsetX1, y: 0), animated: true)


        } else {
            
            collectionViewUpcomingTryouts?.setContentOffset(.zero, animated: true)

        }

    }
    
}
