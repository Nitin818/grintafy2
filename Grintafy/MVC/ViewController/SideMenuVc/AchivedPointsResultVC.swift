//
//  AchivedPointsResultVC.swift
//  Grintafy
//
//  Created by admin on 01/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit
import PullToRefreshKit
import EZSwiftExtensions

protocol AchivedPointsResultVCDelegate {
    
    func openMyBookingDetail (modelData : MyBookingsList? , isPast : Bool)
    func openFieldRatingVc (isFromMyBooking : Bool? ,model : MyBookingsList?)
    func updateBookingListModel()
    
}

enum PointType {
    case All
    case Earned
    case Used
}

class AchivedPointsResultVC: BaseViewController , myBookingTableViewCellDelegate  {
    
    //MARK: - Outlets
    @IBOutlet weak var imageViewPlaceholder: UIImageView!
    @IBOutlet weak var tblViewMyBooking: UITableView!
    @IBOutlet weak var viewBackgroundPlaceHolder: UIView!
    @IBOutlet weak var lblPlaceholderText: UILabel!
    @IBOutlet weak var btnDiscoverField: UIButton!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblPageTitle: UILabel!
    @IBOutlet weak var btn_back: UIButton!

    //MARK: - Properties
    
    var isLoadingList = false
    var totalCount = 10
    var pageNo = 1
    var listFetchedOnce = false
    var myBookingDataSource : TableViewDataSource?
    var pointType: PointType = .All
    var arrMyBookings = [Any]()
    var delegate : AchivedPointsResultVCDelegate?
    var playerId:String?
    
    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
//        self.headerRefresh()
        
        self.tblViewMyBooking.dataSource = self
        self.tblViewMyBooking.delegate = self
        self.tblViewMyBooking.tableFooterView = UIView()
        
        imageViewPlaceholder.image = AppMode.isDarkMode ? UIImage(named: "ic_no_booking") : UIImage(named: "ic_ph_field")
        
        btnDiscoverField.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        
        btnDiscoverField.isHidden = true
        
        lblPlaceholderText.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
//        configureMyBookingTable()
        self.viewBackgroundPlaceHolder.isHidden = true
        
        if L102Language.isRTL {
            btn_back.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        updatedListOneTime()
    }
    
    
    //MARK: - APIs
    func apiGetPointList() {
        
        APIManager.shared.request(with: LoginEndpoint.getAchievedPoints(pageNo: pageNo, playerId: playerId), completion:  { [weak self] (response) in
//            self?.shouldShowLoader = false
            self?.handlePointListApi(response: response)
            
        }, loader: false)
    }
    
    func handlePointListApi(response: Response) {
        switch response {
        case .success(let responseValue):
            guard let responses = responseValue as? AchievedPointsModel else {return}
            guard let model = responses.data else {return}
            
            let ttlPoints = (^model.points > 1000) ? "\(Double(^model.points) / 1000)" + "k".localized : "\(^model.points)"
            
            self.lblPageTitle.text = "\(ttlPoints) " + "points".localized
//            self.lblPageTitle.text = "\(^model.points) " + "points".localized
            self.totalCount = ^model.count
     
            guard let allPoints = model.achievements else {
                tblViewMyBooking.setFooterNoMoreData()
                return
            }

            if !listFetchedOnce {
                self.arrMyBookings = allPoints
                listFetchedOnce = true
                self.isLoadingList = false
            } else {
                self.arrMyBookings += allPoints
                listFetchedOnce = true
                self.isLoadingList = false
            }
            
            
//            if self.pointType == .Used {
//                self.arrMyBookings.removeAll()
//            }
            
            if self.arrMyBookings.count == 0 {
                self.setupEmptySearchHeader()
            }
            
        
            self.tblViewMyBooking.reloadData()
      
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    //MARK: -  Header Refresh
    func headerRefresh () {
        
        let header = ElasticRefreshHeader()
        _ = tblViewMyBooking.setUpHeaderRefresh(header) { [weak self] in
            NotificationCenter.default.post(name: .refreshMyBookingScreen , object: nil , userInfo: nil)
        }
    }
    
    
    //MARK:- Configure MyBooking TableView
    
//    func configureMyBookingTable() {
//
//        tblViewMyBooking.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 8, right: 0)
//
//        myBookingDataSource = TableViewDataSource.init(items: arrMyBookings , tableView: tblViewMyBooking, cellIdentifier: CellIdentifiers.AchievedPointsTableCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
//
//            let item = item as? PointAchievements
//            let cell = cell as? AchievedPointsTableCell
//
//            cell?.lblTitle.text = item?.achievementId?.description
//            cell?.lblPoints.text = "\(/item?.points)" + "pts.".localized
//
//            let dt = item?.createdOn?.stringToFullDateFormat()
//            cell?.lblDate.text = dt?.dateToString(format: "MMM dd, yyyy · hh:mm a")
//
//            cell?.imgView.image = UIImage(named: "ic_ArrowEarned")
//
////            if self?.pointType == PointType.All {
////                if (indexpath?.row ?? 0) % 2 == 0 {
////                    cell?.imgView.image = UIImage(named: "ic_ArrowEarned")
////                } else {
////                    cell?.imgView.image = UIImage(named: "ic_arrowUsed")
////                }
//////                cell?.imgView.image = UIImage(named: "ic_ArrowEarned")
////            } else if self?.pointType == PointType.Earned {
////                cell?.imgView.image = UIImage(named: "ic_ArrowEarned")
////            } else {
////                cell?.imgView.image = UIImage(named: "ic_arrowUsed")
////            }
//
//            if L102Language.isRTL {
//                cell?.lblTitle.textAlignment = .right
//                cell?.lblPoints.textAlignment = .left
//                cell?.lblDate.text = dt?.dateToStringArabic(format: "MMM dd, yyyy · hh:mm a")
//            }
//
//
//        }, aRowSelectedListener: {[weak self] (indexPath, Cell) in
//
//
//        }, willDisplayCell: { (indexPath,cell,item) in
//
//            if /self.myBookingDataSource?.items?.count < /self.totalCount {
//                if indexPath.row == /self.myBookingDataSource?.items?.count - 1 && !(self.isLoadingList){
//                    self.pageNo += 1
//                    self.isLoadingList = true
//                    self.apiGetPointList()
//                }
//            }
//
//        }, viewforHeaderInSection: { (int) -> UIView? in
//            return nil
//        })
//
//        tblViewMyBooking.delegate   = myBookingDataSource
//        tblViewMyBooking.dataSource = myBookingDataSource
//    }
    
    func setupEmptySearchHeader() {
        
        if self.pointType == .All {
            
            lblPlaceholderText.text = L102Language.isRTL ? "لا توجد نقاط بعد" : "No points yet".localized
            
        } else if self.pointType == .Earned {
            
            lblPlaceholderText.text = L102Language.isRTL ? "لا توجد نقاط مكتسبة حتى الآن" : "No earned points yet".localized
            
        } else {
            
            lblPlaceholderText.text = L102Language.isRTL ? "لا توجد نقاط مستخدمة بعد" : "No used points yet".localized
        }
        
        self.myBookingDataSource?.items = []
        self.tblViewMyBooking.reloadData()
        
        tblViewMyBooking.isHidden = true
        viewBackgroundPlaceHolder.isHidden = false
    }
    
    //MARK: -  MyBookingResultsViewControllerDelegate
    func openRatingFieldVc (model : MyBookingsList?) {
        self.delegate?.openFieldRatingVc(isFromMyBooking : true , model : model)
    }
    
    //MARK: - btnAction Back
    @IBAction func actionBack(_ sender: UIButton) {
        self.popVC()
    }
    
    //MARK: - btnAction DiscoverFieldsbtnAction
    @IBAction func actionDiscoverField(_ sender: Any) {


    }
//
//    //Header Refresh for Table View for post request
//    func tableViewHeaderRefresh(_ table: UITableView?) {
//        let header = table?.setUpHeaderRefresh { [weak self] in
//            self?.tblViewMyBooking.resetFooterToDefault()
//            self?.apiGetPointList()
//
//            ez.dispatchDelay(0.8, closure: {
//                table?.endHeaderRefreshing()})
//        }
//        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//        header?.imageRenderingWithTintColor = true
//        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
//        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//    }
//
//    //Header Refresh for Table View for footer
//    func tableViewFooterRefresh(_ table: UITableView?) {
//
//        let footer = table?.setUpFooterRefresh { [weak self] in
//
//            if !(self?.arrMyBookings.isEmpty ?? true) {
//                self?.apiGetPointList()
//            }
//
//            ez.dispatchDelay(0.8, closure: {
//                self?.tableView?.endFooterRefreshing()})
//
//            }.SetUp { (footer) in
//                footer.setText("", mode: .pullToRefresh)
//                footer.setText("string.loading".localized, mode: .refreshing)
//                footer.setText("".localized, mode: .noMoreData)
//        }
//        footer?.refreshMode = .scroll
//        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//               footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
//               footer?.refreshMode = .scroll
//    }
    
    func updatedListOneTime(){
        if !listFetchedOnce {
//            self.arrMyBookings.removeAll()
            apiGetPointList()
        }
        
    }
}
extension AchivedPointsResultVC : UITableViewDelegate, UITableViewDataSource {
    //MARK:- TableView datasource and delegate methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.arrMyBookings.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.AchievedPointsTableCell.rawValue) as? AchievedPointsTableCell
       
        let item = self.arrMyBookings[indexPath.row] as? PointAchievements
        
        cell?.lblTitle.text = item?.achievementId?.description
        cell?.lblPoints.text = "\(^item?.points)" + "pts.".localized
        
        let dt = item?.createdOn?.stringToFullDateFormat()
        cell?.lblDate.text = dt?.dateToString(format: "MMM dd, yyyy · hh:mm a")
        
        cell?.imgView.image = UIImage(named: "ic_small_arrow_down")
        
        if L102Language.isRTL {
            cell?.lblTitle.textAlignment = .right
            cell?.lblPoints.textAlignment = .left
//                cell?.lblPoints.text = "pts.".localized + "\(/item?.points)"
            cell?.lblDate.text = dt?.dateToStringArabic(format: "MMM dd, yyyy · hh:mm a")
            cell?.imgView.transform = CGAffineTransform(scaleX: -1, y: 1)
        }

        return cell!
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if ^self.arrMyBookings.count < ^self.totalCount {
            if indexPath.row == ^self.arrMyBookings.count - 1 && !(self.isLoadingList){
                self.pageNo += 1
                self.isLoadingList = true
                self.apiGetPointList()
            }
        }
    }
    
}
