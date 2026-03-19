//
//  PostCategoryCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/04/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import Rswift

class PostCategoryCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewCategory: UIImageView!
    @IBOutlet weak var btnTitle: UIButton!

    var selectedCategory:FeedCategories?
    
    override class func awakeFromNib() {
        
    }
    
    func configureCell(model:FeedCategories){
        
        let isSelected = model._id == selectedCategory?._id
        
        let url = URL.init(string: AppMode.isDarkMode ? (!isSelected ? ^model.darkMode?.inactive : ^model.darkMode?.active) : (!isSelected ? ^model.lightMode?.inactive : ^model.lightMode?.active))
        
        imageViewCategory.sd_setImage(with: url, placeholderImage: nil, options: .highPriority, completed: nil)
        
        self.btnTitle.backgroundColor = isSelected ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.clear
        self.btnTitle.layer.borderWidth = 1
        self.btnTitle.layer.borderColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        self.btnTitle.layer.masksToBounds = true
        self.btnTitle.layer.cornerRadius = 4
        
        self.btnTitle.setTitleColor(isSelected ? (AppMode.isDarkMode ? UIColor.black : UIColor.white) : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)), for: .normal)
        self.btnTitle.titleLabel?.font = isSelected ? R.font.circularStdBold(size: 14) : R.font.circularStdMedium(size: 14)
        btnTitle.setTitle(L102Language.isRTL ? model.ar : model.en, for: .normal)
        
    }
    
    
    func configureFilterCategoryCell(model:FeedCategories){
        
        let isSelected = model.isSelected
        
        if (model.darkMode?.activeImage != nil){
            
            imageViewCategory.image = AppMode.isDarkMode ? (isSelected ? model.darkMode?.activeImage : model.darkMode?.inActiveImage) : (isSelected ? model.lightMode?.activeImage : model.lightMode?.inActiveImage)
            
        }else{
            
            let url = URL.init(string: AppMode.isDarkMode ? (!isSelected ? ^model.darkMode?.inactive : ^model.darkMode?.active) : (!isSelected ? ^model.lightMode?.inactive : ^model.lightMode?.active))
            
            imageViewCategory.sd_setImage(with: url, placeholderImage: nil, options: .highPriority, completed: nil)
        }
        
        self.btnTitle.backgroundColor = isSelected ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.clear
        self.btnTitle.layer.borderWidth = 1
        self.btnTitle.layer.borderColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        self.btnTitle.layer.masksToBounds = true
        self.btnTitle.layer.cornerRadius = 4
        
        self.btnTitle.setTitleColor(isSelected ? (AppMode.isDarkMode ? UIColor.black : UIColor.white) : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)), for: .normal)
        self.btnTitle.titleLabel?.font = isSelected ? R.font.circularStdBold(size: 14) : R.font.circularStdMedium(size: 14)
        btnTitle.setTitle(L102Language.isRTL ? model.ar : model.en, for: .normal)
        
    }
}

