//
//  CampGalleryViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class CampGalleryViewController: ProfilePostsViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    //MARK:- Configure Feeds TableView
   override func configureTableView() {
        
        feedDataSource = FeedsTableDataSource(items: arrDataSource , tableView: tableViewProfilePost, cellIdentifier: CellIdentifiers.TableViewCellCollectionImages.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            guard let self = self else {return}
            
            if let cell : TableViewCellCollectionImages = cell as?  TableViewCellCollectionImages , let feedsModel = item as? Feeds , let indexPath1 = indexpath {
                
                cell.configureCell(model : feedsModel , indexpath: indexPath1)
            }
            
            if let cell : FeedTableViewCell = cell as? FeedTableViewCell , let indexPath1 = indexpath , let feedsModel = item as? Feeds {
                
                cell.delegate = self
                cell.selectedIndexPath = indexPath1
                cell.ConfigureFeedCell(model: feedsModel , indexpath: indexPath1, isBlackTheme: true)
                cell.collectionViewImagesOrVideo.reloadData()
                
            }
            
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            guard let self = self else {return}
            
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.arrDataSource = self.arrDataSource
            vc.selectedIndex = indexPath.row
            vc.pageNo = self.pageNumber
            vc.userId = self.userId
            ez.topMostVC?.pushVC(vc)

            print("first jai ho")
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, didEndDisplayCell: nil, viewforHeaderInSection: nil )
        
        tableViewProfilePost.delegate   = feedDataSource
        tableViewProfilePost.dataSource = feedDataSource
    }
}
