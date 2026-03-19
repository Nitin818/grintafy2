//
//  MyBookingViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 05/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit
import EZSwiftExtensions

protocol MyBookingResultsViewControllerDelegate {
    
    func openMyBookingDetail (modelData : MyBookingsList? , isPast : Bool)
    func openFieldRatingVc (isFromMyBooking : Bool? ,model : MyBookingsList?)
    func updateBookingListModel()
    
}

class MyBookingResultsViewController: BaseViewController , myBookingTableViewCellDelegate  {

    //MARK: - Outlets
    @IBOutlet weak var imageViewPlaceholder: UIImageView!
    @IBOutlet weak var tblViewMyBooking: UITableView!
    @IBOutlet weak var viewHeaderTblBooking: UIView!
    @IBOutlet weak var viewBackgroundPlaceHolder: UIView!
    @IBOutlet weak var lblPlaceholderText: UILabel!
    @IBOutlet weak var btnDiscoverField: UIButton!

    //MARK: - Properties
    
    var myBookingDataSource : TableViewDataSource?
    var isPastBooking = false
    var arrMyBookings = [Any]()
    
    var delegate : MyBookingResultsViewControllerDelegate?
    
    
    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        self.headerRefresh()
        
        imageViewPlaceholder.image = AppMode.isDarkMode ? UIImage(named: "ic_no_booking") : UIImage(named: "ic_ph_field")
        
        btnDiscoverField.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        lblPlaceholderText.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        configureMyBookingTable()
        self.viewHeaderTblBooking.frame.size.height = 0.0
        self.viewBackgroundPlaceHolder.isHidden = true
        
        if L102Language.isRTL {
            
        }
    }
    
    
    //MARK: - Api's Cancel Booking in case of payOnSite before request approved
    func apiCancelBooking (model: MyBookingsList? , indexPath : IndexPath?) {
        
        guard let index = indexPath?.row else {return}
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: MyBookingsEndPoint.cancelBooking(bookingId: model?._id, isRefund: "false", date: model?.date, offset: String(format:"%i", dateOffset) ), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                self?.arrMyBookings.remove(at: index)
                self?.myBookingDataSource?.items?.remove(at: index)
                self?.tblViewMyBooking.reloadData()
                self?.delegate?.updateBookingListModel()
                
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: -  Header Refresh
    func headerRefresh () {
        
        let header = ElasticRefreshHeader()
        _ = tblViewMyBooking.setUpHeaderRefresh(header) { [weak self] in
            NotificationCenter.default.post(name: .refreshMyBookingScreen , object: nil , userInfo: nil)
        }
    }
    
    
    //MARK:- Configure MyBooking TableView
    
    func configureMyBookingTable() {
        
        tblViewMyBooking.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 8, right: 0)
        
        myBookingDataSource = TableViewDataSource.init(items: arrMyBookings , tableView: tblViewMyBooking, cellIdentifier: CellIdentifiers.MyBookingTableViewCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let item = item as? MyBookingsList
            let cell = cell as? MyBookingTableViewCell
            cell?.item = item
            cell?.delegate = self
            
            if(self?.myBookingDataSource?.items?.count != 0) {
                self?.viewHeaderTblBooking.frame.size.height = 0.0
            }
            
            cell?.imgMyBooking.cornerSides = (self?.isPastBooking == true || !(item?.isApproved ?? false)) ? [.topLeft, .topRight] : [ .topLeft, .bottomLeft, .bottomRight , .topRight]
            cell?.indexPath = indexpath
            
            cell?.viewReview.isHidden =  self?.isPastBooking == true ? false : true
            
            if ^self?.isPastBooking {
            
                if let item = item {
                
                    if let rating = item.rating {
                    
                        cell?.btnRatingButton.isHidden = true
                        cell?.ratingViewField.value = CGFloat(^rating.rating)
                        
                        cell?.lblRating.text = String(format : "%.1f" , ^rating.rating)
                        cell?.lblReview.text = rating.review
                        
                    }else {
                        cell?.btnRatingButton.isHidden = false
                    }
                }
                
                cell?.subViewUnderProcess.isHidden = true
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, Cell) in
            
            if let model = self?.myBookingDataSource?.items?[indexPath.row] as? MyBookingsList {
                
                if model.isApproved == false  {
                    
//                    Alerts.shared.showAlertWithActionBlock(title: Alert.alert.getLocalised(), message: "alertCancelBooking".localized, actionTitle: "string.Done".localized, viewController:  self! , action1: {
//                        self?.apiCancelBooking(model: model, indexPath: indexPath)
//                    })
                    Alerts.shared.showConfirmationAlertWithActionBlock(title: "alertCancelBooking".localized, message: "", actionTitleYes: L102Language.isRTL ? "نعم" : "Yes".localized, actionTitleNo: L102Language.isRTL ? "لا" : "No".localized, viewController: self!, actionYes: {
                        
                            self?.apiCancelBooking(model: model, indexPath: indexPath)
                        
                    }, actionNo: {
                    
                    })
                    
//                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "حجزك غير مؤكد، بانتظار موافقة صاحب الملعب" : "Booking is not approved yet." , type: .info)
                    
                } else {
                    guard let isValue = self?.isPastBooking else {return}
                    self?.delegate?.openMyBookingDetail(modelData: model , isPast : isValue)
                }
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tblViewMyBooking.delegate   = myBookingDataSource
        tblViewMyBooking.dataSource = myBookingDataSource
    }
    
    func setupEmptySearchHeader() {
        
        if isPastBooking {
            
            lblPlaceholderText.text = L102Language.isRTL ? "لا يوجد حجوزات قديمه" : "No past bookings yet".localized
            
        } else {
            
            lblPlaceholderText.text = L102Language.isRTL ? "هنا تجد حجوزات ملاعبك! جميع حجوزات الملاعب الخاصه بك تظهر هنا" : "No bookings made yet".localized
        }
        
        self.viewHeaderTblBooking.frame.size.height = 0.0 // phase - 1
        self.myBookingDataSource?.items = []
        self.tblViewMyBooking.reloadData()
        
        tblViewMyBooking.isHidden = true
        viewBackgroundPlaceHolder.isHidden = false
    }
    
    //MARK: -  MyBookingResultsViewControllerDelegate
    func openRatingFieldVc (model : MyBookingsList?) {
        self.delegate?.openFieldRatingVc(isFromMyBooking : true , model : model)
    }
    
    //MARK: - btnAction DiscoverFieldsbtnAction
    @IBAction func actionDiscoverField(_ sender: Any) {
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()

        if UserSingleton.shared.isWorkOutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else if UserSingleton.shared.isWorkOutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
        //          if isWorkoutEnabled{
        //                  vc.selectedIndex = 3
        //              }else{
        //                  vc.selectedIndex = 2
        //              }
        vc.isWorkoutEnabled = UserSingleton.shared.isWorkOutEnabled
        ez.topMostVC?.pushVC(vc)
        
//        vc.isGames = false
//        vc.selectedIndex = 1
//        ez.topMostVC?.pushVC(vc)
    }
    
    
}
