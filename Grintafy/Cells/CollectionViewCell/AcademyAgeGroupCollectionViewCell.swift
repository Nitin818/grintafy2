//
//  AcademyAgeGroupCollectionViewCell.swift
//  Grintafy
//
//  Created by Interns on 11/11/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class AcademyAgeGroupCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var btnAgeGroup: UIButton!
    
    @IBOutlet weak var imageViewShield: UIImageView!
    @IBOutlet weak var lblAgeGroup: UILabel!
    
    var selectedAgeGroups:[String] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imageViewShield.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_shield-dark") : #imageLiteral(resourceName: "ic_shield-dark")
        lblAgeGroup.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        // Initialization code
    }
    
    func configureCell(ageGroup:String?){
        
        
        
        var group = ageGroup
        
        if ^ageGroup?.contains("Senior"){
            
            group = "24+"
            
        }else if ^ageGroup?.contains("20-24"){
            
            group = "20+"
            
        }
        
        
        imageViewShield.image = #imageLiteral(resourceName: "ic_age_tag")
        lblAgeGroup.text = ^group
        lblAgeGroup.textColor = UIColor.colorRed
        
        lblAgeGroup?.font = R.font.circularStdBook(size: 11)
    }
    
    func configureAgeGroupCell(ageGroup:String?){
        
        let isSelected = selectedAgeGroups.contains(^ageGroup)
        
        var group = ageGroup
        
        if ^ageGroup?.contains("Senior"){
            
            group = "24+"
            
        }else if ^ageGroup?.contains("20-24"){
            
            group = "20+"
            
        }
        
        imageViewShield.image = isSelected ? #imageLiteral(resourceName: "ic_age_tag_active") : #imageLiteral(resourceName: "ic_age_tag")
        lblAgeGroup.textColor = isSelected ? UIColor.color_bg_new : UIColor.colorRed
        lblAgeGroup.text = ^group
        
        lblAgeGroup?.font = isSelected ? R.font.circularStdBold(size: 11) : R.font.circularStdBook(size: 11)
        
    }

}
