//
//  MarketPlaceSummerCampViewController.swift
//  Grintafy
//
//  Created by admin on 27/08/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

enum ENUM_MARKET_PLACE_SEGMENT_TYPE:String{
    case open = "open"
    case past = "past"
    case created = "created"
    case upcoming = "upcoming"
    case completed = "completed"
    case ongoing = "ongoing"
}

class MarketPlaceSummerCampViewController: BaseViewController {


    @IBOutlet weak var stackViewMain: UIStackView!
    @IBOutlet weak var lblNoDataAvailable: LabelTitle!
    @IBOutlet weak var btnSegmentPast: UIButtonSegment!
    @IBOutlet weak var btnSegmentOpen: UIButtonSegment!
    @IBOutlet weak var tableViewSummerCamp: UITableView!
    
    var tableViewDataSource:TableViewDataSourceWithMultipleTypeCells2?
    var arrayTableItems:[ENUM_MARKET_PLACE_SEGMENT_TYPE:[TableCellLayoutModel]] = [.open:[],.past:[]]
    var pageNo:[ENUM_MARKET_PLACE_SEGMENT_TYPE:Int] = [.open:1,.past:1]
    var currentSelectedSegment:ENUM_MARKET_PLACE_SEGMENT_TYPE = .open
    var dataMain:MarketPlaceSummerCampRoot?
    var isShowPastCamps:Bool = true
    
    override func viewDidLoad() {
        super.viewDidLoad()

        stackViewMain.isHidden = true
        lblNoDataAvailable.isHidden = true
        configureTableView()
        didTapSegmentOpen(sender: btnSegmentOpen)
        btnSegmentPast.addTarget(self, action: #selector(self.didTapSegmentPast(sender:)), for: .touchUpInside)
        btnSegmentOpen.addTarget(self, action: #selector(self.didTapSegmentOpen(sender:)), for: .touchUpInside)
        footerRefresh()
//        headerRefresh()
        
    }
    
    @objc func didTapSegmentPast(sender:UIButton){
      
        currentSelectedSegment = .past
        btnSegmentOpen.isSelectedState = false
        btnSegmentPast.isSelectedState = true
        
        if (arrayTableItems[.past] ?? []).isEmpty{
            
            apiListing(type: currentSelectedSegment)
            
        }else{
            
            tableViewDataSource?.dataItems = arrayTableItems[self.currentSelectedSegment]
            tableViewSummerCamp?.reloadData()
            checkForPlaceholder()
            
        }
    }
    
    @objc func didTapSegmentOpen(sender:UIButton){
       
        currentSelectedSegment = .open
        btnSegmentOpen.isSelectedState = true
        btnSegmentPast.isSelectedState = false
        
        if (arrayTableItems[.open] ?? []).isEmpty{
            apiListing(type: currentSelectedSegment)
        }else{
            tableViewDataSource?.dataItems = arrayTableItems[self.currentSelectedSegment]
            tableViewSummerCamp?.reloadData()
            checkForPlaceholder()

        }
    }
    
    @objc func didTapViewClubList(sender:UIButton){
        
        
        if let data = (self.arrayTableItems[self.currentSelectedSegment]?[sender.tag].arrayItemLayouts?.first?.cellData as? MarketPlaceSummerCampList),let club = data.club{

            let vc = StoryboardScene.MarketPlace.summerCampVerticalListViewController.instantiate()
            vc.headerTitle = club.clubName
            vc.clubId = club._id
            vc.type = self.currentSelectedSegment
            ez.topMostVC?.pushVC(vc)
        }
        
    }
    
    @IBAction func didTapInfo(_ sender: Any) {
        
        playToNative(identifier: ^UserSingleton.shared.sampleSummarCampVideo)
        
    }
    
    @IBAction func didTapSearch(_ sender: UIButton) {
        
        EventsManager.logEvent(withNameString: "camp_search_open", infoDictionary: nil)
        let vc = StoryboardScene.MarketPlace.summerCampSearchViewController.instantiate()
        vc.currentSelectedSegment = self.currentSelectedSegment
        ez.topMostVC?.pushVC(vc)
        
    }
    
    func checkForPlaceholder(){
        
        lblNoDataAvailable.isHidden = ^arrayTableItems[self.currentSelectedSegment]?.count != 0

    }
    
    func headerRefresh() {
        
        let headerRefresh = Utility.GetRefreshHeaderView()
      
        self.tableViewSummerCamp.configRefreshHeader(with: headerRefresh, container: self) { [weak self] in
            
            guard let self = self else {return}
            
            self.pageNo[self.currentSelectedSegment]! = 1
            self.apiListing(type: self.currentSelectedSegment)
            
        }
        
    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.tableViewSummerCamp.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            guard let self = self else{return}
            
            self.pageNo[self.currentSelectedSegment]! += 1
            self.apiListing(type: self.currentSelectedSegment)
            
        }
        
    }
    
    func configureTableView() {
        
        tableViewSummerCamp?.registerCell("DiscoverCollectionTableViewCell")

//        tableViewSummerCamp.contentInset = UIEdgeInsets(top: 24, left: 0, bottom: 0, right: 0)
        tableViewDataSource = TableViewDataSourceWithMultipleTypeCells2(arrayItemsLayoutModel: [], tableView: tableViewSummerCamp, headerHeight: 32, configureCellBlock: { [unowned self] cell, item, indexpath in

            let layout = self.arrayTableItems[self.currentSelectedSegment]?[^indexpath?.section].arrayItemLayouts?[^indexpath?.row]
            
            switch (^layout?.identifier){
                
                
            case "DiscoverCollectionTableViewCell":
                
                (cell as? DiscoverCollectionTableViewCell)?.sectionData = layout?.cellData as? DiscoverSectionData
                (cell as? DiscoverCollectionTableViewCell)?.lblTitle.superview?.superview?.isHidden = true
                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = 8

                break
                
            default:
                
                if let cell: MarketPlaceCollectionTableViewCell = cell as? MarketPlaceCollectionTableViewCell{
                    
                    cell.cellData = self.arrayTableItems[self.currentSelectedSegment]?[^indexpath?.section].arrayItemLayouts?.first
                    cell.currentSelectedSegment = self.currentSelectedSegment
                }
            }


        }, viewForHeader: nil, viewForFooter: nil, aRowSelectedListener: { indexPath, cell in

            
      

        })

        tableViewDataSource?.viewforHeaderInSection = { [weak self] (section) -> UIView? in

            guard let self = self else { return UIView() }
            
            let layout = self.arrayTableItems[self.currentSelectedSegment]?[^section]
            
            switch (^layout?.type){
                
            case "advertisement":
                
                let view = SectionHeaderTitle.instanceFromNib()
                view.lblTitle.text = "Advertisements".localized
                view.lblTitle.isHidden = false
                return view
                                
            default:
                
                let view = ClubSectionHeader.instanceFromNib()
                if let data = (self.arrayTableItems[self.currentSelectedSegment]?[section].arrayItemLayouts?.first?.cellData as? MarketPlaceSummerCampList),let club = data.club{
                    view.configure(itemData: club)
                }
                view.btnViewAll.addTarget(self, action: #selector(self.didTapViewClubList(sender:)), for: .touchUpInside)
                view.btnViewAll.tag = section
                return view
            }
            
      
        }

        tableViewDataSource?.heightForHeaderInSection = { (section)-> CGFloat in

            let layout = self.arrayTableItems[self.currentSelectedSegment]?[^section]
            
            switch (^layout?.type){
                
            case "advertisement":
                
                return 32.0
                
            default:
                return 32.0
            }
                

        }

        tableViewSummerCamp?.delegate = tableViewDataSource
        tableViewSummerCamp?.dataSource = tableViewDataSource
        tableViewSummerCamp?.reloadData()
    }
    
    func setTableData(array:[MarketPlaceSummerCampList]?,ads:Advertisement?){
              
        stackViewMain.isHidden = false
        btnSegmentPast.isHidden = !isShowPastCamps
        
        if let ad = ads{
            
            let adSectionData = DiscoverSectionData.init()
            adSectionData.type = "advertisement"
            adSectionData.ads = [ad]
            
            let firstItem = TableCellLayoutModel(identifier: "DiscoverCollectionTableViewCell", cellHeight: 248, cellData: adSectionData)
            
            var section = TableCellLayoutModel(arrayItems: [firstItem], headerName: "")
            section.headerTitle = "Advertisements".localized
            section.type = "advertisement"
            
            arrayTableItems[self.currentSelectedSegment]?.insertFirst(section)
            
        }
        
        array?.forEach({ itemData in

            var section = TableCellLayoutModel(arrayItems: [], headerName: ^itemData.club?.clubName)
            section.type = "camps"
            let firstItem = TableCellLayoutModel(identifier: MarketPlaceCollectionTableViewCell.className, cellHeight: 248, cellData: itemData)
            section.arrayItemLayouts?.append(firstItem)
            arrayTableItems[self.currentSelectedSegment]?.append(section)
        })

        tableViewDataSource?.dataItems = arrayTableItems[self.currentSelectedSegment]
        tableViewSummerCamp?.reloadData()
        checkForPlaceholder()
    }
    
    func apiListing(type:ENUM_MARKET_PLACE_SEGMENT_TYPE){
        
        let router = DiscoverPlayerEndPoint.summerCampListing(pageNo: pageNo[type], type: type.rawValue)
        
        APIManager.shared.request(with: router , completion: { [unowned self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let data = responseValue as? MarketPlaceSummerCampRoot else {return}
                self.dataMain = data
                
                if (type == .open && pageNo[.open] == 1){
                    self.isShowPastCamps = ^data.pastCamps
                }
                
                if (self.pageNo[type] == 1){
                    
                    self.arrayTableItems[type] = []
                    
                }
                
                self.setTableData(array:data.data, ads: data.ads)

                if (^data.data?.isEmpty){
                    
                    self.tableViewSummerCamp.switchRefreshFooter(to: .noMoreData)
                    
                }else{
                    
                    self.tableViewSummerCamp.switchRefreshFooter(to: .normal)
                    
                }
                
                self.tableViewSummerCamp.switchRefreshHeader(to: .normal(.none, 0.0))
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: pageNo[type] == 1 ? true : false)
        
    }
}
