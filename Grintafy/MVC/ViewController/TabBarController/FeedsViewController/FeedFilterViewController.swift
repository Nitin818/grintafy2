//
//  FeedFilterViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 28/04/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import SideMenu

struct FeedFilterData {
    
    var arrayCountries:[LanguageHandlerString] = []
    var arrayCities:[LanguageHandlerString] = []
    var selectedCountryId:String?
    var selectedCityId:String?
    var arrayCategories:[FeedCategories] = []
    var selectedAgeGroups:[String] = []
    var arrayPositionTags:[LanguageHandlerString] = []
    var arraySelectedPositionTags:[LanguageHandlerString] = []
    var isNearby:Bool = false
    var isVideoFeeds:Bool = true
    var isImageFeeds:Bool = false
    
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
    
    var jsonSelectedPositions:Any?{
        
        var ids = arraySelectedPositionTags.map({/$0._id})
        ids.removeAll(where: {$0 == "all_static"})
        
        return ids.isEmpty ? nil : convertArrayIntoJson(array:ids)
        
    }
    
    var jsonSelectedCategories:Any?{
        
        let selectedList = arrayCategories.filter({$0.isSelected})
        
        var ids = selectedList.map({/$0._id})
        ids.removeAll(where: {$0 == "all_static"})
        
        return ids.isEmpty ? nil : convertArrayIntoJson(array:ids)
        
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


class FeedFilterViewController: BaseViewController {
    
    //MARK:- Outlets
    @IBOutlet weak var btnImageFeeds: UIButton!
    @IBOutlet weak var btnVideoFeeds: UIButton!
    @IBOutlet weak var btnAllFeeds: UIButton!
    @IBOutlet weak var viewPositions: UIView!
    @IBOutlet weak var viewNearby: UIView!
    @IBOutlet weak var btnReset: UIButton!
    @IBOutlet weak var heightConstraintTagListView: NSLayoutConstraint!
    @IBOutlet weak var heightConstraintCategories: NSLayoutConstraint!
    @IBOutlet weak var tagListViewPositions: JCTagListView!
    @IBOutlet weak var collectionViewAgeGroup: UICollectionView!
    @IBOutlet weak var collectionViewCategories: UICollectionView!
    @IBOutlet weak var btnCountry: UIButton!
    @IBOutlet weak var btnCity: UIButton!
    @IBOutlet weak var textFieldCity: UITextField!
    @IBOutlet weak var textFieldCountry: UITextField!
    @IBOutlet weak var btnSwitchNearby: UISwitch!
    @IBOutlet weak var viewCountry: UIView!
    @IBOutlet weak var viewCity: UIView!
    
    var dataSourceCategoryCollectionView:CollectionViewDataSource?
    var ageGroupCollectionDataSource : CollectionViewDataSource?
    var layout = JCCollectionViewTagFlowLayout()
    
    var arrayCategories:[FeedCategories] = []{
        didSet{
            
            self.configureCategoryCollectionView(arr: arrayCategories)
        }
    }
    var arrTags = [LanguageHandlerString]()
    var selectedPositionTags = [LanguageHandlerString]()
   
    var arrayAgeGroup = ["U13","U14","U15","U16","U17","U18","U19","U20","20+","24+"]
    var selectedAgeGroups:[String] = []
    
    var countryPickerDataSource: PickerViewCustomDataSource?
    var countryPickerView = UIPickerView()
    
    var cityPickerDataSource: PickerViewCustomDataSource?
    var cityPickerView = UIPickerView()

    var arrayCountries:[LanguageHandlerString] = []{
        didSet{
            self.configureCountryPickerView()
        }
    }
    var arrayCities:[LanguageHandlerString] = []{
        didSet{
            self.configureCityPickerView()
        }
    }
    var countryId : String?
    var cityId: String?
    var filterData:FeedFilterData?
    
    var callBackFilterUpdate:((FeedFilterData?)->())? = nil
    var isFromMainFeed = false
    
    var tempRightMenuNavigationController:SideMenuNavigationController? = nil
    var tempLeftMenuNavigationController:SideMenuNavigationController? = nil
    //MARK:- View controller lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        initialSetup()
        tempRightMenuNavigationController = (SideMenuManager.default.rightMenuNavigationController)
        tempLeftMenuNavigationController = (SideMenuManager.default.leftMenuNavigationController)
       
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if (isFromMainFeed){
            
            (SideMenuManager.default.rightMenuNavigationController) = nil
            (SideMenuManager.default.leftMenuNavigationController) = nil
        }
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        if (isFromMainFeed){
            
            (SideMenuManager.default.leftMenuNavigationController) = tempLeftMenuNavigationController
            (SideMenuManager.default.rightMenuNavigationController) = tempRightMenuNavigationController
        }
    }
    
    @IBAction func didTapReset(_ sender: Any) {

        callBackFilterUpdate?(nil)
        self.dismiss(animated: true, completion: nil)
        
    }
    
    func setRTL(){
        
        btnCity.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        btnCountry.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        
        textFieldCity.textAlignment = L102Language.isRTL ? .right : .left
        textFieldCountry.textAlignment = L102Language.isRTL ? .right : .left
        self.tagListViewPositions.isRTL = L102Language.isRTL
        
        if L102Language.isRTL{
            
            let offse3tX4: CGFloat = (^collectionViewAgeGroup?.contentSize.width - ^collectionViewAgeGroup?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewAgeGroup?.setContentOffset(CGPoint.init(x: offse3tX4, y: 0), animated: true)
            
        }else{
            collectionViewAgeGroup?.setContentOffset(.zero, animated: true)
            
        }
    }
    
    func setColors(){
        
        btnSwitchNearby.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnSwitchNearby.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        btnSwitchNearby.cornerRadiusCustom = 16
        
    }
    
    func initialSetup(){
        
        
        setRTL()
        
        setColors()

        btnSwitchNearby.addTarget(self, action: #selector(self.didTapNearby), for: .valueChanged)
        
        if filterData == nil{
            
            if let countries =  GetLocation.Country.get() as? Router {
                self.setupAPILocation(ApiRouter: countries) { [weak self] countriesList in
                    
                    var list = countriesList
                    list.insertFirst(LanguageHandlerString.init(_id: nil, ar: "All".localized, en: "All".localized))
                    
                    self?.arrayCountries =  list
                }
            }
            
//            self.selectedAgeGroups = self.arrayAgeGroup
            configureCollectionViewAgeGroup(arr: arrayAgeGroup)
            
            configureTagListView()
            apiPositionListing()
            apiGetFeedCategories()
            
            textFieldCountry.text = "All".localized
            textFieldCity.text = "All".localized
            
            didTapFeedsType(btnVideoFeeds)
            
            
        }else{
            
            setFilterSelectedData()
            
        }
        
    }
    
    func setFilterSelectedData(){
        
        btnSwitchNearby.isOn = ^filterData?.isNearby
        countryId = filterData?.selectedCountryId
        cityId = filterData?.selectedCityId
        
        self.arrayCategories = filterData?.arrayCategories ?? []
        self.arrayCountries = filterData?.arrayCountries ?? []
        self.arrayCities = filterData?.arrayCities ?? []
        self.selectedAgeGroups = filterData?.selectedAgeGroups ?? []
        self.selectedPositionTags = filterData?.arraySelectedPositionTags ?? []
        self.arrTags = filterData?.arrayPositionTags ?? []
        
        
        
        self.configureCityPickerView()
        self.configureTagListView()
        self.setTagViewValues(arr: self.arrTags)
        self.tagListViewPositions.selectedTags = NSMutableArray.init(array: self.selectedPositionTags)
        self.configureCountryPickerView()
        self.configureCategoryCollectionView(arr: self.arrayCategories)
        self.configureCollectionViewAgeGroup(arr: self.arrayAgeGroup)
        
        let selectedCountry = self.arrayCountries.first(where: {$0._id == ^countryId})
        
        textFieldCountry.text = L102Language.isRTL ? selectedCountry?.ar ?? "All".localized : selectedCountry?.en ?? "All".localized
        
        let selectedCity = self.arrayCities.first(where: {$0._id == ^cityId})
        
        textFieldCity.text = L102Language.isRTL ? selectedCity?.ar ?? "All".localized : selectedCity?.en ?? "All".localized
        
        didTapFeedsType(^filterData?.isVideoFeeds ? btnVideoFeeds : ^filterData?.isImageFeeds ? btnImageFeeds : btnAllFeeds)
        
        didTapNearby()
        
    }
    
    //MARK:- Actions
    
    @objc func didTapNearby(){
        
        self.viewCountry.alpha = 0
        self.viewCity.alpha = 0
        
        UIView.animate(withDuration: 0.2) {
            
            self.viewCountry.isHidden = self.btnSwitchNearby.isOn
            self.viewCity.isHidden = self.btnSwitchNearby.isOn
            self.view.layoutIfNeeded()
            
        } completion: { _ in
            
            self.viewCountry.alpha = self.btnSwitchNearby.isOn ? 0 : 1
            self.viewCity.alpha = self.btnSwitchNearby.isOn ? 0 : 1
        }

        
    }
    
    @IBAction func didTapFeedsType(_ sender: UIButton) {
        
        btnAllFeeds.isSelected = sender == btnAllFeeds
        btnVideoFeeds.isSelected = sender == btnVideoFeeds
        btnImageFeeds.isSelected = sender == btnImageFeeds
        
        setSelected(sender: btnAllFeeds)
        setSelected(sender: btnVideoFeeds)
        setSelected(sender: btnImageFeeds)
        
    }
    
    func setSelected(sender:UIButton){
        
        sender.backgroundColor = sender.isSelected ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.clear
        sender.layer.borderWidth = 1
        sender.layer.borderColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        sender.layer.masksToBounds = true
        sender.layer.cornerRadius = 4
        
        sender.setTitleColor(sender.isSelected ? (AppMode.isDarkMode ? UIColor.black : UIColor.white) : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)), for: .normal)
        sender.titleLabel?.font = sender.isSelected ? R.font.circularStdBold(size: 14) : R.font.circularStdMedium(size: 14)
        
    }
    
    @IBAction func didTapApply(_ sender: Any) {
        
        filterData = FeedFilterData()
        filterData?.arrayCountries = self.arrayCountries
        filterData?.arrayCities = self.arrayCities
        filterData?.arrayPositionTags = self.arrTags
        filterData?.selectedAgeGroups = self.selectedAgeGroups
        filterData?.arraySelectedPositionTags = self.selectedPositionTags
        filterData?.arrayCategories = self.arrayCategories
        filterData?.isNearby = self.btnSwitchNearby.isOn
        filterData?.selectedCountryId = btnSwitchNearby.isOn ? nil : self.countryId
        filterData?.selectedCityId = btnSwitchNearby.isOn ? nil : self.cityId
        filterData?.isVideoFeeds = ^btnVideoFeeds?.isSelected
        filterData?.isImageFeeds = ^btnImageFeeds?.isSelected
        
        if (self.countryId == nil && self.cityId == nil && filterData?.jsonSelectedPositions == nil && selectedAgeGroups.isEmpty && filterData?.jsonSelectedCategories == nil && !btnSwitchNearby.isOn && ^filterData?.isVideoFeeds == true){
            
            callBackFilterUpdate?(nil)
            
        }else{
            
            callBackFilterUpdate?(filterData)
            
        }
        
        self.dismiss(animated: true, completion: nil)
        
    }
    
    @IBAction func didTapCountry(_ sender: Any) {
        
        textFieldCountry.becomeFirstResponder()
        
    }
    
    @IBAction func didTapCity(_ sender: Any) {
        
        if (^textFieldCountry.text?.isEmpty) && self.arrayCities.isEmpty{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select country first".localized, type: .info)
            
            return
            
        }else if (textFieldCountry.text == "All".localized) {
            
            return
        }
        
        
        textFieldCity.becomeFirstResponder()
        
    }
    
    @objc func didTapCategory(sender:UIButton){
        
        if (sender.tag == 0){
            
            self.actionCategoriesAllClick(sender: sender)
            
        }else{ //other tags click
          
            self.arrayCategories[sender.tag].isSelected = !(^self.arrayCategories[sender.tag].isSelected)
            
            let isNeedToSelectAll = self.arrayCategories.filter({$0._id != "all_static"}).filter({$0.isSelected == true}).count == self.arrayCategories.count - 1
            
            if (isNeedToSelectAll){
                
                let button = UIButton()
                button.tag = 0
                self.actionCategoriesAllClick(sender: button)
                
            }else{
                
                self.arrayCategories[0].isSelected = isNeedToSelectAll
            }
        }
        
        self.collectionViewCategories.reloadData()
        
    }
    
    func actionCategoriesAllClick(sender:UIButton){
        
        self.arrayCategories[sender.tag].isSelected = true
        
        self.arrayCategories.forEach { category in

            if self.arrayCategories[sender.tag]._id != category._id{
                
                category.isSelected = false
                
            }

        }
    }
    
    func actionPositionsAllClick(){
        
        self.tagListViewPositions.selectedTags = NSMutableArray.init(array: [self.arrTags[0]])

        self.tagListViewPositions.collectionView.reloadData()
    }
    
    @objc func didSelectAgeGroup(sender:UIButton){
        
        if (selectedAgeGroups.contains(self.arrayAgeGroup[sender.tag])){ //contains
            
            selectedAgeGroups.removeFirst(self.arrayAgeGroup[sender.tag])
            
        }else{ //not contains
            
            selectedAgeGroups.append(self.arrayAgeGroup[sender.tag])
            
        }
        
        self.collectionViewAgeGroup.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0)])
    }
    
    @objc func didTapDoneOnSelectCountry(sender:Any){
        
        let selectedIndex = countryPickerView.selectedRow(inComponent: 0)
        
        if selectedIndex == 0{ //you selected all
            
            self.textFieldCity.text = "All".localized
            self.textFieldCountry.text = "All".localized
            
            self.countryId = nil
            self.cityId = nil
            
            textFieldCountry.resignFirstResponder()
            
            return
        }
        
        self.textFieldCity.text = ""
        self.cityId = nil
        
        guard let model : LanguageHandlerString = self.arrayCountries[selectedIndex] as? LanguageHandlerString else{ return }
        self.textFieldCountry?.text = L102Language.isRTL ? ^model.ar  : ^model.en
        
        if self.countryId != model._id{
            
            self.countryId = model._id
            
            
            if !(^self.textFieldCountry.text).isEmpty {
                
                guard let cities =  GetLocation.City(^self.countryId).get() as? Router else {return}
                
                self.setupAPILocation(ApiRouter: cities) { [weak self] citiesList in
                    
                    var list = citiesList
                    list.insertFirst(LanguageHandlerString.init(_id: nil, ar: "All".localized, en: "All".localized))
                    
                    self?.arrayCities = list
                    
                }
            }
            
        }
        
        textFieldCountry.resignFirstResponder()
       
    }
    
    @objc func didTapDoneOnSelectCity(sender:UIPickerView){
        
        let selectedIndex = cityPickerView.selectedRow(inComponent: 0)
        guard let model : LanguageHandlerString = self.arrayCities[selectedIndex] as? LanguageHandlerString else{ return }
        self.textFieldCity?.text = L102Language.isRTL ? ^model.ar  : ^model.en
        self.cityId = model._id
       
        textFieldCity.resignFirstResponder()
    }
    
    func configureCountryPickerView(){
        
        textFieldCountry.tintColor = UIColor.clear
        textFieldCountry.inputView = countryPickerView
        
        self.countryPickerDataSource = PickerViewCustomDataSource(picker: self.countryPickerView, items: self.arrayCountries, columns: 1, aSelectedStringBlock: { (index, value) in
        })
        
        self.textFieldCountry.addDoneOnKeyboardWithTarget(self, action: #selector((self.didTapDoneOnSelectCountry(sender:))))

    }
    
    func configureCityPickerView(){
        
        textFieldCity.tintColor = UIColor.clear
        textFieldCity.inputView = cityPickerView
        self.textFieldCity.addDoneOnKeyboardWithTarget(self, action: #selector((self.didTapDoneOnSelectCity(sender:))))
        
        self.cityPickerDataSource = PickerViewCustomDataSource(picker: self.cityPickerView, items: self.arrayCities, columns: 1, aSelectedStringBlock: { (index, value) in
        })
    }
    
    //MARK:- Collection Configurations
    func configureCategoryCollectionView(arr: [Any]){
        
        self.collectionViewCategories.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        self.heightConstraintCategories.constant = self.calculateCategoryCollectionHeight(arr: arr)
        
        let width = ((UIScreen.main.bounds.width - 48)/2)

        
        dataSourceCategoryCollectionView = CollectionViewDataSource.init(items: arr , collectionView: collectionViewCategories, cellIdentifier: CellIdentifiers.PostCategoryCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 36, cellWidth: width, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            
            let cell = cell as? PostCategoryCollectionViewCell
            
            cell?.configureFilterCategoryCell(model: (item as! FeedCategories))
            cell?.btnTitle.tag = ^indexPath?.row
            cell?.btnTitle.addTarget(self, action: #selector(self.didTapCategory(sender:)), for: .touchUpInside)
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
        })
        
        self.collectionViewCategories?.dataSource = dataSourceCategoryCollectionView
        self.collectionViewCategories?.delegate   = dataSourceCategoryCollectionView
        self.collectionViewCategories.reloadData()
        
    }
    
    //MARK: - CONFIGURE AMENTIES COLECTIONVIEW
    func configureCollectionViewAgeGroup (arr:[String]) {
        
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
    
    func configureTagListView(){
        
        tagListViewPositions.tagTextColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        tagListViewPositions.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        tagListViewPositions.tagStrokeColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        tagListViewPositions.tagSelectedBackgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        tagListViewPositions.tagSelectedTextColor = AppMode.isDarkMode ? UIColor.black : UIColor.white
    }
    
    func setTagViewValues(arr : [LanguageHandlerString]?) {
        
        guard let arrayTags = arr else {return}
        let arrForHieght = arrayTags.map{return $0.ar!}
        
        self.tagListViewPositions?.tags = NSMutableArray(array : arrayTags)
        if (!arrTags.isEmpty){
            self.tagListViewPositions?.selectedTags = NSMutableArray(array : [arrayTags[0]])
        }
        self.tagListViewPositions.isRTL = L102Language.isRTL
        self.tagListViewPositions?.tagTextFont = UIFont(name: HelperNames.fontBoldName.get(), size: 12)
        
        guard let arrTemp : [Float] = self.layout.calculateContentHeight(arrForHieght) as? Array else{return}
        
        ez.runThisInMainThread {
            
            self.heightConstraintTagListView.constant = CGFloat(arrTemp[0]) + 50.0
            //            self.viewPlayerPositions.layoutIfNeeded()
            self.view.layoutIfNeeded()
        }
        
        self.tagListViewPositions.delegate = self
        self.tagListViewPositions.collectionView.reloadData()
        self.tagListViewPositions.setCompletionBlockWithSelected { [weak self] selectedPosition in
            let isAllButtonClick = selectedPosition == 0
            
            if isAllButtonClick{
                
                self?.actionPositionsAllClick()
                
            }else{
                
                self?.doLogicOnPositionTagsClick()
                
            }
        }
        
    }
    
    func doLogicOnPositionTagsClick(){
        
        self.selectedPositionTags = tagListViewPositions.selectedTags as? [LanguageHandlerString] ?? []
        
        let isNeedToSelectAll = selectedPositionTags.filter({$0._id != "all_static"}).count == arrTags.count - 1
        
        if isNeedToSelectAll{
            
//            self.tagListViewPositions.selectedTags.remove(self.arrTags[0])
            self.tagListViewPositions.selectedTags = NSMutableArray.init(array: [self.arrTags[0]])
            
        }else{
            
            self.tagListViewPositions.selectedTags.remove(self.arrTags[0])
            
        }
        
        self.tagListViewPositions.collectionView.reloadData()
        
    }
    
   
    //MARK:- API
    func apiGetFeedCategories(){
        
        APIManager.shared.request(with: HomeEndPoint.getFeedCategories, completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let model = responseValue  as? FeedMainRoot else {return}
                
                var array = model.dataCategories ?? []
                
                array.insertFirst(FeedCategories(_id:"all_static",en: "All".localized, ar: "All".localized, darkMode: ModeOf(activeImage: #imageLiteral(resourceName: "ic_all_active"), inActiveImage: #imageLiteral(resourceName: "ic_all")), lightMode: ModeOf(activeImage: #imageLiteral(resourceName: "ic_all_active_light_theme"), inActiveImage: #imageLiteral(resourceName: "ic_all_light_theme"))))
                
                array[0].isSelected = true
                
                self?.arrayCategories = array
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            
            
        }, loader: true)
        
    }
    
    // Position Listings
    func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arrTags = responses.data  else {return}
                
                self?.arrTags = arrTags
                self?.arrTags.insertFirst(LanguageHandlerString(_id:"all_static",ar: "All".localized, en: "All".localized))
                self?.selectedPositionTags = [(self?.arrTags ?? [])[0]]
                self?.setTagViewValues(arr : self?.arrTags)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func setupAPILocation(ApiRouter : Router,completion:@escaping ([LanguageHandlerString])->()){
        
        APIManager.shared.request(with: ApiRouter, completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                guard let arrayList = responses.data  else {return}
                
                
                if( (responses.data?.count) == 0 ){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.noDataAvailable".localized, type: .info)
                    return
                }
                
                completion(arrayList)
               
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
}

//MARK:- Delegates
extension FeedFilterViewController: reloadTagRowDelegate{
    
    func getSelectedArr(_ selectedArr: [Any]!) {
        
        selectedPositionTags = selectedArr as? [LanguageHandlerString] ?? []
     
    }

}

//MARK:- Helper Functions
extension FeedFilterViewController{
    
    func calculateCategoryCollectionHeight(arr:[Any])-> CGFloat{
        
        var roundNo = CGFloat(CGFloat(arr.count)/2.0).rounded()
        debugPrint("round-----",roundNo)
        let height:CGFloat = roundNo * CGFloat(32 + 32)
        
        return height
        
    }
    
}


