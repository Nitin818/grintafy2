//  BookAFieldViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 25/07/17.
//  Copyright © 2017 com.example. All rights reserved.

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class BookAFieldViewController: BaseViewController {
    
    //MARK: -  IBOutlet
    @IBOutlet weak var lcHeightConstraintCalender: NSLayoutConstraint!
    @IBOutlet weak var lcHeightConstraintsBookTypeView: NSLayoutConstraint!
    
    @IBOutlet weak var textFieldBookingType: UITextField!
    @IBOutlet weak var textFieldRepetitionPeriod: UITextField!
    @IBOutlet weak var textFieldFrequencyOfBooking: UITextField!
    
    @IBOutlet weak var lblMonth: UILabel!
    
    @IBOutlet weak var scrollViewBooking: UIScrollView!
    @IBOutlet weak var collectionViewTimeSlots: UICollectionView!
    
    @IBOutlet fileprivate weak var koyomi: Koyomi!
    
    @IBOutlet weak var btnSlotsForGlive: UIButton!
    @IBOutlet weak var btnViewField: UIButton!
    @IBOutlet var btnDownArrowCollection: [UIButton]!
    @IBOutlet var btnCalenderMonthCollection: [UIButton]!
    @IBOutlet weak var vwHeader: UIView!

    //MARK: - Property
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var timeSlotDataSource  : CollectionViewDataSource?

    var bookingTypeSelectedIndex : Int = 0
    var repitionPeriodSelectedIndex : Int = 0
    var arrTimeSlots : [Any]?
    var unavailableDate : [Any]?
    
    var selectedIndexPathSlot  = IndexPath(row: 0, section: 1)
    var isFromDiscoverTab = false
    var isFromPickup = false
    var isRequiredToShowGliveSlots: Bool = false
    
    fileprivate let invalidPeriodLength = 90
    
    var fieldDetailModel : DescriptionData?
    var month  = String()
    var year   = String()
    
    var isToday = false
    
    //MARK: - Property Passed To Forwad Screen
    var bookingType : String?
    var frequency   : String?
    var Period      : String?
    
    var selectedTimeSlot : String?
    var arrayDates  = [String]()
    let disposeBag = DisposeBag()
    var promoCode:String?

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        btnViewAllCreated.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
//        btnViewAllPlayed.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
//
        btnSlotsForGlive.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        
//        themeService.rx
//            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.editProfileTextColor }, to: (lblMonth.rx.textColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnViewField.rx.backgroundColor))
//
//            .disposed(by: self.disposeBag)

        }

    //MARK: - ViewController lifeCycle
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()

        initialSetUp()
     //   btnSlotsForGlive.isHidden = !(isRequiredToShowGliveSlots || GLiveConstants.isGliveEnabled)
       // self.addBottomView()
    }

    override func viewWillLayoutSubviews() {
        
        super.viewWillLayoutSubviews()
        
        DispatchQueue.main.async { [weak self] in
            
            if L102Language.isRTL {
                
                self?.changeButtonImageAlignment(btns: (self?.btnDownArrowCollection)!)
                
                self?.koyomi.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                self?.textFieldBookingType.textAlignment = .left
                self?.textFieldRepetitionPeriod.textAlignment = .left
                self?.textFieldFrequencyOfBooking.textAlignment = .left
                
                for btn in (self?.btnCalenderMonthCollection)! {
                    
                    btn.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                }
            }
            
        }
    }

    
    //MARK: - InitailSetUp
    func initialSetUp () {
        
        self.textFieldBookingType.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        self.textFieldBookingType.text = L102Language.isRTL ? Arrays.bookingTypeArabic.get()[0] : Arrays.bookingType.get()[0]
        
        self.textFieldRepetitionPeriod.text   = L102Language.isRTL ? Arrays.repetitionPeriodArabic.get()[0] : Arrays.repetitionPeriod.get()[0]
        self.textFieldFrequencyOfBooking.text = Arrays.frequencyBookingWeekly.get()[0]
        
        bookingType = self.textFieldBookingType.text
        
        lcHeightConstraintsBookTypeView.constant = 0.0
        lcHeightConstraintCalender.constant = Screen.WIDTH - 32.0
        
        let Year = Date().dateToString(format: "yyyy")
        let month = L102Language.isRTL ?  Date().dateToStringArabic(format:  "MMMM") : Date().dateToString(format: "MMM")
        let date = month + ", " + Year
        
        lblMonth.text  = date

        setMonthYearParamter(date: Date().dateToString(format: "MMM , yyyy"))
        
        if (isFromDiscoverTab) {
            self.apiGetUnavailableSlots ()
           // self.btnViewField.setTitle("buttonTitle.selectBookingDates".localized, for: .normal)
        }

        self.configureCalender()
        self.configureCollectinViewSlots()
        self.setCollectionViewBgView()
    }
    
    //MARK: - Method's
    func setMonthYearParamter  (date : String) {
    
        month = date.components(separatedBy: " , ")[0]
        year  = date.components(separatedBy: " , ")[1]
    }
    
    func configurePickerViews(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = (textField == self.textFieldBookingType) ? array[bookingTypeSelectedIndex] : array[0]
        self.pickerView.selectRow(textField == self.textFieldBookingType ? bookingTypeSelectedIndex : 0, inComponent: 0, animated: false)
        
        self.apiGetAvailableSlot()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            
            textField?.text = array[index]
            
            if ( textField == self?.textFieldBookingType) {
                
              self?.bookingTypeSelectedIndex = index
              self?.lcHeightConstraintsBookTypeView.constant =  (index == 1 ) ? 145 : 0
                
              self?.koyomi.selectionMode = (index == 1) ? .multiple(style: .background) : .single(style: .background)
              self?.resetAllCalender()
              self?.view.layoutIfNeeded()
            }
            
            if textField == self?.textFieldRepetitionPeriod {
                self?.repitionPeriodSelectedIndex = index
            }
            
            if (textField == self?.textFieldFrequencyOfBooking || textField == self?.textFieldRepetitionPeriod) {
                self?.apiGetAvailableSlot()
            }
        })
    }
    
    //MARK: - Reset Screen Data
    
    func resetAllCalender () {
    
        self.selectedTimeSlot = ""
        self.koyomi.maintainSelectedDate = [Date]()
        self.koyomi.unselectAll()
        self.koyomi.reloadData()
        
        self.arrTimeSlots = [Any]()
        self.arrayDates = [String]()
        self.timeSlotDataSource?.items = self.arrTimeSlots
        self.collectionViewTimeSlots.reloadData()
        self.setCollectionViewBgView()
    }
    
    //MARK : - Configure CollectionView
    
    func configureCollectinViewSlots () {

        collectionViewTimeSlots.contentInset = UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 8)
    
        timeSlotDataSource = CollectionViewDataSource(items: arrTimeSlots, collectionView: collectionViewTimeSlots, cellIdentifier: CellIdentifiers.CollectionViewCellTimeSlot.rawValue, headerIdentifier: nil, cellHeight: 40, cellWidth: 90.0, configureCellBlock: { (cell, item, indexPath) in
            
            if let cell1 = cell as? CollectionViewCellTimeSlot , let data = item as? String , let IndexPaht1 = indexPath {
                
                cell1.configureCell(item: data , indexPath: IndexPaht1, selectedIndexPath: self.selectedIndexPathSlot , isFromDiscover : self.isFromDiscoverTab)
            }
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            self?.selectedIndexPathSlot = indexPath
            self?.selectedTimeSlot = self?.timeSlotDataSource?.items?[indexPath.row] as? String
            self?.collectionViewTimeSlots.reloadSections(IndexSet(integer: 0))
            
        }, willDisplayCell: nil, scrollViewDelegate: nil)
        
        collectionViewTimeSlots.delegate   = timeSlotDataSource
        collectionViewTimeSlots.dataSource = timeSlotDataSource
    }
    
    
    //MARK : - Configure CalenderView
    func configureCalender () {
        
       // koyomi.circularViewDiameter = 0.2
        koyomi.calendarDelegate = self
    //    koyomi.inset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
//        koyomi.weeks = ("Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat")
        
        koyomi.weeks = ("weekday.sun".localized, "weekday.mon".localized, "weekday.tue".localized, "weekday.wed".localized, "weekday.thu".localized, "weekday.fri".localized, "weekday.sat".localized)
        
        koyomi.style = AppMode.isDarkMode ? .deepBlack : .monotone
        koyomi.dayPosition = .center
        koyomi.isFromBookAField = !isFromDiscoverTab
        koyomi.selectionMode = .single(style: .circle)
        koyomi.selectedStyleColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        koyomi.myTextColor = UIColor.clear//AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        koyomi
            .setDayFont(size: 14)
            .setWeekFont(size: 14)
        
        
        /*
         dayBackgrondColor  = style.colors.dayBackgrond
         weekBackgrondColor = style.colors.weekBackgrond
         weekColor = style.colors.week
         weekdayColor = style.colors.weekday
         holidayColor = style.colors.holiday
         otherMonthColor = style.colors.otherMonth
         backgroundColor = UIColor.white
         sectionSeparator.backgroundColor = style.colors.separator
         */
    }
    
    //MARK: - get UnAvailable Slots
    
    func apiGetUnavailableSlots () {
        
        let arr = Arrays.month.get()
        let monthIndex = arr.index(of: self.month)?.toDouble
        let year = self.year.toDouble()?.abs
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        ez.runThisAfterDelay(seconds: 0.8) {
       
        APIManager.shared.request(with: BookAFieldEndPoint.unavailableDiscovery(fieldId: self.fieldDetailModel?._id,
                                                                                month: monthIndex,
                                                                                year: year,
                                                                                offset: String(format : "%i", dateOffset))  , completion: { (response) in
            
            switch response {
                
            case .success(let responseValue) :
                if  let dict = responseValue as? [String: Any] ,let dates = dict["data"] as? [String] {
                    self.unavailableDate = dates
                    self.koyomi.unAvailableDate = dates
                    self.koyomi.reloadData()
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        
        }, loader: true)
    }
    }
    
    func apiGetAvailableSlot () {
    
        let isReccurent = self.bookingTypeSelectedIndex == 1

//        let isReccurent   = self.textFieldBookingType.text == Arrays.bookingType.get()[1]
        let dateStringArray = self.convertArrayIntoJson(array: arrayDates)
        
        let router = BookAFieldEndPoint.getTimeSlot( date: dateStringArray ?? "" ,
                                                     bookingType: isReccurent ? Arrays.bookingType.get()[1].uppercased() : "ONE" ,
                                                     period : isReccurent ? Arrays.repetitionPeriod.get()[self.repitionPeriodSelectedIndex].uppercased() : nil ,
                                                     frequency : isReccurent ? self.textFieldFrequencyOfBooking.text : nil ,
                                                     fieldId : isFromDiscoverTab ? fieldDetailModel?._id : nil,
                                                     glive: btnSlotsForGlive.isSelected)
        APIManager.shared.request(with: router , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue as? AvailableSlotModel else { return }
                self?.selectedIndexPathSlot  = IndexPath(row: 0, section: 1)
                self?.timeSlotDataSource?.items = []
                self?.timeSlotDataSource?.items = response.data
                self?.collectionViewTimeSlots.reloadData()
                self?.setCollectionViewBgView()
                
                if(response.data?.count != 0) {
                    self?.selectedTimeSlot = response.data?[0]
                }
                
            case.failure(let str, let msg):
                self?.selectedTimeSlot = ""
                self?.arrTimeSlots = [Any]()
                self?.arrayDates = [String]()
                self?.textFieldFrequencyOfBooking.text = Arrays.frequencyBookingWeekly.get()[0]
                self?.timeSlotDataSource?.items = self?.arrTimeSlots
                self?.collectionViewTimeSlots.reloadData()
                self?.setCollectionViewBgView()
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
                
              }
            }, loader: false)
    }
    
    //MARK : - button's Action
    @IBAction func btnSlotsForGliveAction(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        apiGetAvailableSlot()
    }
    
    @IBAction func actionDropDowns(_ sender: UIButton) {
        
        let index = sender.tag
        
        switch index {
            
        case 1:
            if (isFromPickup) {
                
            } else {
                self.configurePickerViews(array: L102Language.isRTL ? Arrays.bookingTypeArabic.get() : Arrays.bookingType.get(),  textField: self.textFieldBookingType)
            }
            
        case 2:
            
            if repitionPeriodSelectedIndex == 0 {
            
                self.configurePickerViews(array: Arrays.frequencyBookingWeekly.get(), textField: self.textFieldFrequencyOfBooking)

            }else {
            
                self.configurePickerViews(array: Arrays.frequencyBookingMonthly.get(), textField: self.textFieldFrequencyOfBooking)
            }
            
            
        case 3:
            self.configurePickerViews(array: L102Language.isRTL ? Arrays.repetitionPeriodArabic.get() : Arrays.repetitionPeriod.get(), textField: self.textFieldRepetitionPeriod)
            
        default: break
        }
    }
    
    @IBAction func actionViewFields(_ sender: UIButton) {
        
        let isReccurent = bookingTypeSelectedIndex == 1
        
        if isFromDiscoverTab {
            
             if (selectedTimeSlot == nil ||  selectedTimeSlot == "" || arrayDates.count == 0){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "alert.selectDate&Slot".localized, type: .info)
           
             }else {
                
                let arr = self.filterTimeSlot(slots: [^self.selectedTimeSlot])
                if arr.count == 0 {
                    if self.isToday  {
                        return
                    }
                }
                
                let vc = StoryboardScene.BookAField.orderSummaryViewController.instantiate()
                vc.bookingDetail = (type : isReccurent ? Arrays.bookingType.get()[1]: "ONE" , dateArray : arrayDates , frequency :isReccurent ? self.textFieldFrequencyOfBooking.text : nil , period : isReccurent ? Arrays.repetitionPeriod.get()[self.repitionPeriodSelectedIndex].uppercased() : nil ,timeSlot : selectedTimeSlot)
                vc.fieldDetailModel = self.fieldDetailModel
                vc.PromoCode = self.promoCode
                pushVC(vc)
            }
            
        }else {
        
            if (selectedTimeSlot == nil  ||  selectedTimeSlot == "" || arrayDates.count == 0){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.selectDate&Slot".localized, type: .info)
            
            }else {
                
                let arr = self.filterTimeSlot(slots: [^self.selectedTimeSlot])
                
                if arr.count == 0 {
                    
                    if self.isToday  {
                        return
                    }
                }
            
                let vc = StoryboardScene.BookAField.fieldNewListDetailsViewController.instantiate()
                vc.isDiscoverFields = false
                vc.isGliveFilterEnabled = btnSlotsForGlive.isSelected
                vc.bookAFieldData = (type : isReccurent ? Arrays.bookingType.get()[1] : "ONE" , dateArray : arrayDates , frequency :isReccurent ? self.textFieldFrequencyOfBooking.text : nil , period : isReccurent ? Arrays.repetitionPeriod.get()[self.repitionPeriodSelectedIndex].uppercased() : nil ,timeSlot : selectedTimeSlot)
                pushVC(vc)
            }
        }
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
    
    
    //MARK: - setScrollViewOffset
    func setScrollViewOffset () {
    
        if (arrayDates.count != 0) {
        
            var offset = scrollViewBooking.contentOffset
            offset.y = scrollViewBooking.contentSize.height + scrollViewBooking.contentInset.bottom - scrollViewBooking.bounds.size.height
            scrollViewBooking.setContentOffset(offset, animated: true)
        }
    }
    
}

extension BookAFieldViewController: KoyomiDelegate {
    
    // MARK : - API's GetAvailable Slot &&  Koyomi Delegate Function
    func koyomi(_ koyomi: Koyomi, didSelect date: Date?, forItemAt indexPath: IndexPath, completion: @escaping (Bool) -> ()) {
        
        guard let date1 = date else {return}
        
        self.setUpCalenderDates(date : date)
        self.setCollectionViewBgView()

        if (arrayDates.count == 0) {
            completion(true)
            
        } else {
            
             let isReccurent =  self.bookingTypeSelectedIndex == 1
//             let isReccurent = self.textFieldBookingType.text == Arrays.bookingType.get()[1]
             let dateStringArray = self.convertArrayIntoJson(array: arrayDates)
            
            let router = BookAFieldEndPoint.getTimeSlot(date: dateStringArray ?? "",
                                                         bookingType: isReccurent ? Arrays.bookingType.get()[1].uppercased() : "ONE" ,
                                                         period : isReccurent ? Arrays.repetitionPeriod.get()[self.repitionPeriodSelectedIndex].uppercased() : nil,
                                                         frequency : isReccurent ? self.textFieldFrequencyOfBooking.text : nil ,
                                                         fieldId : isFromDiscoverTab ? fieldDetailModel?._id : nil,
                                                         glive: btnSlotsForGlive.isSelected)
            APIManager.shared.request(with: router, completion: {
                [weak self] (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    
                    guard let response = responseValue as? AvailableSlotModel else { return }
                    self?.selectedIndexPathSlot  = IndexPath(row: 0, section: 1)
                    self?.timeSlotDataSource?.items = []
                    
//                    if (self?.isFromDiscoverTab)! {
//                        self?.timeSlotDataSource?.items = response.data
//
//                    } else {
                    
                        let milliSecond = date1.millisecondsSince1970
                        let finalDate = milliSecond + Double(NSTimeZone.local.secondsFromGMT() * 1000)
                        print(Double(NSTimeZone.local.secondsFromGMT() * 1000))
                        let selectedDate = finalDate.toString.miliSecondToDateString(format: "yyyy-MM-dd")
                        let currentDateStr = Date().dateToString(format: "yyyy-MM-dd")
                        
                        if selectedDate == currentDateStr {
                            
                            self?.isToday = true
                            self?.timeSlotDataSource?.items =  self?.filterTimeSlot(slots: response.data)
                            
                        } else {
                            
                            self?.isToday = false
                            self?.timeSlotDataSource?.items = response.data
                        }
//                    }
                    
                    self?.collectionViewTimeSlots.reloadData()
                    self?.setScrollViewOffset()
                    self?.setCollectionViewBgView()
                    
                    if(self?.timeSlotDataSource?.items?.count != 0 ) {
                        
                        self?.selectedTimeSlot = response.data?[0]
                        if let timeSlot =  self?.timeSlotDataSource?.items![0] as? String{
                            self?.selectedTimeSlot = timeSlot
                        }
                    }
                    completion(true)
                    
                case.failure(let str, let msg):
                    
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)

                    if ^self?.arrayDates.isEmpty{
                        return
                    }
                    
                    self?.arrayDates.removeLast()
                    completion(false)

                }
            }, loader: true)
        }
    }
    
    func koyomi(_ koyomi: Koyomi, currentDateString dateString: String) {
        
        let arr = dateString.components(separatedBy: "/")
        
        let month = Arrays.month.get()[arr[0].toInt()! - 1]
        let date = month + " , " + arr[1]
        
        lblMonth.text = date
        
        if L102Language.isRTL {
            let monthInArabic =  Arrays.monthArabic.get()[arr[0].toInt()! - 1]
            lblMonth.text = monthInArabic + " , " + arr[1]
        }
        
        if isFromDiscoverTab {
            
            setMonthYearParamter(date: date)
            self.apiGetUnavailableSlots()
            
        } else {
            
            self.koyomi.unAvailableDate = []
            self.koyomi.reloadData()
        }
        
    }
    
    @objc(koyomi:shouldSelectDates:to:withPeriodLength:)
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
        
        if (arrayDates.contains(date)) {
            
            if let index = arrayDates.index(of:date) {
                arrayDates.remove(at: index)
                return
            }
        }
        
        if(bookingType == self.textFieldBookingType.text ) {
            
            arrayDates = []             // One Time
            arrayDates.append(date)
            
        } else {
            arrayDates.append(date)     // Recurrent
        }
    }
    
    
    // CollectionView Handling
    func setCollectionViewBgView () {
        
        if (arrayDates.count == 0 || timeSlotDataSource?.items?.count == 0) {
        
        let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
        emptyLabel.text = "LabelTitle.noSlots".localized
        emptyLabel.textAlignment = .center
        emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
        emptyLabel.textColor = .darkGray
        self.collectionViewTimeSlots.backgroundView = emptyLabel
            
        self.timeSlotDataSource?.items = []
        self.collectionViewTimeSlots.reloadData()
        self.selectedTimeSlot = ""
            
        } else {
            self.collectionViewTimeSlots.backgroundView = nil
        }
    }
    
    //MARK : - Filter Time Slot
    
    func filterTimeSlot(slots: [String]?) -> [String] {
    
        let dateFormatter1 = DateFormatter()
        dateFormatter1.dateFormat = "yyyy-MM-dd HH:mm"
        dateFormatter1.timeZone = TimeZone.current
        dateFormatter1.locale = Locale(identifier: "en_US")
        let currentTimeStr = dateFormatter1.string(from: Date())
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm" //Your date format
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        dateFormatter.locale = Locale(identifier: "en_US")

        let currentTimeObjc = dateFormatter.date(from: currentTimeStr)
        
        var dateArr = [String]()
        
        for strTime in slots! {
            
            let givenTimeStr = Date().dateToString(format: "yyyy-MM-dd")
            let givenDate = givenTimeStr + " " + strTime.replacingOccurrences(of: "pm", with: "PM").replacingOccurrences(of: "am", with: "AM")
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd hh:mm a" //Your date format
            dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
            dateFormatter.locale = Locale(identifier: "en_US")

            let givenTimeObje = dateFormatter.date(from: givenDate)//givenDate.stringToDateWithFormat(format: "yyyy-MM-dd HH:mm")
            let result = givenTimeObje?.compare(currentTimeObjc!)
            
            if result == .orderedDescending {
                dateArr.append(strTime)
            }
        }
        
        return dateArr
    }
}

