//
//  PostDetailViewController.swift
//  Grintafy
//
//  Created by OSX on 28/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

import AVKit
import AVFoundation

class PostDetailViewController: BaseViewController , FeedsCellDelegate , CommentViewControllerDelegate {
    func actionFilterBtnPressed(senderTag: Int?) {
        print("actionFilterBtnPressed")
    }

    func actionViewMore(model: Advertisement) {
        
    }
    
    
    @IBOutlet weak var tableViewPost: UITableView!
    
    var postId : String?
    var arrDataSource = [Feeds]()
    var feedDataSource : FeedsTableDataSource?
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        configureTableView()
        apiPostDetail()

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    
    //MARK: - PostDetail
    
    func apiPostDetail () {
    
        APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: postId) , completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PostDetailModel else {return}
                guard let data = responses.data else {return}
                
                var arr = [Feeds]()
                arr.append(data)
                
                self.arrDataSource = arr
                self.feedDataSource?.items = arr
                ez.runThisAfterDelay(seconds: 0.25, after: {
                    
                    self.tableViewPost.reloadData()
                })
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)

    }
    
    // Api Like
    
    func apiLikeANDDeleteFeeds (router : Router) {
        
        APIManager.shared.request(with: router , completion: { (response) in
            
            switch response {
                
            case .success(_):
                
//                NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: nil)
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
    }

    
    
    //MARK: - Configure Feeds TableView
    func configureTableView() {
        
        feedDataSource = FeedsTableDataSource(items: arrDataSource , tableView: tableViewPost, cellIdentifier: CellIdentifiers.TableViewCellCollectionImages.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            if let cell : TableViewCellCollectionImages = cell as?  TableViewCellCollectionImages , let feedsModel = item as? Feeds , let indexPath1 = indexpath {
                
//                cell.delegate = self
                cell.configureCell(model : feedsModel , indexpath: indexPath1)
            }
            
            if let cell : FeedTableViewCell = cell as? FeedTableViewCell , let indexPath1 = indexpath , let feedsModel = item as? Feeds {
                
                cell.ConfigureFeedCell(model: feedsModel , indexpath: indexPath1)
                cell.delegate = self
                cell.selectedIndexPath = indexPath1
                cell.collectionViewImagesOrVideo.reloadData()
            }
            
            }, aRowSelectedListener: { (indexPath, item) in
                
                
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, didEndDisplayCell: nil, viewforHeaderInSection: nil )
        
        tableViewPost.delegate   = feedDataSource
        tableViewPost.dataSource = feedDataSource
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
    
    func deletePost (indexPath : IndexPath? , type : String) {
        
        guard let indexPath = indexPath else {return}
        
        if let model = self.feedDataSource?.items?[indexPath.row]  as? Feeds {
            
            guard let postId = model._id else {return}
            
            
            self.apiLikeANDDeleteFeeds(router: HomeEndPoint.deletePost(postId: postId, type: type))
        }
        
        self.arrDataSource.remove(at: indexPath.row)
        self.feedDataSource?.items?.remove(at: indexPath.row)
        self.tableViewPost.reloadData()
        
    }
    
    // View Other Profile
    
    
    func actionViewProfile(id : String?) {
        
        guard let userId = id else {return}
        
        self.openOtherUserProfile(userId: userId)
    }
    
//    func actionViewProfile(indexpath : IndexPath?) {
//        
//        guard let indexPath = indexpath?.row else {return}
//        
//        if let model = self.feedDataSource?.items?[indexPath] as? Feeds  {
//            guard let userId = model.createdById else {return}
//            self.openOtherUserProfile(userId: userId)
//        }
//    }
    
    
    func actionVideo(url : URL?) {
        
        guard let urlVideo = url  else { return}
        
        let player = AVPlayer(url: urlVideo)
        
        let playerViewController = AVPlayerViewController()
        
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        
        playerViewController.player = player
        
        player.play()
        
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
            
        }
    }
    
    
    
    // MARK: - Handle Feeds Feature - Like , Comment , Share
    func handleFeedsLikeFeature (indexPath  : IndexPath , model : Feeds) {
        
        let isLiked = model.isLikedPost == true ? "false" : "true"
        
        let model = self.arrDataSource[indexPath.row]
        model.isLikedPost = isLiked.toBool()
        
        if var countLike = model.likes {
            
            if (isLiked == "true") {
                countLike += 1
                
            }else {
                countLike -= 1
            }
            
            model.likes = countLike
        }
        
        apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: model._id, isLike: isLiked))
        tableViewPost.reloadRows(at: [indexPath], with: .none)
    }
    
    // comment Feature
    func handleCommentFeature (indexPath  : IndexPath , model : Feeds) {
        
        let vc = StoryboardScene.Home2.commentsViewController.instantiate()
        vc.postId = model._id
        vc.delegate = self
        vc.indexPath = indexPath
        let navC = UINavigationController(rootViewController: vc)
        navC.isNavigationBarHidden = true
        navC.modalPresentationStyle = .overFullScreen

        presentVC(navC)
    }
    
    // post share feature
    func handleShare(indexPath  : IndexPath , model : Feeds) {
        
        guard let postId = model._id else  {return}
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
        
        if  let model1 = self.feedDataSource?.items?[indexPath.row] as? Feeds {
            model1.commentList = commentArray
            model1.comments = commentCount
        }
        
        self.tableViewPost.reloadRows(at: [indexPath], with: .automatic)
    }
    
    func apiCall() {
        
        ez.runThisAfterDelay(seconds: 0.15) {
            
            self.arrDataSource = []
            self.apiPostDetail()
        }
    }
    
    func openOtherUserProfile(userId: String?) {
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }

}
