//

//  MonthWeekFilterVC.swift

//  Grintafy

//

//  Created by Gagandeep Singh on 25/05/20.

//  Copyright © 2020 com.example. All rights reserved.

//



import UIKit

import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa



struct ComingFrom {

    static let month = 0

    static let week = 1

}



protocol MonthWeekFilterVCDelegate{

    func monthWeekFilterSelected(selectedMonthIndex: Int?, selectedWeekIndex: String?, selectedWeekMonthIndex: Int?, comingFrom: Int?)

}



class MonthWeekFilterVC: UIViewController,UITextFieldDelegate {

    

    var delegate: MonthWeekFilterVCDelegate?

    var arrMonthListing = [String]()

    var arrWeekListing = [String]()

    var pickerView = UIPickerView()

    var pickerViewDataSource: PickerViewCustomDataSource?

    var pickerView2 = UIPickerView()

    var pickerViewDataSource2: PickerViewCustomDataSource?

    var selectedMonthIndex: Int? = 0

    var selectedWeekIndex: String?

    var selectedWeekMonthIndex: Int? = 0

    var comingFromMonthOrWeekVC = Int()

    var arrSavedWeekListing : TotwDatesModel?

    let disposeBag = DisposeBag()


    @IBOutlet weak var txtMonth: AnimatableTextField!

    @IBOutlet weak var txtWeek: AnimatableTextField!

    @IBOutlet weak var btnBack: UIButton!

    @IBOutlet weak var btnMonth: UIButton!

    @IBOutlet weak var btnWeek: UIButton!

    @IBOutlet weak var lblWeek: UILabel!

    @IBOutlet weak var viewWeek: UIView!

    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnSave: UIButton!

    
        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
    //        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
    //            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
    //            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (txtMonth.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (txtWeek.rx.textColor))
                .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSave.rx.backgroundColor))
                .disposed(by: self.disposeBag)

        }



    override func viewDidLoad() {

        super.viewDidLoad()

        setUpTheme()


        onLoad()

    }

    

    func onLoad() {

        

        arrMonthListing = L102Language.isRTL ?  Arrays.monthArabic.get() : Arrays.monthFullText.get()
        
        self.arrWeekListing = arrSavedWeekListing?.data ?? []

        let monthInt = Calendar.current.component(.month, from: Date())

        let slice = arrMonthListing.dropLast(12-Int(monthInt))

        arrMonthListing = Array(slice)

        arrMonthListing.insert("selectmonth".localized, at: 0)

        lblWeek.isHidden = comingFromMonthOrWeekVC == ComingFrom.month ? true : false

        viewWeek.isHidden = comingFromMonthOrWeekVC == ComingFrom.month ? true : false

        txtMonth.text = comingFromMonthOrWeekVC == ComingFrom.month ? self.arrMonthListing[self.selectedMonthIndex ?? 0] : self.arrMonthListing[self.selectedWeekMonthIndex ?? 0]

        

//        if self.arrWeekListing.count < 1 {
//
//            arrWeekListing.insert("selectweek".localized, at: 0)
//
//        }
        arrWeekListing.insert("selectweek".localized, at: 0)
        txtWeek.text = self.arrWeekListing[Int(selectedWeekIndex ?? "0") ?? 0]

        

        if L102Language.isRTL {

            btnMonth.contentHorizontalAlignment = .left

            btnWeek.contentHorizontalAlignment = .left

            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)

            txtMonth.textAlignment = .right

            txtWeek.textAlignment = .right

            

        } else {

            txtMonth.textAlignment = .left

            txtWeek.textAlignment = .left

        }

        

//        if !arrSavedWeekListing.isEmpty {
//
//            self.configurePickerViews2(array : self.arrSavedWeekListing[0].data ?? [])
//
//        }



    }

    

    //MARK: - IBAction Methods

    @IBAction func btnActionBack(_ sender: Any) {

        self.popVC()

    }

    

    @IBAction func btnActionFilter(_ sender: Any) {

        

        delegate?.monthWeekFilterSelected(selectedMonthIndex: self.selectedMonthIndex, selectedWeekIndex: self.selectedWeekIndex, selectedWeekMonthIndex: self.selectedWeekMonthIndex, comingFrom: comingFromMonthOrWeekVC)

        self.popVC()

    }

    

    @IBAction func btnActionReset(_ sender: Any) {

        txtMonth.text = self.arrMonthListing[0]

    }

    

    @IBAction func btnActionMonth(_ sender: Any) {

        self.configurePickerViews(array : self.arrMonthListing)

    }

    

    @IBAction func btnActionWeek(_ sender: Any) {

        if self.arrWeekListing.count > 1 {

            var array = [String]()

            for i in 1 ... self.arrWeekListing.count {

                array.append(L102Language.isRTL ? "أسبوع \(i)" : L102Language.isSpanish ? "Semana\(i)" : "Week \(i)")

            }

            arrWeekListing.insert("selectweek".localized, at: 0)
            array.insert("selectweek".localized, at: 0)

            self.configurePickerViews2(array : array)

        } else {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoTeamoftheWeekforselectedMonth".localized, type: .info)
        }

    }

    

    func configurePickerViews(array : [String]) {

        

        var textField: UITextField? = self.view.viewWithTag(-455) as? UITextField

        if textField == nil {

            textField = UITextField(frame: CGRect.init(x: -1, y: 0, width: 1, height: 1))

            textField?.tag = -455

            textField?.delegate = self

            self.view.addSubview(textField!)

        }

        textField?.inputView = self.pickerView

        textField?.becomeFirstResponder()

        //        selectedCityId = nil

        txtMonth.text = comingFromMonthOrWeekVC == ComingFrom.month ? self.arrMonthListing[self.selectedMonthIndex ?? 0] : self.arrMonthListing[self.selectedWeekMonthIndex ?? 0]

        self.pickerView.selectRow(0, inComponent: 0, animated: false)

        

        pickerView.addKeyboardToolBar()

        

        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in

            let item = array[index]

            self?.txtMonth?.text = item

            self?.selectedMonthIndex = self?.comingFromMonthOrWeekVC == ComingFrom.month ? index : nil

            self?.selectedWeekMonthIndex = self?.comingFromMonthOrWeekVC == ComingFrom.week ? index : nil

            //            self?.selectedCityId = item._id

            //            self?.view.endEditing(true)

            //            self?.txtMonth?.text = "Select Week"

            

            if self?.comingFromMonthOrWeekVC == ComingFrom.week {

                self?.apiGetWeeks(ofMonth: index)

            }

            

        })

    }

    

    

    func configurePickerViews2(array : [String]) {

        

        var textField: UITextField? = self.view.viewWithTag(-455) as? UITextField

        if textField == nil {

            textField = UITextField(frame: CGRect.init(x: -1, y: 0, width: 1, height: 1))

            textField?.tag = -455

            textField?.delegate = self

            self.view.addSubview(textField!)

        }

        textField?.inputView = self.pickerView2

        textField?.becomeFirstResponder()

        //        selectedCityId = nil

        //        txtWeek?.text = array[0]

        txtWeek.text = self.arrWeekListing[0]



        self.pickerView2.selectRow(0, inComponent: 0, animated: false)

        

        pickerView2.addKeyboardToolBar()

        

        pickerViewDataSource2 = PickerViewCustomDataSource(picker: pickerView2, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in

            let item = array[index]

            self?.txtWeek?.text = item

            self?.selectedWeekIndex = self?.arrWeekListing[index]



            //            self?.selectedMonthIndex = index

            //            self?.selectedCityId = item._id

            //            self?.apiGetWeeks(ofMonth: index)

            

        })

    }

    

    func apiGetWeeks(ofMonth: Int?) {

        

        APIManager.shared.request(with: GameEndPoint.getTOTWdates(month: (ofMonth ?? 0)) , completion: { [weak self] (response) in

            

            switch response {

            case .success(let responseValue):

                guard let responses = responseValue  as? TotwDatesModel else {return}

//                self?.arrWeekListing.removeAll()
                
                self?.arrWeekListing = responses.data ?? []

            case.failure(let str, let msg):

                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)

            }

            }, loader: true)

    }

    

    

}

