//
//  MyLikedGamesViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 06/06/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class MyLikedGamesViewController: ProfilePostsViewController {

    var isReloadApi = false
    var isFetching = false
    var isNoMoreData = false
    override func viewDidLoad() {
        super.viewDidLoad()

        NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue: "UPDATE_POST_LIKE"), object: nil, queue: nil) { notification in
            
            if let dict = (notification.userInfo as? [String:Any]),let postId = dict["postId"] as? String,let isLiked = dict["isLiked"] as? String{
                
                if let index = self.arrDataSource.firstIndex(where: {$0._id == postId}){
                    
                    self.arrDataSource[index].isLikedPost = isLiked == "false" ? false : true
                    self.tableViewProfilePost.reloadRows(at: [IndexPath.init(row: index, section: 0)], with: .none)
                    
                }
               
//                if (isLiked == "false"){
//
//                    if let index = self.arrDataSource.firstIndex(where: {$0._id == postId}){
//
//
//
//                        self.arrDataSource.remove(at: index)
//                        self.feedDataSource?.items = self.arrDataSource
//                        self.tableViewProfilePost.reloadData()
//                        self.setTableViewBgView()
//
//                    }
//
//                }else{
//
//                    if (self.arrDataSource.isEmpty){
//
//                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RELOAD_MY_ACTIVITIES_STATUS"), object: nil)
//
//                    }
//
//                }
                
            }
            
        }
        tableViewHeaderRefresh(self.tableViewProfilePost)
        apiMyLikedVideos()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
//        if (isReloadApi && isFirstTime == false){
//            self.pageNumber = 1
//            self.apiMyLikedVideos()
//            self.isReloadApi = false
//        }
        
    }
    
    func reloadPage() {
        
        if (isFirstTime == false){
            self.pageNumber = 1
            self.apiMyLikedVideos()
            self.isReloadApi = false
        }
        
    }
    
    override func setTableViewBgView() {
        
        
        if (self.feedDataSource?.items?.count == 0) {
            
            self.imageViewPlaceholder?.isHidden = false
            
            self.feedDataSource?.items = []
            self.tableViewProfilePost.reloadData()
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RELOAD_MY_ACTIVITIES_STATUS"), object: nil)

        }else {
            self.imageViewPlaceholder?.isHidden = true
            self.tableViewProfilePost.backgroundView = nil
        }
        
    }
    
    override func handleFeedsLikeFeature(indexPath: IndexPath, model: Feeds) {
        
        let isLiked = model.isLikedPost == true ? "false" : "true"
        let model = self.arrDataSource[indexPath.row]
        model.isLikedPost = isLiked.toBool()
        
        apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: model._id, isLike: isLiked))
      
        self.arrDataSource.remove(at: indexPath.row)
        self.feedDataSource?.items = self.arrDataSource
        self.tableViewProfilePost.reloadData()
        
    }

    func apiMyLikedVideos() {
    
        if (pageNumber == 1){
            isNoMoreData = false
        }
        
        if (isNoMoreData){
            self.tableViewProfilePost.endFooterRefreshing()
            return
        }
        
        self.isFetching = true
        
        APIManager.shared.request(with: HomeEndPoint.likedVideos(pageNo: nil, postId: pageNumber == 1 ? nil : arrDataSource.last?._id) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? ProfileFeedsModel else {return}
                
                guard let arr = responses.feeds else { return }
                
                self?.isFetching = false
                self?.isFirstTime = false

                
                if (arr.count == 0){
                    
                    self?.tableViewProfilePost.setFooterNoMoreData()
                    
                    self?.isNoMoreData = true
                    
                    
                }else{
                    
                    self?.tableViewProfilePost.endFooterRefreshing()
                    
                }
                
                if (self?.pageNumber == 1){
                    
                    self?.arrDataSource = []
                    
                    if arr.count > 0 {
                        for item in arr {
                            self?.arrDataSource.append(item)
                        }
                    }
                    
                    self?.feedDataSource?.items = self?.arrDataSource
                    self?.tableViewProfilePost.reloadData()
                    
                }else{
                    
                    if arr.count > 0 {
                        for item in arr {
                            self?.arrDataSource.append(item)
                        }
                    }
                    
                    arr.forEach { feed in
                        
                        self?.feedDataSource?.items?.append(feed)
                        self?.tableViewProfilePost.insertRows(at: [IndexPath.init(row: ^self?.feedDataSource?.items?.count - 1, section: 0)], with: .fade)
                        
                    }
                    
                }
                

                self?.setTableViewBgView()
                self?.tableViewProfilePost?.endHeaderRefreshing()

                
            case.failure(let str, let msg):
                
                self?.isFetching = false
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
                
            }
            }, loader: false)
    }
    
    override func tableViewHeaderRefresh(_ table: UIScrollView?) {
        
        let header = tableViewProfilePost?.setUpHeaderRefresh { [weak self] in
            
            
            self?.pageNumber = 1
            self?.apiMyLikedVideos()

        }
        
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }
    
    override func footerRefresh() {
        
        let footer = tableViewProfilePost.setUpFooterRefresh { [weak self] in
            
            if (^self?.isFetching == false){
                self?.pageNumber += 1
                self?.apiMyLikedVideos()
            }else{
                self?.tableViewProfilePost.endFooterRefreshing()
            }
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("loading...", mode: .refreshing)
        }
        
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    override func configureTableView() {
        
        feedDataSource = FeedsTableDataSource(items: arrDataSource , tableView: tableViewProfilePost, cellIdentifier: CellIdentifiers.TableViewCellCollectionImages.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            if let cell : TableViewCellCollectionImages = cell as?  TableViewCellCollectionImages , let feedsModel = item as? Feeds , let indexPath1 = indexpath {
                
                cell.configureCell(model : feedsModel , indexpath: indexPath1)
            }
            
            if let cell : FeedTableViewCell = cell as? FeedTableViewCell , let indexPath1 = indexpath , let feedsModel = item as? Feeds {
                
                cell.delegate = self
                cell.selectedIndexPath = indexPath1
                cell.ConfigureLikedVideoCell(model: feedsModel , indexpath: indexPath1, isBlackTheme: AppMode.isDarkMode)
                cell.collectionViewImagesOrVideo.reloadData()
                
            }
            
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.arrDataSource = self.arrDataSource
            vc.selectedIndex = indexPath.row
            vc.pageNo = self.pageNumber
            vc.userId = UserSingleton.shared.loggedInUser?.data?._id
            ez.topMostVC?.pushVC(vc)


        }, willDisplayCell: { (indexPath,cell,item) in
            
            if indexPath.row >= self.tableViewProfilePost.numberOfRows(inSection: 0) - 1 && !self.isFetching {
                
                self.pageNumber += 1
                
                self.apiMyLikedVideos()
                
            }
            
        }, didEndDisplayCell: nil, viewforHeaderInSection: nil )
        
        tableViewProfilePost.delegate   = feedDataSource
        tableViewProfilePost.dataSource = feedDataSource
        
    }
}
