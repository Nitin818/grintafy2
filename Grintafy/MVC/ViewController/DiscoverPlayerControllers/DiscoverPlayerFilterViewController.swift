//
//  DiscoverPlayerFilterViewController.swift
//  Grintafy
//
//  Created by OSX on 08/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
//import RangeSeekSlider
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

typealias PlayerFilterData = (minAge : Double? , maxAge : Double?, minRating : Double?, maxRating : Double? , minRatingNumber : Double?, maxRatingNumber : Double? , minGameNumber : Double? , maxGameNumber : Double?, minGoals : Double?, maxGoals : Double? , minAssists : Double?, maxAssists : Double? , primaryPosition : String?, secondaryPosition : String? , cityId : String?)

protocol FilterDelegateImplemented {
    
    func filterApplied(item : PlayerFilterData?, isDefault: Bool)
}

class DiscoverPlayerFilterViewController: BaseViewController {
    
    @IBOutlet var rangeSliderCollection: [RangeSeekSlider]!
    
    @IBOutlet weak var textFieldPrimaryPosition: UITextField!
    @IBOutlet weak var textFieldSecondaryPosition: UITextField!
    @IBOutlet weak var btnReset: UIButton!
    @IBOutlet weak var textFieldCity: UITextField!
    @IBOutlet var lblFilterCollection: [UILabel]!
    @IBOutlet weak var wBtnReset: NSLayoutConstraint!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnViewFields: UIButton!
    
    
    //MARK: - Property
    var arrPostionListing = [LanguageHandlerString]()
    var arrCityListing = [LanguageHandlerString]()
    
    var pickerView = UIPickerView()
    
    var pickerViewDataSource: PickerViewCustomDataSource?
    
    var delegate : FilterDelegateImplemented?
    
    var selectedIndex : Int?
    
    var primaryPositionId   : String?
    var secondaryPositionId : String?
    var cityId : String?
    
    var dictFiltersApplied : PlayerFilterData?
    let disposeBag = DisposeBag()
    
    @IBOutlet var btnArrowCollection: [UIButton]!
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterCollection[0].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterCollection[1].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterCollection[2].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterCollection[3].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterCollection[4].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterCollection[5].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldCity.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldSecondaryPosition.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldPrimaryPosition.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnViewFields.rx.backgroundColor))
        
            .disposed(by: self.disposeBag)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        
        self.addBottomView()
        
        wBtnReset.constant =  L102Language.isRTL ?  100 : 65
        // btnReset.titleLabel?.textAlignment = .right
        // Do any additional setup after loading the view.
        self.initialSetUp()
    }
    
    //MARK: - Method's
    func initialSetUp() {
        
        cityId = dictFiltersApplied?.cityId
        
        primaryPositionId = dictFiltersApplied?.primaryPosition
        secondaryPositionId = dictFiltersApplied?.secondaryPosition
        
        self.apiPositionListing()
        self.apiGetAllCities()
        
        rangeSliderCollection.forEach { (slider) in
            slider.delegate = self
            if (slider.handleImage != nil){
                
                if (^slider.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    slider.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
        }
        
        self.setFilterLblAndRangeBar()
        
        self.changeButtonImageAlignment(btns: btnArrowCollection)
        self.changeTextFieldAlignment(textFields : [textFieldPrimaryPosition ,textFieldSecondaryPosition ,  textFieldCity])
    }
    
    func setFilterLblAndRangeBar() {
        
        rangeSliderCollection.forEachEnumerated {[weak self] (i, slider) in
            
            switch slider.tag {
                
            case 0 :
                self?.setFilterValue(rangeSlider: slider, maxValue: self?.dictFiltersApplied?.maxAge?.toCGFloat ?? 60 , minValue: self?.dictFiltersApplied?.minAge?.toCGFloat ?? 8)
                self?.setLabelValue(tag : i , minValue : self?.dictFiltersApplied?.minAge ?? 8 ,  maxValue : self?.dictFiltersApplied?.maxAge ?? 60)
                
            case 1 :
                self?.setFilterValue(rangeSlider: slider, maxValue: self?.dictFiltersApplied?.maxRating?.toCGFloat ?? 5 , minValue: self?.dictFiltersApplied?.minRating?.toCGFloat ?? 0)
                self?.setLabelValue(tag : i , minValue : self?.dictFiltersApplied?.minRating ?? 0  ,  maxValue: self?.dictFiltersApplied?.maxRating ?? 5)
                
            case 2 :
                self?.setFilterValue(rangeSlider: slider, maxValue: self?.dictFiltersApplied?.maxRatingNumber?.toCGFloat ?? 100 , minValue: self?.dictFiltersApplied?.minRatingNumber?.toCGFloat ?? 0)
                
                self?.setLabelValue(tag : i , minValue : self?.dictFiltersApplied?.minRatingNumber ?? 0 ,  maxValue : self?.dictFiltersApplied?.maxRatingNumber ?? 100)
                
            case 3 :
                self?.setFilterValue(rangeSlider: slider, maxValue: self?.dictFiltersApplied?.maxGameNumber?.toCGFloat ?? 100 , minValue: self?.dictFiltersApplied?.minGameNumber?.toCGFloat ?? 0)
                self?.setLabelValue(tag : i , minValue : self?.dictFiltersApplied?.minGameNumber ?? 0 ,  maxValue : self?.dictFiltersApplied?.maxGameNumber ?? 100)
                
            case 4 :
                self?.setFilterValue(rangeSlider: slider, maxValue: self?.dictFiltersApplied?.maxGoals?.toCGFloat ?? 100 , minValue: self?.dictFiltersApplied?.minGoals?.toCGFloat ?? 0)
                self?.setLabelValue(tag : i , minValue : self?.dictFiltersApplied?.minGoals ?? 0 ,  maxValue : self?.dictFiltersApplied?.maxGoals ?? 100)
                
            case 5 :
                self?.setFilterValue(rangeSlider: slider, maxValue: self?.dictFiltersApplied?.maxAssists?.toCGFloat ?? 100 , minValue: self?.dictFiltersApplied?.minAssists?.toCGFloat ?? 0)
                self?.setLabelValue(tag : i , minValue : self?.dictFiltersApplied?.minAssists ?? 0 ,  maxValue : self?.dictFiltersApplied?.maxAssists ?? 100)
                
            default : break
            }
        }
    }
    
    func setFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
        
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
    }
    
    
    func setPlayerPositionId (Id : String?) {
        
        guard let index = self.selectedIndex else { return }
        
        switch index {
            
        case 1:
            primaryPositionId = Id
            dictFiltersApplied?.primaryPosition = primaryPositionId
            
        case 2:
            secondaryPositionId = Id
            dictFiltersApplied?.secondaryPosition = secondaryPositionId
            
        default:
            cityId = Id
            dictFiltersApplied?.cityId = cityId
        }
    }
    
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        self.setPlayerPositionId(Id: array[0]._id )
        self.pickerView.selectRow(0, inComponent: 0, animated: false)
        
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            
            guard let item = item as? LanguageHandlerString else {return}
            textField?.text = L102Language.isRTL ? item.ar : item.en
            self?.setPlayerPositionId(Id: item._id)
        })
    }
    
    //MARK: - Reset Slider Values & Label
    func setLabelValue(tag : Int , minValue : Double ,  maxValue : Double) {
        switch  tag {
            
        case 0 :
            let maxVal = (^Int(maxValue)) == 60 ? L102Language.isRTL ? "+60" : "60+" : (^Int(maxValue)).toString
            lblFilterCollection[0].text = L102Language.isRTL ? "\(maxVal)" + " - " + "\(^Int(minValue))" : "\(^Int(minValue))" + " - " + "\(maxVal)"
            self.dictFiltersApplied?.minAge = Double(Int(minValue))
            self.dictFiltersApplied?.maxAge = Double(Int(maxValue))
            
        case 1 :
            lblFilterCollection[1].text =  L102Language.isRTL ? "\(Int(maxValue * 20))" + " - " + "\(Int(minValue * 20))" : "\(Int(minValue * 20))" +  " - "  + "\(Int(maxValue * 20))"
            self.dictFiltersApplied?.minRating = Double(minValue)
            self.dictFiltersApplied?.maxRating = Double(maxValue)
            
        case 2 :
            let maxVal = (^Int(maxValue)) == 100 ? L102Language.isRTL ? "+100" : "100+" : (^Int(maxValue)).toString
            lblFilterCollection[2].text = L102Language.isRTL ? "\(maxVal)" + " - " + "\(^Int(minValue))" : "\(^Int(minValue))" + " - " + "\(maxVal)"
            self.dictFiltersApplied?.minRatingNumber = Double(minValue)
            self.dictFiltersApplied?.maxRatingNumber = Double(maxValue)
            
        case 3 :
            let maxVal = (^Int(maxValue)) == 100 ? L102Language.isRTL ? "+100" : "100+" : (^Int(maxValue)).toString
            
            lblFilterCollection[3].text = L102Language.isRTL ? "\(maxVal)" + " - " + "\(^Int(minValue))" : "\(^Int(minValue))" + " - " + "\(maxVal)"
            self.dictFiltersApplied?.minGameNumber = Double(minValue)
            self.dictFiltersApplied?.maxGameNumber = Double(maxValue)
            
        case 4 :
            let maxVal = (^Int(maxValue)) == 100 ? L102Language.isRTL ? "+100" : "100+" : (^Int(maxValue)).toString
            lblFilterCollection[4].text = L102Language.isRTL ? "\(maxVal)" + " - " + "\(^Int(minValue))" : "\(^Int(minValue))" + " - " + "\(maxVal)"
            self.dictFiltersApplied?.minGoals = Double(minValue)
            self.dictFiltersApplied?.maxGoals = Double(maxValue)
            
        case 5 :
            let maxVal = (^Int(maxValue)) == 100 ? L102Language.isRTL ? "+100" : "100+" : (^Int(maxValue)).toString
            lblFilterCollection[5].text = L102Language.isRTL ? "\(maxVal)" + " - " + "\(^Int(minValue))" : "\(^Int(minValue))" + " - " + "\(maxVal)"
            self.dictFiltersApplied?.minAssists = Double(minValue)
            self.dictFiltersApplied?.maxAssists = Double(maxValue)
            
        default : break
        }
    }
    
    //MARK: - APi's POsition Listing
    func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arr = responses.data else {return}
                
                self?.arrPostionListing = arr
                
                for model in arr {
                    
                    if self?.primaryPositionId == model._id {
                        self?.textFieldPrimaryPosition.text = L102Language.isRTL ? model.ar : model.en
                    }
                    
                    if self?.secondaryPositionId == model._id {
                        self?.textFieldSecondaryPosition.text = L102Language.isRTL ? model.ar : model.en
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiGetAllCities() {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getAllCites , completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? LocationModal else {return}
                guard let arr = responses.data else {return}
                
                let model = LanguageHandlerString.init()
                model._id = nil
                model.ar = "الكل"
                model.en = "All"
                
                self?.arrCityListing = arr
                self?.arrCityListing.insert(model, at: 0)
                
                if self?.cityId == nil {
                    
                    self?.textFieldCity.text = L102Language.isRTL ? model.ar : model.en
                    
                } else {
                    
                    guard let arr = self?.arrCityListing else {return}
                    
                    for model in arr {
                        
                        if self?.cityId == model._id {
                            self?.textFieldCity.text = L102Language.isRTL ? model.ar : model.en
                        }
                    }
                }
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK: - Btn's Action
    @IBAction func actionChoosePositions(_ sender: UIButton) {
        
        if self.arrPostionListing.count == 0 {
            return
        }
        
        selectedIndex = sender.tag
        
        if selectedIndex == 1 {
            self.configurePickerViews(array : self.arrPostionListing , textField : textFieldPrimaryPosition)
            
        } else {
            self.configurePickerViews(array : self.arrPostionListing , textField : textFieldSecondaryPosition)
        }
    }
    
    @IBAction func actionSelectCity(_ sender: UIButton) {
        
        if self.arrCityListing.count != 0 {
            selectedIndex = 3
            self.configurePickerViews(array : self.arrCityListing , textField : textFieldCity)
        }
    }
    
    @IBAction func actionApplyFilter(_ sender: UIButton) {
        
        var isDefault: Bool = false
        if let dictFiltersApplied = dictFiltersApplied {
            isDefault = ((^dictFiltersApplied.minAge == FilterPlayers.minAge.get().toDouble()) && (^dictFiltersApplied.maxAge == FilterPlayers.maxAge.get().toDouble()) && (^dictFiltersApplied.minRating == FilterPlayers.minRating.get().toDouble()) && (^dictFiltersApplied.maxRating == FilterPlayers.maxRating.get().toDouble()) && (^dictFiltersApplied.minRatingNumber == FilterPlayers.minRatingNumber.get().toDouble()) && (^dictFiltersApplied.maxRatingNumber == FilterPlayers.maxRatingNumber.get().toDouble()) && (^dictFiltersApplied.minGameNumber == FilterPlayers.minGames.get().toDouble()) && (^dictFiltersApplied.maxGameNumber == FilterPlayers.maxGames.get().toDouble()) && (^dictFiltersApplied.minGoals == FilterPlayers.minGoals.get().toDouble()) && (^dictFiltersApplied.maxGoals == FilterPlayers.maxGoals.get().toDouble()) && (^dictFiltersApplied.minAssists == FilterPlayers.minAssists.get().toDouble()) && (^dictFiltersApplied.maxAssists == FilterPlayers.maxAssists.get().toDouble()) && (dictFiltersApplied.primaryPosition == nil) && (dictFiltersApplied.secondaryPosition == nil) && (dictFiltersApplied.cityId == nil))
        }
        
        if isDefault {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select any value to apply filter".localized, type: .info)
            
        } else {
            self.delegate?.filterApplied(item: dictFiltersApplied, isDefault: isDefault)
            self.popVC()
        }
    }
    
    @IBAction func actionResetFilter(_ sender: Any) {
        
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل انت متأكد من اعاده التعيين" : "Are you sure you want to reset the filters?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            self?.resetFilter()
        }
    }
    
    func resetFilter() {
        
        let model = arrCityListing[0]
        
        textFieldSecondaryPosition.text = nil
        textFieldPrimaryPosition.text = nil
        self.cityId = nil
        
        textFieldCity.text = L102Language.isRTL ? model.ar : model.en
        
        dictFiltersApplied = PlayerFilterData(minAge : FilterPlayers.minAge.get().toDouble() , maxAge : FilterPlayers.maxAge.get().toDouble() , minRating : FilterPlayers.minRating.get().toDouble() , maxRating : FilterPlayers.maxRating.get().toDouble() , minRatingNumber : FilterPlayers.minRatingNumber.get().toDouble() , maxRatingNumber : FilterPlayers.maxRatingNumber.get().toDouble() , minGameNumber : FilterPlayers.minGames.get().toDouble(), maxGameNumber : FilterPlayers.maxGames.get().toDouble() , minGoals : FilterPlayers.minGoals.get().toDouble() , maxGoals : FilterPlayers.maxGoals.get().toDouble() , minAssists : FilterPlayers.minAssists.get().toDouble(), maxAssists : FilterPlayers.maxAssists.get().toDouble() , primaryPosition : nil, secondaryPosition : nil , cityId : nil)
        
        setFilterLblAndRangeBar()
        
        self.delegate?.filterApplied(item: dictFiltersApplied, isDefault: true)
    }
}

// MARK: - RangeSeekSliderDelegate
extension DiscoverPlayerFilterViewController: RangeSeekSliderDelegate {
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        let sliderTag = slider.tag
        lblFilterCollection.forEach { (label) in
            
            if(sliderTag == label.tag) {
                
                setLabelValue(tag : label.tag , minValue : Double(minValue) , maxValue :Double(maxValue))
                
                
            }
        }
    }
}
