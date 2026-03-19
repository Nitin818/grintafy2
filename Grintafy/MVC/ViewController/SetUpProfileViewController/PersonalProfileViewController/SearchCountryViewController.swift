//
//  SearchCountryViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 16/01/22.
//  Copyright © 2022 com.example. All rights reserved.
//


import UIKit
import PullToRefreshKit
import RxSwift

enum SelectionType{
    case country
    case city
    case nationality
}

protocol SearchCountryViewControllerDelegate:class{
    
    func didSelectedItem(item:LanguageHandlerString?,selectionType:SelectionType?)
    
}

class SearchCountryViewController: SearchHeaderViewController, DelegateGetSearchText{
    
    enum Section: CaseIterable {
        case all
        
    }
    
    
    
    //MARK:- Outlets
    @IBOutlet weak var viewMainHeader: UIView!
    @IBOutlet weak var btnSearch: UIButton!
    
    //MARK:- Properties
    private let cellReuseIdentifier = "CountryTableTableViewCell"
    private lazy var dataSource = makeDataSource()
    
    private var arrayList:[LanguageHandlerString] = []
    private var isFirstTime:Bool = true
    private var pageNo:Int = 1
    private var searchText:String? = nil
    var delegate:SearchCountryViewControllerDelegate?
    var selectionType:SelectionType = .country
    var selectedCountryId:String?
    //MARK:- View controller lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        initialSetup()
       
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        isFirstTime = false
    }
    
    func initialSetup(){
        if L102Language.isRTL {
            searchBar?.placeholder =  "ابحث هنا"
        }
        else{
            searchBar?.placeholder = "Search here"
        }
        
        
        searchBar?.setPlaceholderColor(UIColor.lightGray)
        tableView.registerCell(cellReuseIdentifier)
        tableView.dataSource = dataSource
        tableView.delegate = self
        
//        vwHeader.isHidden = true
        delegateGetSearchText = self
         
        switch (selectionType){
            
        case .country,.city:
            apiList(pageNo: 1, search: nil)
            
        case .nationality:
            
            var nationalityList:[LanguageHandlerString] = []
            
            CountryPicker.shared.GetAllList().forEach { (nationality) in
                
                nationalityList.append(nationality.getCountryLanguageInputHanlder())
                
            }
            
            self.arrayList = nationalityList
//
            self.update(items: self.arrayList, animate: false)
            
            break
        }
    }

    
    func update(items:[LanguageHandlerString], animate: Bool = true) {
        
        
        
        let filteredItems = items.filter { $0._id != nil }

           // Remove duplicates based on _id
           var uniqueItemsDict = [String: LanguageHandlerString]()
           for item in filteredItems {
               if let id = item._id {
                   uniqueItemsDict[id] = item
               }
           }
        
        let uniqueItems = Array(uniqueItemsDict.values)
        
        
        var snapshot = NSDiffableDataSourceSnapshot<Section, LanguageHandlerString>()
        snapshot.appendSections([.all])
        
        snapshot.appendItems(uniqueItems, toSection: .all)
        
        dataSource.apply(snapshot, animatingDifferences: animate)
    }
    
    func makeDataSource() -> UITableViewDiffableDataSource<Section, LanguageHandlerString> {
        let reuseIdentifier = cellReuseIdentifier
        
        return UITableViewDiffableDataSource(
            tableView: tableView,
            cellProvider: {  tableView, indexPath, item in
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: reuseIdentifier,
                    for: indexPath
                ) as? CountryTableTableViewCell
                
                cell?.configureCell(model: item)
                cell?.selectionColor = .clear
                
                
                return cell
            }
        )
        
        
    }
    
    //MARK:- Button Actions
    
    @IBAction func didTapSearch(_ sender: UIButton) {
        
        searchBar?.becomeFirstResponder()
//        showSearch(isShow: true)
        
    }
    
    override func actionCancel(_ sender: Any) {
        
        self.view.endEditing(true)
        self.dismiss(animated: false, completion: nil)
        
//        showSearch(isShow: false)
//
//        if /(self.searchText) != ""{
//
////            self.pageNo = 1
//            self.searchBar?.text = ""
//            self.searchText = nil
////            self.apiList(pageNo: self.pageNo, search: self.searchText)
//
//        }
        
    }
    
    func showSearch(isShow:Bool){
        
        self.viewMainHeader.isHidden = isShow
        self.viewMainHeader.alpha = isShow ? 0 : 1
        self.vwHeader.isHidden = !isShow //search view
        
    }
    
    func getSearchText(text: String) {
        
        
        
//        self.pageNo = 1
        self.searchText = text == "" ? nil : text
        
        if (self.searchText == nil || self.searchText == ""){
            
            self.update(items: self.arrayList, animate: false)
            
        }else{
            
            
            let filteredArray = self.arrayList.filter({/$0.en?.contains(^self.searchText, compareOption: .caseInsensitive) || /$0.ar?.contains(^self.searchText, compareOption: .caseInsensitive)})
            
            
            self.update(items: filteredArray, animate: false)
            
        }
        
//        self.apiList(pageNo: self.pageNo, search: self.searchText)
        
    }
    
    func apiList(pageNo:Int?,search:String?){
        
        let cityRouter = GetLocation.City("\(^selectedCountryId)").get() as? Router
        let countryRouter =  GetLocation.Country.get() as! Router
        
        var selectedRouter:Router?
        
        switch (selectionType){
            
        case .country:
            
            selectedRouter = countryRouter
            
        case .city:
            
            selectedRouter = cityRouter
            
        case .nationality:
            break
            
        }
        
        
        APIManager.shared.request(with: selectedRouter! , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                
                self?.arrayList = responses.data ?? []

                self?.update(items: self?.arrayList ?? [], animate: false)
                
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: isFirstTime)
        
    }
    
}

extension SearchCountryViewController:UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 56
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
       let selected = self.dataSource.itemIdentifier(for: indexPath)
       delegate?.didSelectedItem(item: selected,selectionType: selectionType)
       self.dismiss(animated: false, completion: nil)
        
    }
    
}
