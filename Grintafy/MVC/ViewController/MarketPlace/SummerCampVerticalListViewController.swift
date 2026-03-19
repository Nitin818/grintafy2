//
//  SummerCampVerticalListViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 05/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class SummerCampVerticalListViewController: BaseViewController, DelegateSortingImplemented, DelegateSummerCampFilterImplemented{
    
    func filterApplied(data: SummerCampFilterData?) {
        
        filterSelectedData = data
        
    }
    
    func sortingApplied(type: String?) {
        
        let type = ENUM_SORT_LIST_TYPE(rawValue: ^type?.toInt())
        
        sortSelected = type
        self.pageNo = 1
        apiList()
    }
    

    enum Section: CaseIterable {
        case all
        
    }
    
    @IBOutlet weak var stackViewSortFilterMap: UIStackView!
    @IBOutlet weak var lblNoDataAvailable: LabelTitle!

    @IBOutlet weak var redDotFilter: UIView!
    @IBOutlet weak var tableViewVerticalList: UITableView!
    @IBOutlet weak var lblTitle: UILabel!
    
    private let cellReuseIdentifier = "SummerCampTableViewCell"
    private lazy var dataSource = makeDataSource()
    
    var sortSelected:ENUM_SORT_LIST_TYPE? = nil
    var filterSelectedData:SummerCampFilterData?{
        didSet{
            
            redDotFilter.isHidden = filterSelectedData == nil
            self.pageNo = 1
            apiList()
        }
    }
    
    var headerTitle:String?
    var isFirstTime = true
    var type:ENUM_MARKET_PLACE_SEGMENT_TYPE = .open
    var clubId:String?
    var pageNo:Int = 1
    var paging = false
    var arrayList:[CampData] = []{
        
        didSet{
            
//            self.viewMainPlaceholder.isHidden = arrayTransactions.isEmpty == false
            
        }
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        stackViewSortFilterMap.isHidden = (type != .open)
        lblNoDataAvailable.isHidden = true
        initialSetup()
        
    }
    
    @IBAction func didTapSort(_ sender: Any) {
        
        let sortVC   = StoryboardScene.DiscoverGamesFields.discoverGamesSortViewController.instantiate()
        sortVC.selectedIndex = sortSelected == nil ? nil : IndexPath.init(row: ^sortSelected?.rawValue, section: 0)
        sortVC.delegate = self
        pushVC(sortVC)

    }
    
    @IBAction func didTapMap(_ sender: UIButton) {
        
        let vc   = StoryboardScene.MarketPlace.summerCampMapViewController.instantiate()
        vc.clubId = self.clubId
        vc.arrayList = self.arrayList
        vc.pageNo = self.pageNo
        vc.sortSelected = self.sortSelected
        vc.filterSelectedData = self.filterSelectedData
        vc.title = self.headerTitle
        pushVC(vc)
        
    }
    
    @IBAction func didTapFilter(_ sender: UIButton) {
        
        let filterVC = StoryboardScene.MarketPlace.summerCampFilterViewController.instantiate()
        filterVC.filterData = self.filterSelectedData
        filterVC.delegate = self
        pushVC(filterVC)
        
    }
    
    func initialSetup(){
        
        redDotFilter.isHidden = true
        lblTitle.text = ^headerTitle
        tableViewVerticalList.delegate = self
        if (paging){
            footerRefresh()
        }
        self.pageNo = 1
        apiList()
        self.headerRefresh()
        
 
    }
    
    func headerRefresh() {
        
        let headerRefresh = Utility.GetRefreshHeaderView()
      
        self.tableViewVerticalList.configRefreshHeader(with: headerRefresh, container: self) { [weak self] in
            
            guard let self = self else {return}
            
            self.pageNo = 1
            self.apiList()
            
        }
        
    }
 
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.tableViewVerticalList.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            guard let self = self else {return}
            
            self.pageNo += 1
            self.apiList()
            
        }
        
    }
    
    func update(items:[CampData], animate: Bool = true) {
        
        let filteredItems = items.filter { $0._id != nil }

           // Remove duplicates based on _id
           var uniqueItemsDict = [String: CampData]()
           for item in filteredItems {
               if let id = item._id {
                   uniqueItemsDict[id] = item
               }
           }
        
        let uniqueItems = Array(uniqueItemsDict.values)
        
        
        
        var snapshot = NSDiffableDataSourceSnapshot<Section, CampData>()
        snapshot.appendSections([.all])
        
        snapshot.appendItems(uniqueItems, toSection: .all)
        
        dataSource.apply(snapshot, animatingDifferences: animate)
        
        checkForPlaceholder()
    }
    
    func checkForPlaceholder(){
        
        lblNoDataAvailable.isHidden = ^arrayList.count != 0

    }
    
    func makeDataSource() -> UITableViewDiffableDataSource<Section, CampData> {
        tableViewVerticalList.registerCell(SummerCampTableViewCell.className)
        let reuseIdentifier = cellReuseIdentifier
        
        return UITableViewDiffableDataSource(
            tableView: tableViewVerticalList,
            cellProvider: {  tableView, indexPath, data in
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: reuseIdentifier,
                    for: indexPath
                ) as? SummerCampTableViewCell
                
                cell?.configureCell(data: data)
                if (self.type == .past || self.type == .completed){
                    cell?.imageViewCover.alpha = AppMode.isDarkMode ? 0.2 : 0.5
                }else{
                    cell?.imageViewCover.alpha = 1.0
                }
                
                
                
                return cell
            }
        )
    }
    
    func apiList(){
        
        var router:DiscoverPlayerEndPoint?
        
        switch (type){
            
        case .open,.past:
            
            router = DiscoverPlayerEndPoint.summerCampSideList(pageNo: nil, type: type.rawValue, clubId: clubId, gender: filterSelectedData?.genderSelected?.getServerType , ageGroups: filterSelectedData?.jsonSelectedAgeGroups, minPrice: filterSelectedData?.minPriceSelected, maxPrice: filterSelectedData?.maxPriceSelected, minDistance: filterSelectedData?.minDistanceSelected, maxDistance: filterSelectedData?.maxDistanceSelected,sort: sortSelected == nil ? nil : sortSelected?.getType)
            
        case .upcoming,.completed,.created,.ongoing:
            
            router = DiscoverPlayerEndPoint.myCampSideList(pageNo: pageNo, type: type.rawValue)
            
        }
        
        
        APIManager.shared.request(with: router!, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                
                self?.isFirstTime = false

                guard let responses = responseValue  as? MarketPlaceSummerCampList,let list = responses.camps else {
                    return
                }


                if (^self?.pageNo == 1){

                    self?.arrayList = list

                }else{

                    self?.arrayList.append(contentsOf: list)

                }

                if (list.isEmpty){

                    self?.tableViewVerticalList.switchRefreshFooter(to: .noMoreData)

                }else{

                    self?.tableViewVerticalList.switchRefreshFooter(to: .normal)

                }
                self?.tableViewVerticalList.switchRefreshHeader(to: .normal(.none, 0.0))
                
                self?.update(items: self?.arrayList ?? [], animate: false)
                
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: pageNo == 1)
        
    }
    
}

extension SummerCampVerticalListViewController:UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 230
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let vc = StoryboardScene.MarketPlace.summerCampParentDetailViewController.instantiate()
        vc.campId = self.dataSource.itemIdentifier(for: indexPath)?._id
        ez.topMostVC?.pushVC(vc)
     
        //AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }
    
}
