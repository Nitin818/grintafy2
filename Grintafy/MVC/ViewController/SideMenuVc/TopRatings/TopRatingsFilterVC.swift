//
//  TopRatingsFilterVC.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 17/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol TopRatingFilterDelegate{
    func filterSelected(selectedCityId:String?,selectedAgeGroup:[Int],selectedTomTowId:String?,selectedTomCreatedOn:String?,selectedTowCreatedOn:String?,selectedFilter:Int?)
}

class TopRatingsFilterVC: UIViewController,UITextFieldDelegate {
    
    //MARK: - IBOutlets
    
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var btnAge: UIButton!
    @IBOutlet weak var btnCity: UIButton!
    @IBOutlet weak var txtFldAge: AnimatableTextField!
    @IBOutlet weak var txtFldCity: AnimatableTextField!
    @IBOutlet weak var filterTable: UITableView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnSave: UIButton!

    var arrCityListing = [LanguageHandlerString]()
    var selectedCityId: String?
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var selectedAgeGroup = [Int]()
    var delegate:TopRatingFilterDelegate?
    var filterDataSource:TableViewDataSource?
    var selectedTomTowId: String?
    var selectedTomCreatedOn: String?
    var selectedTowCreatedOn: String?
    let disposeBag = DisposeBag()

        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
//            imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
    //            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
    //            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (txtFldCity.rx.textColor))
                .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSave.rx.backgroundColor))
                .disposed(by: self.disposeBag)

        }

    //MARK: - Life Cycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        if selectedCityId == nil || selectedCityId == ""{
            txtFldCity.text = "filters.all".localized
        }
        else{
            let arr = arrCityListing.filter({$0._id == selectedCityId!})
            txtFldCity?.text = L102Language.isRTL ?  arr.first?.ar : arr.first?.en
        }
        //        let ageArray  = Arrays.playerGroups.get()
        //        if selectedAgeGroup == 0{
        //            txtFldAge.text = "showAll".localized
        //        }else{
        //            if selectedAgeGroup == 25{
        //                txtFldAge.text = ageArray[9]
        //            }else if selectedAgeGroup == 26{
        //                txtFldAge.text = ageArray[10]
        //            }else{
        //                txtFldAge.text = ageArray[(selectedAgeGroup + 1) - 13]
        //            }
        //          }
        
        if L102Language.isRTL {
            btnCity.contentHorizontalAlignment = .left
            btnAge?.contentHorizontalAlignment = .left
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            txtFldAge?.textAlignment = .right
            txtFldCity.textAlignment = .right
            
        } else {
            txtFldAge?.textAlignment = .left
            txtFldCity.textAlignment = .left
        }
        
        self.selectedIndices = self.selectedAgeGroup
        configTableView()
    }
    
    var selectedIndices = [Int]()
    
    func configTableView(){
        filterDataSource = TableViewDataSource(items: Arrays.playerGroups.get(), tableView: filterTable, cellIdentifier: "AgeFIlterCell", configureCellBlock: { (cell, item, indexPath) in
            guard let index = indexPath else { return }
            guard let mCell = cell as? AgeFIlterCell else {return}
            mCell.lblFilter.text = item as? String
            mCell.btnSelection.isUserInteractionEnabled = false
            
            if index.row == 0{
                if self.selectedIndices.contains(index.row) || self.selectedIndices.count < 1{
                    mCell.btnSelection.isSelected = true
                }else{
                    mCell.btnSelection.isSelected = false
                }
            }
            if index.row < 9 && index.row > 0{
                if self.selectedIndices.contains(12 + index.row){
                    mCell.btnSelection.isSelected = true
                }else{
                    mCell.btnSelection.isSelected = false
                }
            }
            
            if index.row == 9{
                if self.selectedIndices.contains(2024){
                    mCell.btnSelection.isSelected = true
                }else{
                    mCell.btnSelection.isSelected = false
                }
            }
            
            if index.row == 10{
                if self.selectedIndices.contains(24){
                    mCell.btnSelection.isSelected = true
                }else{
                    mCell.btnSelection.isSelected = false
                }
            }
            
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (mCell.lblFilter.rx.textColor))
                .disposed(by: self.disposeBag)

        }, aRowSelectedListener: { (index, ceFll) in
            if index.row == 0{
                self.selectedIndices.removeAll()
                self.selectedIndices.append(index.row)
            }else{
                if self.selectedIndices.contains(0){
                    self.selectedIndices.remove(at: 0)
                }
                
                if index.row < 9{
                    if self.selectedIndices.contains(12+index.row){
                        let mArray = self.selectedIndices as NSArray
                        let indx = mArray.index(of: 12 + index.row)
                        self.selectedIndices.remove(at: indx)
                    }else{
                        self.selectedIndices.append(12+index.row)
                    }
                }
                if index.row == 9{
                    if self.selectedIndices.contains(2024){
                        let mArray = self.selectedIndices as NSArray
                        let indx = mArray.index(of: 2024)
                        self.selectedIndices.remove(at: indx)
                    }else{
                        self.selectedIndices.append(2024)
                    }
                }
                
                if index.row == 10{
                    if self.selectedIndices.contains(24){
                        let mArray = self.selectedIndices as NSArray
                        let indx = mArray.index(of: 24)
                        self.selectedIndices.remove(at: indx)
                    }else{
                        self.selectedIndices.append(24)
                    }
                }
            }
            self.filterTable.reloadData()
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection: nil)
        filterTable.delegate = filterDataSource
        filterTable.dataSource = filterDataSource
    }
    
    
    //MARK: - IBAction Methods
    @IBAction func btnActionBack(_ sender: Any) {
        self.popVC()
    }
    
    @IBAction func btnActionCity(_ sender: Any) {
        if !arrCityListing.isEmpty {
            self.configurePickerViews(array : self.arrCityListing)
            
        } else {
            apiGetAllCities(shouldOpenList: true)
        }
    }
    
    @IBAction func btnActionAgeGroup(_ sender: Any) {
        configureAgePicker(array: Arrays.playerGroups.get())
        return
        
    }
    
    @IBAction func btnActionFilter(_ sender: Any) {
        
        self.selectedAgeGroup = self.selectedIndices
//        self.selectedAgeGroup.removeAll()
//        if self.selectedIndices.first != 0{
//            self.selectedAgeGroup = self.selectedIndices
//        }
        if self.selectedCityId == "" { self.selectedCityId = nil}
        if self.selectedAgeGroup.count < 1 { self.selectedAgeGroup.append(0) }
        
        let selectedFilter = self.selectedAgeGroup[0] == 0 && self.selectedCityId == nil ? IndividualFilterSelected.noFilter : self.selectedAgeGroup[0] == 0 && self.selectedCityId != nil ? IndividualFilterSelected.cityFilter : self.selectedAgeGroup[0] != 0 && self.selectedCityId == nil ? IndividualFilterSelected.ageFilter : IndividualFilterSelected.cityAgeFilter

        IndividualFilter().filter = 1
        delegate?.filterSelected(selectedCityId: selectedCityId, selectedAgeGroup: selectedAgeGroup, selectedTomTowId: selectedTomTowId, selectedTomCreatedOn:selectedTomCreatedOn, selectedTowCreatedOn:selectedTowCreatedOn,selectedFilter:selectedFilter)
        self.popVC()
    }
    
    @IBAction func btnActionReset(_ sender: Any) {
        self.selectedIndices.removeAll()
        self.selectedIndices.append(0)
        self.filterTable.reloadData()
        txtFldAge?.text = "showAll".localized
        selectedCityId = nil
        txtFldCity.text = "filters.all".localized
    }
    
    func apiGetAllCities(shouldOpenList: Bool) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getAllCites , completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? LocationModal else {return}
                guard var arr = responses.data else {return}
                
                let model = LanguageHandlerString.init()
                model._id = nil
                model.ar = "الكل"
                model.en = "All"
                
                arr.insert(model, at: 0)
                self?.arrCityListing = arr
                
                if self?.selectedCityId == nil {
                    self?.txtFldCity.text = L102Language.isRTL ? model.ar : model.en
                }
                else {
                    guard let arr = self?.arrCityListing else { return }
                    for model in arr {
                        if self?.selectedCityId == model._id {
                            self?.txtFldCity.text = L102Language.isRTL ? model.ar : model.en
                        }
                    }
                }
                
                if shouldOpenList, !arr.isEmpty {
                    self?.configurePickerViews(array: arr)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: shouldOpenList)
    }
    
    func configurePickerViews(array : [LanguageHandlerString]) {
        
        var textField: UITextField? = self.view.viewWithTag(-455) as? UITextField
        if textField == nil {
            textField = UITextField(frame: CGRect.init(x: -1, y: 0, width: 1, height: 1))
            textField?.tag = -455
            textField?.delegate = self
            self.view.addSubview(textField!)
        }
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        selectedCityId = nil
        txtFldCity?.text = L102Language.isRTL ?  array[0].ar : array[0].en
        self.pickerView.selectRow(0, inComponent: 0, animated: false)
        
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            let item = array[index]
            self?.txtFldCity?.text = L102Language.isRTL ? item.ar : item.en
            self?.selectedCityId = item._id
            
        })
    }
    
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        
    }
    
    func configureAgePicker(array : [String]) {
        //        var textField: UITextField? = self.view.viewWithTag(-457) as? UITextField
        //              if textField == nil {
        //                  textField = UITextField(frame: CGRect.init(x: -1, y: 0, width: 1, height: 1))
        //                  textField?.tag = -457
        //                  textField?.delegate = self
        //                  self.view.addSubview(textField!)
        //              }
        //              textField?.inputView = self.pickerView
        //              textField?.becomeFirstResponder()
        //
        //        self.pickerView.selectRow(0, inComponent: 0, animated: false)
        //
        //        pickerView.addKeyboardToolBar()
        //        txtFldAge?.text = array[0]
        //        selectedAgeGroup = 0
        //        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
        //            let item = array[index]
        //
        //           self?.txtFldAge.text = item
        //           let arr  = Arrays.playerGroups.get()
        //           switch item{
        //           case arr[0]:
        //
        //               self?.selectedAgeGroup = 0
        //
        //               print(0)
        //           case arr[1]:
        //               //Under 13
        //               self?.selectedAgeGroup = 13
        //               print()
        //           case arr[2]:
        //               //Under 14
        //               self?.selectedAgeGroup = 14
        //               print()
        //           case arr[3]:
        //               //Under 15
        //               self?.selectedAgeGroup = 15
        //               print()
        //           case arr[4]:
        //               //Under 16
        //               self?.selectedAgeGroup = 16
        //               print()
        //           case arr[5]:
        //               //Under 17
        //               self?.selectedAgeGroup = 17
        //               print()
        //           case arr[6]:
        //               //Under 18
        //               self?.selectedAgeGroup = 18
        //               print()
        //           case arr[7]:
        //               self?.selectedAgeGroup = 19
        //           case arr[8]:
        //               //Under 19
        //               self?.selectedAgeGroup = 20
        //               print()
        //           case arr[9]:
        //               // Under 20 - 24
        //               self?.selectedAgeGroup = 25
        //               print()
        //           case arr[10]:
        //               // 25+
        //               self?.selectedAgeGroup = 26
        //               print(0)
        //           default:
        //               break
        //           }
        //
        //        })
    }
    
}
