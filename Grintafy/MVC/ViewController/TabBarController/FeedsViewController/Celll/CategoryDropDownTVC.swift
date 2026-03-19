//
//  CategoryDropDownTVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 15/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import DropDown

class CategoryDropDownTVC: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var labelCategory: UILabel!
    @IBOutlet weak var imageViewCheck: UIImageView!
    
    // MARK: - Properties
    
    var object: FeedCategories? {
        didSet {
            labelCategory.text =  L102Language.isRTL ? object?.ar ?? "" : object?.en ?? ""
        }
    }
    
//    var objectPosition : LanguageHandlerString?{
//        didSet{
//            labelCategory.text =  L102Language.isRTL ? objectPosition?.codeAr ?? "" : objectPosition?.codeEn ?? ""
//        }
//    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        labelCategory.textAlignment = L102Language.isRTL ? .right : .left
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(with model: LanguageHandlerString) {
        labelCategory.text = L102Language.isRTL ? model.ar ?? "" : model.en ?? ""
        let imageName = model.isSelected1 ? "checkmark.square.fill" : "square"
        imageViewCheck.image = UIImage(systemName: imageName)
    }
    
    func configureCountry(with model: CategoryAndCountries) {
        labelCategory.text = L102Language.isRTL ? model.ar ?? "" : model.en ?? ""
        let imageName = model.isSelected1 ? "checkmark.square.fill" : "square"
        imageViewCheck.image = UIImage(systemName: imageName)
    }
    
    func configureCity(with model: LanguageHandlerString) {
        labelCategory.text = L102Language.isRTL ? model.ar ?? "" : model.en ?? ""
        let imageName = model.isSelected1 ? "checkmark.square.fill" : "square"
        imageViewCheck.image = UIImage(systemName: imageName)
    }
    
}
