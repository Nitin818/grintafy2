//
//  PaymentHistoryViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 11/12/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit

class PaymentHistoryViewController: SearchHeaderViewController, DelegateGetSearchText{
    
    enum Section: CaseIterable {
        case all
        
    }
    
    //MARK:- Outlets
    @IBOutlet weak var viewMainPlaceholder: UIView!
    @IBOutlet weak var btnCamps: UIButtonSegment!
    @IBOutlet weak var btnBookings: UIButtonSegment!
    @IBOutlet weak var btnGames: UIButtonSegment!
    @IBOutlet weak var viewMainHeader: UIView!
    @IBOutlet weak var btnSearch: UIButton!
    
    //MARK:- Properties
    private let cellReuseIdentifier = "PaymentHistoryTableViewCell"
    var isFirstTime:Bool = true
    var pageNo:Int = 1
    var searchText:String? = nil
    var currentPageType:String = "game"
    private lazy var dataSource = makeDataSource()
    var arrayTransactions:[Transaction] = []{
        
        didSet{
            
            self.viewMainPlaceholder.isHidden = arrayTransactions.isEmpty == false
            
        }
        
    }
    
    //MARK:- View controller lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        initialSetup()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    }
    
    func initialSetup(){
        
        //Default selection of games
        actionBtnGamesFilter(btnGames)
        
        //Calling api for to get transactins list
        apiTransactionsList(pageNo: 1, search: nil, type: currentPageType)
        
        //Registering Table view
        registeringTableView()
        
        vwHeader.isHidden = true
        
        //Setup initial for search field
        setupSearchField()
    }
    
    //Setup initial for search field
    func setupSearchField(){
        
        delegateGetSearchText = self
        
        if L102Language.isRTL {
            searchBar?.placeholder =  "ابحث هنا"
        }
        else{
            searchBar?.placeholder = "Search here"
        }
    }
    
    //Registering Table view
    func registeringTableView(){
        
        tableView.registerCell(cellReuseIdentifier)
        tableView.dataSource = dataSource
        tableView.delegate = self
        footerRefresh()
    }
    
    //Footer Refresh to load paging
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.tableView.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            self?.pageNo += 1
            self?.apiTransactionsList(pageNo: self?.pageNo, search: self?.searchText, type: ^self?.currentPageType)
            
        }
        
        
        
    }
    
    //Table data source update items
    func update(items:[Transaction], animate: Bool = true) {
        
        let filteredItems = items.filter { $0._id != nil }

           // Remove duplicates based on _id
           var uniqueItemsDict = [String: Transaction]()
           for item in filteredItems {
               if let id = item._id {
                   uniqueItemsDict[id] = item
               }
           }
        
        let uniqueItems = Array(uniqueItemsDict.values)
        
        
        var snapshot = NSDiffableDataSourceSnapshot<Section, Transaction>()
        snapshot.appendSections([.all])
        
        snapshot.appendItems(uniqueItems, toSection: .all)
        
        dataSource.apply(snapshot, animatingDifferences: animate)
    }
    
    //Making table datasource
    func makeDataSource() -> UITableViewDiffableDataSource<Section, Transaction> {
        let reuseIdentifier = cellReuseIdentifier
        
        return UITableViewDiffableDataSource(
            tableView: tableView,
            cellProvider: {  tableView, indexPath, contact in
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: reuseIdentifier,
                    for: indexPath
                ) as? PaymentHistoryTableViewCell
                
                cell?.configureCell(data: contact)
                
                
                return cell
            }
        )
    }
    
    //MARK:- Button Actions
    
    @IBAction func actionBtnGamesFilter(_ sender: UIButton) {
        btnGames.isSelectedState = true
        btnBookings.isSelectedState = false
        btnCamps.isSelectedState = false
        
        if (currentPageType != "game"){
            self.pageNo = 1
            self.isFirstTime = true
            apiTransactionsList(pageNo: self.pageNo, search: nil, type: "game")
        }
        //hit api here
    }
    
    @IBAction func actionBtnBookingsFilter(_ sender: UIButton) {
        btnGames.isSelectedState = false
        btnBookings.isSelectedState = true
        btnCamps.isSelectedState = false
        
        if (currentPageType != "booking"){
            
            self.pageNo = 1
            self.isFirstTime = true
            apiTransactionsList(pageNo: self.pageNo, search: nil, type: "booking")
        }
        //hit api here
    }
    
    @IBAction func didTapCamps(_ sender: Any) {
        btnGames.isSelectedState = false
        btnBookings.isSelectedState = false
        btnCamps.isSelectedState = true
        
        if (currentPageType != "camp"){
            
            self.pageNo = 1
            self.isFirstTime = true
            apiTransactionsList(pageNo: self.pageNo, search: nil, type: "camp")
        }
    }
    
    
    @IBAction func didTapSearch(_ sender: UIButton) {
        
        searchBar?.becomeFirstResponder()
        showSearch(isShow: true)
        
    }
    
    override func actionCancel(_ sender: Any) {
        
        self.view.endEditing(true)
        
        showSearch(isShow: false)
        
        if ^(self.searchText) != ""{
            
            self.pageNo = 1
            self.searchBar?.text = ""
            self.searchText = nil
            self.apiTransactionsList(pageNo: self.pageNo, search: self.searchText, type: currentPageType)
            
        }
        
    }
    
    //MARK:- API
    func apiTransactionsList(pageNo:Int?,search:String?,type:String){
        
        currentPageType = type
        
        APIManager.shared.request(with: HomeEndPoint.transactions(pageNo: pageNo, search: search,type: type), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                self?.isFirstTime = false

                guard let responses = responseValue  as? TransactionRoot, let list = responses.transactions else {
                    return
                }
                
                
                if (pageNo == 1){
                    
                    self?.arrayTransactions = list
                    
                }else{
                    
                    self?.arrayTransactions.append(contentsOf: list)
                    
                }
                
                if (list.isEmpty){
                    
                    self?.tableView.switchRefreshFooter(to: .noMoreData)
                    
                }else{
                    
                    self?.tableView.switchRefreshFooter(to: .normal)
                    
                }
                self?.update(items: self?.arrayTransactions ?? [], animate: false)
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: isFirstTime)
        
    }
    
    //MARK:- Search Field Functions
    
    func showSearch(isShow:Bool){
        
        self.viewMainHeader.isHidden = isShow
        self.viewMainHeader.alpha = isShow ? 0 : 1
        self.vwHeader.isHidden = !isShow //search view
        
    }
    
    func getSearchText(text: String) {
        
        self.pageNo = 1
        self.searchText = text == "" ? nil : text
        self.apiTransactionsList(pageNo: self.pageNo, search: self.searchText,type:currentPageType)
        
    }
}

//MARK:- Table view delegate functions
extension PaymentHistoryViewController:UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
}
