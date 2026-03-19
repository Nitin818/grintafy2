//
//  AcademyFilterVC.swift
//  Grintafy
//
//  Created by Interns on 11/11/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol AcademyFilterViewControllerDelegate {
    
    func applyAcademyFilter(selectedMinPrice : String? , selectedMaxPrice : String? ,selectedMinDistance : String? ,selectedMaxDistance : String?,isFilterApplied : Bool?,selectedCityId:String?,selectedAgeGroup:[Int],selectedFilter:Int?)
}


class AcademyFilterVC: TopRatingsFilterVC  , RangeSeekSliderDelegate{
    
    
    @IBOutlet var sliderFilters  : [RangeSeekSlider]!
    @IBOutlet var lblFilterTitle : [UILabel]!
    @IBOutlet weak var viewFooter: UIView!
    @IBOutlet var lblFilterSliderRange: [UILabel]!

    //MARK:-Properties
    
    var arrFilter  =  [[LanguageHandlerString]]()
    
    var arrDiscoverFilter =  [["FilterTitle.chooseMatchType".localized]]
    var arrFilterSliderRange = ["FilterTitle.rangeValuePrice".localized,"FilterTitle.rangeValueDistance".localized,"FilterTitle.rangeValueFieldType".localized]
    
    var arrlblFilter  = ["FilterTitle.price".localized,"Distance","Size".localized]
    
    var arrDiscoverFilterSliderRange  = ["SAR 0 - SAR 1000+","2mi - 6mi","18 - 45"]
    
    var arrDiscoverlblFilter = ["FilterTitle.rangeValuePrice".localized,"FilterTitle.distance".localized,"FilterTitle.ageGroup".localized]
    
    // delegate variable
     @IBOutlet weak var wBtnReset: NSLayoutConstraint!
    
   // Paramters To be Passed
    var arrSelectedAmenities  = [String]()
    var arrSelectedGroundType = [String]()
    
    var arrAmenities = [LanguageHandlerString]()
    
    var selectedMaxPrice : String?
    var selectedMinPrice : String?
    
    var selectedMaxDistance : String?
    var selectedMinDistance : String?
    
    var selectedMaxSize : String?
    var selectedMinSize : String?
    
    var isDiscoverFieldFilter = false
    
    var isFilterApply = true
    
    var academyDelegate:AcademyFilterViewControllerDelegate?

    override func setUpTheme() {

        super.setUpTheme()
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterSliderRange[0].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterSliderRange[1].rx.textColor))
            .disposed(by: self.disposeBag)

        }

    //MARK:-Life Cycle Function
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpTheme()

        
//         wBtnReset.constant =  L102Language.isRTL ?  100 : 65
        
        initialSetUp()
        self.addBottomView()
        
        sliderFilters.forEach { slider in
            slider.delegate = self
            
            if (slider.handleImage != nil){
                
                if (^slider.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    slider.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
        }
        
        apiGetAmenitiesAndGrassType()
        
        lblFilterTitle.forEach { (lbl) in
            
            lbl.textAlignment = L102Language.isRTL ? .right : .left
        }
    }
    
    //MARK: - Custom Method
    
    func initialSetUp () {
        
       // let range    =  arrFilterSliderRange.count
      //  let arrLabel =  arrlblFilter
      //  let arrRange =  arrFilterSliderRange
        
//        for val in 0..<range {
//            lblFilterTitle[val].text = arrLabel[val]
//            lblFilterSliderRange[val].text = arrRange[val]
//        }
//
//        if L102Language.isRTL {
//
//            lblComment?.textAlignment = .right
//        } else {
//
//            lblComment?.textAlignment = .left
//
//        }
        
        //btnReset.contentHorizontalAlignment = .right
       // btnReset.titleLabel?.textAlignment =  L102Language.isRTL ? .right : .center
        
        
        setRetainValueOfRangeSlider()
        
    }
    
    
    
    func setRetainValueOfRangeSlider () {
        
        // Price Range
        
        if let minPriceValue = selectedMinPrice , let maxPriceValue = selectedMaxPrice {
        
            
        let max = maxPriceValue == "1000" ? "1000+" : maxPriceValue
            
        lblFilterSliderRange[0].text = "string.SAR".localized + " \(minPriceValue)" + " - " + "string.SAR".localized + " \(max)"
        resetFilterValue(rangeSlider : sliderFilters[0] , maxValue : Double(maxPriceValue).map{CGFloat($0)}! , minValue : Double(minPriceValue).map{CGFloat($0)}! )

        }
        
        // Distance Range
        if let minDistanceValue = selectedMinDistance , let maxDistancePriceValue = selectedMaxDistance {
            
            lblFilterSliderRange[1].text = "\(^minDistanceValue) " + "string.km".localized + " - " + "\(^maxDistancePriceValue) " + "string.km".localized
            
            resetFilterValue(rangeSlider : sliderFilters[1] , maxValue : Double(maxDistancePriceValue).map{CGFloat($0)}! , minValue : Double(minDistanceValue).map{CGFloat($0)}! )
        }
 
        
    }
    
    //MARK: - Show Picker for Time And Date
    
    func showDatePicker(sender : UIButton  , pickerTitle : String) {
        
//        let calendar = NSCalendar.current
//        let maxDate = calendar.date(byAdding: .month, value: 3, to: Date())
//
//        DatePickerDialog(showCancelButton: true).show(pickerTitle , doneButtonTitle: "string.Done".localized, cancelButtonTitle: "buttonTitle.cancel".localized, defaultDate: Date(), minimumDate: Date() , maximumDate: maxDate , datePickerMode: .date  , lastText: self.txtFieldDate.text) { (dateTime) in
//            if dateTime == nil {
//
//                self.txtFieldDate.text = self.txtFieldDate.text
//
//            }else{
//
//                let dateString = dateTime?.dateToString(format: Keys.dateFormat.rawValue)
//                self.txtFieldDate.text = dateString
//            }
//        }
    }

    
    //MARK: - Api's
    func apiGetAmenitiesAndGrassType () {
  
    }
    
    
    
    func setValueOfRangeSlider(tag : Int , minValue: Int?, maxValue: Int?) {
    
        switch tag {
            
        case 0 :
            let max = maxValue == 1000 ? "1000+" : maxValue?.toString
            
            selectedMinPrice = "\(^minValue)"
            selectedMaxPrice = "\(^maxValue)"
            lblFilterSliderRange[0].text = "string.SAR".localized + " \(^minValue)" + " - " + "string.SAR".localized + " \(^max)"
            
        case 1 :
            selectedMinDistance  = "\(^minValue)"
            selectedMaxDistance  = "\(^maxValue)"
            lblFilterSliderRange[1].text = "\(^minValue) " + "string.km".localized + " - " + "\(^maxValue) " + "string.km".localized

        default :
            break
        }
    }
    
    //MARK: - Slider Delegate Function
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        let value = slider.tag
        isFilterApply = true

        setValueOfRangeSlider(tag : value , minValue: Int(minValue), maxValue: Int(maxValue))
    }
}


//Button Action
extension AcademyFilterVC  {
    
    
    func resetFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
    
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
    }

    
    @IBAction func btnReset(_ sender: UIButton) {
        
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل انت متأكد من اعاده التعيين" : "Are you sure you want to reset the filters?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            
            self?.resetFilter()
            
        }
        
    }
    
    func resetFilter() {
        
        isFilterApply = false
        
        setValueOfRangeSlider(tag : 0 , minValue: Int(FilterFields.minPrice.get()), maxValue: Int(FilterFields.maxPrice.get()))
        setValueOfRangeSlider(tag : 1 , minValue: Int(FilterFields.minDistance.get()), maxValue: Int(FilterFields.maxDistance.get()))
        
        resetFilterValue(rangeSlider : sliderFilters[0] , maxValue : Double(FilterFields.maxPrice.get()).map{CGFloat($0)}! , minValue : Double(FilterFields.minPrice.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : sliderFilters[1] , maxValue : Double(FilterFields.maxDistance.get()).map{CGFloat($0)}! , minValue : Double(FilterFields.minDistance.get()).map{CGFloat($0)}! )
                
        
        selectedMinPrice = nil
        selectedMaxPrice = nil
        
        selectedMinDistance = nil
        selectedMaxDistance = nil
        
        selectedMinSize = "5"
        selectedMaxSize = "11"
        
        arrSelectedAmenities  = [String]()
        arrSelectedGroundType = [String]()
        
        super.btnActionReset(UIButton())
        
//        TableViewFilters.reloadData()
//
//        self.delegate?.applyFieldsFilter(selectedMinPrice : self.selectedMinPrice , selectedMaxPrice : self.selectedMaxPrice ,selectedMinDistance : self.selectedMinDistance ,selectedMaxDistance : self.selectedMaxDistance ,selectedMinSize : self.selectedMinSize ,selectedMaxSize : self.selectedMaxSize ,selectedAmenities : self.arrSelectedAmenities.count == 0 ? nil : self.arrSelectedAmenities ,selectedGroundType : self.arrSelectedGroundType.count == 0 ? nil : self.arrSelectedGroundType , isFilterApplied: false)
    }
    
    @IBAction func actionApplyFilter(_ sender: UIButton) {
        
        
//        if !isFilterApplied() {
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select any value to apply filter".localized, type: .info)
//            return
//        }
        
        
        self.selectedAgeGroup = self.selectedIndices
        //        self.selectedAgeGroup.removeAll()
        //        if self.selectedIndices.first != 0{
        //            self.selectedAgeGroup = self.selectedIndices
        //        }
        if self.selectedCityId == "" { self.selectedCityId = nil}
        if self.selectedAgeGroup.count < 1 { self.selectedAgeGroup.append(0) }
        
        let selectedFilter = self.selectedAgeGroup[0] == 0 && self.selectedCityId == nil ? IndividualFilterSelected.noFilter : self.selectedAgeGroup[0] == 0 && self.selectedCityId != nil ? IndividualFilterSelected.cityFilter : self.selectedAgeGroup[0] != 0 && self.selectedCityId == nil ? IndividualFilterSelected.ageFilter : IndividualFilterSelected.cityAgeFilter
        
        IndividualFilter().filter = 1
        
        academyDelegate?.applyAcademyFilter(selectedMinPrice: self.selectedMinPrice, selectedMaxPrice: self.selectedMaxPrice, selectedMinDistance: self.selectedMinDistance, selectedMaxDistance: self.selectedMaxDistance, isFilterApplied: isFilterApplied(), selectedCityId: selectedCityId, selectedAgeGroup: selectedAgeGroup, selectedFilter: selectedFilter)
        
//        delegate?.filterSelected(selectedCityId: selectedCityId, selectedAgeGroup: selectedAgeGroup, selectedTomTowId: selectedTomTowId, selectedTomCreatedOn:selectedTomCreatedOn, selectedTowCreatedOn:selectedTowCreatedOn,selectedFilter:selectedFilter)
      
        
        //        self.delegate?.applyFieldsFilter(selectedMinPrice : self.selectedMinPrice , selectedMaxPrice : self.selectedMaxPrice ,selectedMinDistance : self.selectedMinDistance ,selectedMaxDistance : self.selectedMaxDistance ,selectedMinSize : self.selectedMinSize ,selectedMaxSize : self.selectedMaxSize ,selectedAmenities : self.arrSelectedAmenities.count == 0 ? nil : self.arrSelectedAmenities ,selectedGroundType : self.arrSelectedGroundType.count == 0 ? nil : self.arrSelectedGroundType , isFilterApplied: isFilterApplied())
        
        popVC()
    }
    
    func isFilterApplied() -> Bool {
        
        //price
        if sliderFilters[0].selectedMinValue != (Double(FilterFields.minPrice.get()).map{CGFloat($0)}) || sliderFilters[0].selectedMaxValue != (Double(FilterFields.maxPrice.get()).map{CGFloat($0)}) {
            return true
        }

        //distance
        if sliderFilters[1].selectedMinValue != (Double(FilterFields.minDistance.get()).map{CGFloat($0)}) || sliderFilters[1].selectedMaxValue != (Double(FilterFields.maxDistance.get()).map{CGFloat($0)}) {
            return true
        }
        
        let selectedFilter = self.selectedAgeGroup[0] == 0 && self.selectedCityId == nil ? IndividualFilterSelected.noFilter : self.selectedAgeGroup[0] == 0 && self.selectedCityId != nil ? IndividualFilterSelected.cityFilter : self.selectedAgeGroup[0] != 0 && self.selectedCityId == nil ? IndividualFilterSelected.ageFilter : IndividualFilterSelected.cityAgeFilter
        
        if selectedFilter != 0{
            return true
        }
        
        return false
    }
}
