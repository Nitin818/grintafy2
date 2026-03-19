//
//  RatingByPeopleViewController.swift
//  Grintafy
//
//  Created by OSX on 21/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


enum RatingListType {
    case players
    case gLive
}

class RatingByPeopleViewController: BaseViewController {
    
    @IBOutlet weak var ratingByPeopleTblView: UITableView! {
        didSet {
            //setupHeaderRefresh()
            setupFooterRefresh()
        }
    }
    @IBOutlet weak var vwHeader: UIView!

    //MARK: - Properties
    var loadListType:RatingListType = .players
    var ratingByPeopleDataSource : TableViewDataSource?
    var arrRatingByPeople  = [RatedByData]()
    var isFromStats = false
    var playerId = ""
    var totalCount = 0
    var skip = 0
    var limit = 50
    let disposeBag = DisposeBag()
    

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }

    //MARK: - Life Cycle Function
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        initialSetup()
    }
    
    
    func initialSetup() {
        configureratingByListTable()
        if isFromStats{
            apiGetOrganiseRatedList(skip:0)
        }
        else{
            apiRatedByList()
        }
        
    }
    
    //MARK: - Setup Header Refresh
    func setupHeaderRefresh() {
        let headerRefreshView = DefaultRefreshHeader.header()
        
        ratingByPeopleTblView.configRefreshHeader(with: headerRefreshView, container: self) { [weak self] in
            guard let self = self else{return}
            if self.isFromStats{
                self.skip = 0
                self.apiGetOrganiseRatedList(skip:self.skip)
            }
            else{
                self.apiRatedByList()
            }
            
            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + .milliseconds(800), execute: { [weak self] in
                guard let self = self else { return}
                self.ratingByPeopleTblView.switchRefreshHeader(to: .normal(.success, 0.3))
            })
        }
    }
    
    //MARK: - Setup Footer Refresh
    func setupFooterRefresh() {
        let footerRefreshView = DefaultRefreshFooter.footer()
        footerRefreshView.setText("", mode: .scrollAndTapToRefresh)
        footerRefreshView.setText("", mode: .pullToRefresh)
        footerRefreshView.setText("", mode: .tapToRefresh)
        
        footerRefreshView.refreshMode = .scroll
        
        ratingByPeopleTblView.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            guard let self = self else { return }
            if self.isFromStats{
                if self.totalCount > self.skip{
                    self.skip += self.limit
                    self.apiGetOrganiseRatedList(skip:self.skip)
                }
            }
            else{
                self.apiRatedByList(ratingId: self.arrRatingByPeople.last?.ratingId)
            }
            //self?.apiRatedByList(ratingId: self?.arrRatingByPeople.last?.ratingId)
            /*DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + .milliseconds(800), execute: { [weak self] in
             self?.ratingByPeopleTblView.switchRefreshFooter(to: .normal)
             })*/
        }
        
    }
    
    //MARK: - Configure Table View
    func configureratingByListTable() {
        
        ratingByPeopleDataSource = TableViewDataSource.init(items:  arrRatingByPeople , tableView: ratingByPeopleTblView, cellIdentifier: CellIdentifiers.RatingByPeopleTableViewCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            guard let self = self else { return }
            let cell = cell as? RatingByPeopleTableViewCell
            cell?.viewStarsRating.tintColor = self.loadListType == .players ? RatingStarColor.red.colour : RatingStarColor.blue.colour
            cell?.item = item as? RatedByData
            
            cell?.imgPeople.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblNameRatingBy.rx.textColor)!))
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblRating.rx.textColor)!))
                .disposed(by: self.disposeBag)

            
            }, aRowSelectedListener: {[weak self] (indexPath, cell) in
                
                guard let self = self else { return }
                
                if self.isFromStats{
                    let vc = StoryboardScene.SideMenu.organiserRatingDetailViewControler.instantiate()
                    vc.ratingId = ^self.arrRatingByPeople[indexPath.row].id
                    vc.ratedByData = self.arrRatingByPeople[indexPath.row]
                    ez.topMostVC?.pushVC(vc)
                }
                else{
                    let model = self.arrRatingByPeople[indexPath.row]
                    
                    if self.loadListType == .players {
                        self.apiGetRatingByIndividual(ratingId : model.ratingId)
                    } else {
                        self.apiGetRatingByIndividualGLive(ratingId : model.ratingId, ratingById: model.ratedBy?._id)
                    }
                }
                
                
            }, willDisplayCell: { (indexPath,cell,item) in
                
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        ratingByPeopleTblView.delegate   = ratingByPeopleDataSource
        ratingByPeopleTblView.dataSource = ratingByPeopleDataSource
    }
    
    
    //MARK: - API Followers Following
    func apiRatedByList(ratingId: String? = nil) {
        APIManager.shared.request(with: loadRoute(ratingId: ratingId), completion:  { [weak self] (response) in
            guard let self = self else { return }
            
            switch response {
            case .success(let responseValue):
                
                guard let model = responseValue  as? RatedByListModel else {return}
                guard let ratedByList = model.data else {return}
                self.arrRatingByPeople = ratingId == nil ? ratedByList : (self.arrRatingByPeople + ratedByList)
                
                if ratedByList.count < 10 {
                    self.ratingByPeopleTblView.switchRefreshFooter(to: .removed)
                } else {
                    self.ratingByPeopleTblView.switchRefreshFooter(to: .normal)
                }
                
                self.ratingByPeopleDataSource?.items = self.arrRatingByPeople
                self.ratingByPeopleTblView.reloadData()
                self.setTableViewBgView()
                
            case.failure(let str, let msg):
                self.ratingByPeopleTblView.switchRefreshFooter(to: .normal)
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: ratingId == nil)
    }
    
    func apiGetOrganiseRatedList(skip:Int){
        APIManager.shared.request(with: GameEndPoint.getMyOrganizerRating(playerId: playerId, skip: skip, limit: limit), completion: { [weak self](response) in
            switch response{
            case .success(let responseValue):
                
                if let self = self{
                    guard let model = responseValue  as? RatedByListModel else {return}
                    guard let ratedByList = model.data else {return}
                    self.totalCount  = model.count ?? 0
                    self.arrRatingByPeople = self.skip == 0 ? ratedByList : self.arrRatingByPeople + ratedByList
                    if ratedByList.count < 10 {
                        self.ratingByPeopleTblView.switchRefreshFooter(to: .removed)
                    } else {
                        self.ratingByPeopleTblView.switchRefreshFooter(to: .normal)
                    }
                    
                    self.ratingByPeopleDataSource?.items = self.arrRatingByPeople
                    self.ratingByPeopleTblView.reloadData()
                    self.setTableViewBgView()
                }
            case .failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: true)
    }
    
    //MARK: - Load Route
    func loadRoute(ratingId: String?) -> Router {
        if loadListType == .players {
            return HomeEndPoint.ratedByListV2(ratingId: ratingId)
        } else {
            return GLiveEndPoint.ratedByList(ratingId: ratingId)
        }
    }
    
    
    // TableView Handling
    
    func setTableViewBgView () {
        
        if (arrRatingByPeople.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.textAlignment = .center
            self.ratingByPeopleTblView.backgroundView = emptyLabel
            
            self.ratingByPeopleDataSource?.items = []
            self.ratingByPeopleTblView.reloadData()
            
        }else {
            self.ratingByPeopleTblView.backgroundView = nil
        }
    }
    
    
    
}
