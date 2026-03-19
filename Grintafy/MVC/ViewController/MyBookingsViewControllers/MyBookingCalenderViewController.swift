//
//  MyBookingCalenderViewController.swift
//  Grintafy
//
//  Created by OSX on 23/12/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class MyBookingCalenderViewController: BaseViewController , myBookingTableViewCellDelegate , UpComingBookingViewControllerDelegate , fieldRatingViewControllerDelegate {
      
    
    //MARK: -  IBOutlet
    @IBOutlet weak var lcHeightConstraintCalender: NSLayoutConstraint!
    @IBOutlet weak var textFieldMyBookingDates: UITextField!
    @IBOutlet weak var lblMonth: UILabel!
    @IBOutlet weak var scrollViewMyBooking: UIScrollView!
    
    @IBOutlet fileprivate weak var koyomi: Koyomi!
    
    
    @IBOutlet var btnCalenderMonthCollection: [UIButton]!
    
    @IBOutlet weak var btnDownArrow : UIButton!
    @IBOutlet weak var tablViewMyBookingListing: UITableView!
    @IBOutlet weak var tableViewHeaderGame: UIView!
    @IBOutlet weak var vwHeader: UIView!

    //MARK: - Property
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var arrMyBookingListing = [MyBookingsList]()
    
    var myBookingDataSource : TableViewDataSource?
    
    
    var BookingDateTypeSelectedIndex : Int = 0
    
    var month  = String()
    var year   = String()
    
    var arrAvailableDates : [GameDates]?
    var retainDate : Date?
    
    var monthYearEnglish : String?
    
    var isFromUpComingBooking = false
    
    //    var unavailableDate : [Any]?
    //    var selectedIndexPathSlot  = IndexPath(row: 0, section: 1)
    //    var isFromDiscoverTab = false
    //    var isFromPickup = false
    
    
    fileprivate let invalidPeriodLength = 90
    
    // MARK: - Property Passed To Forwad Screen
    
    var bookingType : String?
    var arrayDates  = [String]()
    let disposeBag = DisposeBag()

    //MARK: - ViewController LifeeCycle

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        btnViewAllCreated.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
//        btnViewAllPlayed.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
//
        
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (lblMonth.rx.textColor))

            .disposed(by: self.disposeBag)

        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        self.initialSetUp()
        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    override func viewWillLayoutSubviews() {
        
        super.viewWillLayoutSubviews()
        
        DispatchQueue.main.async {
            
            if L102Language.isRTL {
                
                self.koyomi.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                self.changeButtonImageAlignment(btns: [self.btnDownArrow])
                self.textFieldMyBookingDates.textAlignment = .left
                
                for btn in self.btnCalenderMonthCollection {
                    btn.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                }
            } else {
                
                self.textFieldMyBookingDates.textAlignment = .right
            }
        }
    }
    
    
    //MARK: - InitailSetUp
    func initialSetUp () {
        
        self.textFieldMyBookingDates.text = L102Language.isRTL ? Arrays.bookingCalenderTypeArabic.get()[0] : Arrays.bookingCalenderType.get()[0]
        bookingType = self.textFieldMyBookingDates.text
        lcHeightConstraintCalender.constant = Screen.WIDTH - 32.0
        
        let Year = Date().dateToString(format: "yyyy")
        let month = L102Language.isRTL ?  Date().dateToStringArabic(format:  "MMMM") : Date().dateToString(format: "MMM")
//
        let date = month + ", " + Year
        lblMonth.text  = date
//
        monthYearEnglish = Date().dateToString(format: "MMM , yyyy")
        setMonthYearParamter(date: Date().dateToString(format: "MMM , yyyy"))
        apiMyBookingCalender()

        self.configureCalender()
        self.configureMyBookingTable()
        
    }
    
    //MARK:- Configure MyBooking TableView
    func configureMyBookingTable() {
        
        myBookingDataSource = TableViewDataSource.init(items: arrMyBookingListing , tableView: tablViewMyBookingListing, cellIdentifier: CellIdentifiers.MyBookingTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            guard let model = item as? MyBookingsList else {return}
            guard let isUpComing = model.isUpcoming else {return}
            
            let cell = cell as? MyBookingTableViewCell
            cell?.item = item as? MyBookingsList
            cell?.delegate = self
            
//            if(self.myBookingDataSource?.items?.count != 0) {
//                self.tableViewHeaderGame.frame.size.height = 0.0
//            }
            
            let isPastBooking = !isUpComing
            
            cell?.imgMyBooking.cornerSides = (isPastBooking || !(^model.isApproved)) ? [.topLeft, .topRight] : [ .topLeft, .bottomLeft, .bottomRight , .topRight]
            cell?.indexPath = indexpath
            cell?.viewReview.isHidden =  isPastBooking  ? false : true
//
            if isPastBooking  {
                
                if let item = item as? MyBookingsList{
                    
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
                    
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "حجزك غير مؤكد، بانتظار موافقة صاحب الملعب" : "Booking is not approved yet.".localized , type: .info)
                } else {

                    guard let isUpComing = model.isUpcoming else {return}
                    self?.openMyBookingDetail (modelData : model , isPast : !isUpComing)
                }
            }
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tablViewMyBookingListing.delegate   = myBookingDataSource
        tablViewMyBookingListing.dataSource = myBookingDataSource
    }
    
    //MARK: - MyBookingResultsViewControllerDelegate
    func openMyBookingDetail (modelData : MyBookingsList? , isPast : Bool) {
        
        let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
        vc.bookingData = modelData
        vc.isPast = isPast
        vc.delegate = self
        self.pushVC(vc)
    }
    
    
    func openFieldRatingVc (isFromMyBooking : Bool? ,model : MyBookingsList?) {
        
        let vc = StoryboardScene.MyGames.fieldRatingViewController.instantiate()
        vc.isFromMyBooking = true
        vc.delegate = self
        vc.bookingModel = model
        
        pushVC(vc)
    }
    
    //MARK: - GameType
    func getBookingTypeForListing () -> String {
        
        switch self.BookingDateTypeSelectedIndex {
            
        case 0 :
            return "1"
            
        case 1 :
            return "0"
            
        default:
            return "1"
        }
    }
    
    //MARK : - Configure CalenderView
    func configureCalender () {
        
//        koyomi.circularViewDiameter = 0.2
//        koyomi.calendarDelegate = self
//        koyomi.inset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
//        koyomi.weeks = ("weekday.sun".localized, "weekday.mon".localized, "weekday.tue".localized, "weekday.wed".localized, "weekday.thu".localized, "weekday.fri".localized, "weekday.sat".localized)
//        koyomi.style = AppMode.isDarkMode ? .deepBlack : .monotone
//        koyomi.dayPosition = .center
//        koyomi.selectionMode = .single(style: .background)
//        koyomi.selectedStyleColor = UIColor.black
//        koyomi.isGameCalender = true
//        koyomi.myTextColor = UIColor.red
//        koyomi
//            .setDayFont(size: 14)
//            .setWeekFont(size: 14)
//        koyomi.sectionSeparatorColor = UIColor.clear
        
        
        koyomi.circularViewDiameter = 0.2
        koyomi.calendarDelegate = self
        koyomi.inset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
//        koyomi.weeks = ("Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat")
        
        koyomi.weeks = ("weekday.sun".localized, "weekday.mon".localized, "weekday.tue".localized, "weekday.wed".localized, "weekday.thu".localized, "weekday.fri".localized, "weekday.sat".localized)
        
        koyomi.style = AppMode.isDarkMode ? .deepBlack : .monotone
        koyomi.dayPosition = .center
        koyomi.isFromBookAField = false
        koyomi.isGameCalender = true
        koyomi.selectionMode = .single(style: .background)
        koyomi.selectedStyleColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        koyomi.myTextColor = UIColor.lightGray
        koyomi
            .setDayFont(size: 14)
            .setWeekFont(size: 14)
    }
    
    //MARK: - Method's
    func setMonthYearParamter  (date : String) {
        
        month = date.components(separatedBy: " , ")[0]
        year  = date.components(separatedBy: " , ")[1]
    }
    
    func configurePickerViews(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = (textField == self.textFieldMyBookingDates) ? array[BookingDateTypeSelectedIndex] : array[0]
        self.pickerView.selectRow(textField == self.textFieldMyBookingDates ? BookingDateTypeSelectedIndex : 0, inComponent: 0, animated: false)
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            
            textField?.text = array[index]
            self?.BookingDateTypeSelectedIndex = index
            self?.apiMyBookingCalender()
            self?.resetAllCalender ()
        })
    }
    
    //MARK: - Reset Screen Data
    func resetAllCalender () {
        
        self.koyomi.maintainSelectedDate = [Date]()
        self.koyomi.unselectAll()
        self.koyomi.reloadData()
        
        self.arrMyBookingListing = [MyBookingsList]()
        self.myBookingDataSource?.items = self.arrMyBookingListing
        self.arrayDates = []
        self.tablViewMyBookingListing.reloadData()
        self.setTableViewBgView()
    }
    
 
    
    // MARK: -  apiMyGameCalender
    func apiMyBookingCalender () {
        
        let arr = Arrays.month.get()
        let monthIndex = arr.index(of: self.month)?.toDouble
        let year = self.year.toDouble()?.abs
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: MyBookingsEndPoint.myBookingCalender(offset: String(format:"%i", dateOffset) , isUpcoming: getBookingTypeForListing() , month: monthIndex , year: year) , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let year = self?.year else {return}
                guard let month = self?.month else {return}
                guard  let index = monthIndex?.toInt else {return}
                
                let month1 = L102Language.isRTL ? Arrays.monthArabic.get()[index]   : month
                
                self?.lblMonth.text = ^month1 + " , " + year
                
                guard let responses =  responseValue as? MyGameCalenderModel else {return} // equal as MyBookingCalenderModel
                
                self?.arrAvailableDates = responses.data
                
                self?.removeDotInDateString()
                
                if let arr = self?.arrAvailableDates {
                    
                    self?.koyomi.availableGameDates = arr
                    self?.lblMonth.text = ^month1 + " , " + year
                    self?.koyomi.reloadData()
                    
//                    if self?.isFromUpComingBooking == true {
//                        self?.apiBookingOnDate()
//                    }
                }
                
            case.failure(let str, let msg):
                self?.koyomi.display(in: .current)
                self?.setMonthYearParamter(date: ^self?.monthYearEnglish)
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: true)
    }
    
    func apiBookingOnDate () {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: MyBookingsEndPoint.getBookingOndate(offset: String(format:"%i", dateOffset), isUpcoming: self.getBookingTypeForListing() , date: arrayDates[0]) , completion: {
            
            [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue as? MyBookingCalenderListingModel else { return }
                
                self?.myBookingDataSource?.items = []
                self?.myBookingDataSource?.items = response.data
                self?.tablViewMyBookingListing.reloadData()
                self?.setScrollViewOffset()
                self?.setTableViewBgView()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func removeDotInDateString () {
        
        if let arr = self.arrAvailableDates {
            
            for dateModel in arr {
                
                let date = dateModel.date?.toDouble()
                dateModel.date = date?.clean
            }
        }
    }

    //MARK : - button's Action
    @IBAction func actionDropDowns(_ sender: UIButton) {
        
        self.configurePickerViews(array: L102Language.isRTL ? Arrays.bookingCalenderTypeArabic.get() : Arrays.bookingCalenderType.get(),  textField: self.textFieldMyBookingDates)
    }
    
    @IBAction func actionPreviousAndNextMonth(_ sender: UIButton) {
        
        let month : MonthType  = {
            
            switch sender.tag {
            case 1:
                return .previous
                
            default:
                return .next
            }
        }()
        
        koyomi.display(in: month)
    }
    
    
    //  MARK: - setScrollViewOffset
    func setScrollViewOffset () {
        
        if (arrayDates.count != 0) {
            
            var offset = scrollViewMyBooking.contentOffset
            offset.y = scrollViewMyBooking.contentSize.height + scrollViewMyBooking.contentInset.bottom - scrollViewMyBooking.bounds.size.height
            scrollViewMyBooking.setContentOffset(offset, animated: true)
        }
    }
    
    //MARK: -  MyBookingResultsViewControllerDelegate
    func openRatingFieldVc (model : MyBookingsList?) {
        self.openFieldRatingVc(isFromMyBooking : true , model : model)
    }
}

extension MyBookingCalenderViewController : KoyomiDelegate {
    
    // MARK : - API's GetAvailable Slot &&  Koyomi Delegate Function
    func koyomi(_ koyomi: Koyomi, didSelect date: Date?, forItemAt indexPath: IndexPath, completion: @escaping (Bool) -> ()) {
        
        self.setUpCalenderDates(date : date)
        self.setTableViewBgView()
        
        if (arrayDates.count == 0) {
            
            completion(true)
            
        } else {
            
            let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
            
            APIManager.shared.request(with: MyBookingsEndPoint.getBookingOndate(offset: String(format:"%i", dateOffset), isUpcoming: self.getBookingTypeForListing() , date: arrayDates[0]) , completion: {
                
                [weak self] (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    
                    guard let response = responseValue as? MyBookingCalenderListingModel else { return }
                    
                    self?.myBookingDataSource?.items = []
                    self?.myBookingDataSource?.items = response.data
                    self?.tablViewMyBookingListing.reloadData()
                    self?.setScrollViewOffset()
                    self?.setTableViewBgView()
                    
                    completion(true)
                    
                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                    completion(false)
                    }
                }, loader: true)
        }
    }
    
    func koyomi(_ koyomi: Koyomi, currentDateString dateString: String) {
        
        let arr = dateString.components(separatedBy: "/")
        
        let month = Arrays.month.get()[arr[0].toInt()! - 1]
        let date = month + " , " + arr[1]
        
        monthYearEnglish = date
        lblMonth.text = date
        
        if L102Language.isRTL {
            let monthInArabic =  Arrays.monthArabic.get()[arr[0].toInt()! - 1]
            lblMonth.text = monthInArabic + " , " + arr[1]
        }
        
        setMonthYearParamter(date: date)
        self.apiMyBookingCalender()
    }
    
    func koyomi(_ koyomi: Koyomi, shouldSelectDates date: Date?, to toDate: Date?, withPeriodLength length: Int) -> Bool {
        if length > invalidPeriodLength {
            print("More than \(invalidPeriodLength) days are invalid period.")
            return false
        }
        return true
    }
    
    
    // Calender Dates Validation
    func setUpCalenderDates (date : Date?) {
        
        guard let milliSecond = date?.millisecondsSince1970 else {return }
        
        let finalDate = milliSecond + Double(NSTimeZone.local.secondsFromGMT() * 1000)
        let date = finalDate.abs.toString
        
        arrayDates = []             // One Time
        arrayDates.append(date)
    }
    
    // Empty TableView Handling
    func setTableViewBgView () {
        
        if (arrayDates.count == 0) {
            
            self.tablViewMyBookingListing.tableHeaderView = self.tableViewHeaderGame
            self.tablViewMyBookingListing.tableHeaderView?.frame = .init(x: 0, y: 0, w: self.view.frame.width, h: 100)
            self.myBookingDataSource?.items = []
            self.tablViewMyBookingListing.reloadData()
            
        } else {
            self.tablViewMyBookingListing.tableHeaderView = nil
        }
    }
    
    //MARK: - UpComingBookingViewControllerDelegate
    func updatedBookingFieldData() {
        
        self.resetAllCalender()
        self.apiMyBookingCalender()
        NotificationCenter.default.post(name: .RefreshMyBookingScreen, object : nil , userInfo: nil)
    }
    
    func UpdateBookingModel() {
        
        self.resetAllCalender()
        self.apiMyBookingCalender()
        NotificationCenter.default.post(name: .RefreshMyBookingScreen, object : nil , userInfo: nil)
    }


}




