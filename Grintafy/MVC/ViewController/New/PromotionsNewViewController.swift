//
//  PromotionsNewViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 08/11/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

enum ENUM_PROMOTIONS_TYPE:Int{
    case basic = 0
    case gplus = 1
}

class PromotionsNewViewController: BaseViewController,UISearchBarDelegate {

    @IBOutlet var viewButtonsOutlets: [UIView]!
    @IBOutlet weak var lblNoDataFound: LabelTitle!
    @IBOutlet weak var tableViewPromotions: UITableView!
    @IBOutlet weak var btnApply: UIButton!
    
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var viewSearch: UIView!
    @IBOutlet weak var viewSearchHeightConstraint: NSLayoutConstraint! //56
    @IBOutlet weak var viewSearchTopConstraint: NSLayoutConstraint! //16
    
    var dataSource:TableViewDataSource?
    var applyCodeClouser :((String)->())?
    var isFromDeepLink:Bool = false
    var comeFromPayment = false
    var array:[PromoCodeDataNew] = []
    var searchedText : String?
    var currentSelected = ENUM_PROMOTIONS_TYPE.basic{
        didSet{
            

//            if (currentSelected == .gplus){
//                self.dataSource?.items = array.filter({^$0.premium})
//                self.tableViewPromotions.reloadData()
//            }else{
//                self.dataSource?.items = array.filter({^$0.premium == false})
//                self.tableViewPromotions.reloadData()
//            }
            self.dataSource?.items = array
            self.tableViewPromotions.reloadData()
            self.lblNoDataFound.isHidden = ^self.dataSource?.items?.isEmpty == false

//            viewButtonsOutlets.forEach { view in
//                (view.subviews.first as? UIButton)?.setTitleColor(view.tag == currentSelected.rawValue ? UIColor.white : #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
//                (view.subviews.last)?.isHidden = view.tag != currentSelected.rawValue
//            }
            
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if comeFromPayment == true{
            viewSearchTopConstraint?.constant = 16
            viewSearchHeightConstraint?.constant = 56
            viewSearch?.isHidden = false
            searchBar?.backgroundColor = UIColor.clear
            searchBar?.searchBarStyle = .prominent
            searchBar?.delegate = self
            setupSearchBar()
            if L102Language.isRTL {
                searchBar?.placeholder =  "ابحث هنا"
             //   btnBackk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            }
            else{
                searchBar?.placeholder = "Search here"
            }
            btnApply?.setTitle("Apply".localized, for: .normal)
        }
        configureTableView()
        getPromoCode()
        
    }
    
    func setupSearchBar () {
        if let textField = searchBar.value(forKey: "searchField") as? UITextField {
            textField.returnKeyType = .done
            textField.reloadInputViews()
        }
        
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
        //searchBar?.setSearchTextcolor(color: UIColor.white)
    }
    
    @IBAction func didTapBasicPromo(_ sender: Any) {
        
        if (currentSelected == .basic){
            return
        }
        
        currentSelected = .basic
        
    }
    
    @IBAction func didTapGPlusPromo(_ sender: Any) {
        
        if (currentSelected == .gplus){
            return
        }
        
        currentSelected = .gplus
        
    }
    
    @IBAction func didTapClose(_ sender: UIButton) {
        
        if isFromDeepLink{
            self.btnBack(sender)
        }else{
            actionShowLeftMenu(sender)
        }
        
    }
    
    @IBAction func applyClicked(_ sender: UIButton) {
        guard let searchText = searchedText else {return}
        if searchedText == ""{
            return
        }
        applyCodeClouser?(searchText)
        popVC()
        
    }
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
//        searchActive = true
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
//        searchActive = false
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
//        searchActive = false
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {

        searchBar.resignFirstResponder()
        self.view.endEditing(true)
        
        
        guard let searchText = searchedText else {return}
        
        if searchedText == ""{
            self.btnApply?.isHidden = true
        }else{
            self.btnApply?.isHidden = false
        }

        
     //   delegateGetSearchText?.getSearchText(text: searchText)
        
    }
    
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        searchedText = searchText
    }
    
//    override func actionShowLeftMenu(_ sender: UIButton) {
//
////        if isFromDeepLink{
////            self.btnBack(sender)
////        }else{
//            actionShowLeftMenu(sender)
////        }
//
//    }
    
    func headerRefresh() {
        
        let headerRefresh = Utility.GetRefreshHeaderView()
      
        self.tableViewPromotions.configRefreshHeader(with: headerRefresh, container: self) { [weak self] in
            
            guard let self = self else {return}
            
            self.getPromoCode()
            
        }
        
    }


    func configureTableView(){
        
        headerRefresh()
        tableViewPromotions.registerCell(PromotionsTableViewCell.className)
        
        dataSource = TableViewDataSource(items: [], tableView: tableViewPromotions, cellIdentifier: PromotionsTableViewCell.className, configureCellBlock: { [self] (cell, item, indexpath) in
            
            guard let mCell = cell as? PromotionsTableViewCell else { return }
            mCell.comeFromPayment = comeFromPayment
            mCell.configureCell(data: item as? PromoCodeDataNew)
            
        }, aRowSelectedListener: { [self] (index, cell) in
          //  if comeFromPayment == true{
                let code = array[index.item].code
                if array[index.item].premium ?? false && UserSingleton.shared.isGrintafyPlus == false{
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.promo
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
            if comeFromPayment == true{
//                applyCodeClouser?(code ?? "")
             /*   popVC()*/
                let vc = DialogePromoCopyVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.applyClouser = {
                    self.applyCodeClouser?(code ?? "")
                    self.dismiss(animated:false)
                //    self.navigationController?.popViewController(animated: false)
                   self.popVC()
                }
                self.presentVC(vc)
            }else{
                UIPasteboard.general.string = ^code
                Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Copied to clipboard".localized, type: .info)
            }
            //}
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection: nil)
        
        dataSource?.cellHeight = 174
        tableViewPromotions.delegate = dataSource
        tableViewPromotions.dataSource = dataSource
        tableViewPromotions.reloadData()
    }
    

    
    func getPromoCode() {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.promos, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let self = self else { return }
                guard let array = responseValue as? [PromoCodeDataNew] else {return}
                
                self.array = array
                self.currentSelected = .basic
                self.tableViewPromotions.switchRefreshHeader(to: .normal(.none, 0.0))
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
}
