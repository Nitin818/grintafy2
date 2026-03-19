//
//  PositionFeedFilterVC.swift
//  Grintafy
//
//  Created by admin on 02/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PositionFeedFilterVC: UIViewController {
    
   // let vc = StoryboardScene.ChallengeV2.positionFeedFilterVC.instantiate()
  //  presentVcModal(vc,isFullScreen: true,isModalAnimate: true)
    
    @IBOutlet weak var positionsTV: UITableView!
    @IBOutlet weak var btnContinue: UIButton!
    
    var selectedPositions:((String,[LanguageHandlerString])->())?
    var selectedCountries:((String,[CategoryAndCountries])->())?
    var continueClickClouser:(()->())?
    var comeFrom = ""
    var selectedIndex: Int? = nil
    var tempPositionsArr: [LanguageHandlerString] = []
    var tempCountriesArr: [CategoryAndCountries] = []
    var tempCitiesArr: [LanguageHandlerString] = []
    var tempNationalityList:[LanguageHandlerString] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let categories = tempCountriesArr
        selectedIndex = categories.firstIndex(where: { $0.isSelected1 })
        
        registerCellXib()
        setupSelection()
    }
    
    //MARK: IBActions
    @IBAction func btnCloseClicked(_ sender: UIButton) {
        if comeFrom == "country"{
            if selectCountryContinue != true{
                for item in tempCountriesArr {
                    item.isSelected1 = false
                }
            }
            selectedCountries?("Select Country".localized, tempCountriesArr)
        }else if comeFrom == "city"{
            if selectCityContinue != true{
                for item in tempCitiesArr {
                    item.isSelected1 = false
                }
            }
            selectedPositions?("Select City".localized, tempCitiesArr)
        }else if comeFrom == "nationality"{
            if selectNationalityContinue != true{
                for item in tempNationalityList {
                    item.isSelected1 = false
                }
            }
            selectedPositions?("Select NationalityFilter".localized, tempNationalityList)
        }
        else{
            if selectPositionContinue != true{
                for item in tempPositionsArr {
                    item.isSelected1 = false
                }
            }
            selectedPositions?("Positions".localized, tempPositionsArr)
        }
        dismissVC(completion: nil)
    }
    
    @IBAction func continueClicked(_ sender: UIButton) {
        if comeFrom == "country"{
            continueClickClouser?()
            selectCountryContinue = true
        }else if comeFrom == "city"{
            selectCityContinue = true
        }else if comeFrom == "nationality"{
            selectNationalityContinue = true
        }else{
            selectPositionContinue = true
        }
        dismissVC(completion: nil)
    }
    
}

// MARK: - Custom Methods
extension PositionFeedFilterVC {
    
    func registerCellXib() {
        positionsTV.register(UINib(nibName: "CategoryDropDownTVC", bundle: nil), forCellReuseIdentifier: "CategoryDropDownTVC")
        positionsTV.estimatedRowHeight = 100
        positionsTV.rowHeight = UITableView.automaticDimension
    }
    
    func setupSelection() {
        btnContinue.setTitle("gallery.continue".localized, for: .normal)
//        for _ in 0..<arrayCategories.count {
//            selectionCategories.append("0")
//        }
    }
    
    func updateSelectedPositionsLabel() {
        let selected = tempPositionsArr
            .filter { $0.isSelected1 }
            .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? "" }
            .joined(separator: ", ")
        
        selectedPositions?(selected.isEmpty ? "Positions".localized : selected, tempPositionsArr)
    }
    
    func updateSelectedCountriesLabel() {
        let selected = tempCountriesArr
            .filter { $0.isSelected1 }
            .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? ""}
            .joined(separator: ", ")
        selectedCountries?(selected.isEmpty ? "Select Country".localized : selected, tempCountriesArr)
   
       // selectedPositions?(selected?.isEmpty ? "" : selected)
        
     //   selectedPositionsLabel.text = selected.isEmpty ? "None Selected" : selected
    }
    
    func updateSelectedCitiesLabel() {
        let selected = tempCitiesArr
            .filter { $0.isSelected1 }
            .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? ""}
            .joined(separator: ", ")
        selectedPositions?(selected.isEmpty ? "Select City".localized : selected, tempCitiesArr)

   
       // selectedPositions?(selected?.isEmpty ? "" : selected)
        
     //   selectedPositionsLabel.text = selected.isEmpty ? "None Selected" : selected
    }
    
    func updateSelectedNationalityLabel() {
        let selected = tempNationalityList
            .filter { $0.isSelected1 }
            .map { L102Language.isRTL ? $0.ar ?? "" : $0.en ?? ""}
            .joined(separator: ", ")
        selectedPositions?(selected.isEmpty ? "Select NationalityFilter".localized : selected, tempNationalityList)
   
    }
    
    
    
//    func selectCategory(at index: Int) {
//        guard var categories = categoriesArr else { return }
//
//        for i in 0..<categories.count {
//            categories[i].isSelected1 = (i == index) // Set true only for tapped index
//        }
//
//        categoriesArr = categories
//        positionsTV.reloadData() // or collectionView.reloadData()
//    }
    
}

// MARK: - Tableview Delegate and Datasources
extension PositionFeedFilterVC:UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if comeFrom == "country"{
            return tempCountriesArr.count
        }else if comeFrom == "city"{
            return tempCitiesArr.count
        }else if comeFrom == "nationality"{
            return tempNationalityList.count
        }
        return tempPositionsArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CategoryDropDownTVC", for: indexPath) as? CategoryDropDownTVC else {return UITableViewCell()}
        // cell.objectPosition = positionsArr?[indexPath.row]
        if comeFrom == "country"{
            let country = tempCountriesArr[indexPath.row]
            cell.configureCountry(with: country)
        }else if comeFrom == "city"{
             let city = tempCitiesArr[indexPath.row]
                cell.configureCity(with: city)
        }else if comeFrom == "nationality"{
            let nation = tempNationalityList[indexPath.row]
               cell.configureCity(with: nation)
       }else{
            let position = tempPositionsArr[indexPath.row]
            cell.configure(with: position)
            
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if comeFrom == "country"{
            tempCitiesArr.removeAll()
//            if let country = countriesArr{
//                country[indexPath.row].isSelected1 = !country[indexPath.row].isSelected1
//            }
           // selectCategory(at: indexPath.row)
         /*   guard var categories = countriesArr else { return }

            for i in 0..<categories.count {
                categories[i].isSelected1 = (i == indexPath.row) // Set true only for tapped index
            }

            countriesArr = categories
            positionsTV.reloadData() */// or collectionView.reloadData()
           // tableView.reloadRows(at: [indexPath], with: .none)
            
             let categories = tempCountriesArr
            
            let newIndex = indexPath.row
            let previousIndex = selectedIndex
            
            // Deselect all first (optional but safer)
            for i in 0..<categories.count {
                categories[i].isSelected1 = false
            }
            
            // Select the new one
            categories[newIndex].isSelected1 = true
            selectedIndex = newIndex
            tempCountriesArr = categories
            
            // Reload previous and new
            var indexPathsToReload = [IndexPath(row: newIndex, section: 0)]
            if let previous = previousIndex, previous != newIndex {
                indexPathsToReload.append(IndexPath(row: previous, section: 0))
            }
            
            tableView.reloadRows(at: indexPathsToReload, with: .none)
            
            
            updateSelectedCountriesLabel()
        }else if comeFrom == "city"{
         /*  if let city = citiesArr{
                city[indexPath.row].isSelected1 = !city[indexPath.row].isSelected1
            }
            tableView.reloadRows(at: [indexPath], with: .none)
            updateSelectedCitiesLabel()*/
            
            tempCitiesArr[indexPath.row].isSelected1 = !tempCitiesArr[indexPath.row].isSelected1
            tableView.reloadRows(at: [indexPath], with: .none)
            updateSelectedCitiesLabel()
            
        }else if comeFrom == "nationality"{
            tempNationalityList[indexPath.row].isSelected1 = !tempNationalityList[indexPath.row].isSelected1
            tableView.reloadRows(at: [indexPath], with: .none)
            updateSelectedNationalityLabel()
           }else{
           /* if let positin = positionsArr{
                positin[indexPath.row].isSelected1 = !positin[indexPath.row].isSelected1
            }*/
            tempPositionsArr[indexPath.row].isSelected1 = !tempPositionsArr[indexPath.row].isSelected1
            tableView.reloadRows(at: [indexPath], with: .none)
            updateSelectedPositionsLabel()
        }
    }
}
