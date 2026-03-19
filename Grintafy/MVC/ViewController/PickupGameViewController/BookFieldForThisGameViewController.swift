//
//  BookFieldForThisGameViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 28/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import RxSwift
import RxCocoa

//MARK:- Delegate
protocol BookFieldForThisGameDelegate {
    
    func actionMyBookingsData(myBookingFieldData : GetMyBookingsData? )
    
}

class BookFieldForThisGameViewController: BaseViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var tblViewBookFieldForThisGame: UITableView!
    
    //MARK: - Properties
    var bookFieldForThisGameDataSource : TableViewDataSource?
    var arrBookFieldForThisGame = [GetMyBookingsData]()
    var delegate : BookFieldForThisGameDelegate?
    var pageNo : Double  = 1.0
    var selectedField = 0
    let disposeBag = DisposeBag()

    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureBookFieldForThisGameTable(arr : arrBookFieldForThisGame)
        self.footerRefresh()
        self.apiGetMyBookings(pageNo: 1.0)
        setUpTheme()
    }
    
    func setUpTheme() {
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }
    
    //MARK: - Configure MyGamesCreated TableView
    func configureBookFieldForThisGameTable(arr : [GetMyBookingsData]) {
        
        bookFieldForThisGameDataSource = TableViewDataSource.init(items: arr, tableView: tblViewBookFieldForThisGame, cellIdentifier: CellIdentifiers.BookFieldForThisGameTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath)
            in
            let cell = cell as? BookAFieldForthisGameTableViewCell
          //  cell?.viewIsCurrentlySelected.backgroundColor =  self.selectedField == indexpath?.row ? #colorLiteral(red: 0.297908932, green: 0.4074500203, blue: 0.2039215686, alpha: 1) : .clear
            cell?.item = item as? GetMyBookingsData
            
        }, aRowSelectedListener: { (indexPath, cell) in
            
            self.selectedField = indexPath.row
            self.delegate?.actionMyBookingsData(myBookingFieldData: self.arrBookFieldForThisGame[indexPath.row])
            self.popVC()

        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tblViewBookFieldForThisGame.delegate = bookFieldForThisGameDataSource
        tblViewBookFieldForThisGame.dataSource = bookFieldForThisGameDataSource
    }
    
    //MARK:- Api Function
    
    func apiGetMyBookings(pageNo : Double) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)

        APIManager.shared.request(with: GameEndPoint.getMyBookings(pageNo: pageNo, offset: String(format:"%i", dateOffset)), completion: {
            (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue as? GetMyBookingsModal else { return }
                guard let arr = response.data  else {return}
                
                if(^self.arrBookFieldForThisGame.count == 0) {
                    self.arrBookFieldForThisGame = arr
                    
                }else {
                    arr.forEach({ (element) in
                        self.arrBookFieldForThisGame.append(element)
                    })
                }
                self.bookFieldForThisGameDataSource?.items = self.arrBookFieldForThisGame
                self.tblViewBookFieldForThisGame.reloadData()
                self.setTableViewBgView ()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
        
    }
    
    //MARk:- Function Refresh footer
    
    func footerRefresh() {
        
        let footer = tblViewBookFieldForThisGame.setUpFooterRefresh { [weak self] in
            
            //MARK:- Change title pullToRefresh
            
            self?.pageNo += 1.0
            
            guard let page = self?.pageNo else {return}
            self?.apiGetMyBookings(pageNo: page)
            
            ez.dispatchDelay(0.8, closure: {
                self?.tblViewBookFieldForThisGame.endFooterRefreshing()
            })
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("", mode: .refreshing)
        }
        
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (arrBookFieldForThisGame.count == 0 && bookFieldForThisGameDataSource?.items?.count == 0 ) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = "NoBookingFound".localized
            emptyLabel.textAlignment = .center
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray

            self.tblViewBookFieldForThisGame.backgroundView = emptyLabel
            
            self.bookFieldForThisGameDataSource?.items = []
            self.tblViewBookFieldForThisGame.reloadData()
            
        }else {
            
            self.tblViewBookFieldForThisGame.backgroundView = nil
        }
    }

}


//MARK:- Button Actions
extension BookFieldForThisGameViewController {
    
    @IBAction func actnSelectField(_ sender: Any) {
    }
    
    @IBAction func actnBookNewField(_ sender: Any) {
    }
    
    
}
