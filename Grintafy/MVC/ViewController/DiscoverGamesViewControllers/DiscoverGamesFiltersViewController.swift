//
//  DiscoverGamesFiltersViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import RangeSeekSlider
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


protocol DelegateFilterImplemented {
    
    func filterApplied(minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String? , date : String? , gameType : String?, isFilterApplied: Bool,paymentType:String?,pinned:Bool?)
}

class DiscoverGamesFiltersViewController: BaseViewController {
    
    @IBOutlet weak var lblPremiumGame: LabelTitle!
    @IBOutlet weak var switchPremiumGame: UISwitchCustom!
    @IBOutlet weak var stackViewPinnedGames: UIStackView!
    @IBOutlet weak var btnPaymentType: UIButton!
    @IBOutlet weak var textFieldPaymentType: UITextField!
    //MARK:-Outlets
    @IBOutlet weak var lblGameType: UILabel!
    @IBOutlet var collectionRangeSliderFilter: [RangeSeekSlider]!
    @IBOutlet weak var txtFieldMatchType: UITextField!
    @IBOutlet weak var txtFieldDate: UITextField!
     @IBOutlet weak var txtFieldGameType: UITextField!

    
    @IBOutlet var lblFilterTitlesCollection: [UILabel]!
    @IBOutlet var lblFilterValuesCollection: [UILabel]!
    
    @IBOutlet weak var btnMatchType: UIButton!
    @IBOutlet weak var btnViewFields: UIButton!
    @IBOutlet weak var btnGameType: UIButton!
    @IBOutlet weak var wBtnReset: NSLayoutConstraint!
    @IBOutlet weak var vwHeader: UIView!

    //MARK:-Properties
    
    var arrFiltersTitles = Arrays.filersDiscoverGame.get()
    var arrFiltersRange = Arrays.filterRangeDiscoverGame.get()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var arrGameType = Arrays.gameTypes.get()
    var arrGameTypeArabic = Arrays.gameTypesArabic.get()
    
    var isTryout:Bool = false
    var isReset = false
    var arrayMatchType : [LanguageHandlerString]?
    var pickerView = UIPickerView()
    var delegate : DelegateFilterImplemented?
    
    var dictFiltersApplied : (minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , matchType : String?, date : String?  , gameType : String?,paymentType:String?,pinned:Bool?)
    
    var index : Int?
    var matchTypeId : String?
    var gameTypeId  : String?
    
    var arrayServerPaymentType : [String?] = [nil,"cash","free","stcPay"]

    var arrayPaymentType : [LanguageHandlerString] = [LanguageHandlerString.init(ar: "All".localized, en: "All".localized),LanguageHandlerString.init(ar: "Cash".localized, en: "Cash".localized),LanguageHandlerString.init(ar: "Free".localized, en: "Free".localized),LanguageHandlerString.init(ar: "Online".localized, en: "Online".localized)]
    var selectedPaymentType:String?
    
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterValuesCollection[0].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterValuesCollection[1].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterValuesCollection[2].rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnViewFields.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldMatchType.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldDate.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldGameType.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldPaymentType.rx.textColor))


            .disposed(by: self.disposeBag)

        }

    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        self.addBottomView()
        
        wBtnReset.constant =  L102Language.isRTL ?  100 : 65
        initialsetup()
    }
  
    
//    func updatePaymentMethodSelected(isCash:Bool){
//
//        self.textFieldPaymentType?.text = self.arrayPaymentType[isCash ? 1 : 2].en
//    }
    
    func initialsetup() {
        
//        stackViewPinnedGames.isHidden = isTryout
        lblPremiumGame.text = isTryout ? "G+ Tryouts".localized : "G+ Games".localized
        txtFieldMatchType.placeholder = isTryout ? "Choose Tryout Type".localized : "FilterTitle.chooseMatchType".localized
        lblGameType.text = isTryout ? "Tryout type".localized : "Game type".localized
        txtFieldGameType.placeholder = isTryout ? "Choose Tryout type".localized : "Choose game type".localized
        self.textFieldPaymentType.text = self.arrayPaymentType[0].en
        
        if (selectedPaymentType != nil){
            
            self.textFieldPaymentType.text = selectedPaymentType?.capitalizedFirst().localized
            
        }
        
        if L102Language.isRTL {
        
            btnGameType.contentHorizontalAlignment = .left
            btnMatchType.contentHorizontalAlignment = .left
            btnPaymentType.contentHorizontalAlignment = .left
            txtFieldDate.textAlignment = .left
            
            txtFieldMatchType.textAlignment = .right
            txtFieldGameType.textAlignment  = .right
            textFieldPaymentType?.textAlignment  = .right
            
        } else {
        
            txtFieldMatchType.textAlignment = .left
            txtFieldGameType.textAlignment  = .left
            textFieldPaymentType?.textAlignment  = .left
            txtFieldDate.textAlignment = .right
            textFieldPaymentType?.textAlignment  = .left
            btnPaymentType.contentHorizontalAlignment = .right

        }
        
        for (label, title) in zip(lblFilterTitlesCollection, arrFiltersTitles) {
            label.text = title.localized
        }
        
        for (label, range) in zip(lblFilterValuesCollection, arrFiltersRange) {
            label.text = range
        }
        
        collectionRangeSliderFilter.forEach { (slider) in
            slider.delegate = self
            
            if (slider.handleImage != nil){
                
                if (^slider.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    slider.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
        }
        
         apiGetMatchAndFieldType()
        
        lblFilterTitlesCollection.first(where: {$0.tag == 4})?.text = isTryout ? "Tryout_Match_Type".localized : "Games_Match_Type".localized  //match type
        
         lblFilterValuesCollection[0].text =  "string.SAR".localized + " 0"  + " - " + "string.SAR".localized +  " 1000+"
         lblFilterValuesCollection[1].text = "0 " +  "string.km".localized + " - "  + "200 " +  "string.km".localized
         lblFilterValuesCollection[2].text =  L102Language.isRTL ? "\(60) - \(8)" :   "\(8) - \(60)"
    }
    
    
    func setGameAndMatchTypeId (id : String?) {
    
        guard let selectedIndex = self.index else {return}
        
        switch selectedIndex {
            
        case 1:
            self.matchTypeId = id
            
        case 2:
            self.gameTypeId = id
            
        default:
                break
        }
    }
    
    func setGameType(index : Int?){
        
        guard let index1 = index else {return}
        
        switch index1 {
            
        case 0:
            self.dictFiltersApplied.gameType = Arrays.gameTypes.get()[index1]
            
        case 1:
            self.dictFiltersApplied.gameType = Arrays.gameTypes.get()[index1]
            
        case 2:
            self.dictFiltersApplied.gameType = Arrays.gameTypes.get()[index1]

        default: break
            
        }
    }
    
    //Get Match  Type and Fields Type
    func apiGetMatchAndFieldType()  {
        
        APIManager.shared.request(with: GameEndPoint.getMatchType, completion: { (response) in
            
            switch response{
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? MatchAndFieldTypeModal else {return}
                guard  var arrMatchType = response.data?.matchType else {return}
                
                let model : LanguageHandlerString = LanguageHandlerString.init()
                model._id = "All"
                model.ar  = "الكل"
                model.en  = "All"
                
                arrMatchType.insert(model, at: 0)
                
                self.arrayMatchType = arrMatchType
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
    }
    
    //MARK: - Configure Picker View - For Match Type
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        self.setGameAndMatchTypeId(id: array[0]._id)
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
            textField?.text = L102Language.isRTL ?  array[index].ar : array[index].en
            textField == self.txtFieldMatchType ? (self.dictFiltersApplied.matchType = L102Language.isRTL ? array[index].ar :  array[index].en): (self.dictFiltersApplied.gameType = L102Language.isRTL ? array[index].ar  : array[index].en)
            self.setGameAndMatchTypeId(id: array[index]._id)
        })
    }
    
    func configurePickerViewPaymentType(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        
        self.selectedPaymentType = ^array[0].en?.lowercased()
        self.dictFiltersApplied.paymentType = self.arrayServerPaymentType[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
            textField?.text = L102Language.isRTL ?  array[index].ar : array[index].en
            self.dictFiltersApplied.paymentType = self.arrayServerPaymentType[index]//index == 0 ? "both" : index == 1 ? "cash" : "online"//array[index].en?.lowercased()
            self.selectedPaymentType = array[index].en //index == 0 ? "both" : index == 1 ? "cash" : "online" //textField?.text?.lowercased()
        })
    }
    
    func configurePickerViewsStr(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text =   array[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
            textField?.text = array[index]
            textField == self.txtFieldMatchType ? (self.dictFiltersApplied.matchType = array[index]): self.setGameType(index: index)
        })
    }
    
    //MARK: - Show Picker for Time And Date
    
    func showDatePicker(sender : UIButton  , pickerTitle : String) {
        
        let calendar = NSCalendar.current
        let maxDate = calendar.date(byAdding: .month, value: 3, to: Date())
        
        DatePickerDialog(showCancelButton: true).show(pickerTitle , doneButtonTitle: "string.Done".localized, cancelButtonTitle: "alertTitle.cancel".localized, defaultDate: Date(), minimumDate: Date() , maximumDate: maxDate , datePickerMode: .date  , lastText: self.txtFieldDate.text) { (dateTime) in
            if dateTime == nil {
                
                self.txtFieldDate.text = self.txtFieldDate.text

            }else{
                
                let dateString = dateTime?.dateToString(format: Keys.dateFormatWithDay.rawValue)
                self.txtFieldDate.text = dateString
            }
        }
    }
    
    //MARK: - Reset Slider Values & Label    
    func setLabelValue(tag : Int , minValue : Int ,  maxValue : Int) {
        
        switch  tag {
            
        case 1 :
            
            let maxVal = maxValue == 1000 ? "1000+" : maxValue.toString
            lblFilterValuesCollection[0].text =  "string.SAR".localized + " \(minValue)"  + " - " + "string.SAR".localized +  " \(maxVal)"
            self.dictFiltersApplied.minPrice = Double(Int(minValue))
            self.dictFiltersApplied.maxPrice = Double(Int(maxValue))
            
        case 2 :
            lblFilterValuesCollection[1].text = "\(minValue) " +  "string.km".localized + " - "  + "\(maxValue) " +  "string.km".localized
            self.dictFiltersApplied.minDistance = Double(minValue)
            self.dictFiltersApplied.maxDistance = Double(maxValue)
            
        case 3 :
            lblFilterValuesCollection[2].text =  L102Language.isRTL ? "\(Int(maxValue)) - \(Int(minValue))" :   "\(Int(minValue)) - \(Int(maxValue))"
            self.dictFiltersApplied.minAge = Double(minValue)
            self.dictFiltersApplied.maxAge = Double(maxValue)
            
        default : break
        }
    }
    
    func resetFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
        
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
    }

    @IBAction func actionBtnPaymentType(_ sender: Any) {
        
        self.configurePickerViewPaymentType(array: arrayPaymentType, textField: self.textFieldPaymentType)

    }
}

//MARK: - Button Actions
extension DiscoverGamesFiltersViewController {
    
    
    //Button Choose Match type
    @IBAction func actionBtnMatchType(_ sender: UIButton) {
        
        guard let fieldType = self.arrayMatchType else {return}
        self.index = 1
        self.configurePickerViews(array: fieldType, textField: self.txtFieldMatchType)
    }
    
    //Button View Fields With Applied Filters
    @IBAction func actionBtnViewFields(_ sender: UIButton) {
        
        if(!isFilterApplied()) {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select any value to apply filter".localized, type: .info)
            
        } else {
            
        self.dictFiltersApplied.matchType  = self.txtFieldMatchType.text != "" ? self.txtFieldMatchType.text : nil
        
            let gameDate : String?
            
            if(^self.txtFieldDate.text != "") {
                
                guard let date = self.txtFieldDate.text?.stringToDateWithFormat(format : Keys.dateFormatWithDay.rawValue).millisecondsSince1970 else {return}
                let finalDate = date + Double(NSTimeZone.local.secondsFromGMT() * 1000)
                gameDate = finalDate.abs.toString
                
            } else {
                gameDate = nil
            }

            delegate?.filterApplied(minPrice: self.dictFiltersApplied.minPrice, maxPrice: self.dictFiltersApplied.maxPrice, minAge: self.dictFiltersApplied.minAge, maxAge: self.dictFiltersApplied.maxAge, minDistance: self.dictFiltersApplied.minDistance, maxDistance: self.dictFiltersApplied.maxDistance, matchType: self.matchTypeId , date : gameDate ?? nil  , gameType: self.dictFiltersApplied.gameType, isFilterApplied: true, paymentType: self.dictFiltersApplied.paymentType, pinned: switchPremiumGame.isOn)
            
            self.isReset = false
            self.popVC()
        }
    }
    
    //Button Choose date
    @IBAction func actionChooseDate(_ sender: UIButton) {
        
        showDatePicker(sender: sender, pickerTitle: "pickerTitle.selectDate".localized)
    }
    
    //Button Reset Filters
    @IBAction func actionBtnReset(_ sender: UIButton) {
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل انت متأكد من اعاده التعيين" : "Are you sure you want to reset the filters?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            self?.resetFilter()
        }
    }
    
    func resetFilter() {
        isReset = true
        
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[0] , maxValue : Double(FilterGames.maxPrice.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minPrice.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[1] , maxValue : Double(FilterGames.maxDistance.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minDistance.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[2] , maxValue : Double(FilterGames.maxAge.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minAge.get()).map{CGFloat($0)}! )
        
        setLabelValue(tag : 1 , minValue : ^FilterGames.minPrice.get().toInt() ,  maxValue : ^FilterGames.maxPrice.get().toInt())
        setLabelValue(tag : 2 , minValue : ^FilterGames.minDistance.get().toInt() ,  maxValue : ^FilterGames.maxDistance.get().toInt())
        setLabelValue(tag : 3 , minValue : ^FilterGames.minAge.get().toInt() ,  maxValue : ^FilterGames.maxAge.get().toInt())
        
        self.switchPremiumGame.isOn = false
        self.txtFieldDate.text = ""
        self.txtFieldMatchType.text = ""
        self.txtFieldGameType.text = ""
        self.textFieldPaymentType.text = self.arrayPaymentType[0].en
        self.txtFieldDate.text = ""
        self.matchTypeId = nil
        self.gameTypeId  = nil
        self.selectedPaymentType = nil
        delegate?.filterApplied(minPrice: nil, maxPrice: nil, minAge: nil, maxAge: nil, minDistance: nil, maxDistance: nil, matchType: nil, date : nil , gameType : nil, isFilterApplied: false, paymentType: nil, pinned: nil)
    }
    
    func isFilterApplied() -> Bool {
        
        //price
        if collectionRangeSliderFilter[0].selectedMinValue != (Double(FilterGames.minPrice.get()).map{CGFloat($0)}) || collectionRangeSliderFilter[0].selectedMaxValue != (Double(FilterGames.maxPrice.get()).map{CGFloat($0)}) {
            return true
        }
        
        //age
        if collectionRangeSliderFilter[2].selectedMinValue != (Double(FilterGames.minAge.get()).map{CGFloat($0)}) || collectionRangeSliderFilter[2].selectedMaxValue != (Double(FilterGames.maxAge.get()).map{CGFloat($0)}) {
            return true
        }
        
        //distance
        if collectionRangeSliderFilter[1].selectedMinValue != (Double(FilterGames.minDistance.get()).map{CGFloat($0)}) || collectionRangeSliderFilter[1].selectedMaxValue != (Double(FilterGames.maxDistance.get()).map{CGFloat($0)}) {
            return true
        }
        
        if matchTypeId != nil || gameTypeId != nil || !(txtFieldDate.text?.isEmpty ?? true) || selectedPaymentType != nil || switchPremiumGame.isOn != false{
            return true
        }
        
        return false
    }
    
    //Button Choose Game type
    @IBAction func actionBtnGameType(_ sender: UIButton) {
        self.index = 2
        self.configurePickerViewsStr(array: L102Language.isRTL ? self.arrGameTypeArabic :  self.arrGameType, textField: self.txtFieldGameType)
    }
}

// MARK: - RangeSeekSliderDelegate
extension DiscoverGamesFiltersViewController: RangeSeekSliderDelegate {
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        let sliderTag = slider.tag
        isReset = false

        lblFilterValuesCollection.forEach { (label) in
            
            if(sliderTag == label.tag) {
                setLabelValue(tag : label.tag , minValue : Int(minValue) ,  maxValue : Int(maxValue))
            }
        }
    }
}
