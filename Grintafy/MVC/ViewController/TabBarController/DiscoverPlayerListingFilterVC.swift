//
//  DiscoverPlayerListingFilterVC.swift
//  Grintafy
//
//  Created by admin on 30/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

protocol DelegatePlayerFilter {
    
    func filterApplied(maxAge : Double? , minAge : Double?, minRatedBy : Double?, maxRatedBy : Double? , city : String?, sortOrder : String?,isFilterApplied: Bool)
 
}

class DiscoverPlayerListingFilterVC: UIViewController {
    
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var lblSortTxt: UILabel!
    @IBOutlet weak var textFieldSort: AnimatableTextField!
    @IBOutlet weak var textFieldCity: AnimatableTextField!
    @IBOutlet weak var lblCityTxt: UILabel!
    @IBOutlet weak var lblAgeGroupTx: UILabel!
  //  @IBOutlet weak var ageSlider: RangeSeekSlider!
    @IBOutlet weak var lblNumberSortingTxt: UILabel!
  //  @IBOutlet weak var numberSortingSlider: RangeSeekSlider!
    @IBOutlet var collectionRangeSliderFilter: [RangeSeekSlider]!
    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var btnApply: UIButton!
    
    var selectedSort = 0
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var selectionType:SelectionType = .city
    var countryId : String?
    var arrayList:[LanguageHandlerString] = []
    var dictFiltersApplied : (maxAge : Double? , minAge : Double?, minRatedBy : Double?, maxRatedBy : Double? , city : String?, sortOrder : String?)
    var delegate : DelegatePlayerFilter?
    var isReset = false
    var isFilterApplied = false
    var minAge = 0.0
    var maxAge = 0.0
    var minRatedBy = 0.0
    var maxRatedBy = 0.0
    var city = ""
    var sortOrder = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initiallSetup()
        setUpRangeSlider()

    }
    
    func initiallSetup(){
//        if let nav = self.navigationController {
//            let interaction = CustomSwipeBackTransition(controller: nav)
//            navDelegate.interactionController = interaction
//            nav.delegate = navDelegate
//        }
        if L102Language.isRTL {
            textFieldSort.textAlignment  = .right
            textFieldCity?.textAlignment  = .right
           // btnBackk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        } else {
            textFieldSort.textAlignment  = .left
            textFieldCity?.textAlignment  = .left
        }
        lblHeader?.text = "play.filters".localized
        btnApply?.setTitle("Apply".localized, for: .normal)
        lblSortTxt?.text = "Sort".localized
        lblCityTxt?.text = "City".localized
        lblAgeGroupTx?.text = "FilterTitle.ageGroup".localized
        lblNumberSortingTxt?.text = "Number of ratings".localized
        textFieldCity?.placeholder = "All".localized
        self.textFieldSort.placeholder = "Location: Nearest First".localized
        if L102Language.isRTL {
            btnBck?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func setUpRangeSlider(){
        guard let font = UIFont(name: HelperNames.fontBoldName.get(), size: 17) else {return}
        collectionRangeSliderFilter.forEach { range in
            range.delegate = self
            range.minLabelFont = font
            range.maxLabelFont = font
            
            if range.tag == 0{
                if isFilterApplied{
                    self.dictFiltersApplied.minAge = self.minAge
                    self.dictFiltersApplied.maxAge = self.maxAge
                    collectionRangeSliderFilter[0].minValue = 8
                    collectionRangeSliderFilter[0].maxValue = 60
                    collectionRangeSliderFilter[0].selectedMinValue = self.minAge
                    collectionRangeSliderFilter[0].selectedMaxValue = self.maxAge
                }else{
                    self.dictFiltersApplied.minAge = Double(8)
                    self.dictFiltersApplied.maxAge = Double(60)
                    collectionRangeSliderFilter[0].minValue = 8
                    collectionRangeSliderFilter[0].selectedMinValue = 8
                    collectionRangeSliderFilter[0].maxValue = 60
                    collectionRangeSliderFilter[0].selectedMaxValue = 60
                }
            }else if range.tag == 1{
                
                if isFilterApplied{
                    self.dictFiltersApplied.minRatedBy = self.minRatedBy
                    self.dictFiltersApplied.maxRatedBy = self.maxRatedBy
                    collectionRangeSliderFilter[1].minValue = Double(0)
                    collectionRangeSliderFilter[1].maxValue = Double(100)
                    collectionRangeSliderFilter[1].selectedMinValue = self.minRatedBy
                    collectionRangeSliderFilter[1].selectedMaxValue = self.maxRatedBy
                }else{
                    self.dictFiltersApplied.minRatedBy = Double(0)
                    self.dictFiltersApplied.maxRatedBy = Double(1000)
                    collectionRangeSliderFilter[1].minValue = 0
                    collectionRangeSliderFilter[1].maxValue = 100
                    collectionRangeSliderFilter[1].selectedMinValue = 0
                    collectionRangeSliderFilter[1].selectedMaxValue = 100
                }
            }
        }
    
        collectionRangeSliderFilter[0].hideLabels = false
        if isFilterApplied{
            self.dictFiltersApplied.city = self.city
            self.dictFiltersApplied.sortOrder = self.sortOrder
            
            if let matchedItem = arrayList.first(where: { $0._id == self.city }) {
                let enValue = matchedItem.en
                let arValue = matchedItem.ar
                if L102Language.isRTL {
                    self.textFieldCity.text = arValue
                }else{
                    self.textFieldCity.text = enValue
                }
            }
            
            if self.sortOrder == "distance"{
                self.selectedSort = 0
                self.textFieldSort.text = "Location: Nearest First".localized
            }else{
                self.textFieldSort.text = "Rating: Higher First".localized
                self.selectedSort = 1
            }
        }
    }
    
    func setLabelValue(tag : Int , minValue : Int ,  maxValue : Int) {
        switch  tag {
        case 0 :
            
            self.dictFiltersApplied.minAge = Double(minValue)
            self.dictFiltersApplied.maxAge = Double(maxValue)
            
        case 1 :
            self.dictFiltersApplied.minRatedBy = Double(minValue)
            self.dictFiltersApplied.maxRatedBy = Double(maxValue)
        default : break
        }
    }
    
    func resetFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
        
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
    }
    
    func resetFilter(){
        
        isReset = true
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[0] , maxValue : Double("60").map{CGFloat($0)}! , minValue : Double("8").map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[1] , maxValue : Double("100").map{CGFloat($0)}! , minValue : Double("0").map{CGFloat($0)}! )
        
        setLabelValue(tag : 0 , minValue : ^FilterGames.minAge.get().toInt() ,  maxValue : ^FilterGames.maxAge.get().toInt())
        setLabelValue(tag : 1 , minValue : 0 ,  maxValue : 100)
        
        
        textFieldSort.text = ""
        textFieldCity.text = ""
        selectedSort = 0
        
        delegate?.filterApplied(maxAge : nil , minAge :nil, minRatedBy : nil, maxRatedBy : nil , city : nil, sortOrder : nil,isFilterApplied: false)
        
        self.popVC()
    }
    
    func configurePickerViewsStr(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
            textField?.text = L102Language.isRTL ? array[index].ar : array[index].en
            self.dictFiltersApplied.city = array[index]._id
           // self.setGameType(index: index)
        })
    }
    
    //MARK: IBActions
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func resetClicked(_ sender: UIButton) {
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل انت متأكد من اعاده التعيين" : "Are you sure you want to reset the filters?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            self?.resetFilter()
        }
    }
    
    @IBAction func sortClicked(_ sender: UIButton) {
        let vc = StoryboardScene.SideMenu.playerListingSortNewViewController.instantiate()
        vc.selectedBtn = selectedSort
        vc.updateDataClouser = {[self] value,value1 in
            textFieldSort.text = value
            selectedSort = value1
        }
        self.presentVC(vc)
    }
    
    
    @IBAction func cityClicked(_ sender: UIButton) {
        self.configurePickerViewsStr(array: L102Language.isRTL ? self.arrayList :  self.arrayList, textField: self.textFieldCity)
    }
    
    
    @IBAction func applyClicked(_ sender: UIButton) {
        if selectedSort == 0 {
            self.dictFiltersApplied.sortOrder = "distance"
        }else{
            self.dictFiltersApplied.sortOrder = "ratings"
        }
        
        if textFieldCity.text == "All" || textFieldCity.text == ""{
            self.dictFiltersApplied.city = nil
        }
        
        delegate?.filterApplied(maxAge: self.dictFiltersApplied.maxAge, minAge: self.dictFiltersApplied.minAge, minRatedBy: self.dictFiltersApplied.minRatedBy, maxRatedBy: self.dictFiltersApplied.maxRatedBy, city: self.dictFiltersApplied.city, sortOrder: self.dictFiltersApplied.sortOrder, isFilterApplied: true)
        self.popVC()
    }
    
}

// MARK: - RangeSeekSliderDelegate
extension DiscoverPlayerListingFilterVC: RangeSeekSliderDelegate {
    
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
