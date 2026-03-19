//
//  ChallengeQualifiedFilterViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 06/01/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class ChallengeQualifiedFilterViewController: ChallengeFeedFilterViewController {

    @IBOutlet weak var containerGroundView: UIView!
    @IBOutlet var outletCollectionPositions: [UIButton]!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        outletCollectionPositions.forEach { btn in
            btn.addTarget(self, action: #selector(didTapPositions(sender:)), for: .touchUpInside)
        }
    }
    
    override func initialSetup() {
        super.initialSetup()
        
        if L102Language.isRTL{
            
//            containerGroundView.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            containerGroundView.semanticContentAttribute = .forceLeftToRight
            
        }
        
    }
    
    override func setFilterSelectedData() {
        
        self.arrayAgeGroup = self.arrayChallengeAges ?? []
        self.selectedAgeGroups = filterData?.selectedAgeGroups ?? []
        
        self.configureCollectionViewAgeGroup(arr: self.arrayAgeGroup)
        
        cityId = filterData?.selectedCityId
        self.arrayCities = filterData?.arrayCities ?? []
        self.configureCityPickerView()
        
        let selectedCity = self.arrayCities.first(where: {$0._id == ^cityId})
        
        textFieldCity.text = L102Language.isRTL ? selectedCity?.ar ?? "All".localized : selectedCity?.en ?? "All".localized
        
        self.selectedPositionTags = filterData?.arraySelectedPositionTags ?? []
        self.arrTags = filterData?.arrayPositionTags ?? []
        
     
        outletCollectionPositions.forEach { btn in
            
            if ^self.selectedPositionTags.contains(where: {$0.codeEn == btn.currentTitle}){
                
                didTapPositions(sender: btn)
                
            }
            
        }
    }
 
    
    @objc func didTapPositions(sender:UIButton){
        
        sender.isSelected = !sender.isSelected
        sender.superview?.backgroundColor = sender.isSelected ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: "#434242")
        sender.superview?.borderWidth = sender.isSelected ? 0 : 1
        
    }
    
    override func didTapReset(_ sender: Any) {
        super.didTapReset(sender)
        
        
    }
    
    override func didTapApply(_ sender: Any) {
        
        self.selectedPositionTags = []
        
        let selectedPositions = self.outletCollectionPositions.filter({$0.isSelected}).map({/$0.currentTitle})
        
        self.arrTags.forEach { item in
            
            if (selectedPositions.contains(^item.codeEn)){
                
                self.selectedPositionTags.append(item)
                
            }
            
        }
        
        super.didTapApply(sender)
        
        
    }
    
}
