//
//  SummerCampCoachesViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class SummerCampCoachesViewController: BaseViewController {

    @IBOutlet weak var lblNoDataAvailable: LabelTitle!

    @IBOutlet weak var collectionView: UICollectionView!
    var dataSource:CollectionViewDataSource?
    
    var campId:String?
    var pageNo:Int = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()

        lblNoDataAvailable.isHidden = true
        configureCollectionView(arr: [])
        apiList()
    }
    
    func configureCollectionView(arr: [Any]){
        
        footerRefresh()
        let interItemSpacing:CGFloat = 16
        let width = ((UIScreen.main.bounds.width - ((interItemSpacing * 2)))/2) - (interItemSpacing/2)

        collectionView.registerNibCollectionCell(nibName: CoachesCollectionViewCell.className)
        
        dataSource = CollectionViewDataSource.init(items: arr , collectionView: collectionView, cellIdentifier: CoachesCollectionViewCell.className, headerIdentifier: nil, cellHeight: 152, cellWidth: width, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            
            let cell = cell as? CoachesCollectionViewCell
            cell?.configureCell(data: item)
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            let vc = StoryboardScene.MarketPlace.coachesPopupViewController.instantiate()
            vc.coachData = self?.dataSource?.items?[indexPath.row] as? CampCoachData
            self?.present(vc, animated: false)
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
        })
        
        self.collectionView?.dataSource = dataSource
        self.collectionView?.delegate   = dataSource
        self.collectionView.reloadData()
        
    }

    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.collectionView.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            guard let self = self else {return}
            
            self.pageNo += 1
            self.apiList()
            
        }
        
    }
}

//MARK: - API
extension SummerCampCoachesViewController{
    
    func checkForPlaceholder(){
        
        lblNoDataAvailable.isHidden = ^self.dataSource?.items?.count != 0

    }
    
    func apiList(){
                
        APIManager.shared.request(with: DiscoverPlayerEndPoint.campCoaches(campId: campId, pageNo: pageNo), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let self = self else { return }
                
                guard let data = responseValue  as? CoachesList,let list = data.coaches else {
                    return
                }
                
                if (self.pageNo == 1){
                    
                    self.dataSource?.items = list
                    self.collectionView.reloadData()
                    
                }else{
                    
                    list.forEach { item in
                        
                        self.dataSource?.items?.append(item)
                        self.collectionView.insertItems(at: [IndexPath.init(item: ^self.dataSource?.items?.count - 1, section: 0)])
                    }
                    
//                    self.collectionView.reloadData()
                    
                }
                
                self.collectionView.endFooterRefreshing()
                
                self.checkForPlaceholder()

            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
        
    }
    
}

//observe offset change according to collection view
extension SummerCampCoachesViewController:SJSegmentedViewControllerViewSource {
    
    func viewForSegmentControllerToObserveContentOffsetChange() -> UIView {
        return self.collectionView
    }
    
}
