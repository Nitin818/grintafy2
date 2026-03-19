//
//  ProfileNewPostViewController.swift
//  Grintafy
//
//  Created by admin on 14/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ProfileNewPostViewController: UIViewController {

    @IBOutlet weak var postCV: UICollectionView!
    
    // MARK: - Properties
    let clubPostIdentifier = "ClubPostCVC"
    var comeFrom: Comefrom?
    var clubObject: ClubModel?
    var arrayPostVideos: [Feeds]?
    var campDetailData: CampDetailData?
    var arrayGallery:[GalleryData]?
    var pageNo = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCell()
    }

}

// MARK: - Custom Methods
extension ProfileNewPostViewController {
    
    func registerCell() {
        postCV.register(UINib(nibName: clubPostIdentifier, bundle: nil), forCellWithReuseIdentifier: clubPostIdentifier)
//        collectionViewPost.es.addPullToRefresh { [weak self] in
//            self?.pageNo = 1
//            if self?.comeFrom == .campDetailGallery {
//                self?.getCampGallery(isLoader: false)
//            } else {
//                self?.getPosts(isLoader: false)
//            }
//        }
        
        postCV.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            if self?.comeFrom == .campDetailGallery {
                self?.getCampGallery(isLoader: false)
            } else {
                self?.getPosts(isLoader: false)
            }
        }
    }
    
    func reloadPost() {
        postCV.reloadData()
    }
}

// MARK: - Collectionview Delegate and Datasources
extension ProfileNewPostViewController:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 10//comeFrom == .campDetailGallery ? arrayGallery?.count ?? 0  : arrayPostVideos?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubPostIdentifier, for: indexPath) as? ClubPostCVC else {return UICollectionViewCell()}
        cell.backgroundColor = .red
//        if comeFrom == .campDetailGallery {
//            cell.objectGallery = arrayGallery?[indexPath.row]
//        } else {
//            cell.object = arrayPostVideos?[indexPath.row]
//            cell.likeCallBack = { [weak self] in
//                if  let object = self?.arrayPostVideos?[indexPath.row] {
//                    let isLiked = object.isLikedPost == true ? "false" : "true"
//                    self?.likePost(postId: object._id ?? "", likeAction: isLiked, indexPath: indexPath)
//                }
//                
//            }
//            
//            cell.commentCallBack = { [weak self] in
//                let navigationController = UINavigationController.init()
//                navigationController.isNavigationBarHidden = true
//                let vc = StoryboardScene.Home2.commentsViewController.instantiate()
//                vc.postId = self?.arrayPostVideos?[indexPath.row]._id
//                vc.delegate = self
//                vc.indexPath = indexPath
//                navigationController.modalPresentationStyle = .overFullScreen
//                navigationController.viewControllers = [vc]
//                ez.topMostVC?.presentVC(navigationController)
//            }
//        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        return CGSize(width: cellWidth/2, height: 250)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 10, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if comeFrom == .campDetailGallery {
            
        } else {
            if let dataSource = self.arrayPostVideos {
                let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                vc.arrDataSource = [dataSource[indexPath.row]]
                vc.selectedIndex = 0
                vc.comeFrom = .clubProfilePost
                vc.profileScreen = true
                ez.topMostVC?.pushVC(vc)
                ez.runThisAfterDelay(seconds: 1) {
                    vc.itemsPageVC?.controllers.forEach({ vc in
                        (vc as? FeedViewController)?.delegate = self
                    })
                    
                }
            }
        }
    }
}

// MARK: - Feed De;legate
extension ProfileNewPostViewController:FeedViewControllerDelegate{
    func voteCoinUpdate() {
        
    }
    
   
    func feedViewControllerDeleteFeed(feedId: String) {

    }
    
    func feedViewControllerLikeFeed(feedId: String, liked: Bool) {

    }
    
}

// MARK: - Comments Delegate
extension ProfileNewPostViewController : CommentViewControllerDelegate {
    
    func postComment(commentArray: [CommentList], indexPath: IndexPath , commentCount : Int) {
        if let object = arrayPostVideos?[indexPath.row] {
            object.comments = commentCount
            arrayPostVideos?[indexPath.row] = object
            postCV.reloadData()
        }
        
    }
    
}

// MARK: - Service Implementation
extension ProfileNewPostViewController {
    func getPosts(isLoader:Bool=true) {
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfilePost(pageNo: pageNo, userId: clubObject?._id ?? ""), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayPostVideos = data.data?.videos
                    } else {
                        data.data?.videos?.forEach({ detail in
                            weakSelf.arrayPostVideos?.append(detail)
                        })
                    }
                    weakSelf.postCV.reloadData()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.postCV.es.stopPullToRefresh()
            weakSelf.postCV.es.stopLoadingMore()
            
        }, loader: false)
        
    }
    
    func getCampGallery(isLoader:Bool=true) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.campGallery(campId: campDetailData?._id ?? "", pageNo: pageNo), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
               
                guard let data = responseValue  as? GalleryList,let list = data.gallery else {
                    return
                }
                
                if weakSelf.pageNo == 1 {
                    weakSelf.arrayGallery = list
                } else {
                    list.forEach({ detail in
                        weakSelf.arrayGallery?.append(detail)
                    })
                }
                
                weakSelf.postCV.reloadData()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            weakSelf.postCV.es.stopPullToRefresh()
            weakSelf.postCV.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func likePost(postId:String,likeAction:String,indexPath:IndexPath) {
        
        APIManager.shared.request(with: HomeEndPoint.likeFeeds(feedId: postId, isLike: likeAction) , completion: { [weak self] (response) in
            guard let _ = self else{return}
            switch response {
                
            case .success(let responses):
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    if let object = self?.arrayPostVideos?[indexPath.row] {
                        if var countLike = object.likes {
                            countLike += (likeAction == "true") ? 1 : -1
                            object.likes = countLike
                        }
                        object.isLikedPost = likeAction.toBool()
                        self?.arrayPostVideos?[indexPath.row] = object
                        self?.postCV.reloadData()
                        
                    }
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
}
