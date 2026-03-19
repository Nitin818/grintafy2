//
//  ManagePaymentViewController.swift
//  Grintafy
//
//  Created by OSX on 07/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class ManagePaymentViewController: BaseViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var tableViewManagePayment: UITableView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblTitle: UILabel!

    
    //MARK: - Variable
    
    var arrDataSource = [ManagePaymentData]()
    var ManagePaymentDataSource : TableViewDataSource?

    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        apiManagePayment()
        configureManagePaymentTableView()
    }

    let disposeBag = DisposeBag()
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.tableBackgroundColor }, to: (tableViewManagePayment.rx.backgroundColor))
            .disposed(by: self.disposeBag)

    }

    func apiManagePayment() {
        
        APIManager.shared.request(with: HomeEndPoint.managePayment, completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? ManagePaymentModel else {return}
                guard let arr = model.data else {return}

                self?.arrDataSource = arr
                self?.ManagePaymentDataSource?.items = arr
                self?.setTableViewBgView()
                self?.tableViewManagePayment.reloadData()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: true)
        
    }

    
    //MARK: - configureManagePaymentTableView
    
    func configureManagePaymentTableView () {
    
        ManagePaymentDataSource = TableViewDataSource.init(items: arrDataSource , tableView: tableViewManagePayment, cellIdentifier: CellIdentifiers.ManagePaymentTableCell.rawValue, configureCellBlock: {(cell, item, indexpath) in
            
            let cell = cell as? ManagePaymentTableCell
            cell?.model = item as? ManagePaymentData
            
            themeService.rx
                .bind({ $0.cellBackgroundColor }, to: (cell?.rx.backgroundColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblBookingType.rx.textColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblPaymentMode.rx.textColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblBookingTypeTitle.rx.textColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblPaymentModeTitle.rx.textColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblAmount.rx.textColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblDateTime.rx.textColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblFieldName.rx.textColor)!)
                .bind({ $0.editProfileButtonBackgroundColor }, to: (cell?.lblBookingStatus.rx.textColor)!)
                .disposed(by: self.disposeBag)

            
        }, aRowSelectedListener: { (indexPath, cell) in
            
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewManagePayment.delegate = ManagePaymentDataSource
        tableViewManagePayment.dataSource = ManagePaymentDataSource
    }
    
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (arrDataSource.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            
            emptyLabel.textColor = .darkGray
            
            emptyLabel.textAlignment = .center
            self.tableViewManagePayment.backgroundView = emptyLabel
            
            self.ManagePaymentDataSource?.items = []
            self.tableViewManagePayment.reloadData()
            
        } else {
            
            self.tableViewManagePayment.backgroundView = nil
        }
    }


}
