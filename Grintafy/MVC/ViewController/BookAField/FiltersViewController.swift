//
//  FiltersViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 26/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import RangeSeekSlider
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


protocol FilterViewControllerDelegate {
    
    func applyFieldsFilter( selectedMinPrice : String? , selectedMaxPrice : String? ,selectedMinDistance : String? ,selectedMaxDistance : String? ,selectedMinSize : String? ,selectedMaxSize : String? ,selectedAmenities : [String]? ,selectedGroundType : [String]? , isFilterApplied : Bool?)
}
 


class FiltersViewController: BaseViewController  , RangeSeekSliderDelegate{
    
    @IBOutlet weak var TableViewFilters: UITableView!
     @IBOutlet weak var txtFieldDate: UITextField!
    
    @IBOutlet var sliderFilters  : [RangeSeekSlider]!
    @IBOutlet var lblFilterTitle : [UILabel]!
    @IBOutlet weak var viewFooter: UIView!
    @IBOutlet weak var btnReset: UIButton!
    @IBOutlet var lblFilterSliderRange: [UILabel]!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnViewFields: UIButton!

    //MARK:-Properties
    var filterDataSource : FiltersTableDataSource?
    
    var arrFilter  =  [[LanguageHandlerString]]()
    
    var arrDiscoverFilter =  [["FilterTitle.chooseMatchType".localized]]
    var arrFilterSliderRange = ["FilterTitle.rangeValuePrice".localized,"FilterTitle.rangeValueDistance".localized,"FilterTitle.rangeValueFieldType".localized]
    
    var arrlblFilter  = ["FilterTitle.price".localized,"Distance","Size".localized]
    
    var arrDiscoverFilterSliderRange  = ["SAR 0 - SAR 1000+","2mi - 6mi","18 - 45"]
    
    var arrDiscoverlblFilter = ["FilterTitle.rangeValuePrice".localized,"FilterTitle.distance".localized,"FilterTitle.ageGroup".localized]
    
    // delegate variable
    var delegate : FilterViewControllerDelegate?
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
    let disposeBag = DisposeBag()

    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterSliderRange[0].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterSliderRange[1].rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFilterSliderRange[2].rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnViewFields.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        }

    //MARK:-Life Cycle Function
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        
         wBtnReset.constant =  L102Language.isRTL ?  100 : 65
        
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
        
        configureFilterTable()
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
        
        
        // Size Range
        if let minSizeValue = selectedMinSize , let maxSizeValue = selectedMaxSize {
            
            lblFilterSliderRange[2].text = "\(^minSizeValue)" + "*\(^minSizeValue)" + " - " + "\(^maxSizeValue)" + "*\(^maxSizeValue)"
            resetFilterValue(rangeSlider : sliderFilters[2] , maxValue : Double(maxSizeValue).map{CGFloat($0)}! , minValue : Double(minSizeValue).map{CGFloat($0)}! )
        }
        
    }
    
    //MARK: - Show Picker for Time And Date
    
    func showDatePicker(sender : UIButton  , pickerTitle : String) {
        
        let calendar = NSCalendar.current
        let maxDate = calendar.date(byAdding: .month, value: 3, to: Date())
        
        DatePickerDialog(showCancelButton: true).show(pickerTitle , doneButtonTitle: "string.Done".localized, cancelButtonTitle: "buttonTitle.cancel".localized, defaultDate: Date(), minimumDate: Date() , maximumDate: maxDate , datePickerMode: .date  , lastText: self.txtFieldDate.text) { (dateTime) in
            if dateTime == nil {
                
                self.txtFieldDate.text = self.txtFieldDate.text
                
            }else{
                
                let dateString = dateTime?.dateToString(format: Keys.dateFormat.rawValue)
                self.txtFieldDate.text = dateString
            }
        }
    }

    
    //MARK: - Api's
    func apiGetAmenitiesAndGrassType () {
    
        APIManager.shared.request(with: BookAFieldEndPoint.getAmenitiesAndtypes , completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? Filtermodel else {return}
                guard let filterData = responses.data  else {return}
                
                
                if let groundType = filterData.groundtypes , let amenities = filterData.amenities {
                
                    self.arrFilter.append(groundType)
                    self.arrAmenities = amenities
                    
                    var arr = amenities
                    
                    let model : LanguageHandlerString = LanguageHandlerString.init()
                    model._id = "All"
                    model.ar  = "الكل"
                    model.en  = "All"
                    arr.insert(model, at: 0)

                    self.arrFilter.append(arr)
                }
                
                self.filterDataSource?.items = self.arrFilter
                self.TableViewFilters.reloadData()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
            }, loader: true)
    }
    
    
    //MARK:-Table View Configure Function
    func configureFilterTable() {
        
        filterDataSource = FiltersTableDataSource(items:isDiscoverFieldFilter == true ? arrDiscoverFilter : arrFilter, tableView: TableViewFilters, cellIdentifier: CellIdentifiers.FiltersTableViewCell.rawValue, configureCellBlock: { [weak self ] (cell, items, indexpath) in
            
            guard let cell = cell as? FiltersTableViewCell else {return}
            guard let items = items as? LanguageHandlerString else {return}
//            cell.lblFilters.text = items as? String
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (cell.lblFilters.rx.textColor))
                
                .disposed(by: self!.disposeBag)

            let str = L102Language.isRTL ? items.ar : items.en
            
            if let item = str , let indexPath = indexpath {
                
                cell.lblFilters.text = item.capitalizingFirstLetter()
                cell.configureFilterCell(model : items , indexPath : indexPath , selectedAmenities : self?.arrSelectedAmenities , selectedGroundType : self?.arrSelectedGroundType)
            }
            
        }, aRowSelectedListener: { (indexPath, cell) in
            
            guard  let item = self.arrFilter[indexPath.section][indexPath.row]._id else {return}
            
                if indexPath.section == 0 {
                    
                    self.arrSelectedGroundType.contains(item) ? self.arrSelectedGroundType.removeAll(item) : self.arrSelectedGroundType.append(^self.arrFilter[0][indexPath.row]._id)
                    
                }else {
                    
                    if indexPath.row == 0 {
                    
                        self.arrSelectedAmenities =  self.arrSelectedAmenities.count == self.arrFilter[1].count ? [] : self.arrFilter[1].map{return /$0._id}
                        
                    } else {
                    
                        if self.arrSelectedAmenities.contains(item){
                            
                            self.arrSelectedAmenities.removeAll(item)
                            
                            if self.arrSelectedAmenities.contains(^self.arrFilter[1][0]._id)  {
                                self.arrSelectedAmenities.removeAll(^self.arrFilter[1][0]._id)
                            }
                        
                        } else {
                            self.arrSelectedAmenities.append(^self.arrFilter[1][indexPath.row]._id)
                            
                            if self.arrSelectedAmenities.count == self.arrAmenities.count {
                                self.arrSelectedAmenities.append(^self.arrFilter[1][0]._id)
                            }
                        }
                    }
                }
                
                UIView.performWithoutAnimation({
                    
                    UIView.setAnimationsEnabled(false)
                    let loc = self.TableViewFilters.contentOffset
                    self.TableViewFilters.reloadData()
                    self.TableViewFilters.contentOffset = loc
                    UIView.setAnimationsEnabled(true)
                })

//            }
        
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (section) -> UIView? in
            
            let headerView = UIView()
            let headerChildView = UIView(frame: CGRect(x: 0, y: 0, width: self.TableViewFilters.frame.width, height:64))
            headerChildView.backgroundColor = AppMode.isDarkMode ? .clear : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
            let label = UILabel(frame : CGRect(x: 48, y: 20, w: Screen.WIDTH - 96, h: 20))
            label.textAlignment = L102Language.isRTL ? .right : .left

            label.font = UIFont(name: HelperNames.fontName.get() , size: 12)
            
            label.textColor = UIColor.gray
            headerChildView.addSubview(label)
            
            label.text = section == 0 ? self.isDiscoverFieldFilter == true ? SectionHeaderText.matchType.get() : SectionHeaderText.type.get() : SectionHeaderText.amenities.get()
            
            headerView.addSubview(headerChildView)
            return headerView
        })
        
        TableViewFilters.dataSource = filterDataSource
        TableViewFilters.delegate   = filterDataSource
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
            
        case 2 :
            selectedMinSize  = "\(^minValue)"
            selectedMaxSize  = "\(^maxValue)"
            lblFilterSliderRange[2].text = "\(^minValue)" + "*\(^minValue)" + " - " + "\(^maxValue)" + "*\(^maxValue)"
            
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
extension FiltersViewController  {
    
    
    func resetFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
    
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
    }
    
    //Button Choose date
    @IBAction func actionChooseDate(_ sender: UIButton) {
        
        showDatePicker(sender: sender, pickerTitle: "ChooseDate".localized)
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
        setValueOfRangeSlider(tag : 2 , minValue: Int(FilterFields.minSize.get()), maxValue: Int(FilterFields.maxSize.get()))
        
        
        resetFilterValue(rangeSlider : sliderFilters[0] , maxValue : Double(FilterFields.maxPrice.get()).map{CGFloat($0)}! , minValue : Double(FilterFields.minPrice.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : sliderFilters[1] , maxValue : Double(FilterFields.maxDistance.get()).map{CGFloat($0)}! , minValue : Double(FilterFields.minDistance.get()).map{CGFloat($0)}! )
        
        resetFilterValue(rangeSlider : sliderFilters[2] , maxValue : Double(FilterFields.maxSize.get()).map{CGFloat($0)}! , minValue : Double(FilterFields.minSize.get()).map{CGFloat($0)}! )
        
        
        selectedMinPrice = nil
        selectedMaxPrice = nil
        
        selectedMinDistance = nil
        selectedMaxDistance = nil
        
        selectedMinSize = "5"
        selectedMaxSize = "11"
        
        arrSelectedAmenities  = [String]()
        arrSelectedGroundType = [String]()
        
        TableViewFilters.reloadData()
        
        self.delegate?.applyFieldsFilter(selectedMinPrice : self.selectedMinPrice , selectedMaxPrice : self.selectedMaxPrice ,selectedMinDistance : self.selectedMinDistance ,selectedMaxDistance : self.selectedMaxDistance ,selectedMinSize : self.selectedMinSize ,selectedMaxSize : self.selectedMaxSize ,selectedAmenities : self.arrSelectedAmenities.count == 0 ? nil : self.arrSelectedAmenities ,selectedGroundType : self.arrSelectedGroundType.count == 0 ? nil : self.arrSelectedGroundType , isFilterApplied: false)
    }
    
    @IBAction func actionApplyFilter(_ sender: UIButton) {
        
        if !isFilterApplied() {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select any value to apply filter".localized, type: .info)
            return
        }
        
        self.delegate?.applyFieldsFilter(selectedMinPrice : self.selectedMinPrice , selectedMaxPrice : self.selectedMaxPrice ,selectedMinDistance : self.selectedMinDistance ,selectedMaxDistance : self.selectedMaxDistance ,selectedMinSize : self.selectedMinSize ,selectedMaxSize : self.selectedMaxSize ,selectedAmenities : self.arrSelectedAmenities.count == 0 ? nil : self.arrSelectedAmenities ,selectedGroundType : self.arrSelectedGroundType.count == 0 ? nil : self.arrSelectedGroundType , isFilterApplied: isFilterApplied())
        
        popVC()
    }
    
    func isFilterApplied() -> Bool {
        //price
        if sliderFilters[0].selectedMinValue != (Double(FilterFields.minPrice.get()).map{CGFloat($0)}) || sliderFilters[0].selectedMaxValue != (Double(FilterFields.maxPrice.get()).map{CGFloat($0)}) {
            return true
        }
        
        //size
        if sliderFilters[2].selectedMinValue != (Double(FilterFields.minSize.get()).map{CGFloat($0)}) || sliderFilters[2].selectedMaxValue != (Double(FilterFields.maxSize.get()).map{CGFloat($0)}) {
            return true
        }
        
        //distance
        if sliderFilters[1].selectedMinValue != (Double(FilterFields.minDistance.get()).map{CGFloat($0)}) || sliderFilters[1].selectedMaxValue != (Double(FilterFields.maxDistance.get()).map{CGFloat($0)}) {
            return true
        }
        
        if !arrSelectedAmenities.isEmpty || !arrSelectedGroundType.isEmpty {
            return true
        }
        
        return false
    }
}
