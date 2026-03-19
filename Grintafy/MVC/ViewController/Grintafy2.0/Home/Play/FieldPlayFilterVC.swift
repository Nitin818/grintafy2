//
//  FieldPlayFilterVC.swift
//  Grintafy
//
//  Created by admin on 26/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit


class FieldPlayFilterVC: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var buttonApply: UIButton!
    
    @IBOutlet weak var labelPrice: UILabel!
    @IBOutlet weak var labelDistance: UILabel!
    @IBOutlet weak var labelAgeGroup: UILabel!
    
    @IBOutlet weak var labelFieldLevel: UILabel!
    @IBOutlet var collectionRangeSliderFilter: [RangeSeekSlider]!
    @IBOutlet weak var txtFieldType: UITextField!
    @IBOutlet weak var btnBckk: UIButton!
    
    // MARK: - Properties
    
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var selectedPaymentType:String?
    var dictFiltersApplied : (minPrice : Double? , maxPrice : Double?, minSize : Double?, maxSize : Double? , minDistance : Double?, maxDistance : Double? , fieldType : String?)
    
    var index : Int?
    var matchTypeId : String?
    var gameTypeId  : String?
    var delegate : DelegatePlayFilterImplemented?
    var isReset = false
    var type : NewPlayType = .games
    var isFilterApplied = false
    var minPrice = 0.0
    var maxPrice = 0.0
    var minSize = 0.0
    var maxSize = 0.0
    var minDistance = 0.0
    var maxDistance = 0.0
    var gameType = ""
    var paymentType = ""
    var genderType = ""
    var fieldType = ""
    var fieldTypeID = ""
    var arrFilter  =  [LanguageHandlerString]()
    var arrAmenities = [LanguageHandlerString]()
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        initiallSetup()
        localizationSetup()
        setUpRangeSlider()
      //  if self.minPrice == 0.0{
       // }
    }
    
    func initiallSetup(){
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL {
            txtFieldType.textAlignment  = .right
            btnBckk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        } else {
            txtFieldType.textAlignment  = .left
        }
        txtFieldType?.text = "All".localized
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
                    collectionRangeSliderFilter[0].minValue = 0
                    collectionRangeSliderFilter[0].maxValue = 1000
                    collectionRangeSliderFilter[0].selectedMinValue = self.minPrice
                    collectionRangeSliderFilter[0].selectedMaxValue = self.maxPrice
                }else{
                    self.dictFiltersApplied.minPrice = Double(0)
                    self.dictFiltersApplied.maxPrice = Double(1000)
                    collectionRangeSliderFilter[0].minValue = 0
                    collectionRangeSliderFilter[0].selectedMinValue = 0
                    collectionRangeSliderFilter[0].maxValue = 1000
                    collectionRangeSliderFilter[0].selectedMaxValue = 1000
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
                
            
            }else if range.tag == 3{
                
                if isFilterApplied{
                    self.dictFiltersApplied.minSize = self.minSize
                    self.dictFiltersApplied.maxSize = self.maxSize
                    collectionRangeSliderFilter[2].minValue = 5
                    collectionRangeSliderFilter[2].maxValue = 11
                    collectionRangeSliderFilter[2].selectedMinValue = self.minSize
                    collectionRangeSliderFilter[2].selectedMaxValue = self.maxSize
                }else{
                    self.dictFiltersApplied.minSize = Double(5)
                    self.dictFiltersApplied.maxSize = Double(11)
                    collectionRangeSliderFilter[2].minValue = 5
                    collectionRangeSliderFilter[2].maxValue = 11
                    collectionRangeSliderFilter[2].selectedMinValue = 5
                    collectionRangeSliderFilter[2].selectedMaxValue = 11
                }
            }
        }
    
        collectionRangeSliderFilter[0].hideLabels = false
        if isFilterApplied{
            self.dictFiltersApplied.fieldType = self.fieldType
            self.txtFieldType.text = self.fieldType.localized
        }
    }
    
    
    func configurePickerViewsStr(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        if L102Language.isRTL {
            textField?.text =   array[0].ar
        }else{
            textField?.text =   array[0].en
        }
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
           // textField?.text = array[index].en
            
            if L102Language.isRTL {
                textField?.text =   array[index].ar
            }else{
                textField?.text =   array[index].en
            }
            
            
            self.fieldType = array[index].en ?? ""
            self.fieldTypeID = array[index]._id ?? ""
            
            
          //  self.setGameType(index: index)
        })
    }
    
    
    
    func resetFilter() {
        isReset = true
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[0] , maxValue : Double(FilterGames.maxPrice.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minPrice.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[1] , maxValue : Double(FilterGames.maxDistance.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minDistance.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : collectionRangeSliderFilter[2] , maxValue : Double(FilterGames.maxAge.get()).map{CGFloat($0)}! , minValue : Double(FilterGames.minAge.get()).map{CGFloat($0)}! )
        
        setLabelValue(tag : 1 , minValue : ^FilterGames.minPrice.get().toInt() ,  maxValue : ^FilterGames.maxPrice.get().toInt())
        setLabelValue(tag : 2 , minValue : ^FilterGames.minDistance.get().toInt() ,  maxValue : ^FilterGames.maxDistance.get().toInt())
        setLabelValue(tag : 3 , minValue : ^FilterGames.minAge.get().toInt() ,  maxValue : ^FilterGames.maxAge.get().toInt())

        self.txtFieldType.text = ""
        self.fieldType = ""
        self.fieldTypeID = ""
        delegate?.fieldFilterApplied(minPrice: nil, maxPrice: nil, minSize: nil, maxSize: nil, minDistance: nil, maxDistance: nil, fieldtype: nil,fieldTypeID: nil, isFilterApplied: false, type: self.type)
      
        self.popVC()
    }
}

// MARK: - Custom Methods
extension FieldPlayFilterVC {
    
    func localizationSetup() {
        labelHeaderTitle.text = "play.filters".localized
        buttonApply.setTitle("play.apply".localized, for: .normal)
        labelPrice.text = "FilterTitle.price".localized
        labelDistance.text = "FilterTitle.distance".localized
        labelAgeGroup.text = "Size".localized
        labelFieldLevel.text = "Type".localized
    }
    

    
    //MARK: - Reset Slider Values & Label
    func setLabelValue(tag : Int , minValue : Int ,  maxValue : Int) {
        
        switch  tag {
            
        case 1 :
            
            let maxVal = maxValue == 1000 ? "1000+" : maxValue.toString
            self.dictFiltersApplied.minPrice = Double(Int(minValue))
            self.dictFiltersApplied.maxPrice = Double(Int(maxValue))
            
        case 2 :
            self.dictFiltersApplied.minDistance = Double(minValue)
            self.dictFiltersApplied.maxDistance = Double(maxValue)
            
        case 3 :

            self.dictFiltersApplied.minSize = Double(minValue)
            self.dictFiltersApplied.maxSize = Double(maxValue)
            
        default : break
        }
    }
    
    func resetFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
        
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
    }
}

// MARK: - Action
extension FieldPlayFilterVC {
    @IBAction func actionRefresh(_ sender: UIButton) {
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل انت متأكد من اعاده التعيين" : "Are you sure you want to reset the filters?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            self?.resetFilter()
        }
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionApply(_ sender: UIButton) {
        
        delegate?.fieldFilterApplied(minPrice: self.dictFiltersApplied.minPrice, maxPrice: self.dictFiltersApplied.maxPrice, minSize: self.dictFiltersApplied.minSize, maxSize: self.dictFiltersApplied.maxSize, minDistance: self.dictFiltersApplied.minDistance, maxDistance: self.dictFiltersApplied.maxDistance, fieldtype: self.fieldType, fieldTypeID: self.fieldTypeID, isFilterApplied: true, type: self.type)
      
        
        self.isReset = false
        self.popVC()
    }
    
    @IBAction func actionFieldLevel(_ sender: UIButton) {
        self.index = 2
        
        configurePickerViewsStr(array: self.arrFilter, textField: self.txtFieldType)
    }
    

}

// MARK: - RangeSeekSliderDelegate
extension FieldPlayFilterVC: RangeSeekSliderDelegate {
    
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
