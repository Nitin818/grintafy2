//
//  AllClubPostVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 20/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import SDWebImage
import SideMenu

class AllClubPostVc: UIViewController {
    
    
    // MARK: - Outlets
    @IBOutlet weak var collectionViewPost: UICollectionView!
    
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var labelNoResult: UILabel!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    // MARK: - Properties
    let clubPostIdentifier = "ClubPostCVC"
    var comeFrom: Comefrom?
    var clubId: String?
    var arrayPostVideos: [Feeds]?
    var campDetailData: CampDetailData?
    var arrayGallery:[GalleryData]?
    var pageNo = 1
    var userId = ""
    var clouserScroll:(()->())?
    var listempty = false
    var profileScreen = false
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        registerCell()
        if comeFrom == .campDetailGallery {
            if !L102Language.isRTL {
                handleRegisterAndGalleryData()
            }
        }
        if comeFrom == .profileSection{
            collectionViewPost.isScrollEnabled = true
            collectionViewPost.alwaysBounceVertical = true
        }
        labelNoResult.text = "global_noResultFound".localized
        lblNoDataTxt?.text = "No Results Found".localized
        // Do any additional setup after loading the view.
    }
    
    @objc func videoDeletedFromFeed(feedId:String) {
        
            
//        arrayPostVideos.remove(where: {$0._id == feedId})
//        arrayPostVideos
//            self.feedDataSource?.items = arrDataSource
//            self.tableViewProfilePost.reloadData()
            
        

    }
}

// MARK: - Custom Methods
extension AllClubPostVc {
    
    func handleRegisterAndGalleryData() {
        getCampGallery()
    }
    
    func registerCell() {
        collectionViewPost.register(UINib(nibName: clubPostIdentifier, bundle: nil), forCellWithReuseIdentifier: clubPostIdentifier)
        collectionViewPost.delegate = self
        if self.comeFrom != .profileSection{
            collectionViewPost.es.addPullToRefresh { [weak self] in
                self?.pageNo = 1
                if self?.comeFrom == .campDetailGallery {
                    self?.getCampGallery(isLoader: false)
                }else {
                    self?.getPosts(isLoader: false)
                }
            }
        }
        
     /*   if self.comeFrom == .profileSection {
            if !listempty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                collectionViewPost.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    //    self?.pagination = true
                    self?.getProfilePosts(isLoader: false)
                }
            }
        }*/
        
                
        collectionViewPost.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            if self?.comeFrom == .campDetailGallery {
                self?.getCampGallery(isLoader: false)
            }else if self?.comeFrom == .profileSection {
                self?.getProfilePosts(isLoader: false)
            }
            else {
                self?.getPosts(isLoader: false)
            }
        }
    }
    
    func reloadPost() {
        viewNoData?.isHidden = (arrayPostVideos?.count ?? 0 > 0)
        collectionViewPost?.reloadData()
    }
}

// MARK: - Action
extension AllClubPostVc {
   
}

// MARK: - Collectionview Delegate and Datasources
extension AllClubPostVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return comeFrom == .campDetailGallery ? arrayGallery?.count ?? 0  : arrayPostVideos?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubPostIdentifier, for: indexPath) as? ClubPostCVC else {return UICollectionViewCell()}
        if comeFrom == .campDetailGallery {
            cell.objectGallery = arrayGallery?[indexPath.row]
        } else {
            cell.object = arrayPostVideos?[indexPath.row]
            cell.likeCallBack = { [weak self] in
                if  let object = self?.arrayPostVideos?[indexPath.row] {
                    let isLiked = object.isLikedPost == true ? "false" : "true"
                    self?.likePost(postId: object._id ?? "", likeAction: isLiked, indexPath: indexPath)
                }
                
            }
            
            cell.commentCallBack = { [weak self] in
                let navigationController = UINavigationController.init()
                navigationController.isNavigationBarHidden = true
                let vc = StoryboardScene.Home2.commentsViewController.instantiate()
                vc.postId = self?.arrayPostVideos?[indexPath.row]._id
                vc.delegate = self
                vc.indexPath = indexPath
                navigationController.modalPresentationStyle = .overFullScreen
                navigationController.viewControllers = [vc]
                ez.topMostVC?.presentVC(navigationController)
            }
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        return CGSize(width: cellWidth/2, height: 250)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 100, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if comeFrom == .campDetailGallery {
            let object = arrayGallery?[indexPath.row]
            var arrImages = [INSPhotoViewable]()
            let cell = collectionView.cellForItem(at: indexPath) as? ClubPostCVC
            
            if let obj = object {
                for index in 0..<(obj.media?.count ?? 0) {

                    if let img = obj.media?[index].image {

                        let imgUrl = URL(string : img)
                        let thmbUrl = URL(string: ^obj.media?[index].image)

                        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
                        _ = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
                        img.thumbnailImage = cell?.imageViewPost.image
                        arrImages.append(img)
                    }
                }

                
                let galleryPreview = INSPhotosViewController(photos: arrImages, initialPhoto: arrImages[0], referenceView: view)
                
                if let controller = ez.topMostVC  {
                    controller.present(galleryPreview, animated: true, completion: nil)
                }
            }
            
        } else {
            if let dataSource = self.arrayPostVideos {
                let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                vc.isComingFromVC = IsComingFrom.clubVideoFeed
                vc.arrDataSource = dataSource
                vc.selectedIndex = indexPath.row
                vc.comeFrom = .clubProfilePost
                vc.pageNo = self.pageNo
                vc.userId = self.comeFrom == .profileSection ? self.userId : self.clubId
                vc.profileScreen = self.profileScreen
                ez.topMostVC?.pushVC(vc)
                ez.runThisAfterDelay(seconds: 1) {
                    vc.itemsPageVC?.controllers.forEach({ vc in
                        (vc as? FeedViewController)?.delegate = self
                    })
                    
                }
            }
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if  scrollView == collectionViewPost {
            print("scrollview content y",scrollView.contentOffset.y)
         //   print("topButtonView content y",self.topButtonView.frame.origin.y)
         //   print("bannerView content y",self.bannerView.frame.origin.y)
            
 
            if scrollView.contentOffset.y < 0{
                collectionViewPost.isScrollEnabled = false
                clouserScroll?()
            }else{
                collectionViewPost.isScrollEnabled = true
            }
            
        }
        
    }
    
}

// MARK: - Feed Delegate
extension AllClubPostVc:FeedViewControllerDelegate{
    func voteCoinUpdate() {
        
    }
    
   
    func feedViewControllerDeleteFeed(feedId: String) {
        
      //  arrayPostVideos.remove(where: {$0._id == feedId})
        arrayPostVideos?.removeAll(where: {$0._id == feedId})
        collectionViewPost.reloadData()

    }
    
    func feedViewControllerLikeFeed(feedId: String, liked: Bool) {

    }
    
}

// MARK: - Comments Delegate
extension AllClubPostVc : CommentViewControllerDelegate {
    
    func postComment(commentArray: [CommentList], indexPath: IndexPath , commentCount : Int) {
        if let object = arrayPostVideos?[indexPath.row] {
            object.comments = commentCount
            arrayPostVideos?[indexPath.row] = object
            collectionViewPost.reloadData()
        }
        
    }
    
}

// MARK: - Service Implementation
extension AllClubPostVc {
    func getPosts(isLoader:Bool=true) {
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfilePost(pageNo: pageNo, userId: clubId ?? ""), completion: { [weak self] (response) in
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
                    weakSelf.collectionViewPost.reloadData()
                    weakSelf.viewNoData.isHidden = (weakSelf.arrayPostVideos?.count ?? 0 > 0)
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.collectionViewPost.es.stopPullToRefresh()
            weakSelf.collectionViewPost.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func getProfilePosts(isLoader:Bool=true) {
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfilePost(pageNo: pageNo, userId: userId), completion: { [weak self] (response) in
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
                    
                    if let empty = data.data?.videos?.isEmpty{
                        if empty == true{
                            weakSelf.listempty = true
                        }
                    }
                    
                    if weakSelf.arrayPostVideos?.count == 0{
                        weakSelf.viewNoData?.isHidden = false
                    }else{
                        weakSelf.viewNoData?.isHidden = true
                    }
                    
                    weakSelf.collectionViewPost.reloadData()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.collectionViewPost.es.stopPullToRefresh()
            weakSelf.collectionViewPost.es.stopLoadingMore()
            
        }, loader: isLoader)
        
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
                weakSelf.viewNoData.isHidden = (weakSelf.arrayGallery?.count ?? 0 > 0)
                
                weakSelf.collectionViewPost.reloadData()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            weakSelf.collectionViewPost.es.stopPullToRefresh()
            weakSelf.collectionViewPost.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func likePost(postId:String,likeAction:String,indexPath:IndexPath) {
        
        APIManager.shared.request(with: HomeEndPoint.likeFeeds(feedId: postId, isLike: likeAction) , completion: { [weak self] (response) in
            guard let _ = self else{return}
            switch response {
                
            case .success(let responses):
                
                    if let object = self?.arrayPostVideos?[indexPath.row] {
                        if var countLike = object.likes {
                            countLike += (likeAction == "true") ? 1 : -1
                            object.likes = countLike
                        }
                        object.isLikedPost = likeAction.toBool()
                        self?.arrayPostVideos?[indexPath.row] = object
                        self?.collectionViewPost.reloadData()
                        
                    }
                
            
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
}
