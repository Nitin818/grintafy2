//
//  SearchToFollowViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 04/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import PullToRefreshKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class SearchToFollowViewController: BaseViewController , UISearchBarDelegate , DelegateIsInvitedInSearch {
    
    //MARK: - Outlets
    @IBOutlet weak var searchBar: UISearchBar?
    @IBOutlet weak var searchToFollowTblview: UITableView!
    @IBOutlet weak var viewSearchToFollowHeader: UIView!
    @IBOutlet weak var vwHeader: UIView!

    var searchToFollowDataSource : TableViewDataSource?
    var arrSearchResults = [SearchToInviteData]()
    
    var timer: Timer?
    var gameId : String?
    var searchedText : String?
    var pageNumber: Int = 1
    var isFooterSetUp = false
    var totalCounts = 0
    let disposeBag = DisposeBag()
    var captainSelected = false

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .disposed(by: self.disposeBag)

        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        searchBar?.delegate = self
        self.viewSearchToFollowHeader.frame.size.height = 0.0
        
        setupSearchBar()
        self.configureSearchsearchToFollowResultsTable(arr: arrSearchResults)
        self.footerRefresh()
        
    }
    
    func setupSearchBar () {
        if L102Language.isRTL{
            searchBar?.semanticContentAttribute = .forceRightToLeft
            if #available(iOS 13.0, *) {
                searchBar?.searchTextField.textAlignment = .right
            } else {
                // Fallback on earlier versions
            }
        }else{
            searchBar?.semanticContentAttribute = .forceLeftToRight
            if #available(iOS 13.0, *) {
                searchBar?.searchTextField.textAlignment = .left
            } else {
                // Fallback on earlier versions
            }
        }
        searchBar?.setSearchTextcolor(color: UIColor.black)
        searchBar?.becomeFirstResponder()
    }
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        
        self.searchBar?.resignFirstResponder()
        self.searchBar?.endEditing(true)
        self.view.endEditing(true)
        
        guard let searchText = searchBar.text else {return}
        
        if !(searchText.trim().isEmpty) {
            pageNumber = 1
            arrSearchResults = [SearchToInviteData]()
            self.apiSearchToFollow(searchText: searchText.trim())
        }
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(self.validate(timer:)), userInfo: searchText, repeats: false);
    }
    
    
    @objc func validate(timer : Timer?) {
        print("Validate is called")
        
        if let searchedText = timer?.userInfo as? String {
            
            if !(searchedText.trim().isEmpty) {
                self.apiSearchToFollow(searchText: searchedText.trim())
            }else{
                self.arrSearchResults.removeAll()
                self.searchToFollowDataSource?.items = []
                self.pageNumber = 1
                self.searchToFollowTblview.reloadData()
            }
        }
    }
    //MARK: -  footer Refresh
    func footerRefresh() {
        
        let footer = searchToFollowTblview.setUpFooterRefresh { [weak self] in
            
            //MARK:- Change title pullToRefresh
            if (self?.arrSearchResults.count ?? 0) < (self?.totalCounts ?? 0){
                self?.pageNumber += 1
                
                guard let searchText = self?.searchBar?.text else {return}
                
                if !(searchText.trim().isEmpty) {
                    self?.apiSearchToFollow(searchText: searchText.trim())
                }
                ez.dispatchDelay(0.8, closure: {
                    self?.searchToFollowTblview.endFooterRefreshing()
                })
            }else{
                self?.searchToFollowTblview.endFooterRefreshing()
            }
       
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
        }
        
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    //MARK: - Configure Table View
    func configureSearchsearchToFollowResultsTable(arr : [SearchToInviteData]) {
        
        searchToFollowDataSource = TableViewDataSource.init(items: arr , tableView: searchToFollowTblview, cellIdentifier: CellIdentifiers.SearchToFollowTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath)
            in
            
            let cell = cell as? SearchToFollowTableViewCell
            cell?.item = item as? SearchToInviteData
            cell?.indexPath = indexpath
            cell?.delegate = self
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            vc.otherUserId = self.arrSearchResults[indexPath.row]._id
            self.pushVC(vc)
            
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        searchToFollowTblview.delegate = searchToFollowDataSource
        searchToFollowTblview.dataSource = searchToFollowDataSource
    }
    
    //MARK: - API Search To Follow People
    
    func apiSearchToFollow(searchText : String) {
        
        APIManager.shared.request(with: GameEndPoint.searchToInvite(search: searchText, gameId: self.gameId, pageNo: pageNumber), completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? SearchToInviteModel else { return }
                guard let searchResultsModal = model.data  else {return}
                self.totalCounts = model.totalCount
            
                if(searchResultsModal.count == 0) {
                    
                    self.setupEmptySearchHeader()
                } else {
                    self.viewSearchToFollowHeader.frame.size.height = 0.0
                    
                    if self.pageNumber == 1 {
                        
                        self.arrSearchResults = searchResultsModal
                        
                    }else {
                        searchResultsModal.forEach({ (element) in
                            self.arrSearchResults.append(element)
                        })
                    }
                    self.searchToFollowDataSource?.items = self.arrSearchResults
                    self.searchToFollowTblview.endFooterRefreshing()
                    self.searchToFollowTblview.reloadData()
               }
                
            case.failure(let str, let msg):
                self.searchToFollowTblview.endFooterRefreshing()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    
    //MARK: - Api To Follow
    
    func apiInvitePeople(playerId : String , gameId : String) {
        
        APIManager.shared.request(with: GameEndPoint.invitePlayer(gameId: gameId, playerId: playerId, isForAll: false, captain: captainSelected), completion: { (response) in
            
            switch response {
                
            case .success(_):
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
                
            }
        }, loader: false)
    }
    
    
    //MARK: - Setup Empty header
    
    func setupEmptySearchHeader() {
        
        self.viewSearchToFollowHeader.frame.size.height = 60.0
        self.searchToFollowDataSource?.items = []
        self.searchToFollowTblview.reloadData()
    }
    
    
    //MARK: - Delegate From Search To follow Cell
    func btnIsInvitePressed(indexPath: IndexPath?) {
        
        guard let indexPath = indexPath ,let playerId = self.arrSearchResults[indexPath.row]._id , let gameId = self.gameId  else {return}
        apiInvitePeople(playerId : playerId , gameId : gameId)
        
    }
    
    //MARK: - ActionCancel
    @IBAction func actnCancelSearch(_ sender: UIButton) {
        popVC()
    }
}
