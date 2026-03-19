//
//  FDLClubsViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 18/07/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class FDLClubsViewController: BaseViewController {

    @IBOutlet weak var collectionView: UICollectionView!
    var collectionDataSource:CollectionViewDataSource?
    
    var pageNo = 1
    var clubs:[PlayerData] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()

        apiGetClubs()
        configureCollectionView()
    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.collectionView.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            self?.pageNo += 1
            self?.apiGetClubs()
            
        }
        
    }
    
    func configureCollectionView() {
        
        footerRefresh()
        
        collectionView.registerNibCollectionCell(nibName: FDLClubCollectionViewCell.className)
       
        collectionDataSource = CollectionViewDataSource(items: [] , collectionView: collectionView, cellIdentifier: FDLClubCollectionViewCell.className, headerIdentifier: "", cellHeight: 220, cellWidth: 148, configureCellBlock: { (cell, item, indexPath) in
            
            if let data = item as? PlayerData{
                (cell as? FDLClubCollectionViewCell)?.configureClubCard(obj: data,indexPath: indexPath)
            }
            
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
  
            if let model = self.clubs[indexPath.row] as? PlayerData  {
                self.openOtherUserProfile2(userId: model._id)
            }
            
            }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
              
        })
        
        collectionView.delegate   = collectionDataSource
        collectionView.dataSource = collectionDataSource
        collectionView.reloadData()
    }
    
    func apiGetClubs() {
        
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getFdlClubs(pageNo: pageNo), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                self?.collectionView.endFooterRefreshing()
                
                guard let responses = responseValue  as? ChallengeFDLData else {
                    return
                }

                if (^self?.pageNo == 1){
                    
                    self?.clubs = responses.clubs ?? []
                    
                    self?.collectionDataSource?.items = responses.clubs ?? []
                    self?.collectionView.reloadData()
                    
                }else {
                    
                    self?.clubs += (responses.clubs ?? [])
                    
                    responses.clubs?.forEach({ data in
                        
                        self?.collectionDataSource?.items?.append(data)
                        self?.collectionView.insertItems(at: [IndexPath.init(item: ^self?.collectionDataSource?.items?.count - 1, section: 0)])
                        
                    })

                    
                }
                
                
            case.failure(let str, let msg):
                
                self?.collectionView.endFooterRefreshing()
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: pageNo == 1)
        
    }

}
