//
//  FollowersListViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 20/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class FollowersListViewController: BaseViewController, DelegateIsFollowing {
    
    @IBOutlet weak var lblListTitle: UILabel!
    @IBOutlet weak var followersListTblView: UITableView!
    @IBOutlet weak var vwHeader: UIView!

    
    //MARK: - Properties
    var profileData : (anotherProfile : Bool? , userId : String?)
    var followersListDataSource : TableViewDataSource?
    var arrFollowersList  = [FollowerFollowingData]()
    var listCount = 0
    var isFollowing = Bool()
    var index : IndexPath?
    var feedId : String?
    let disposeBag = DisposeBag()
    
    var isFirstTime:Bool = true
    var pageNo:Int = 1
    
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        btnBack.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_back") : #imageLiteral(resourceName: "ic_back_black"), for: .normal)
            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.otherHeaderViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblListTitle.rx.textColor))
                .disposed(by: self.disposeBag)
        }


    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        
        super.viewDidLoad()
        //setUpTheme()

        initialSetup()
    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.followersListTblView.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            self?.pageNo += 1
            
            if(self?.feedId != nil) {
                
//                self?.apifollowerFollowingList(HomeEndPoint.likedByList(feedId: self?.feedId))
//                self?.lblListTitle.text = "\(/self?.listCount) " +  (L102Language.isRTL ? "اعجاب" : "Likes".localized) // not working for some localised string
                
            } else {
                
                
                if ^self?.isFollowing {
                    
                    self?.apifollowerFollowingList(HomeEndPoint.followerFollowingList(playerId: self?.profileData.anotherProfile == true ? self?.profileData.userId : nil, isFollowing: "0", pageNo: self?.pageNo),loaderNeeded: false)
                    self?.lblListTitle.text = "\(^self?.listCount) " + "LabelTitle.following".localized
                }
                else {
                    
                    self?.apifollowerFollowingList(HomeEndPoint.followerFollowingList(playerId:  self?.profileData.anotherProfile == true ? self?.profileData.userId : nil, isFollowing: "1", pageNo: self?.pageNo),loaderNeeded: false)
                    self?.lblListTitle.text = "\(^self?.listCount) " + "LabelTitle.followers".localized
                    
                }
                
            }
            
        }

    }
    
    func initialSetup() {
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        NotificationCenter.default.addObserver(self, selector: #selector(playerDidFollowUnfollow), name: NSNotification.Name(rawValue:NotificationNames.playerFollowUnfollow.get()), object: nil)
        configureSearchResultsTable(arr: arrFollowersList)
        
        if(feedId != nil) {
            
            apifollowerFollowingList(HomeEndPoint.likedByList(feedId: feedId))
            lblListTitle.text = "\(listCount) " +  (L102Language.isRTL ? "اعجاب" : "Likes".localized) // not working for some localised string
            
        } else {
            
            footerRefresh()
            
            if isFollowing {
                
                apifollowerFollowingList(HomeEndPoint.followerFollowingList(playerId: profileData.anotherProfile == true ? profileData.userId : nil, isFollowing: "0", pageNo: self.pageNo))
                lblListTitle.text = "\(listCount) " + "LabelTitle.following".localized
            }
            else {
                
                apifollowerFollowingList(HomeEndPoint.followerFollowingList(playerId:  profileData.anotherProfile == true ? profileData.userId : nil, isFollowing: "1", pageNo: self.pageNo))
                lblListTitle.text = "\(listCount) " + "LabelTitle.followers".localized
                
            }
            
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc func playerDidFollowUnfollow() {
        
        self.pageNo = 1
        
        if isFollowing {
            
            apifollowerFollowingList(HomeEndPoint.followerFollowingList(playerId: profileData.anotherProfile == true ? profileData.userId : nil, isFollowing: "0", pageNo: self.pageNo))
        } else {
            
            apifollowerFollowingList(HomeEndPoint.followerFollowingList(playerId:  profileData.anotherProfile == true ? profileData.userId : nil, isFollowing: "1", pageNo: self.pageNo))
            
        }
    }
    
    //MARK:- Configure Table View
    func configureSearchResultsTable(arr : [Any]) {
        
        followersListDataSource = TableViewDataSource.init(items:  arr , tableView: followersListTblView, cellIdentifier: CellIdentifiers.FollowersListTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            let cell = cell as? FollowersListTableViewCell
            guard let indexPath = indexpath else {return}
            cell?.indexPath = indexPath
            cell?.isFollowingList = self.isFollowing
            cell?.isLikedByList = !(self.feedId == nil)
            cell?.isOtherUserProfile = self.profileData.userId != UserSingleton.shared.loggedInUser?.data?._id
            cell?.item = self.arrFollowersList[indexPath.row]
            cell?.delegate = self
            cell?.imgFollowersList?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//            cell?.btnFollow?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
            
            cell?.btnFollow?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

//            cell?.btnFollow?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
//            cell?.btnFollow?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)

//            themeService.rx
//                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblNameFollowersList?.rx.textColor)!))
////                .bind({ $0.editProfileButtonBackgroundColor }, to: ((cell?.btnFollow?.rx.backgroundColor)!))
//                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblUserNameFollowersList?.rx.textColor)!))
//                .disposed(by: self.disposeBag)

            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            guard  let model = self?.arrFollowersList[indexPath.row],model.isDeleted == false  else {return}
            
                let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
                vc.otherUserId = model._id
                self?.pushVC(vc)
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        followersListTblView.delegate = followersListDataSource
        followersListTblView.dataSource = followersListDataSource
    }
    
    //MARK:- API Followers Following
    
    func apifollowerFollowingList(_ router : Router,loaderNeeded:Bool = true) {
        
        APIManager.shared.request(with: router, completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                guard let followerFollowingList = followFollowingModel.data else {return}
                
                if (followerFollowingList.isEmpty){
                    
                    self?.followersListTblView.switchRefreshFooter(to: .noMoreData)
                    
                }else{
                    
                    self?.followersListTblView.switchRefreshFooter(to: .normal)
                    
                }
                
                if (self?.pageNo == 1){
                    
                    self?.arrFollowersList = followerFollowingList
                    self?.followersListDataSource?.items = followerFollowingList
                    self?.setTableViewBgView()
                    self?.followersListTblView.reloadData()
                    
                    
                    if ^self?.isFollowing {
                        
                        self?.listCount = ^followerFollowingList.first?.count
                        self?.lblListTitle.text = "\(String(describing: ^followerFollowingList.first?.count)) " + "LabelTitle.following".localized
//                        self?.lblListTitle.text = "\(String(describing: /self?.followersListDataSource?.items?.count)) " + "LabelTitle.following".localized
                    }
                    
                }else{
                    
                    
                    followerFollowingList.forEach { data in
                        
                        self?.arrFollowersList.append(data)
                        self?.followersListDataSource?.items?.append(data)
                        
                        self?.followersListTblView.insertRows(at: [IndexPath.init(row: ^self?.followersListDataSource?.items?.count - 1, section: 0)], with: .none)
                        
                    }
  
                    
                }
                
                
               
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: loaderNeeded)
    }
    
    // API- follow Unfollow
    
    func apiFollowUnfollow(action : String? , playerId : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: action, playerId: playerId, notificationId: nil), completion:{ [weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
                

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
        
    }
    
    //MARK:- Delegate Function
    func btnFollowingPressed(indexpath : IndexPath? , isSelected : Bool?) {
        
        //isselected is isFollowing
        
        guard let indexPath = indexpath else {return}
        let model = self.arrFollowersList[indexPath.row]
        
      
        
        if(self.isFollowing == true) {
            
            if self.profileData.userId == UserSingleton.shared.loggedInUser?.data?._id {
                
                if (^model.userName == "grintafy" || ^model.userName == "grintafysupport"){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot unfollow this account".localized, type: .info)
                    return
                }
                
                UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToUnfollow".localized, buttonText: "buttonTitle.unfollow".localized) { [weak self] in
                    
                    self?.apiFollowUnfollow(action: "0", playerId: model._id)
                    self?.arrFollowersList.remove(at: indexPath.row)
                    self?.followersListDataSource?.items?.remove(at: indexPath.row)
                    self?.followersListDataSource?.items =  self?.arrFollowersList
                    self?.followersListTblView.reloadData()
                    self?.listCount -= 1
                    self?.lblListTitle.text = "\(String(describing: ^self?.listCount)) " + "LabelTitle.following".localized
                }
           } else {
                    if(^isSelected == true) {
                        
                         UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToUnfollow".localized, buttonText: "buttonTitle.unfollow".localized) { [weak self] in
                            self?.apiFollowUnfollow(action: "0", playerId: model._id)
                            model.isFollowing = model.isFollowing == true ? false : true
                            self?.followersListDataSource?.items =  self?.arrFollowersList
                            self?.followersListTblView.reloadData()
                        }
                        
                    } else {
                        self.apiFollowUnfollow(action: "1", playerId: model._id)
                        model.isFollowing = model.isFollowing == true ? false : true
                        self.followersListDataSource?.items =  self.arrFollowersList
                        self.followersListTblView.reloadData()
                    }
                }
        }
        else {
            
            if let isFollowing = isSelected {
                
                if(isFollowing) {
                    
                    if (^model.userName == "grintafy" || ^model.userName == "grintafysupport"){
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot unfollow this account".localized, type: .info)
                        return
                    }
                    
                    UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToUnfollow".localized, buttonText: "buttonTitle.unfollow".localized) { [weak self] in
                        self?.apiFollowUnfollow(action: "0", playerId: model._id)
                        model.isFollowing = model.isFollowing == true ? false : true
                        self?.followersListDataSource?.items =  self?.arrFollowersList
                        self?.followersListTblView.reloadData()
                    }
                    
                } else {
                    self.apiFollowUnfollow(action: "1", playerId: model._id)
                    model.isFollowing = model.isFollowing == true ? false : true
                    self.followersListDataSource?.items =  self.arrFollowersList
                    self.followersListTblView.reloadData()
                }
            }
        }
    }
    
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (arrFollowersList.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)

            emptyLabel.textColor = .darkGray
            
            emptyLabel.textAlignment = .center
            self.followersListTblView.backgroundView = emptyLabel
            
            self.followersListDataSource?.items = []
            self.followersListTblView.reloadData()
            
        } else {
            
            self.followersListTblView.backgroundView = nil
        }
    }
}
