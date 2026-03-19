//
//  ProfilePostsViewController.swift
//  Grintafy
//
//  Created by NAVEEN on 21/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import AVKit
import AVFoundation

protocol ProfilePostsViewControllerDelegate {
    
    func updateProfile()
}

class ProfilePostsViewController: BaseViewController , FeedsCellDelegate , CommentViewControllerDelegate {
    
    func actionFilterBtnPressed(senderTag: Int?) {
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.arrDataSource = self.arrDataSource
        vc.selectedIndex = senderTag ?? 0
        vc.pageNo = self.pageNumber
        vc.userId = self.userId
        ez.topMostVC?.pushVC(vc)
        
        print("second jai ho")
    }

    func actionViewMore(model: Advertisement) {
        
    }
    
    
    
    @IBOutlet weak var imageViewPlaceholder: UIImageView!
    //MARK: -  IBOutlet
    @IBOutlet weak var tableViewProfilePost: UITableView!
    
    var feedDataSource : FeedsTableDataSource?
    var arrDataSource  = [Feeds]()
    var pageNumber : Int = 1
    
    var isFooterSetUp = false

    var userId : String?
    
    var delegate : ProfilePostsViewControllerDelegate?
    
    var isFirstTime:Bool = true
    
    deinit {
        debugPrint("Deinit ", self.className)
        NotificationCenter.default.removeObserver(self)
    }
    //MARK : - ViewController LifeCycle Methods
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        self.imageViewPlaceholder?.isHidden = true
        configureTableView()
        self.footerRefresh()
        
//        NotificationCenter.default.removeObserver(self)
        
//        NotificationCenter.default.addObserver(self, selector: #selector(videoDeletedFromFeed), name: NSNotification.Name(rawValue: "videoDeletedFromFeed"), object: nil)
//        NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue: "UPDATE_POST_LIKE"), object: nil, queue: nil) { [weak self] notification in
//
//            guard let self = self else {return}
//
//            if let dict = (notification.userInfo as? [String:Any]),let postId = dict["postId"] as? String,let isLiked = dict["isLiked"] as? String{
//
//                if let index = self.arrDataSource.firstIndex(where: {$0._id == postId}){
//
//                    let model = self.arrDataSource[index]
//                    model.isLikedPost = isLiked == "true" ? true : false
//                    self.updateFeedLikeCount(model: model, index: index)
//
//                }
//
//            }
//
//        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
       

    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
    }

    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
       

    }
    
    @objc func refreshPage(){
        
        if (self.isFirstTime == false){ //if page already loaded then only need to refresh
            self.firstLoad()
        }
        
    }
    
    @objc func videoDeletedFromFeed(feedId:String) {
        
            
            arrDataSource.removeAll(where: {$0._id == feedId})
            self.feedDataSource?.items = arrDataSource
            self.tableViewProfilePost.reloadData()
            
        

    }
    
    func firstLoad(){
        
        self.pageNumber = 1
        self.apiMyFeeds(router: HomeEndPoint.myFeeds(userId: self.userId , pageNo: pageNumber))
        self.isFirstTime = false
        
    }
    
    //MARK: - MyFeeds 
    func apiMyFeeds (router : Router) {
    
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? ProfileFeedsModel else {return}
                
                guard let arr = responses.data else { return }
                
//                if arr.count > 0 {
//                    for item in arr {
//                        self?.arrDataSource.append(item)
//                    }
//                }
                
                
                
                if (arr.count == 0){
                    self?.tableViewProfilePost.setFooterNoMoreData()
                }else{
                    
                    self?.tableViewProfilePost.endFooterRefreshing()
                    
                }
                
                if (self?.pageNumber == 1){
                    
                    self?.arrDataSource = arr
                    self?.feedDataSource?.items = self?.arrDataSource
                    self?.tableViewProfilePost.reloadData()
                    
                }else{
                    
                    arr.forEach { feed in
                        
                        self?.arrDataSource.append(feed)
                        self?.feedDataSource?.items?.append(feed)
                        self?.tableViewProfilePost.insertRows(at: [IndexPath.init(row: ^self?.feedDataSource?.items?.count - 1, section: 0)], with: .fade)
                        
                    }
                    
                }
                

                self?.setTableViewBgView()
                self?.tableViewProfilePost?.endHeaderRefreshing()

                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
                
            }
            }, loader: false)
    }
    
    
    // Api Like
    
    func apiLikeANDDeleteFeeds (router : Router,loaderNeeded:Bool = true) {
        
        APIManager.shared.request(with: router , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responses):

                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    
                    if router.route == APIConstants.deletePost {
                        
                        self?.delegate?.updateProfile()
                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                        
                    }
                    
                }
                
                self?.setTableViewBgView()

                break
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: loaderNeeded)
    }

    
    //MARK:- Configure Feeds TableView
    func configureTableView() {
        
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
            
            ez.runThisAfterDelay(seconds: 1) {
                
                vc.itemsPageVC?.controllers.forEach({ vc in
                    (vc as? FeedViewController)?.delegate = self
                })
                
            }

            print("first jai ho")
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, didEndDisplayCell: nil, viewforHeaderInSection: nil )
        
        tableViewProfilePost.delegate   = feedDataSource
        tableViewProfilePost.dataSource = feedDataSource
    }
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (self.feedDataSource?.items?.count == 0) {
            
            self.imageViewPlaceholder?.isHidden = false
            
            self.feedDataSource?.items = []
            self.tableViewProfilePost.reloadData()
            
        }else {
            self.imageViewPlaceholder?.isHidden = true
            self.tableViewProfilePost.backgroundView = nil
        }
    }
    
    
    //MARK:- Refresh Footer
    func footerRefresh() {
        
        let footer = tableViewProfilePost.setUpFooterRefresh { [weak self] in
            
            //MARK:- Change title pullToRefresh
            self?.pageNumber += 1
//            self?.tableViewProfilePost.isUserInteractionEnabled = false
            
            if let index = self?.pageNumber  {
                
                self?.apiMyFeeds(router: HomeEndPoint.myFeeds(userId: self?.userId , pageNo: index))
            }
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("loading...", mode: .refreshing)
        }
        
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //Header Refresh for Table View for post request
    func tableViewHeaderRefresh(_ table: UIScrollView?) {
        
        let header = tableViewProfilePost?.setUpHeaderRefresh { [weak self] in
            
            
            self?.pageNumber = 1
            self?.apiMyFeeds(router: HomeEndPoint.myFeeds(userId: ^self?.userId , pageNo: ^self?.pageNumber))

        }
        
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }
    
    // MARK: - Feeds Cell Delegate &  View Other Profile
    
    func actionPostLikeCommentAndShare(indexpath : IndexPath? , tag : Int?) {
        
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
//                ez.topMostVC?.pushVC(vc)
//                ez.topMostVC?.presentVC(vc)
                let navigationController = UINavigationController.init()
                navigationController.isNavigationBarHidden = true
                navigationController.viewControllers = [vc]
                navigationController.modalPresentationStyle = .fullScreen
                ez.topMostVC?.presentVC(navigationController)

            default: break
            }
        }
    }
    
    
    func deletePost(indexPath: IndexPath? ,  type: String) {
        
        guard let indexPath = indexPath else {return}
        
        if let model = self.feedDataSource?.items?[indexPath.row]  as? Feeds {
            
            guard let postId = model._id else {return}
            self.apiLikeANDDeleteFeeds(router: HomeEndPoint.deletePost(postId: postId, type: type))
        }
        
        self.arrDataSource.remove(at: indexPath.row)
        self.feedDataSource?.items?.remove(at: indexPath.row)
        self.tableViewProfilePost.reloadData()
        self.setTableViewBgView()
    }
    
    // View Other Profile
    func actionViewProfile(id : String?) {
        
        guard let userId = id else {return}
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        ez.topMostVC?.pushVC(vc)
    }

    
    func actionVideo(url : URL?) {

    }

    
    // MARK: - Handle Feeds Feature - Like , Comment , Share
    func handleFeedsLikeFeature (indexPath  : IndexPath , model : Feeds) {
        let isLiked = model.isLikedPost == true ? "false" : "true"
        let model = self.arrDataSource[indexPath.row]
        model.isLikedPost = isLiked.toBool()
        
        if var countLike = model.likes {

            if (^model.isLikedPost) {

                countLike += 1

            }else {

                countLike -= 1

            }

            model.likes = countLike
        }
        
        apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: model._id, isLike: isLiked),loaderNeeded: false)
        
        updateFeedLikeCount(model: model, index: indexPath.row)
    }
    
    func updateFeedLikeCount(model:Feeds,index:Int){

        (self.tableViewProfilePost.cellForRow(at: IndexPath.init(row: index, section: 0)) as? FeedTableViewCell)?.updateLike(model: model)
    }
    
    // comment Feature
    func handleCommentFeature (indexPath  : IndexPath , model : Feeds) {
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        let vc = StoryboardScene.Home2.commentsViewController.instantiate()
        vc.postId = model._id
        vc.delegate = self
        vc.indexPath = indexPath
        
        navigationController.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        ez.topMostVC?.presentVC(navigationController)

    }
    
    // post share feature
    func handleShare(indexPath  : IndexPath , model : Feeds) {
    
        guard let postId = model._id else  {return}
        EventsManager.logEvent(withNameString: "SharingFeed", infoDictionary: nil)
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.postShared.rawValue , id : postId, txt: ^model.textFeed)
    }
    
    //MARK: - CommentViewControllerDelegate
    
    func postComment(commentArray : [CommentList] , indexPath : IndexPath , commentCount : Int) {
        if indexPath.row >= self.arrDataSource.count {
            return
        }
        let model = self.arrDataSource[indexPath.row]
        model.commentList = commentArray
        model.comments = commentCount
        
        if let model1 = self.feedDataSource?.items?[indexPath.row] as? Feeds {
            
            model1.commentList = commentArray
            model1.comments = commentCount
        }
        
        self.tableViewProfilePost.reloadRows(at: [indexPath], with: .automatic)
    }
    
    func openOtherUserProfile(userId: String?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }

}
extension ProfilePostsViewController:FeedViewControllerDelegate{
    func voteCoinUpdate() {
        
    }
    
   
    func feedViewControllerDeleteFeed(feedId: String) {
        
        videoDeletedFromFeed(feedId: feedId)
        
    }
    
    func feedViewControllerLikeFeed(feedId: String, liked: Bool) {
        if let index = self.arrDataSource.firstIndex(where: {$0._id == feedId}){
            
            let model = self.arrDataSource[index]
            model.isLikedPost = liked
            (self.tableViewProfilePost.cellForRow(at: IndexPath.init(row: index, section: 0)) as? FeedTableViewCell)?.btnPostLike.isSelected = liked
            
            
            
            self.updateFeedLikeCount(model: model, index: index)
            
        }
    }
    
}
