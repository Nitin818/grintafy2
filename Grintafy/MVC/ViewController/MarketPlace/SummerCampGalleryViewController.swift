//
//  SummerCampGalleryViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class SummerCampGalleryViewController: BaseViewController {

    @IBOutlet weak var lblNoDataAvailable: LabelTitle!

    @IBOutlet weak var tableViewGallery: UITableView!
    
    var dataSource:TableViewDataSource?
    var campId:String?
    var pageNo:Int = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()

        lblNoDataAvailable.isHidden = true
        configureTableView()
        apiList()
    }

    func configureTableView(){

        footerRefresh()
        tableViewGallery.registerCell(CampGalleryTableViewCell.className)
        
        dataSource = TableViewDataSource(items: [], tableView: tableViewGallery, cellIdentifier:CampGalleryTableViewCell.className , configureCellBlock: { (cell, item, indexpath) in

            let cell = cell as? CampGalleryTableViewCell
            cell?.configureCell(data: item)
            

        }, aRowSelectedListener: { (index, cell) in

        }, willDisplayCell: { (index, cell, item) in

        }, viewforHeaderInSection: nil)

        
        tableViewGallery.delegate = dataSource
        tableViewGallery.dataSource = dataSource
        tableViewGallery.reloadData()
    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.tableViewGallery.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            guard let self = self else {return}
            
            self.pageNo += 1
            self.apiList()
            
        }
        
    }
}

//MARK: - API
extension SummerCampGalleryViewController{
    
    func checkForPlaceholder(){
        
        lblNoDataAvailable.isHidden = ^self.dataSource?.items?.count != 0

    }
    
    func apiList(){
                
        APIManager.shared.request(with: DiscoverPlayerEndPoint.campGallery(campId: campId, pageNo: pageNo), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let self = self else { return }
                
                guard let data = responseValue  as? GalleryList,let list = data.gallery else {
                    return
                }

                if (self.pageNo == 1){

                    self.dataSource?.items = list
                    self.tableViewGallery.reloadData()

                }else{
   
                    list.forEach { item in

                        self.dataSource?.items?.append(item)
                        self.tableViewGallery.insertRows(at: [IndexPath.init(row: ^self.dataSource?.items?.count - 1, section: 0)], with: .none)
                    }

                }

                self.tableViewGallery.endFooterRefreshing()
                self.checkForPlaceholder()

            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
        
    }
    
    
    
}

//observe offset change according to collection view
extension SummerCampGalleryViewController:SJSegmentedViewControllerViewSource {
    
    func viewForSegmentControllerToObserveContentOffsetChange() -> UIView {
        return self.tableViewGallery
    }
    
}
