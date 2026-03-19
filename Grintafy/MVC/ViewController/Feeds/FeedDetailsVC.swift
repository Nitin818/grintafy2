//
//  FeedDetailsVC.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 11/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class FeedDetailsVC: BaseViewController {

    @IBOutlet weak var tableViewFeeds: UITableView!
    var feedDataSource : FeedsTableDataSource?
    var postId : String?
    var arr = Feeds()

    
    override func viewDidLoad() {
        super.viewDidLoad()

        configureTableView()
        apiPostDetail ()
    }
    
    //MARK: - PostDetail
    
    func apiPostDetail () {
    
        APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: postId), completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PostDetailModel else {return}
                guard let data = responses.data else {return}
                
//                var arr = [Feeds]()
                self.arr = data
                var arr2 = [data]

//                self.arrDataSource = arr
                self.feedDataSource?.items = arr2
                self.tableViewFeeds.reloadData()

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)

    }
    
    func configureTableView() {
        
        feedDataSource = FeedsTableDataSource(items: [] , tableView: tableViewFeeds, cellIdentifier: CellIdentifiers.FeedTableViewCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            
            if let cell : FeedTableViewCell = cell as? FeedTableViewCell , let indexPath1 = indexpath, let feedsModel = item as? Feeds  {
                cell.isFeed = true
                cell.ConfigureFeedCell(model: feedsModel  , indexpath: indexPath1)
                cell.delegate = self
                cell.selectedIndexPath = indexPath1
            }

            }, aRowSelectedListener: {[weak self] (indexPath, item) in
                
            }, willDisplayCell: { (indexPath,cell,item) in
        }, didEndDisplayCell:{(indexPath,cell,item)in
        }, viewforHeaderInSection: nil)
        
        tableViewFeeds.delegate   = feedDataSource
        tableViewFeeds.dataSource = feedDataSource
    }
}

extension FeedDetailsVC: FeedsCellDelegate {
    
    func actionPostLikeCommentAndShare(indexpath: IndexPath?, tag: Int?) {
        
        guard let indexPath = indexpath else {return}
        
        if let model = self.feedDataSource?.items?[indexPath.row] as? Feeds  {
            
            switch tag {
                
            case 1?:
                self.handleFeedsLikeFeature(indexPath : indexPath , model : model)
                
            case 2?:
                self.handleCommentFeature(indexPath : indexPath , model : model)
                
            case 3?:
                self.handleShare(indexPath: indexPath, model: model)
                
            case 4?:
                
                let vc = StoryboardScene.SideMenu.followersListViewController.instantiate()
                vc.feedId = model._id
                vc.listCount = ^model.likes
//                self.pushVC(vc)
//                presentVC(vc)
                let navigationController = UINavigationController.init()
                navigationController.isNavigationBarHidden = true
                navigationController.viewControllers = [vc]
                navigationController.modalPresentationStyle = .fullScreen
                ez.topMostVC?.presentVC(navigationController)

            default: break
            }
        }
    }
    
    func actionViewProfile(id: String?) {
        
        guard let userId = id else {return}
        self.openOtherUserProfile(userId: userId)
    }
    
    func actionViewMore(model: Advertisement) {
        
    }
    
    func actionFilterBtnPressed(senderTag: Int?) {
        
    }
    
    
    // MARK: - Handle Feeds Feature - Like , Comment , Share
    func handleFeedsLikeFeature (indexPath  : IndexPath , model : Feeds) {
        
//        let isLiked = model.isLikedPost == true ? "false" : "true"
//
//        if indexPath.row >= self.arrDataSource.count {
//            return
//        }
//
//        let model = self.arrDataSource[indexPath.row]
//        model.isLikedPost = isLiked.toBool()
//
//        if var countLike = model.likes {
//
//            countLike += (isLiked == "true") ? 1 : -1
//            model.likes = countLike
//        }
//        if let cell = tableViewFeeds.cellForRow(at: indexPath) as? FeedTableViewCell {
//            cell.likeCountUpdate(selected: isLiked == "true")
//        }
//        if let cell = tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell {
//            cell.likeCountUpdate(selected: isLiked == "true")
//        }
//
//        apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: model._id, isLike: isLiked))
//        //        tableViewFeeds.reloadRows(at: [indexPath], with: .none)
    }
    
    // comment Feature
    func handleCommentFeature (indexPath  : IndexPath , model : Feeds) {
        
//        let vc = StoryboardScene.Home.commentsViewController.instantiate()
//        vc.postId = model._id
//        vc.delegate = self
//        vc.indexPath = indexPath
//
//        pushVC(vc)
    }
    
    // post share feature
    func handleShare(indexPath  : IndexPath , model : Feeds) {
        
//        guard let postId = model._id else  {return}
//        GIFLoader.shared.showGIFLoaderXib()
//        EventsManager.logEvent(withNameString: "SharingFeed", infoDictionary: nil)
//
//        var type = DeeplinkType.postShared.rawValue
//        var textMsg = /model.textFeed
//        let arr = arrCityListing.filter({$0._id == /self.selectedCityId})
//        let selectedAgeGroupp = selectedAgeGroup.sorted(by: <)
//        let selectedAgeGroupArray = selectedAgeGroupp.map{"u \($0)"}
//        let str = selectedAgeGroupp.first != 0 ? self.convertArrayIntoJsonForFilterShare(array: selectedAgeGroupArray) : nil
//
//        if model.feedType == "TOTM" {
//            type = DeeplinkType.totm.rawValue
//            let cell = self.tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell
//            let image = cell?.getCardImage() ?? UIImage()
//            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed
//            textMsg = /IndividualFilterText(rawValue: /model.selectedFilter)?.tomMessage(city: L102Language.isRTL ?  /arr.first?.ar : /arr.first?.en, age: /str)
//            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)
//            return
//        } else if model.feedType == "TOTW" {
//            type = DeeplinkType.totw.rawValue
//            let cell = self.tableViewFeeds.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell
//            let image = cell?.getCardImage() ?? UIImage()
//            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed
//            textMsg = /IndividualFilterText(rawValue: /model.selectedFilter)?.towMessage(city: L102Language.isRTL ?  /arr.first?.ar : /arr.first?.en, age: /str)
//            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)
//            return
//        }
//
//        self.CreateBranchIOLink(type: type , id : postId, txt: textMsg)
    }

    func openOtherUserProfile(userId: String?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }

}
