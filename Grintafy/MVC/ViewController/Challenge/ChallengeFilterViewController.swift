//
//  ChallengeFilterViewController.swift
//  Grintafy
//
//  Created by admin on 02/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class ChallengeFilterViewController: ChallengeFeedFilterViewController {

    var isHaveImageInCategories:Bool = true
    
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
            
            self.countryId = "5a096264c1cdc21f628eee48" //saudi arabia
            
//            guard let cities =  GetLocation.City(/self.countryId).get() as? Router else {return}
//
//            self.setupAPILocation(ApiRouter: cities) { [weak self] citiesList in
//
//                var list = citiesList
//                list.insertFirst(LanguageHandlerString.init(_id: nil, ar: "All".localized, en: "All".localized))
//
//                self?.arrayCities = list
//
//            }
 
            configureTagListView()
//            apiPositionListing()

            textFieldCity.text = "All".localized
            
            if (isHaveImageInCategories){
            
            arrayChallengeCategories?.insertFirst(FeedCategories(_id:"all_static",en: "All".localized, ar: "All".localized, darkMode: ModeOf(activeImage: #imageLiteral(resourceName: "ic_all_active"), inActiveImage: #imageLiteral(resourceName: "ic_all")), lightMode: ModeOf(activeImage: #imageLiteral(resourceName: "ic_all_active_light_theme"), inActiveImage: #imageLiteral(resourceName: "ic_all_light_theme"))))
                
            }else{
              
                
                
                arrayChallengeCategories?.insertFirst(FeedCategories(_id: "all_static", en: "All".localized, ar: "All".localized, darkMode: nil, lightMode: nil))
                
            }
            arrayChallengeCategories?[0].isSelected = true
            
            self.arrayCategories = arrayChallengeCategories ?? []
            self.arrayAgeGroup = arrayChallengeAges ?? []
            
            self.configureCategoryCollectionView(arr: self.arrayCategories)
            self.configureCollectionViewAgeGroup(arr: self.arrayAgeGroup)
            

        }else{
            
            setFilterSelectedData()
            
        }
        
    }
    
    override func configureCategoryCollectionView(arr: [Any]) {
        
            
            self.heightConstraintCategories.constant = self.calculateCategoryCollectionHeight(arr: arr)
            
            let width = ((UIScreen.main.bounds.width - 48)/2)
            
            dataSourceCategoryCollectionView = CollectionViewDataSource.init(items: arr , collectionView: collectionViewCategories, cellIdentifier: CellIdentifiers.PostCategoryCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 36, cellWidth: width, configureCellBlock: {[unowned self] (cell, item, indexPath) in
                
                let cell = cell as? PostCategoryCollectionViewCell
                
                cell?.configureFilterCategoryCell(model: (item as! FeedCategories))
                cell?.btnTitle.tag = ^indexPath?.row
                cell?.btnTitle.addTarget(self, action: #selector(self.didTapCategory(sender:)), for: .touchUpInside)
                
                if #available(iOS 15.0, *) {
//                    cell?.btnTitle.configuration?.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: isHaveImageInCategories ? 32 : 0, bottom: 0, trailing: isHaveImageInCategories ? 32 : 0)
                    cell?.btnTitle.titleEdgeInsets = UIEdgeInsets(top: 0, left: isHaveImageInCategories ? 32 : 8, bottom: 0, right: isHaveImageInCategories ? 32 : 8)
                } else {
                    cell?.btnTitle.titleEdgeInsets = UIEdgeInsets(top: 0, left: isHaveImageInCategories ? 32 : 8, bottom: 0, right: isHaveImageInCategories ? 32 : 8)
                }
                    
                
            }, aRowSelectedListener: { (indexPath, item) in
                
            }, willDisplayCell: { (indexPath) in
                
            }, scrollViewDelegate: {  (scrollView) in
                
            })
            
            self.collectionViewCategories?.dataSource = dataSourceCategoryCollectionView
            self.collectionViewCategories?.delegate   = dataSourceCategoryCollectionView
            self.collectionViewCategories.reloadData()
            
        
    }
    
}
