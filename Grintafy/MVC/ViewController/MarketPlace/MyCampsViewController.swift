//
//  MyCampsViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 03/10/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class MyCampsViewController: BaseViewController {

    @IBOutlet weak var lblNoDataAvailable: LabelTitle!
    @IBOutlet weak var btnSegmentPast: UIButtonSegment!
    @IBOutlet weak var btnSegmentOpen: UIButtonSegment!
    @IBOutlet weak var tableViewSummerCamp: UITableView!
    
    var tableViewDataSource:TableViewDataSourceWithMultipleTypeCells2?
    var arrayTableItems:[ENUM_MARKET_PLACE_SEGMENT_TYPE:[TableCellLayoutModel]] = [.open:[]]
    var pageNo:[ENUM_MARKET_PLACE_SEGMENT_TYPE:Int] = [.open:1]
    var currentSelectedSegment:ENUM_MARKET_PLACE_SEGMENT_TYPE = .open
    
    override func viewDidLoad() {
        super.viewDidLoad()

        lblNoDataAvailable.isHidden = true
        configureTableView()

//        footerRefresh()
        headerRefresh()
        apiListing(type: currentSelectedSegment)
    }
    
  
    
    @objc func didTapViewAllList(sender:UIButton){
        
        
        if let data = (self.arrayTableItems[self.currentSelectedSegment]?[sender.tag].arrayItemLayouts?.first?.cellData as? MarketPlaceMyCampList){

            let vc = StoryboardScene.MarketPlace.summerCampVerticalListViewController.instantiate()
            vc.headerTitle = data.title
            vc.type = ENUM_MARKET_PLACE_SEGMENT_TYPE(rawValue: ^data.type) ?? .upcoming
            vc.paging = true
            ez.topMostVC?.pushVC(vc)
        }
        
    }
    
    @IBAction func didTapInfo(_ sender: Any) {
        
        playToNative(identifier: ^UserSingleton.shared.sampleSummarCampVideo)
        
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
                    
                    cell.myCampCellData = self.arrayTableItems[self.currentSelectedSegment]?[^indexpath?.section].arrayItemLayouts?.first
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
                
                let view = SectionHeaderTitle.instanceFromNib()
                if let data = (self.arrayTableItems[self.currentSelectedSegment]?[section].arrayItemLayouts?.first?.cellData as? MarketPlaceMyCampList){
                    view.configure(myCampTitle: data)
                }
                view.btnViewAll.addTarget(self, action: #selector(self.didTapViewAllList(sender:)), for: .touchUpInside)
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
    
    func setTableData(array:[MarketPlaceMyCampList]?,ads:Advertisement?){
              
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

            var section = TableCellLayoutModel(arrayItems: [], headerName: ^itemData.title)
            section.type = ^itemData.type
            let firstItem = TableCellLayoutModel(identifier: MarketPlaceCollectionTableViewCell.className, cellHeight: 248, cellData: itemData)
            section.arrayItemLayouts?.append(firstItem)
            arrayTableItems[self.currentSelectedSegment]?.append(section)
        })

        tableViewDataSource?.dataItems = arrayTableItems[self.currentSelectedSegment]
        tableViewSummerCamp?.reloadData()
        checkForPlaceholder()
    }
    
    func apiListing(type:ENUM_MARKET_PLACE_SEGMENT_TYPE){
        
        let router = DiscoverPlayerEndPoint.myCamps
        
        APIManager.shared.request(with: router , completion: { [unowned self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let data = responseValue as? [MarketPlaceMyCampList] else {return}

                self.arrayTableItems[type] = []
                
                self.setTableData(array:data, ads: nil)

                if (^data.isEmpty){
                    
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
