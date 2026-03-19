//
//  GameRequestFilterViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 08/08/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import RxSwift
import RxCocoa
import RxTheme
import IBAnimatable

class GameRequestFilterViewController: MonthWeekFilterVC {
    
    @IBOutlet weak var btnSelectPosition: UIButton!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var textFieldPosition: AnimatableTextField!
    
    var arrPostionListing = [LanguageHandlerString](){
        didSet{
            
            let none = LanguageHandlerString()
            none.en = "None"
            none.ar = "اختر"
            arrPostionListing.insert(none, at: 0)
            
            self.configurePickerViews(array : arrPostionListing , textField : textFieldPosition)
            
        }
    }
    var selectedPosition:LanguageHandlerString?
    var blockSlectedPosition:((LanguageHandlerString?)->())?
    
    
    override func viewDidLoad() {
        
        textFieldPosition.text = (L102Language.isRTL ? ^selectedPosition?.ar : ^selectedPosition?.en)
        self.setUpTheme()
        self.apiPositionListing()
        
        if L102Language.isRTL {
            
            btnSelectPosition.contentHorizontalAlignment = .left
                        
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            
            textFieldPosition.textAlignment = .right
            textFieldPosition.paddingRight = 0
            textFieldPosition.paddingLeft = 24
            
        } else {
            
            textFieldPosition.textAlignment = .left
            
        }
        
        // Do any additional setup after loading the view.
    }
    
    override func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        //        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            //            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
            //            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (textFieldPosition.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSave.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }
    
    // MARK: - Configure Picker View With Positioning Listing
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        //        textField?.becomeFirstResponder()
        textField?.tintColor = UIColor.clear
        textField?.text = selectedPosition == nil ? (L102Language.isRTL ?  array[0].ar : array[0].en) : (L102Language.isRTL ? ^selectedPosition?.ar : ^selectedPosition?.en)
        //        self.setPlayerPositionId(Id: /array[0]._id)
        
        
        
        //        actionSelectedPosition(sender: textFieldPosition)
        
        
        textField?.addDoneOnKeyboardWithTarget(self, action: #selector(self.actionSelectedPosition(sender:)))
        
        //        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: {[weak self] (index , item) in
            
            
            //            self?.setPlayerPositionId(Id: /item._id)
        })
    }
    
    @IBAction func didTapSelectPosition(_ sender: UIButton) {
        
        if let index = self.arrPostionListing.firstIndex(where: {/$0._id == selectedPosition?._id}){
            
            self.pickerView.selectRow(index, inComponent: 0, animated: false)
            
            
        }else{
            
            self.pickerView.selectRow(0, inComponent: 0, animated: false)
            
        }
        
        textFieldPosition.becomeFirstResponder()
    }
    
    override func btnActionFilter(_ sender: Any) {
        
        blockSlectedPosition?(self.selectedPosition?._id == nil ? nil : self.selectedPosition)
        self.popVC()
    }
    
    override func btnActionReset(_ sender: Any) {
        blockSlectedPosition?(nil)
        self.popVC()
    }
    
    @objc func actionSelectedPosition(sender:UITextField){
        
        self.selectedPosition = self.arrPostionListing[^self.pickerView.selectedRow(inComponent: 0)]
        textFieldPosition?.text = L102Language.isRTL ? ^selectedPosition?.ar : ^selectedPosition?.en
        textFieldPosition.resignFirstResponder()
    }
    
    
    func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arr = responses.data else {return}
                
                self?.arrPostionListing = arr
                
                //                if let count =  self?.arrPostionListing.count  {
                //
                //                    if count > 2 {
                //                        self?.textFieldPrimary.text   = L102Language.isRTL ?  self?.arrPostionListing[0].ar : self?.arrPostionListing[0].en
                //                        self?.textFieldSecondary.text = L102Language.isRTL ?  self?.arrPostionListing[1].ar : self?.arrPostionListing[1].en
                //                    }
                //                }
                
                
                //                self?.arrPostionListing = (responses.data?.map{return L102Language.isRTL ? $0.ar! :  $0.en!}) ?? []
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
}
