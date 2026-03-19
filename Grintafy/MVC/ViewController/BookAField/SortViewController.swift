//
//  SortViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 24/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol SortViewControllerDelegate {
    
    func applyFieldsSort( type : SortTypeField?)
    func applyAcademySort( type : AcademySortTypeField?)
}

extension SortViewControllerDelegate{
    func applyFieldsSort( type : SortTypeField?){}
    func applyAcademySort( type : AcademySortTypeField?){}
}

class SortViewController: BaseViewController {
    
    
    //MARK: - Outlets
    @IBOutlet weak var tableViewSort: UITableView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnViewSort: UIButton!

    //MARK: - Properties
    
    var sortTableDataSource : TableViewDataSource?
    
    var arrSort       : [Any]?
    var selectedIndex : Int?
    let disposeBag = DisposeBag()

    var delegate : SortViewControllerDelegate?
    
    var isFromAcademy:Bool = false
    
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

        self.configureSortTableView()
        self.addBottomView()
    }
    
    //MARK: - Table View Configure Function
    
    func configureSortTableView() {
        
        sortTableDataSource = TableViewDataSource.init(items: arrSort , tableView: tableViewSort, cellIdentifier: CellIdentifiers.SortTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            let cell = cell as? SortTableViewCell
            
            cell?.labelSort.text = (item as? String)?.localized
            cell?.imgSort.image = (self.selectedIndex == indexpath?.row) ? #imageLiteral(resourceName: "ic_radio_on") : #imageLiteral(resourceName: "ic_radio_off")
            
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.labelSort.rx.textColor)!))
                .disposed(by: self.disposeBag)

        }, aRowSelectedListener: { (indexPath, item) in
            
            self.selectedIndex = indexPath.row
            self.tableViewSort.reloadData()
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewSort.delegate = sortTableDataSource
        tableViewSort.dataSource = sortTableDataSource
    }
    
    //MARK: - Custom Method's
    func getSortType(index : Int?) -> SortTypeField {
    
        switch index {
            
        case 0?:
            return .priceLowestToHighest
            
        case 1?:
            return .priceHighestToLowest
            
        case 2?:
            return .ratingHighestFirst
            
        case 3?:
            return .ratingLowestFirst
            
        case 4?:
            return .distanceNearestFirst
            
        case 5?:
            return .sizeLargestFirst
            
        case 6?:
            return .sizeSmallestFirst

            
        default:
            return .distanceNearestFirst
        }
    }
    
    //MARK: - Custom Method's
     func getSortType(index : Int?) -> AcademySortTypeField {
     
         switch index {
             
         case 0?:
             return .priceLowestToHighest
             
         case 1?:
             return .priceHighestToLowest
             
         case 2?:
             return .distanceNearestFirst
  
             
         default:
             return .distanceNearestFirst
         }
     }
    
    //MARK: -
    @IBAction func actionApplyFilter(_ sender: UIButton) {
        
        if isFromAcademy{
            
            delegate?.applyAcademySort(type: getSortType(index: self.selectedIndex))
            
        }else{
            
            delegate?.applyFieldsSort(type : getSortType(index: self.selectedIndex))
            
        }
        popVC()
        
    }
}

