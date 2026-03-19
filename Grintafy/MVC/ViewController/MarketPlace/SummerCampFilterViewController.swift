//
//  SummerCampFilterViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 07/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

protocol DelegateSummerCampFilterImplemented {
    
    func filterApplied(data:SummerCampFilterData?)
}

enum ENUM_GENDER_TYPE_FROM_UI:String{
    
    case mixed = "Mix"
    case male = "Male"
    case female = "Female"
    
    var getServerType:String{
        
        switch self {
            
        case .mixed:
            return "mixed"
        case .male:
            return "male"
        case .female:
            return "female"
            
        }
    }
    
    var getTextToDisplay:String{
        
        switch self {
        case .mixed:
            return "Mix".localized
        case .male:
            return "Male".localized
        case .female:
            return "Female".localized
        }
        
    }
    
}

enum ENUM_GENDER_TYPE:Int{
    
    case both = 0
    case male
    case female
    
    var getServerType:String{
        
        switch self {
            
        case .both:
            return "mixed"
        case .male:
            return "male"
        case .female:
            return "female"
            
        }
    }
    
    var getTextToDisplay:String{
        
        switch self {
        case .both:
            return "Mix".localized
        case .male:
            return "Male".localized
        case .female:
            return "Female".localized
        }
        
    }
    
}

enum ENUM_GENDER_TYPE2:String{
    case both = "mixed"
    case male = "male"
    case female = "female"
    
    var getTextToDisplay:String{
        
        switch self {
        case .both:
            return "Mix".localized
        case .male:
            return "Male".localized
        case .female:
            return "Female".localized
        }
        
    }
    
    
    var getIconToDisplay:UIImage?{
        
        switch self {
        case .both:
            return AppMode.isDarkMode ? UIImage(named: "ic_both_light") : UIImage(named: "ic_both_dark")
        case .male:
            return AppMode.isDarkMode ? UIImage(named: "ic_male_light") : UIImage(named: "ic_male_dark")
        case .female:
            return AppMode.isDarkMode ? UIImage(named: "ic_female_light") : UIImage(named: "ic_female_dark")
        }
        
    }
}



struct SummerCampFilterData{
    
    var minDistanceSelected:Double?
    var maxDistanceSelected:Double?
    var minPriceSelected:Double?
    var maxPriceSelected:Double?
    var genderSelected:ENUM_GENDER_TYPE?
    var selectedAgeGroups:[String] = []
    var jsonSelectedAgeGroups:Any?{
        
        var list:[String] = []
        
        selectedAgeGroups.forEach { str in
            
            let twentyPlusReplaced = str.replacingOccurrences(of: "20+", with: "2024")
            let strFiltered = twentyPlusReplaced.replacingOccurrences(of: "+", with: "")
            let uReplaced = strFiltered.replacingOccurrences(of: "U", with: "")
            
            list.append(uReplaced)
        }
        
        return list.isEmpty ? nil : convertArrayIntoJson(array:list)
    }
    
    func convertArrayIntoJson(array: [String]?) -> String? {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            // string = string.replacingOccurrences(of: " ", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }

}

class SummerCampFilterViewController: BaseViewController {

    @IBOutlet weak var textFieldGender: TextFieldDropDown!
    @IBOutlet var collectionRangeSliderFilter: [RangeSeekSlider]!
    @IBOutlet var lblFilterValuesCollection: [UILabel]!
    @IBOutlet weak var wBtnReset: NSLayoutConstraint!
    @IBOutlet weak var collectionViewAgeGroup: UICollectionView!

    var ageGroupCollectionDataSource : CollectionViewDataSource?
    var arrayAgeGroup = ["U13","U14","U15","U16","U17","U18","U19","U20","20+","24+"]
    var genderPickerViewDataSource: PickerViewCustomDataSource?
    var genderPickerView = UIPickerView()
    var arrayGender = [LanguageHandlerString(ar: "Both".localized, en: "Both".localized),LanguageHandlerString(ar: "Male".localized, en: "Male".localized),LanguageHandlerString(ar: "Female".localized, en: "Female".localized)]
    var arrFiltersTitles = Arrays.filersDiscoverGame.get()
    var arrFiltersRange = Arrays.filterRangeDiscoverGame.get()
    
    var filterData:SummerCampFilterData?
    var delegate : DelegateSummerCampFilterImplemented?
    
    //local use params of set data
    var isReset = false

    var selectedAgeGroups:[String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()

        initialsetup()
        // Do any additional setup after loading the view.
    }
    
    func initialsetup() {

        uiSettings()
        setData()
        
    }
    
    func uiSettings() {
        
        textFieldGender.textAlignment = L102Language.isRTL ? .right : .left
        
        self.addBottomView()

        wBtnReset.constant =  L102Language.isRTL ?  100 : 65

        collectionRangeSliderFilter.forEach { (slider) in
            
            slider.delegate = self
            
            if (slider.handleImage != nil){
                
                if (^slider.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    slider.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
        }
        
        configureGenderPicker()
        
        if L102Language.isRTL{
            
            let offse3tX4: CGFloat = (^collectionViewAgeGroup?.contentSize.width - ^collectionViewAgeGroup?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewAgeGroup?.setContentOffset(CGPoint.init(x: offse3tX4, y: 0), animated: true)
            
        }else{
            collectionViewAgeGroup?.setContentOffset(.zero, animated: true)
            
        }
        
    }
    
    func setData(){
        
        if (filterData == nil){
            
            filterData = SummerCampFilterData(minDistanceSelected: FilterCamp.minDistance.get().toDouble(), maxDistanceSelected: FilterCamp.maxDistance.get().toDouble(), minPriceSelected: FilterCamp.minPrice.get().toDouble(), maxPriceSelected: FilterCamp.maxPrice.get().toDouble(), genderSelected: .both, selectedAgeGroups: [])
            
        }
        
        fillFromData()
        
    }

    
    func fillFromData() {
        
        setFilterValue(rangeSlider: collectionRangeSliderFilter[0], maxValue: CGFloat(Int(^self.filterData?.maxPriceSelected)), minValue: CGFloat(Int(^self.filterData?.minPriceSelected)))
        
        setFilterValue(rangeSlider: collectionRangeSliderFilter[1], maxValue: CGFloat(Int(^self.filterData?.maxDistanceSelected)), minValue: CGFloat(Int(^self.filterData?.minDistanceSelected)))
   
        self.selectedAgeGroups = self.filterData?.selectedAgeGroups ?? []
        configureCollectionViewAgeGroup(arr: arrayAgeGroup)
        
        if (self.filterData?.genderSelected != nil){
            textFieldGender.text = ^self.filterData?.genderSelected?.getTextToDisplay
        }
        
    }
    

    @IBAction func didTapApplyFilter(_ sender: UIButton) {
  
        delegate?.filterApplied(data: filterData)
        self.popVC()
        
    }
    
    
    @IBAction func didTapReset(_ sender: UIButton) {
        
        delegate?.filterApplied(data: nil)
        self.popVC()
        
    }
    
    @objc func didSelectAgeGroup(sender:UIButton){
        
        if (selectedAgeGroups.contains(self.arrayAgeGroup[sender.tag])){ //contains
            
            selectedAgeGroups.removeFirst(self.arrayAgeGroup[sender.tag])
            
        }else{ //not contains
            
            selectedAgeGroups.append(self.arrayAgeGroup[sender.tag])
            
        }
        
        self.filterData?.selectedAgeGroups = selectedAgeGroups
        
        self.collectionViewAgeGroup.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0)])
    }

    func configureCollectionViewAgeGroup (arr:[String]) {
        
        collectionViewAgeGroup.contentInset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
        
        collectionViewAgeGroup.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight

        collectionViewAgeGroup.showsHorizontalScrollIndicator = false
        collectionViewAgeGroup?.registerNibs(nibNames: [.AcademyAgeGroupCollectionViewCell])
        
        ageGroupCollectionDataSource = CollectionViewDataSource.init(items: arr, collectionView: collectionViewAgeGroup, cellIdentifier: "AcademyAgeGroupCollectionViewCell", headerIdentifier: nil, cellHeight: 36, cellWidth: 36, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? AcademyAgeGroupCollectionViewCell else { return }
            cell.selectedAgeGroups = self?.selectedAgeGroups ?? []
            cell.configureAgeGroupCell(ageGroup: item as? String)
            cell.btnAgeGroup.tag = indexPath?.row ?? 0
            cell.btnAgeGroup.addTarget(self, action: #selector(self?.didSelectAgeGroup(sender:)), for: .touchUpInside)
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            
        }, willDisplayCell: { (indexPath) in
        }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.collectionViewAgeGroup.dataSource = ageGroupCollectionDataSource
        self.collectionViewAgeGroup.delegate = ageGroupCollectionDataSource
        self.collectionViewAgeGroup.reloadData()
    }

    
    func configureGenderPicker(){
        
        self.configurePickerViews(array: arrayGender, textField: textFieldGender, pickerView: genderPickerView, dataSource: &(genderPickerViewDataSource)) { [weak self] (index, item) in
            
            let selectedRow = index
            
            let selectedGender = self?.arrayGender[selectedRow]
    
            self?.textFieldGender.text = ^selectedGender?.en
            
            let type = ENUM_GENDER_TYPE(rawValue: selectedRow) ?? .both
            
            self?.filterData?.genderSelected = type
            
        }
        
    }

}

// MARK: - RangeSeekSliderDelegate
extension SummerCampFilterViewController: RangeSeekSliderDelegate {
    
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

//MARK: - Helpers
extension SummerCampFilterViewController{
    
    func setFilterValue(rangeSlider : RangeSeekSlider? , maxValue : CGFloat , minValue : CGFloat ){
        
        rangeSlider?.selectedMinValue = minValue
        rangeSlider?.selectedMaxValue = maxValue
        
        rangeSlider?.refresh()
        
        
        switch (^rangeSlider?.tag){
            
        case 1:
            setLabelValue(tag : ^rangeSlider?.tag , minValue : Int(minValue) ,  maxValue : Int(maxValue))
            break
        case 2:
            
            setLabelValue(tag : ^rangeSlider?.tag , minValue : Int(minValue) ,  maxValue : Int(maxValue))
            break
            
        default:
            break
        }

    }
    
    //MARK: - Reset Slider Values & Label
    func setLabelValue(tag : Int , minValue : Int ,  maxValue : Int) {
        
        switch  tag {
            
        case 1 :
            
            let maxVal = maxValue == 1000 ? "1000+" : maxValue.toString
            lblFilterValuesCollection[0].text =  "string.SAR".localized + " \(minValue)"  + " - " + "string.SAR".localized +  " \(maxVal)"
            filterData?.minPriceSelected = Double(Int(minValue))
            filterData?.maxPriceSelected = Double(Int(maxValue))
            
        case 2 :
            lblFilterValuesCollection[1].text = "\(minValue) " +  "string.km".localized + " - "  + "\(maxValue) " +  "string.km".localized
            filterData?.minDistanceSelected = Double(Int(minValue))
            filterData?.maxDistanceSelected = Double(maxValue)
            
            
        default : break
        }
    }
    
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?,pickerView:UIPickerView?, dataSource:inout PickerViewCustomDataSource?,selctorBlock:@escaping SelectedRowBlock){
        
        textField?.tintColor = UIColor.clear
        textField?.inputView = pickerView
        
        dataSource = PickerViewCustomDataSource(textField:textField,picker: pickerView, items: array , columns: 1, aSelectedStringBlock:selctorBlock)
        
        dataSource?.isEnableDoneSelection = true
        
    }
}
