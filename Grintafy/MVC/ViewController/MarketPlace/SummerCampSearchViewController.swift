//
//  SummerCampSearchViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 05/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import Alamofire
import EZSwiftExtensions

class SummerCampSearchViewController: ChatSearchViewController {

    var pageNo = 1
    @IBOutlet weak var lblNoDataAvailable: LabelTitle!

    var currentSelectedSegment:ENUM_MARKET_PLACE_SEGMENT_TYPE = .open
    override func viewDidLoad() {
        super.viewDidLoad()

        self.lblNoDataAvailable.isHidden = true
        
    }
    

}

extension SummerCampSearchViewController{
    
    override func apiSearchByKeyAndroidV2(txtSearch: String?) {
        
        Alamofire.Session.default.session.getAllTasks { (tasks) in
            tasks.forEach({$0.cancel()})
        }
        
        let isLoaderRequired = pageNo == 1
        let endPoint = DiscoverPlayerEndPoint.searchSummerCampClub(pageNo: pageNo, search: txtSearch,type: currentSelectedSegment.rawValue)
    
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            
            switch response{
                
            case .success(let responseValue):
                
                guard let response = responseValue as? MarketPlaceSummerCampList,let clubs = response.clubs else {
                   
                    return
                }
                if self?.pageNo == 1 {
                    self?.tableDatasource?.items = []
                }
                clubs.forEachEnumerated({ (_, user) in
                    self?.tableDatasource?.items?.append(user)
                })
                self?.tableDatasource?.tableView?.reloadData()
                self?.tableDatasource?.tableView?.endFooterRefreshing()
                self?.checkForPlaceholder()
                
            case.failure(let str, let msg):
                if str != "cancelled" { //not if cancelled
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }            }
            }, loader: isLoaderRequired)
        
    }
    
    func checkForPlaceholder(){
        
        lblNoDataAvailable.isHidden = ^self.tableDatasource?.items?.count != 0

    }
    
}

//MARK:- TableView Configure and Handling Functions
extension SummerCampSearchViewController {
    
    //MARK: - Configure Table View
   override func configureSearchTable() {
        
       tableView.registerCell(ClubTableViewCell.className)
       
        tableDatasource = TableViewDataSource(items: [] , tableView: tableView, cellIdentifier: ClubTableViewCell.className, configureCellBlock: { (cell, item, indexpath)
            in
            
            guard let cell = cell as? ClubTableViewCell else { return }
            cell.configure(itemData: item as? Clubs)

        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            guard let item = self?.tableDatasource?.items?[indexPath.row] as? Clubs else { return }
            let vc = StoryboardScene.MarketPlace.summerCampVerticalListViewController.instantiate()
            vc.headerTitle = item.clubName
            vc.clubId = item._id
            vc.type = self?.currentSelectedSegment ?? .open
            ez.topMostVC?.pushVC(vc)
 
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
    }
    
    //MARK: - Footer TableView
   override func footerRefresh() {
        let footer = tableView.setUpFooterRefresh { [weak self] in
            
            if self?.serachBar?.text != ""{
                self?.pageNo += 1
                self?.apiSearchByKeyAndroidV2(txtSearch: self?.serachBar?.text)
            }
            else{
                self?.tableDatasource?.tableView?.endFooterRefreshing()
            }
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
        }
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer.refreshMode = .scroll
    }
    
}

//MARK:- Search Bar delegate
extension SummerCampSearchViewController {

    
    override func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        
        searchBar.resignFirstResponder()
        self.view.endEditing(true)
        
        guard let searchText = searchedText else {return}
        pageNo = 1
        apiSearchByKeyAndroidV2(txtSearch: searchText)
    }
    
    
    @objc override func validate(timer : Timer?) {
        
        print("Validate is called")
        
        if let searchedText = timer?.userInfo as? String {
            if searchedText != ""{
                pageNo = 1
                apiSearchByKeyAndroidV2(txtSearch: searchedText)
            }
        }
    }
    
}
