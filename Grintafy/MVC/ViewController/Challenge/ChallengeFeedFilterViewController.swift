//
//  ChallengeFeedFilterViewController.swift
//  Grintafy
//
//  Created by admin on 02/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class ChallengeFeedFilterViewController: FeedFilterViewController {
    
    @IBOutlet weak var viewAgeGroup: UIView!
    var arrayChallengeCategories:[FeedCategories]?
    var arrayChallengeAges:[String]?
    
    var isFromFDL = false
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    
    override func initialSetup() {
        
        viewAgeGroup?.isHidden = (arrayChallengeAges ?? []).isEmpty
        
        setRTL()
        
        if filterData == nil{
            
//            if let countries =  GetLocation.Country.get() as? Router {
//                self.setupAPILocation(ApiRouter: countries) { [weak self] countriesList in
//
//                    var list = countriesList
//                    list.insertFirst(LanguageHandlerString.init(_id: nil, ar: "All".localized, en: "All".localized))
//
//                    self?.arrayCountries =  list
//                }
//            }
            
            self.countryId = isFromFDL ? nil : "5a096264c1cdc21f628eee48" //saudi arabia
            
            guard let cities =  GetLocation.City(^self.countryId).get() as? Router else {return}
            
            self.setupAPILocation(ApiRouter: cities) { [weak self] citiesList in
                
                var list = citiesList
                list.insertFirst(LanguageHandlerString.init(_id: nil, ar: "All".localized, en: "All".localized))
                
                self?.arrayCities = list
                
            }
 
            configureTagListView()
            apiPositionListing()

            textFieldCity.text = "All".localized
            
            arrayChallengeCategories?.insertFirst(FeedCategories(_id:"all_static",en: "All".localized, ar: "All".localized, darkMode: ModeOf(activeImage: #imageLiteral(resourceName: "ic_all_active"), inActiveImage: #imageLiteral(resourceName: "ic_all")), lightMode: ModeOf(activeImage: #imageLiteral(resourceName: "ic_all_active_light_theme"), inActiveImage: #imageLiteral(resourceName: "ic_all_light_theme"))))
            arrayChallengeCategories?[0].isSelected = true
            
            self.arrayCategories = arrayChallengeCategories ?? []
            self.arrayAgeGroup = arrayChallengeAges ?? []
            
            self.configureCategoryCollectionView(arr: self.arrayCategories)
            self.configureCollectionViewAgeGroup(arr: self.arrayAgeGroup)
            

        }else{
            
            setFilterSelectedData()
            
        }
        
    }
    
    override func setFilterSelectedData() {
        
        self.arrayCategories = filterData?.arrayCategories ?? []
        self.arrayAgeGroup = self.arrayChallengeAges ?? []
        self.selectedAgeGroups = filterData?.selectedAgeGroups ?? []
        
        self.configureCategoryCollectionView(arr: self.arrayCategories)
        self.configureCollectionViewAgeGroup(arr: self.arrayAgeGroup)
        
        
        cityId = filterData?.selectedCityId
        
        self.arrayCities = filterData?.arrayCities ?? []
        self.selectedPositionTags = filterData?.arraySelectedPositionTags ?? []
        self.arrTags = filterData?.arrayPositionTags ?? []
        
        self.configureCityPickerView()
        self.configureTagListView()
        self.setTagViewValues(arr: self.arrTags)
        self.tagListViewPositions.selectedTags = NSMutableArray.init(array: self.selectedPositionTags)
        
        let selectedCity = self.arrayCities.first(where: {$0._id == ^cityId})
        
        textFieldCity.text = L102Language.isRTL ? selectedCity?.ar ?? "All".localized : selectedCity?.en ?? "All".localized
                
    }
    
    override func didTapReset(_ sender: Any) {
        
        arrayChallengeCategories?.forEach({$0.isSelected = false})
        callBackFilterUpdate?(nil)
        self.dismiss(animated: true, completion: nil)
        
    }
    
}
