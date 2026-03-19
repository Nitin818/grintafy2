//
//  DiscoverPlayerSortViewController.swift
//  Grintafy
//
//  Created by OSX on 07/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol SortingDelegateImplemented {
    
    func sortingApplied(type : String?)
}

class DiscoverPlayerSortViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var tableViewDiscoverSort: UITableView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnViewSort: UIButton!

    //MARK: - Properties
    var sortTableDataSource : TableViewDataSource?
    var arrSort       : [String]?
    var selectedIndex : IndexPath?
    var delegate : SortingDelegateImplemented?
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

        // Do any additional setup after loading the view.
        arrSort = L102Language.isRTL ? Arrays.sortDiscoverPlayerArabic.get() : Arrays.sortDiscoverPlayer.get()
//        selectedIndex = IndexPath(row: 0, section: 0)
        
        self.configureSortTableView()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    //MARK: - Table View Configure Function
    func configureSortTableView() {
        
        tableViewDiscoverSort.contentInset = .init(top: 8, left: 0, bottom: 0, right: 0)
        
        sortTableDataSource = TableViewDataSource.init(items: arrSort , tableView: tableViewDiscoverSort, cellIdentifier: CellIdentifiers.SortTableViewCell.rawValue, configureCellBlock: {[weak self] (cell, item, indexpath) in
            
            let cell = cell as? SortTableViewCell
            let str = (item as? String)
            
            cell?.labelSort.textAlignment = L102Language.isRTL ? .right : .left
            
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

extension DiscoverPlayerSortViewController {
    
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
