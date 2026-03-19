//
//  ChatSearchViewController.swift
//  Grintafy
//
//  Created by OSX on 10/08/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol ChatSearchDelegate: class {
    func didSelect(player: UserDetails)
}

class ChatSearchViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var serachBar: UISearchBar?
    @IBOutlet weak var vwHeader: UIView!

    
    //paging params
    var skip = 1
    
    //MARK:- Properties
    var timer: Timer?
    var searchedText : String?
    var searchActive : Bool = false
    var arrFollowFollowingList = [FollowerFollowingData]()
    var arrSearch = [FollowerFollowingData]()
    var isForGroup = false
    weak var delegate: ChatSearchDelegate?
    var currentMembers: [GroupMember]?
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        let textFieldInsideSearchBar = serachBar?.value(forKey: "searchField") as? UITextField

        themeService.rx
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: ((textFieldInsideSearchBar?.rx.textColor)!))
            .disposed(by: self.disposeBag)

    }

    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        onViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
}

//MARK:- Custom Functions
extension ChatSearchViewController {
    
    ///MARK:- onViewDidLoad
    func onViewDidLoad() {
        serachBar?.delegate = self
        setupSearchBar()
        if L102Language.isRTL {
            serachBar?.semanticContentAttribute = .forceRightToLeft
        }
    }
    
    ///MARK:- Set Up Search Bar UI
    func setupSearchBar () {
        
        serachBar?.setSearchTextcolor(color: UIColor.lightGray)
        serachBar?.becomeFirstResponder()
        configureSearchTable()
        footerRefresh()
    }
    
    
}

//MARK:- CollectionView Configure and Handling Functions
extension ChatSearchViewController {
    
    
}

//MARK:- TableView Configure and Handling Functions
extension ChatSearchViewController {
    
    //MARK: - Configure Table View
   @objc func configureSearchTable() {
        
        tableDatasource = TableViewDataSource(items: []  , tableView: tableView, cellIdentifier: R.reuseIdentifier.chatSearchTableViewCell.identifier, configureCellBlock: { (cell, item, indexpath)
            in
            guard let cell = cell as? ChatSearchTableViewCell else { return }
            cell.item = item as? UserDetails
            cell.imgPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell.lblName?.rx.textColor)!))
                .bind({ $0.tableSeparatorColor }, to: (cell.vwSeparator.rx.backgroundColor))
                .disposed(by: self.disposeBag)

        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            guard let item = self?.tableDatasource?.items?[indexPath.row] as? UserDetails else { return }
            
            if ^self?.isForGroup {
                self?.delegate?.didSelect(player: item)
                self?.popVC()
                
            } else {
                self?.initiateChat(^item._id, ^item.fullName, ^item.profilePicURL?.original)
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
    }
    
    //MARK: - Footer TableView
   @objc func footerRefresh() {
        let footer = tableView.setUpFooterRefresh { [weak self] in
            
            if self?.serachBar?.text != ""{
                self?.skip += 1 // skip Limit
                self?.apiSearchByKeyAndroidV2(txtSearch: self?.serachBar?.text)
            }
            else{
                self?.tableDatasource?.tableView?.endFooterRefreshing()
            }
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
        }
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
               footer.refreshMode = .scroll
    }
    
}


//MARK:- Button Actions
extension ChatSearchViewController {
    
}

//MARK:- API Functions
import Alamofire
extension ChatSearchViewController {
    
    //MARK: - API Followers Following
    
   @objc func apiSearchByKeyAndroidV2(txtSearch : String?) {
        
        
        Alamofire.Session.default.session.getAllTasks { (tasks) in
            tasks.forEach({$0.cancel()})
        }
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        var isLoaderRequired = true
       var endPoint = HomeEndPoint.searchByKeyAndroidV2Pagination(type: "3" , search: txtSearch , offset: String(format:"%i", dateOffset), skip: skip, forChat: true)
        if skip == 2 { // type 3 is for player
            isLoaderRequired = false
            endPoint = HomeEndPoint.searchByKeyAndroidV2Pagination(type: "3" , search: txtSearch , offset: String(format:"%i", dateOffset), skip: skip, forChat: true)
        }
       
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            
            switch response{
                
            case .success(let responseValue):
                
                guard let response = responseValue as? AllSearchData else {
                    if ^self?.skip > 1 {
                        self?.skip -= 1
                    }
                    return
                }
                let players = response.players
                if self?.skip == 1 {
                    self?.tableDatasource?.items = []
                }
                players?.forEachEnumerated({ (_, user) in
                    self?.tableDatasource?.items?.append(user)
                })
                self?.tableDatasource?.tableView?.reloadData()
                self?.tableDatasource?.tableView?.endFooterRefreshing()
                
            case.failure(let str, let msg):
                if str != "cancelled" { //not if cancelled
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }            }
            }, loader: isLoaderRequired)
    }
    
    
    func apiFollowingList () {
        
        APIManager.shared.request(with: HomeEndPoint.followerFollowingList(playerId: ^UserSingleton.shared.loggedInUser?.data?._id, isFollowing: "2", pageNo: nil), completion:  {[weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel , var data = followFollowingModel.data else {return}
                
                if let currentMembers = self?.currentMembers, !currentMembers.isEmpty {
                    let currentMemberIds = currentMembers.map() { $0._id }
                    data = data.filter() { !currentMemberIds.contains($0._id) }
                }
                self?.arrFollowFollowingList = data
                self?.arrSearch = data
                self?.tableDatasource?.items = self?.arrFollowFollowingList
                self?.tableView?.reloadData()
                self?.setTableViewBgView(_title: "alert.noDataAvailable".localized, table: self?.tableView, dataSource: self?.tableDatasource)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }}, loader: true)
    }
}


//MARK:- Search Bar delegate
extension ChatSearchViewController : UISearchBarDelegate{
    
    
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchActive = true
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
        searchActive = false
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchActive = false
        tableDatasource?.items = []
        tableDatasource?.tableView?.reloadData()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        
        searchBar.resignFirstResponder()
        self.view.endEditing(true)
        
        guard let searchText = searchedText else {return}
//        filterContentForSearchText(searchText: searchText)
        skip = 1
        apiSearchByKeyAndroidV2(txtSearch: searchText)
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 0.3, target: self, selector: #selector(self.validate(timer:)), userInfo: searchText, repeats: false);
    }
    
    
    @objc func validate(timer : Timer?) {
        
        print("Validate is called")
        
        if let searchedText = timer?.userInfo as? String {
            if searchedText != ""{
                skip = 1
                apiSearchByKeyAndroidV2(txtSearch: searchedText)
            }
        }
    }
    
}


////MARK::- SEARCHING FUNCTiON
//extension ChatSearchViewController {
//
//    func filterContentForSearchText(searchText: String, scope: String = "All") {
//
//        if searchText != "" {
//            let results = arrFollowFollowingList.filter { arr in
//                guard let name = arr.fullName , let username =  arr.userName
//                    else{ return true}
//                let isFound = (name.lowercased().contains(searchText.lowercased()) || username.lowercased().contains(searchText.lowercased()))
//                return isFound
//            }
//            self.arrSearch.removeAll()
//            for item in results {
//                let arrDulicate = arrSearch.filter() {/$0._id == /item._id}
//                if arrDulicate.isEmpty {
//                    arrSearch.append(item)
//                }
//            }
//        }else { self.arrSearch = self.arrFollowFollowingList }
//
//        self.tableDatasource?.items = self.arrSearch
//        self.tableView?.reloadData()
//        setTableViewBgView(_title: "alert.noDataAvailable".localized, table: self.tableView, dataSource: self.tableDatasource)
//    }
//
//}
