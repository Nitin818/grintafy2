//
//  GamePlayerFilterVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 24/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import IBAnimatable


protocol DelegatePlayFilterImplemented {
    
    func filterApplied(minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , gameType : String?, isFilterApplied: Bool,paymentType:String?,type:NewPlayType,genderType:String?,date:String?,selectedDate:Double?)
    
    func fieldFilterApplied(minPrice : Double? , maxPrice : Double?, minSize : Double?, maxSize : Double? , minDistance : Double?, maxDistance : Double? , fieldtype : String? , fieldTypeID : String?, isFilterApplied: Bool,type:NewPlayType)
}

class GamePlayerFilterVc: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var buttonApply: UIButton!
    
    @IBOutlet weak var btnBackk: UIButton!
    @IBOutlet weak var labelPrice: UILabel!
    @IBOutlet weak var labelDistance: UILabel!
    @IBOutlet weak var labelAgeGroup: UILabel!
    
    @IBOutlet weak var labelGameLevel: UILabel!
    @IBOutlet weak var labelPayment: UILabel!
    
    @IBOutlet weak var btnDateArrow: UIButton!
    
    @IBOutlet var collectionRangeSliderFilter: [RangeSeekSlider]!
    @IBOutlet weak var txtFieldGameType: UITextField!
    @IBOutlet weak var textFieldPaymentType: UITextField!
    @IBOutlet weak var viewGameType: UIView!
    
    @IBOutlet weak var viewGameGender: UIView!
    @IBOutlet weak var lblGameGenderTxt: UILabel!
    @IBOutlet weak var txtFieldGameGender: UITextField!
    
    @IBOutlet weak var lblDateTxt: UILabel!
    @IBOutlet weak var txtDate: AnimatableTextField!
    @IBOutlet weak var btnCross: UIButton!
    
    // MARK: - Properties
    var arrayPaymentType : [LanguageHandlerString] = [LanguageHandlerString.init(ar: "All".localized, en: "All".localized),LanguageHandlerString.init(ar: "Cash".localized, en: "Cash".localized),LanguageHandlerString.init(ar: "Online Payment".localized, en: "Online Payment".localized)]
    
    var arrayGenderType: [LanguageHandlerString] = [LanguageHandlerString.init(ar: "All".localized, en: "All".localized),LanguageHandlerString.init(ar: "Male".localized, en: "Male".localized),LanguageHandlerString.init(ar: "Female".localized, en: "Female".localized),LanguageHandlerString.init(ar: "Mix".localized, en: "Mix".localized)]
    
    var arrayServerPaymentType : [String?] = [nil,"cash","stcPay"]
    var arrayServerGenderType : [String?] = [nil,"male","female","mix"]
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var arrGameType = Arrays.gameLevel.get()
    var arrGameTypeArabic = Arrays.gameLevelArabic.get()
    var selectedPaymentType:String?
    var selectedGenderType:String?
    var dictFiltersApplied : (minPrice : Double? , maxPrice : Double?, minAge : Double?, maxAge : Double? , minDistance : Double?, maxDistance : Double? , gameType : String?,paymentType:String?,genderType:String?)
    
    var index : Int?
    var matchTypeId : String?
    var gameTypeId  : String?
    var delegate : DelegatePlayFilterImplemented?
    var isReset = false
    var type : NewPlayType = .games
    var isFilterApplied = false
    var minPrice = 0.0
    var maxPrice = 0.0
    var minAge = 0.0
    var maxAge = 0.0
    var minDistance = 0.0
    var maxDistance = 0.0
    var gameType = ""
    var paymentType = ""
    var genderType = ""
    var gameDate = ""
    var selectedDate:Double?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        initiallSetup()
        localizationSetup()
        setUpRangeSlider()
    }
    
    func initiallSetup(){
//        if let nav = self.navigationController {
//            let interaction = CustomSwipeBackTransition(controller: nav)
//            navDelegate.interactionController = interaction
//            nav.delegate = navDelegate
//        }
        if L102Language.isRTL {
            txtFieldGameType.textAlignment  = .right
            textFieldPaymentType?.textAlignment  = .right
            txtFieldGameGender?.textAlignment  = .right
            btnBackk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            txtDate?.textAlignment = .right
        } else {
            txtFieldGameType.textAlignment  = .left
            textFieldPaymentType?.textAlignment  = .left
            txtFieldGameGender?.textAlignment  = .left
            txtDate?.textAlignment = .left
        }
        
        txtFieldGameType?.text = "All".localized
        textFieldPaymentType?.text = "All".localized
        txtFieldGameGender?.text = "All".localized
        
        if !isFilterApplied{
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MMM-yyyy"
          //  formatter.locale = Locale.current // This ensures the month abbreviation is localized
            formatter.locale = Locale(identifier: "en_US_POSIX")
            let localDateString = formatter.string(from: date)
            txtDate?.text = localDateString
            
            self.selectedDate = date.millisecondsSince1970
            
        }
     //   btnDateArrow?.setImage(UIImage(named: "ic_cross_green"), for: .normal)

      //  txtDate?.text = "".localized
        lblDateTxt?.text = "Date".localized
        
        if type == .games{
            viewGameType.isHidden = true
            viewGameGender.isHidden = true
        }else{
            viewGameType.isHidden = true
            viewGameGender.isHidden = true
        }
        
//        guard let date = (self.btnDate.titleLabel?.text)?.stringToDateWithFormatWithLocale(format: Keys.dateFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue).millisecondsSince1970 else {
//            btnPost.isUserInteractionEnabled = true
//            return} // change
//        
//        let finalDate = date //+ Double(NSTimeZone.local.secondsFromGMT() * 1000)
//        let gameDate = finalDate.abs.toString
        
    }
    
    func setUpRangeSlider(){
        guard let font = UIFont(name: HelperNames.fontBoldName.get(), size: 17) else {return}
        collectionRangeSliderFilter.forEach { range in
            range.delegate = self
            range.minLabelFont = font
            range.maxLabelFont = font
            
            if range.tag == 1{
                if isFilterApplied{
                    self.dictFiltersApplied.minPrice = self.minPrice
                    self.dictFiltersApplied.maxPrice = self.maxPrice
                    collectionRangeSliderFilter[0].minValue = 15//0
                    collectionRangeSliderFilter[0].maxValue = 30//1000
                    collectionRangeSliderFilter[0].selectedMinValue = self.minPrice
                    collectionRangeSliderFilter[0].selectedMaxValue = self.maxPrice
                }else{
                    self.dictFiltersApplied.minPrice = Double(0)
                    self.dictFiltersApplied.maxPrice = Double(1000)
                    collectionRangeSliderFilter[0].minValue = 15//0
                    collectionRangeSliderFilter[0].selectedMinValue = 15//0
                    collectionRangeSliderFilter[0].maxValue = 30//1000
                    collectionRangeSliderFilter[0].selectedMaxValue = 30//1000
                }
            }else if range.tag == 2{
                
                if isFilterApplied{
                    self.dictFiltersApplied.minDistance = self.minDistance
                    self.dictFiltersApplied.maxDistance = self.maxDistance
                    collectionRangeSliderFilter[1].minValue = Double(0)
                    collectionRangeSliderFilter[1].maxValue = Double(200)
                    collectionRangeSliderFilter[1].selectedMinValue = self.minDistance
                    collectionRangeSliderFilter[1].selectedMaxValue = self.maxDistance
                }else{
                    self.dictFiltersApplied.minDistance = Double(0)
                    self.dictFiltersApplied.maxDistance = Double(200)
                    collectionRangeSliderFilter[1].minValue = 0
                    collectionRangeSliderFilter[1].maxValue = 200
                    collectionRangeSliderFilter[1].selectedMinValue = 0
                    collectionRangeSliderFilter[1].selectedMaxValue = 200
                }
                
            
            }
           /* else if range.tag == 3{
                
                if isFilterApplied{
                    self.dictFiltersApplied.minAge = self.minAge
                    self.dictFiltersApplied.maxAge = self.maxAge
                    collectionRangeSliderFilter[2].minValue = 8
                    collectionRangeSliderFilter[2].maxValue = 60
                    collectionRangeSliderFilter[2].selectedMinValue = self.minAge
                    collectionRangeSliderFilter[2].selectedMaxValue = self.maxAge
                }else{
                    self.dictFiltersApplied.minAge = Double(8)
                    self.dictFiltersApplied.maxAge = Double(60)
                    collectionRangeSliderFilter[2].minValue = 8
                    collectionRangeSliderFilter[2].maxValue = 60
                    collectionRangeSliderFilter[2].selectedMinValue = 8
                    collectionRangeSliderFilter[2].selectedMaxValue = 60
                }
            }*/
        }
    
        collectionRangeSliderFilter[0].hideLabels = false
        if isFilterApplied{
            self.dictFiltersApplied.gameType = self.gameType
            self.dictFiltersApplied.paymentType = self.paymentType
            self.dictFiltersApplied.genderType = self.genderType
            self.txtFieldGameType.text = self.gameType.localized
            self.txtFieldGameGender.text = self.genderType.localized
            self.txtDate.text = self.gameDate
            if self.paymentType == "stcPay"{
                self.textFieldPaymentType.text = "Online Payment".localized
            }else{
                self.textFieldPaymentType.text = self.paymentType.localized
            }
        }
    }
    
    
    func configurePickerViewsStr(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text =   array[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
            textField?.text = array[index]
            self.setGameType(index: index)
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
    
    func configurePickerViewGenderType(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        
        self.selectedGenderType = ^array[0].en?.lowercased()
        self.dictFiltersApplied.genderType = self.arrayServerGenderType[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
            textField?.text = L102Language.isRTL ?  array[index].ar : array[index].en
            self.dictFiltersApplied.genderType = self.arrayServerGenderType[index]//index == 0 ? "both" : index == 1 ? "cash" : "online"//array[index].en?.lowercased()
            self.selectedGenderType = array[index].en //index == 0 ? "both" : index == 1 ? "cash" : "online" //textField?.text?.lowercased()
        })
    }
    
    func resetFilter() {
        isReset = true
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[0] , maxValue : Double(FilterGames.maxPrice.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minPrice.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[1] , maxValue : Double(FilterGames.maxDistance.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minDistance.get()).map{CGFloat($0)}! )
        
//        resetFilterValue(rangeSlider : collectionRangeSliderFilter[2] , maxValue : Double(FilterGames.maxAge.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minAge.get()).map{CGFloat($0)}! )
        
        setLabelValue(tag : 1 , minValue : ^FilterGames.minPrice.get().toInt() ,  maxValue : ^FilterGames.maxPrice.get().toInt())
        setLabelValue(tag : 2 , minValue : ^FilterGames.minDistance.get().toInt() ,  maxValue : ^FilterGames.maxDistance.get().toInt())
      //  setLabelValue(tag : 3 , minValue : ^FilterGames.minAge.get().toInt() ,  maxValue : ^FilterGames.maxAge.get().toInt())
        

        self.txtFieldGameType.text = ""
        self.textFieldPaymentType.text = self.arrayPaymentType[0].en
        self.txtFieldGameGender.text = self.arrayGenderType[0].en
        
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MMM-yyyy"
        formatter.locale = Locale.current // This ensures the month abbreviation is localized
        let localDateString = formatter.string(from: date)
        
        txtDate?.text = localDateString
//        btnDateArrow?.setImage(UIImage(named: "ic_cross_green"), for: .normal)
        
        self.txtDate.text = "".localized
        self.gameTypeId  = nil
        self.selectedPaymentType = nil
        self.selectedGenderType = nil
        self.paymentType = ""
        if type == .games  || type == .tryouts{
            delegate?.filterApplied(minPrice: nil, maxPrice: nil, minAge: nil, maxAge: nil, minDistance: nil, maxDistance: nil, gameType : nil, isFilterApplied: false, paymentType: nil, type: self.type,genderType: self.genderType, date: nil,selectedDate: nil)
        }
        self.popVC()
    }
    
    func showDatePicker(sender : UIButton  , pickerTitle : String) {
        
        let calendar = NSCalendar.current
        let maxDate = calendar.date(byAdding: .month, value: 3, to: Date())
        
        DatePickerDialog(showCancelButton: true).show(pickerTitle , doneButtonTitle: "string.Done".localized, cancelButtonTitle: "buttonTitle.cancel".localized, defaultDate: Date(), minimumDate: Date() , maximumDate: maxDate , datePickerMode: .date  , lastText: self.txtDate.text) { [self] (dateTime) in
            if dateTime == nil {
                
                self.txtDate.text = self.txtDate.text
                
            }else{
                
                let milliseconds = dateTime?.millisecondsSince1970
                print(milliseconds)
                self.selectedDate = milliseconds
                
                let dateString = dateTime?.dateToString(format: "dd-MMM-yyyy")
                self.txtDate.text = dateString
            }
        }
    }
    
    @IBAction func crossClicked(_ sender: UIButton) {
        btnCross?.isHidden = true
        txtDate?.text = ""
    }
    
}

// MARK: - Custom Methods
extension GamePlayerFilterVc {
    
    func localizationSetup() {
        labelHeaderTitle.text = "play.filters".localized
        buttonApply.setTitle("play.apply".localized, for: .normal)
        labelPrice.text = "FilterTitle.price".localized
        labelDistance.text = "FilterTitle.distance".localized
        labelAgeGroup.text = "AgeGroupGameFilter".localized
        labelGameLevel.text = "filter.gamelevel".localized
        labelPayment.text = "filter.paymenttype".localized
        lblGameGenderTxt.text = "Gender".localized
    }
    
    func setGameType(index : Int?){
        
        guard let index1 = index else {return}
        
        switch index1 {
            
        case 0:
            self.dictFiltersApplied.gameType = Arrays.gameLevel.get()[index1]
            
        case 1:
            self.dictFiltersApplied.gameType = Arrays.gameLevel.get()[index1]
            
        case 2:
            self.dictFiltersApplied.gameType = Arrays.gameLevel.get()[index1]

        case 3:
            self.dictFiltersApplied.gameType = Arrays.gameLevel.get()[index1]
            
        default: break
            
        }
    }
    
    //MARK: - Reset Slider Values & Label
    func setLabelValue(tag : Int , minValue : Int ,  maxValue : Int) {
        
        switch  tag {
            
        case 1 :
            
            let maxVal = maxValue == 30 /*1000*/ ? "30+"/*"1000+"*/ : maxValue.toString
//            collectionRangeSliderFilter[0].text =  "string.SAR".localized + " \(minValue)"  + " - " + "string.SAR".localized +  " \(maxVal)"
            self.dictFiltersApplied.minPrice = Double(Int(minValue))
            self.dictFiltersApplied.maxPrice = Double(Int(maxValue))
            
        case 2 :
//            lblFilterValuesCollection[1].text = "\(minValue) " +  "string.km".localized + " - "  + "\(maxValue) " +  "string.km".localized
            self.dictFiltersApplied.minDistance = Double(minValue)
            self.dictFiltersApplied.maxDistance = Double(maxValue)
            
        case 3 :
            break
//            lblFilterValuesCollection[2].text =  L102Language.isRTL ? "\(Int(maxValue)) - \(Int(minValue))" :   "\(Int(minValue)) - \(Int(maxValue))"
//            self.dictFiltersApplied.minAge = Double(minValue)
//            self.dictFiltersApplied.maxAge = Double(maxValue)
            
        default : break
        }
    }
    
    func resetFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
        
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
    }
    
//    func isFilterApplied() -> Bool {
//        
//        //price
//        if collectionRangeSliderFilter[0].selectedMinValue != (Double(FilterGames.minPrice.get()).map{CGFloat($0)}) || collectionRangeSliderFilter[0].selectedMaxValue != (Double(FilterGames.maxPrice.get()).map{CGFloat($0)}) {
//            return true
//        }
//        
//        //age
//        if collectionRangeSliderFilter[2].selectedMinValue != (Double(FilterGames.minAge.get()).map{CGFloat($0)}) || collectionRangeSliderFilter[2].selectedMaxValue != (Double(FilterGames.maxAge.get()).map{CGFloat($0)}) {
//            return true
//        }
//        
//        //distance
//        if collectionRangeSliderFilter[1].selectedMinValue != (Double(FilterGames.minDistance.get()).map{CGFloat($0)}) || collectionRangeSliderFilter[1].selectedMaxValue != (Double(FilterGames.maxDistance.get()).map{CGFloat($0)}) {
//            return true
//        }
//        
//        if selectedPaymentType != nil{
//            return true
//        }
//        
//        return false
//    }
    
}

// MARK: - Action
extension GamePlayerFilterVc {
    @IBAction func actionRefresh(_ sender: UIButton) {
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل انت متأكد من اعاده التعيين" : "Are you sure you want to reset the filters?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            self?.resetFilter()
        }
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionApply(_ sender: UIButton) {
        
//                guard let date = (self.txtDate?.text)?.stringToDateWithFormatWithLocale(format: Keys.dateFormatWithDay.rawValue, locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue).millisecondsSince1970 else {
//                    return} // change
//        
//                let finalDate = date //+ Double(NSTimeZone.local.secondsFromGMT() * 1000)
//                let gameDate = finalDate.abs.toString
        
        if type == .games || type == .tryouts{
            var dateeCheck:String?
            if self.txtDate?.text == ""{
                dateeCheck = nil
            }else{
                dateeCheck = self.txtDate?.text
            }
            delegate?.filterApplied(minPrice: self.dictFiltersApplied.minPrice, maxPrice: self.dictFiltersApplied.maxPrice, minAge: self.dictFiltersApplied.minAge, maxAge: self.dictFiltersApplied.maxAge, minDistance: self.dictFiltersApplied.minDistance, maxDistance: self.dictFiltersApplied.maxDistance , gameType: self.dictFiltersApplied.gameType, isFilterApplied: true, paymentType: self.dictFiltersApplied.paymentType, type: self.type,genderType: self.dictFiltersApplied.genderType, date: dateeCheck,selectedDate:selectedDate)
        }
        
        self.isReset = false
        self.popVC()
    }
    
    @IBAction func actionGameLevel(_ sender: UIButton) {
        self.index = 2
        self.configurePickerViewsStr(array: L102Language.isRTL ? self.arrGameTypeArabic :  self.arrGameType, textField: self.txtFieldGameType)
    }
    
    @IBAction func actionPayment(_ sender: UIButton) {
        self.configurePickerViewPaymentType(array: arrayPaymentType, textField: self.textFieldPaymentType)
    }
    
    @IBAction func actionGameGender(_ sender: UIButton) {
        self.configurePickerViewGenderType(array: arrayGenderType, textField: self.txtFieldGameGender)
        
    }
    
    @IBAction func actionDate(_ sender: UIButton) {
        showDatePicker(sender: sender, pickerTitle: "pickerTitle.selectDate".localized)
    }
    
    
}

// MARK: - RangeSeekSliderDelegate
extension GamePlayerFilterVc: RangeSeekSliderDelegate {
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        let sliderTag = slider.tag
        isReset = false

        collectionRangeSliderFilter.forEach { (label) in
            
            if(sliderTag == label.tag) {
                setLabelValue(tag : label.tag , minValue : Int(minValue) ,  maxValue : Int(maxValue))
            }
        }
    }
}
