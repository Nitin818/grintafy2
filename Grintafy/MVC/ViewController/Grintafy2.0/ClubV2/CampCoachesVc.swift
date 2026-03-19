//
//  CampCoachesVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class CampCoachesVc: UIViewController {
    // MARK: - Outlets
    @IBOutlet weak var tableViewCoaches: UITableView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var labelNoResult: UILabel!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    // MARK: - Properties
    var cellIdentifier = "CampCoachesTVC"
    var arrayCoaches:[CampCoachData]?
    var campDetailData: CampDetailData?
    var pageNo = 1
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerXib()
        if !L102Language.isRTL {
            getCoachesApi()
        }
    }
    

}

// MARK: - Custom Methods
extension CampCoachesVc {
    func registerXib() {
        tableViewCoaches.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        tableViewCoaches.estimatedRowHeight = 100
        tableViewCoaches.rowHeight = UITableView.automaticDimension
        tableViewCoaches.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getCoachesApi(isLoader: false)
            
        }
        
        tableViewCoaches.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            self?.getCoachesApi(isLoader: false)
        }
        
        labelNoResult.text = "global_noResultFound".localized
        lblNoDataTxt?.text = "No Results Found".localized
    }
}

// MARK: - Action
extension CampCoachesVc {
    
    
}


// MARK: - Tableview Delegates and Datasource
extension CampCoachesVc: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayCoaches?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? CampCoachesTVC else {return UITableViewCell()}
        cell.object = arrayCoaches?[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = StoryboardScene.ClubV2.coachDescriptionVc.instantiate()
        vc.object = arrayCoaches?[indexPath.row]
        ez.topMostVC?.pushVC(vc)
    }
    
}

// MARK: - Service Implementation
extension CampCoachesVc {
    func getCoachesApi(isLoader:Bool=true){
                
        APIManager.shared.request(with: DiscoverPlayerEndPoint.campCoaches(campId: campDetailData?._id ?? "", pageNo: pageNo), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            switch response {
                
            case .success(let responseValue):
                                
                guard let data = responseValue  as? CoachesList,let list = data.coaches else {
                    return
                }
                
                if weakSelf.pageNo == 1 {
                    weakSelf.arrayCoaches = list
                } else {
                    list.forEach({ detail in
                        weakSelf.arrayCoaches?.append(detail)
                    })
                }
                weakSelf.viewNoData.isHidden = (weakSelf.arrayCoaches?.count ?? 0 > 0)
                weakSelf.tableViewCoaches.reloadData()
                

            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            weakSelf.tableViewCoaches.es.stopPullToRefresh()
            weakSelf.tableViewCoaches.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
}
