//
//  ProfileVideosVC.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 10/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import PullToRefreshKit

protocol ProfileVideosVCDelegate {
    
    func updateProfile_()
}

class ProfileVideosVC: UIViewController {
    @IBOutlet weak var imageViewPlaceholder: UIImageView!
    
    @IBOutlet var collectionView: UICollectionView!
    var collectionViewDataSource : CollectionViewDataSourceProfileVideoTab?
    var dataClass: DataClass?
    var profileModel : Profilemodel?
    var userId : String? = ""
    var selectedIndexPath : Int?
    var delegate : ProfileVideosVCDelegate?
    var pageNo : Double  = 1.0
    var isLoaderNeeded:Bool = true

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.imageViewPlaceholder?.isHidden = true
        apiGetVideos()
        self.configureCollectionView()
        self.footerRefresh()
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: NSNotification.Name(rawValue: "videoDeletedFromFeed"), object: nil)

    }
    
    @objc func notificationReceived(_ notification: Notification) {
        self.pageNo = 1.0
        apiGetVideos()

    }

    override func viewWillAppear(_ animated: Bool) {
        
        apiGetVideos()
    }
    
    func viewWillAppear() {
        super.viewWillAppear(true)

//        apiGetVideos()
    }

    // collectionView Handling
    func setCollectionViewBgView () {
        
        if (self.collectionViewDataSource?.items?.count == 0) {
            
            /*
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = "LabelTitle.noFeeds".localized
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray

            emptyLabel.textAlignment = .center
            self.collectionView?.backgroundView = emptyLabel
            */
            self.imageViewPlaceholder?.isHidden = false
            
            self.collectionViewDataSource?.items = []
            self.collectionView?.reloadData()
            

        }else {
            self.imageViewPlaceholder?.isHidden = true
            self.collectionView?.backgroundView = nil
        }
    }

    func footerRefresh() {
        
        
        let footerRefreshView = DefaultRefreshFooter.footer()
        footerRefreshView.setText("", mode: .scrollAndTapToRefresh)
        footerRefreshView.setText("", mode: .pullToRefresh)
        footerRefreshView.setText("", mode: .tapToRefresh)
        
        footerRefreshView.refreshMode = .scroll
        footerRefreshView.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footerRefreshView.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        collectionView.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            guard let self = self else { return }
            
            self.pageNo += 1.0
            self.apiGetVideos()
            //self?.apiRatedByList(ratingId: self?.arrRatingByPeople.last?.ratingId)
            /*DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + .milliseconds(800), execute: { [weak self] in
             self?.ratingByPeopleTblView.switchRefreshFooter(to: .normal)
             })*/
        }
      
        
//        _ = collectionView?.setUpRightRefresh { [weak self] in
//
//            //MARK:- Change title pullToRefresh
//
//            self?.pageNo += 1.0
//            self?.apiGetVideos()
//
//            print("yesss")
//            ez.dispatchDelay(0.8, closure: {
//                self?.collectionView?.endFooterRefreshing()
//            })
//
//            }.SetUp { (footer) in
////                footer.setText("", mode: RefreshKitLeftRightText.releaseToAction)
//                footer.setText("", mode: RefreshKitLeftRightText.scrollToAction)
//        }
        
    }

    func apiGetVideos() {
        if userId != "" {
            APIManager.shared.request(with: LoginEndpoint.getVideos(pageNo: self.pageNo, playerId: userId, featuredSkill: nil, featuredGoal: nil, successStory: nil), completion: { [weak self] (response) in
                switch response {
                case .success(let responseValue):
                    
                    self?.isLoaderNeeded = false
                    
                    guard let responses = responseValue  as? ProfileVideosModel else {
                        if ^self?.pageNo > 1 {
                            self?.pageNo -= 1
                        }
                        return
                    }
                    
                    
                    if (^self?.pageNo == 1){
                        self?.dataClass = responses.data
                        self?.collectionViewDataSource?.items = self?.dataClass?.feed
                    }
                    
                    if (^self?.pageNo > 1){
                        
                        self?.dataClass?.feed! += responses.data?.feed ?? []
                        self?.collectionViewDataSource?.items = self?.dataClass?.feed ?? []

                    }
                    
                    if ^self?.dataClass?.feed?.count == 0 {
                        self?.collectionView?.switchRefreshFooter(to: .removed)
                    } else {
                        self?.collectionView?.switchRefreshFooter(to: .normal)
                    }
                    
                    self?.collectionView?.reloadData()
                    self?.setCollectionViewBgView()

                case.failure(let str, let msg):
                    if ^self?.pageNo > 1 {
                        self?.pageNo -= 1
                    }
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
            }, loader: false)
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }

    func configureCollectionView() {
        
        let items:[Any] = self.dataClass?.feed ?? []
        
        let width = collectionView.bounds.width/3
        let height = width

        collectionViewDataSource = CollectionViewDataSourceProfileVideoTab(items: collectionViewDataSource?.items, collectionView: collectionView, cellIdentifier: CellIdentifiers.ProfileVideosCell.rawValue, headerIdentifier: "", cellHeight: height, cellWidth: width, configureCellBlock: { (cell, item, indexPath) in
                        
            guard let cell = cell as? ProfileVideosCell else { return }
            //            cell.configureCell(str: tempArr[indexPath?.row ?? 0])
//            cell.configureCell(imgVwProfilePic : self.dataClass?.feed?[indexPath?.row ?? 0].activityImage?.thumbnail ?? "" , lblLikes : self.dataClass?.feed?[indexPath?.row ?? 0].likesNo ?? 0, lblComments: self.dataClass?.feed?[indexPath?.row ?? 0].commentsNo ?? 0)
            

            print(indexPath?.row ?? 0)
            cell.configureCell(imgVwProfilePic : self.dataClass?.feed?[indexPath?.row ?? 0].activityImage?[0].thumbnail ?? "" , lblLikes : self.dataClass?.feed?[indexPath?.row ?? 0].likes ?? 0, lblComments: self.dataClass?.feed?[indexPath?.row ?? 0].comments ?? 0, indexPath: indexPath!)
            cell.lblViewsCount.text = ^self.dataClass?.feed?[indexPath?.row ?? 0].viewsNo?.roundedWithAbbreviations
            cell.delegate = self

        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
//            APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: self?.dataClass?.feed?[indexPath.row]._id) , completion:  { (response) in
//
//                switch response {
//
//                case .success(let responseValue):
//                    guard let responses = responseValue  as? PostDetailModel else {return}
//                    guard let data = responses.data else {return}
//
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: { [weak self] in
//
//                        let vc = StoryboardScene.Home.feedViewController.instantiate()
//                        vc.feed = data
//                        vc.shouldBackBtnHide = false
//                        ez.topMostVC?.pushVC(vc)
//
//                    })
//
//                case.failure(let str, let msg):
//                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//                }
//
//
//            }, loader: true)

            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.arrDataSource = self?.dataClass?.feed ?? []
            vc.selectedIndex = indexPath.row
            vc.delegate = self
            vc.pageNo = 1
            vc.isComingFromVC = IsComingFrom.profileVideosVC
            ez.topMostVC?.pushVC(vc)


//            let vc = StoryboardScene.SideMenu.feedDetailsVC.instantiate()
//            vc.postId = self?.dataClass?.feed?[indexPath.row]._id
//            ez.topMostVC?.pushVC(vc)

            
            }, willDisplayCell: { (indexPath) in
        }, scrollViewDelegate: nil)
        
        collectionView?.delegate   = collectionViewDataSource
        collectionView?.dataSource = collectionViewDataSource
    }

}

extension ProfileVideosVC: ProfileVideosCellDelegate {
    
    func btnMorePressed(tag: Int){
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }
        
        self.selectedIndexPath = tag

        UtilityFunctions.showActionSheetWithStringButtons(buttons: UserSingleton.shared.loggedInUser?.data?._id == dataClass?.feed?[self.selectedIndexPath ?? 0].createdById ? ["DeletePost"] : ["Report"]) {[weak self] (str) in
            
            if str == "DeletePost" {
                
                self?.showReportOrDeleteAlert(str: L102Language.isRTL ? "متاكد تبغى تحذف المشاركه؟" : "Are you sure you want to delete this post?".localized , type: "0")
                
            } else {
                
                self?.showReportOrDeleteAlert(str: L102Language.isRTL ? "هل أنت متأكد من الابلاغ عن هذه المشاركة؟" : "Are you sure you want to report this post?".localized , type: "1")
            }
        }
    }
    
    func showReportOrDeleteAlert(str: String , type: String) {
        UtilityFunctions.showWithCancelAction(alert: Alert.confirm.getLocalised(), message: str , buttonText: "buttonTitle.done".localized) { (value) in
            
            if value {
                
                guard let indexPath = self.selectedIndexPath else {return}
                
                if let model = self.dataClass?.feed?[self.selectedIndexPath ?? 0] {
                    
                    guard let postId = model._id else {return}
                    self.apiLikeANDDeleteFeeds(router: HomeEndPoint.deletePost(postId: postId, type: type ))
                    
                }
                
                self.dataClass?.feed?.remove(at: indexPath)
                self.collectionViewDataSource?.items?.remove(at: indexPath)
                self.collectionView?.reloadData()
                self.setCollectionViewBgView()

            }
        }
    }
    
    func apiLikeANDDeleteFeeds (router : Router) {
        
        APIManager.shared.request(with: router , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responses):
//                NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: ["isPostCreated" : true])
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    if router.route == APIConstants.deletePost {
                        
                        self?.delegate?.updateProfile_()
                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                    }
                    
                }
                break
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: false)
    }

}

extension ProfileVideosVC: ItemsViewControllerDelegate {

    func updateVideosSection(){
        self.pageNo = 1.0
        apiGetVideos()
    }
}
