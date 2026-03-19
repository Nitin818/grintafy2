//
//  FeedsFilterNewVC.swift
//  Grintafy
//
//  Created by admin on 30/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

var categoriesArr:[CategoryAndCountries]?
var positionsArr: [LanguageHandlerString]?
var countriesArr :[CategoryAndCountries]?
var citiesArr :[LanguageHandlerString]?
var nationalityList:[LanguageHandlerString] = []
var ageGroupsArr:[String]?
var selectedCategoryIds: [String] = []
var selectedAgeGroups: [String] = []
var selectedFeedGender: String? = nil
var selectedFeedFoot: String? = nil
var selectNationalityText: String? = nil
var applyFeedFilter:Bool?
var selectPositionContinue:Bool?
var selectCountryContinue:Bool?
var selectCityContinue:Bool?
var selectNationalityContinue:Bool?
var selectedFootTag:Int?
var selectedGenderTag:Int?

class FeedsFilterNewVC: UIViewController {
    
    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var lblHeaderTxt: UILabel!
    @IBOutlet weak var btnApply: UIButton!
    @IBOutlet weak var filterTV: UITableView!
    
    var isAdvancedSearchVisible = false

    var selectedPreferenceIndexes: [Int] = []    // For row 0
    var selectedAgeGroupIndex: [Int] = []             // For row 1
    var tempPositionsArr: [LanguageHandlerString] = []
    var tempCountriesArr: [CategoryAndCountries] = []
    var tempCitiesArr: [LanguageHandlerString] = []
    var tempSelectedFootTag:Int?
    var tempSelectedGenderTag:Int?
    internal var countryData = [CountryObj]()
    var tempNationalityList:[LanguageHandlerString] = []
//    var categoriesArr:[CategoryAndCountries]?
//    var positionsArr: [LanguageHandlerString]?
//    var countriesArr :[CategoryAndCountries]?
//    var ageGroupsArr:[String]?
//    var selectedCategoryIds: [String] = []
//    var selectedAgeGroups: [String] = []
 /*   var countryPicker: CountryPicker {
        let picker = CountryPicker()
        picker.countryDelegate = self
        return picker
    }*/
    var pickedCountry: Country?{
        didSet{
            
        }
    }
    var countryId : String?
    var tempSelectedCategoryIds: [String] = []
    var tempSelectedAgeGroups: [String] = []
    var applyFilterClouser:(()->())?
    var resetFilterClouser:(()->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        if let nav = self.navigationController {
//            let interaction = CustomSwipeBackTransition(controller: nav)
//            navDelegate.interactionController = interaction
//            nav.delegate = navDelegate
//        }
        tempSelectedCategoryIds = selectedCategoryIds
        tempSelectedAgeGroups = selectedAgeGroups
        if let original = positionsArr {
            tempPositionsArr = original.map { position in
                let copy = LanguageHandlerString()
                copy._id = position._id
                copy.ar = position.ar
                copy.en = position.en
                copy.isSelected1 = position.isSelected1 // copy original selection
                return copy
            }
        }
        
        if let original = countriesArr {
            tempCountriesArr = original.map { country in
                let copy = CategoryAndCountries(map: Map(mappingType: .fromJSON, JSON: [:]))!
                copy._id = country._id
                copy.en = country.en
                copy.ar = country.ar
                copy.icons = country.icons
                copy.isSelected1 = country.isSelected1
                return copy
            }
        }
        
        if let original = citiesArr {
            tempCitiesArr = original.map { position in
                let copy = LanguageHandlerString()
                copy._id = position._id
                copy.ar = position.ar
                copy.en = position.en
                copy.isSelected1 = position.isSelected1 // copy original selection
                return copy
            }
        }

        for item in nationalityList {
            let copy = LanguageHandlerString()
            copy._id = item._id
            copy.ar = item.ar
            copy.en = item.en
            copy.es = item.es
            copy.codeAr = item.codeAr
            copy.codeEn = item.codeEn
            copy.clubName = item.clubName
            copy.emoji = item.emoji
            copy.iso = item.iso
            copy.isSelected = item.isSelected
            copy.code = item.code
            copy.fieldSize = item.fieldSize
            copy.isSelected1 = item.isSelected1
            tempNationalityList.append(copy)
        }
        
        tempSelectedFootTag = selectedFootTag
        tempSelectedGenderTag = selectedGenderTag
        localizationSetup()
        registerCell()
        if let cached = categoriesArr{
            
        }else{
            getFilterDataApi()
              GetAllList().forEach { (nationality) in
                  nationalityList.append(nationality.getCountryLanguageInputHanlder())
                  tempNationalityList.append(nationality.getCountryLanguageInputHanlder())
            }
        }
    }
    
    func resetMultiSelection() {
        for item in positionsArr ?? [] {
            item.isSelected1 = false
        }
        for item in countriesArr ?? [] {
            item.isSelected1 = false
        }
        for item in citiesArr ?? [] {
            item.isSelected1 = false
        }
        for item in categoriesArr ?? [] {
            item.isSelected1 = false
        }
        for item in nationalityList{
            item.isSelected1 = false
        }
    
        selectedCategoryIds.removeAll()
        selectedAgeGroups.removeAll()
        selectedFeedGender = nil
        selectedFeedFoot = nil
        selectNationalityText = nil
        selectedGenderTag = nil
        selectedFootTag = nil
    }
    

    //MARK: IBActions
    @IBAction func btnResetFilter(_ sender: UIButton) {
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل انت متأكد من اعاده التعيين" : "Are you sure you want to reset the filters?".localized , buttonText: "alertTitle.ok".localized) { [self] in
            resetMultiSelection()
            applyFeedFilter = nil
            filterTV.reloadData()
            resetFilterClouser?()
            dismiss(animated: true)
        }
        
   
    }
    
    @IBAction func btnBackClicked(_ sender: UIButton) {
        if applyFeedFilter != true{
            resetMultiSelection()
        }
        self.dismiss(animated: true)
    }
    
    @IBAction func btnApplyClicked(_ sender: UIButton) {
    
        checkFilterDataApi()
        //self.dismiss(animated: true)
    }
    
}

// MARK: - Custom Methods
extension FeedsFilterNewVC {
    
    func localizationSetup() {
        lblHeaderTxt.text = "play.filters".localized
        btnApply.setTitle("play.apply".localized, for: .normal)
        if L102Language.isRTL{
            btnBck.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func registerCell(){
        filterTV.register(UINib(nibName: "PreferFilterTVCell", bundle: nil), forCellReuseIdentifier: "PreferFilterTVCell")
        filterTV.register(UINib(nibName: "AgeGroupFeedFilterTVCell", bundle: nil), forCellReuseIdentifier: "AgeGroupFeedFilterTVCell")
        filterTV.register(UINib(nibName: "PositionAndAdvanceSearch", bundle: nil), forCellReuseIdentifier: "PositionAndAdvanceSearch")
        filterTV.register(UINib(nibName: "AdvanceSearchListTVCell", bundle: nil), forCellReuseIdentifier: "AdvanceSearchListTVCell")
    }
}

// MARK: - Table View Methods
extension FeedsFilterNewVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return isAdvancedSearchVisible ? 4 : 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.item == 0{
            if let cell = tableView.dequeueReusableCell(withIdentifier: "PreferFilterTVCell", for: indexPath) as? PreferFilterTVCell{
                cell.selectionStyle = .none
                if let arr = categoriesArr{
                    cell.categories = arr
                }
                 //  cell.selectedIds = selectedCategoryIds
                cell.selectedIds = tempSelectedCategoryIds
                   
//                   cell.selectionChanged = { [weak self] updatedIds in
//                       selectedCategoryIds = updatedIds
//                   }
                
                cell.selectionChanged = { [weak self] updatedIds in
                    self?.tempSelectedCategoryIds = updatedIds
                }
                   
                   cell.preferCV.reloadData()
              
                return cell
            }
        }else if indexPath.item == 1{
            if let cell = tableView.dequeueReusableCell(withIdentifier: "AgeGroupFeedFilterTVCell", for: indexPath) as? AgeGroupFeedFilterTVCell{
                cell.selectionStyle = .none
                if let arr = ageGroupsArr{
                    cell.ageGroups = arr
                }
                   cell.selectedItems = tempSelectedAgeGroups
                   
                   cell.selectionChanged = { [weak self] updatedSelection in
                       self?.tempSelectedAgeGroups = updatedSelection
                   }

                   cell.ageGroupCV.reloadData()
                   return cell
            }
        }else if indexPath.item == 2{
            if let cell = tableView.dequeueReusableCell(withIdentifier: "PositionAndAdvanceSearch", for: indexPath) as? PositionAndAdvanceSearch{
                cell.selectionStyle = .none
                cell.advanceSearchClouser = {
                    self.isAdvancedSearchVisible = !self.isAdvancedSearchVisible
                    self.filterTV.reloadData()
                }
                
                let selected = tempPositionsArr
                    .filter { $0.isSelected1 }
                    .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? ""}
                    .joined(separator: ", ")
                
                if selected.count > 0 {
                    cell.txtFieldPositions?.text = selected
                }else{
                    cell.txtFieldPositions?.text = "Positions".localized
                }
                
                cell.positionClickClouser = {
                    let vc = StoryboardScene.ChallengeV2.positionFeedFilterVC.instantiate()
                    vc.tempPositionsArr = self.tempPositionsArr
                    vc.selectedPositions = {[self] value,tempPosition in
                        cell.txtFieldPositions?.text = value
                        self.tempPositionsArr = tempPosition
                    }
                    self.presentVcModal(vc,isFullScreen: true,isModalAnimate: true)
                }
                return cell
            }
        }else if indexPath.item == 3{
            if let cell = tableView.dequeueReusableCell(withIdentifier: "AdvanceSearchListTVCell", for: indexPath) as? AdvanceSearchListTVCell{
                cell.selectionStyle = .none
             //   cell.textFieldNationality.inputView = self.countryPicker
              // cell.textFieldNationality?.text = selectNationalityText ?? "Select Nationality".localized
                
                
                let selectedNationality = tempNationalityList
                    .filter { $0.isSelected1 }
                    .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? ""}
                    .joined(separator: ", ")
                
                
                if selectedNationality.count > 0{
                    cell.textFieldNationality?.text = selectedNationality
                }else{
                    cell.textFieldNationality?.text = "Select NationalityFilter".localized
                }
                
                cell.nationalityClouser = {
                    let vc = StoryboardScene.ChallengeV2.positionFeedFilterVC.instantiate()
                    vc.tempNationalityList = self.tempNationalityList
                    vc.selectedPositions = {[self] value,tempNationality in
                        cell.textFieldNationality?.text = value
                        self.tempNationalityList = tempNationality
                    }
                    
                    vc.comeFrom = "nationality"
                    self.presentVcModal(vc,isFullScreen: true,isModalAnimate: true)
                }
                
                let selected = tempCountriesArr
                    .filter { $0.isSelected1 }
                    .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? ""}
                    .joined(separator: ", ")
                
                if selected.count > 0{
                    cell.textFieldCountry?.text = selected
                }else{
                    cell.textFieldCountry?.text = "Select Country".localized
                }
                
                let selectedCity = tempCitiesArr
                    .filter { $0.isSelected1 }
                    .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? ""}
                    .joined(separator: ", ")
                if selectedCity.count > 0{
                    cell.textFieldCity?.text = selectedCity
                }else{
                    cell.textFieldCity?.text = "Select City".localized
                }
                
                if selectedFeedGender == nil{
                    cell.setDefaultMaleFemaleUI()
                }else{
                    cell.setMaleFemaleUI(tag: tempSelectedGenderTag ?? 0)
                }
                
                cell.tempSelectedGenderClouser = {[self] footTag in
                    self.tempSelectedGenderTag = footTag
                }
                
                if selectedFeedFoot == nil{
                    cell.setDefaultFootRightLeftUI()
                }else{
                    cell.setFootRightLeftUI(tag: tempSelectedFootTag ?? 0)
                }
                
                cell.tempSelectedFootClouser = {[self] footTag in
                    self.tempSelectedFootTag = footTag
                }
                
                cell.countryClouser = {
                    let vc = StoryboardScene.ChallengeV2.positionFeedFilterVC.instantiate()
                    vc.tempCountriesArr = self.tempCountriesArr
                    vc.selectedCountries = {[self] value,tempCountries in
                        cell.textFieldCountry?.text = value
                        self.tempCountriesArr = tempCountries
                        cell.textFieldCity?.text = "Select City".localized
                    }
                    vc.continueClickClouser = { [self] in
                        let selectedIds = tempCountriesArr
                            .filter { $0.isSelected1 }
                            .compactMap { $0._id }
                        
                        if selectedIds.count > 0{
                            
                            apiList(selectedCountryId: selectedIds.first)
                            
                           /* getCitiesApi { citiesList in
                                if let cities = citiesList {
                                    print("Cities count: \(cities.count)")
                                    // Use cities here
                                } else {
                                    print("Failed to get cities")
                                }
                            }*/
                        }
                    }
                    
                    vc.comeFrom = "country"
                    self.presentVcModal(vc,isFullScreen: true,isModalAnimate: true)
                }
                
                
                
                
                cell.cityClouser = { [self] in
                    
                    let selectedIds = tempCountriesArr
                        .filter { $0.isSelected1 }
                        .compactMap { $0._id }
                    
                    if selectedIds.count > 0{
                        
                        let vc = StoryboardScene.ChallengeV2.positionFeedFilterVC.instantiate()
                        vc.tempCitiesArr = self.tempCitiesArr
                        vc.selectedPositions = {[self] value,tempCities in
                            cell.textFieldCity?.text = value
                            self.tempCitiesArr = tempCities
                        }
                        vc.comeFrom = "city"
                        self.presentVcModal(vc,isFullScreen: true,isModalAnimate: true)
                    }
                    
                    
                  /*  let selectedIds = countriesArr?
                        .filter { $0.isSelected1 }
                        .compactMap { $0._id }
                    
                    if selectedIds?.count ?? 0 > 0{
                        getCitiesApi { citiesList in
                            if let cities = citiesList {
                                print("Cities count: \(cities.count)")
                                // Use cities here
                                
                                let vc = StoryboardScene.ChallengeV2.positionFeedFilterVC.instantiate()
                                   vc.selectedPositions = {[self] value in
                                       cell.textFieldCity?.text = value
                                   }
                                   vc.comeFrom = "city"
                                   self.presentVcModal(vc,isFullScreen: true,isModalAnimate: true)
                                
                                
                            } else {
                                print("Failed to get cities")
                            }
                        }
                    }*/
                }
                return cell
            }
        }
      
        return UITableViewCell()
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.item == 0{
            let items = categoriesArr?.count ?? 0
            let itemsPerRow = 3
            let numberOfRows = ceil(Double(items) / Double(itemsPerRow))
            let height = numberOfRows * 40.0 + ((numberOfRows - 1) * 12.0)
            if categoriesArr?.count ?? 0 > 9{
                return height + 85
            }
            return height + 75 //275
        }else if indexPath.item == 1{
            return 118
        }else if indexPath.item == 2{
            return 146
        }
        return 434
    }
 
}

extension FeedsFilterNewVC{
    func getFilterDataApi(){
        APIManager.shared.request(with: HomeEndPoint.getFilterData, completion: { [weak self] (response) in
            //  self?.isLoadingMoreData = false
            self?.handleFilterDataResponse(response: response)
        }, loader: true)
    }
    
    func handleFilterDataResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let filterData = data as? FilterDataModel, let list = filterData.data?.categories else {
              
                return
            }
            categoriesArr = filterData.data?.categories
            positionsArr = filterData.data?.positions
            countriesArr = filterData.data?.countries
            ageGroupsArr = filterData.data?.ageGroups
            print(list.count)
            
            if let original = positionsArr {
                tempPositionsArr = original.map { position in
                    let copy = LanguageHandlerString()
                    copy._id = position._id
                    copy.ar = position.ar
                    copy.en = position.en
                    copy.isSelected1 = position.isSelected1 // copy original selection
                    return copy
                }
            }
            
            if let original = countriesArr {
                tempCountriesArr = original.map { country in
                    let copy = CategoryAndCountries(map: Map(mappingType: .fromJSON, JSON: [:]))!
                    copy._id = country._id
                    copy.en = country.en
                    copy.ar = country.ar
                    copy.icons = country.icons
                    copy.isSelected1 = country.isSelected1
                    return copy
                }
            }
            
            
            
            filterTV.reloadData()
            
        case .failure(let str, _):
        
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func checkFilterDataApi(){
        
        var categoryIdd = convertArrayIntoJson(array: tempSelectedCategoryIds)
        if let categoryIddStr = categoryIdd as? String, categoryIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            categoryIdd = nil
        }
        
        var ageGroupSelected = convertArrayIntoJson(array: tempSelectedAgeGroups)
        if let ageGroupIddStr = ageGroupSelected as? String, ageGroupIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            ageGroupSelected = nil
        }
        
        let selectedIds = tempPositionsArr
            .filter { $0.isSelected1 }
            .compactMap { $0._id }
        
        
        var positionsSelected = convertArrayIntoJson(array: selectedIds)
        if let positionIddStr = positionsSelected as? String, positionIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            positionsSelected = nil
        }
        
        let selectedCountryIds = tempCountriesArr
            .filter { $0.isSelected1 }
            .compactMap { $0._id }
        
        var selectedCountryid:String? = nil
        if selectedCountryIds.count > 0{
            selectedCountryid = selectedCountryIds.first
        }else{
            selectedCountryid = nil
        }
        
        
        let selectedCitiesIds = tempCitiesArr
            .filter { $0.isSelected1 }
            .compactMap { $0._id }
        
        
        var citiesSelected = convertArrayIntoJson(array: selectedCitiesIds)
        if let citiesIddStr = citiesSelected as? String, citiesIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            citiesSelected = nil
        }
        
        if tempSelectedGenderTag != nil{
            if tempSelectedGenderTag == 0{
                selectedFeedGender = "male"
            }else{
                selectedFeedGender = "female"
            }
        }
        if tempSelectedFootTag != nil{
            if tempSelectedFootTag == 0{
                selectedFeedFoot = "left"
            }else{
                selectedFeedFoot = "right"
            }
        }
        
        let selectedNationalityIds = tempNationalityList
            .filter { $0.isSelected1 }
            .compactMap { $0.iso }
        
        
        var nationalitySelected = convertArrayIntoJson(array: selectedNationalityIds)
        if let nationalityIddStr = nationalitySelected as? String, nationalityIddStr == "[]" {
            print("It's an empty array string")
            // Do something here
            nationalitySelected = nil
        }
        
        
        APIManager.shared.request(with: HomeEndPoint.checkFilterData(categoryIds: categoryIdd, ageGroups: ageGroupSelected, positionIds: positionsSelected, gender:  selectedFeedGender, foot: selectedFeedFoot, countryId: selectedCountryid, cityIds: citiesSelected, nationalities: nationalitySelected), completion: { [weak self] (response) in
            //  self?.isLoadingMoreData = false
            self?.checkFilterDataResponse(response: response)
        }, loader: true)
    }
    
    func checkFilterDataResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let filterData = data as? FilterCheckDataModel else {
                return
            }
            
           // print(filterData.data)
            if filterData.data == true{
              //  print(filterData.data)
                
                applyFeedFilter = true
                selectedCategoryIds = tempSelectedCategoryIds
                selectedAgeGroups = tempSelectedAgeGroups
                if let pos = positionsArr{
                    for i in 0..<pos.count {
                        pos[i].isSelected1 = tempPositionsArr[i].isSelected1
                    }
                }
                
                if let pos = countriesArr{
                    for i in 0..<pos.count {
                        pos[i].isSelected1 = tempCountriesArr[i].isSelected1
                    }
                }
                
                
                //        if let pos = citiesArr{
                //            for i in 0..<pos.count {
                //                pos[i].isSelected1 = tempCitiesArr[i].isSelected1
                //            }
                //        }
                
                 let original = tempCitiesArr
                    citiesArr = original.map { position in
                        let copy = LanguageHandlerString()
                        copy._id = position._id
                        copy.ar = position.ar
                        copy.en = position.en
                        copy.isSelected1 = position.isSelected1 // copy original selection
                        return copy
                    }
                
                 let pos = nationalityList
                    for i in 0..<pos.count {
                        pos[i].isSelected1 = tempNationalityList[i].isSelected1
                    }
                
                selectedFootTag = tempSelectedFootTag
                selectedGenderTag = tempSelectedGenderTag
                applyFilterClouser?()
                self.dismiss(animated: true)
            }
            
        case .failure(let str, _):
        
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    
    func getCitiesApi(completion: @escaping ([CategoryAndCountries]?) -> Void) {
        let selectedIds = countriesArr?
            .filter { $0.isSelected1 }
            .compactMap { $0._id }

        APIManager.shared.request(with: HomeEndPoint.getCitiesFeedData(countryIds: convertArrayIntoJson(array: selectedIds)), completion: { (response) in

            switch response {
            case .success(let data):
                guard let filterData = data as? CitiesFeedModel,
                      let list = filterData.data else {
                    completion(nil)
                    return
                }
               // citiesArr = list
                completion(list)
            case .failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                completion(nil)
            }
        }, loader: false)
    }
    
    func apiList(selectedCountryId:String?){
        
        if let cityRouter = GetLocation.City("\(^selectedCountryId)").get() as? Router {
            //   let countryRouter =  GetLocation.Country.get() as! Router
            
            APIManager.shared.request(with: cityRouter , completion: { [weak self] (response) in
                switch response {
                case .success(let responseValue):
                    guard let responses = responseValue  as? LocationModal else {return}
                    
                  //  self?.arrayList = responses.data ?? []
                    self?.tempCitiesArr = responses.data ?? []
                    
//                    if let original = citiesArr {
//                        self?.tempCitiesArr = original.map { position in
//                            let copy = LanguageHandlerString()
//                            copy._id = position._id
//                            copy.ar = position.ar
//                            copy.en = position.en
//                            copy.isSelected1 = position.isSelected1 // copy original selection
//                            return copy
//                        }
//                    }
                    
                  //  self?.update(items: self?.arrayList ?? [], animate: false)
                case.failure(let str, _):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
            }, loader: true)
        }
    }
    
    
    
    func GetAllList() -> [CountryObj] {
        
        if (!countryData.isEmpty){
            return self.countryData
        }
        
        let bundle = Bundle(for: CountryPicker.self)
//        guard let path = bundle.url(forResource: "EmojiCountryCodes", withExtension: "json") else {
//            print("could not find EmojiCountryCodes.json")
//            return
//        }
        
        guard let path = bundle.url(forResource: "CountriesName", withExtension: "json") else {
            print("could not find EmojiCountryCodes.json")
            return []
        }
        
        do {
            let jsonData = try Data(contentsOf: path, options: .mappedIfSafe)
            let json = try JSONSerialization.jsonObject(with: jsonData, options: .allowFragments)

            var countryCode: String?

            if let local = (Locale.current as NSLocale).object(forKey: NSLocale.Key.countryCode) as? String {
                countryCode = local
            }
            
            guard let countries = json as? NSArray else {
                print("countries is not an array")
                return []
            }
            
            for subJson in countries{
                
                guard let subJson = subJson as? [String: String], let name = subJson["name"], let nameArabic = subJson["name_ar"] ,let iso = subJson["code"], let emoji = subJson["emoji"] else {
                    print("couldn't parse json")
                    break
                }
                
                let country = CountryObj(name: name, nameArabic: nameArabic, iso: iso, emoji: emoji)
                
                // set current country if it's the local countr y
                if country.iso == countryCode {
                   // pickedCountry = country
                }
                
                // append country
                countryData.append(country)
            }
            
            countryData.sort { $1.name > $0.name }
            
            return countryData
            
//            self.reloadAllComponents()
            
            
            
        } catch {
            return []
            print("error reading file")
            
        }
    }
//    CountryPicker.shared.GetAllList().forEach { (nationality) in
//        
//        nationalityList.append(nationality.getCountryLanguageInputHanlder())
//        
//    }
    
}

extension FeedsFilterNewVC: CountryPickerDelegate{
    func countryPicker(_ picker: CountryPicker, didSelectCountry country: CountryObj) {
        print(L102Language.isRTL ? country.nameArabic : country.name)
       // L102Language.isRTL ? country.nameArabic : country.name
        selectNationalityText = L102Language.isRTL ? country.nameArabic : country.name
        let indexPath = IndexPath(row: 3, section: 0)
       // filterTV.reloadRows(at: [indexPath], with: .none)
        
       // let indexPath = IndexPath(row: 2, section: 0)
        if let cell = filterTV.cellForRow(at: indexPath) as? AdvanceSearchListTVCell {
            cell.textFieldNationality.text = selectNationalityText
        }
        
        let country = Country.countryBy(countryCode: country.iso)
        pickedCountry = country
    }
}
