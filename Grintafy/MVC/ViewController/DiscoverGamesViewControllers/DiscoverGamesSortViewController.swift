//
//  DiscoverGamesSortViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol DelegateSortingImplemented {
    
    func sortingApplied(type : String?)
}

public enum ENUM_SORT_LIST_TYPE:Int{
    
    case pricelowestToHighest = 0
    case priceHighestToLow
    case distanceNearestFirst
    case dateSoonerFirst
    
    var getType:String{
        switch self {
        case .pricelowestToHighest:
            return "priceLTH"
        case .priceHighestToLow:
            return "priceHTL"
        case .distanceNearestFirst:
            return "distance"
        case .dateSoonerFirst:
            return "date"
        }
    }
}

class DiscoverGamesSortViewController: BaseViewController
{
    //MARK: - Outlets
    @IBOutlet weak var tableViewDiscoverSort: UITableView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnViewSort: UIButton!

    //MARK: - Properties
    var sortTableDataSource : TableViewDataSource?
    var arrSort       : [String]?
    var selectedIndex : IndexPath?
    var delegate : DelegateSortingImplemented?
    let disposeBag = DisposeBag()

    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnViewSort.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        }


    //MARK: - Life Cycle Function
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()

        self.addBottomView()
        
        arrSort = Arrays.sortDiscoverGames.get()
        if (selectedIndex == nil){
            selectedIndex = IndexPath(row: 3, section: 0)
        }
        self.configureSortTableView()
    }
    
    //MARK:-Table View Configure Function
    func configureSortTableView() {
        
        sortTableDataSource = TableViewDataSource.init(items: arrSort , tableView: tableViewDiscoverSort, cellIdentifier: CellIdentifiers.SortTableViewCell.rawValue, configureCellBlock: {[weak self] (cell, item, indexpath) in
            
            let cell = cell as? SortTableViewCell
            let str = item as? String
            
            cell?.labelSort.text = str?.localized
            
            cell?.imgSort.image = (self?.selectedIndex == indexpath) ? #imageLiteral(resourceName: "ic_radio_on") : #imageLiteral(resourceName: "ic_radio_off")
            
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.labelSort.rx.textColor)!))
                
                .disposed(by: self!.disposeBag)

        }, aRowSelectedListener: { (indexPath, item) in
            
            self.selectedIndex = indexPath
            self.tableViewDiscoverSort.reloadData()
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewDiscoverSort.delegate = sortTableDataSource
        tableViewDiscoverSort.dataSource = sortTableDataSource
    }
}
extension DiscoverGamesSortViewController {
    
    //MARK: - Button Action Sorting Apply
    @IBAction func actionSortingApply(_ sender: UIButton) {
        
        if (self.selectedIndex?.row == nil) {
            
        }else {
            let sortType = "\(String(describing: ^self.selectedIndex?.row ))"
            delegate?.sortingApplied(type : sortType )
            
        }
        self.popVC()
    }
}
