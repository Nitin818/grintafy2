//
//  FiltersTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 26/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class FiltersTableViewCell: UITableViewCell {

    @IBOutlet weak var lblFilters: UILabel!
    @IBOutlet weak var btnFilters: UIButton!
    
    func configureFilterCell(model : LanguageHandlerString?  , indexPath : IndexPath , selectedAmenities : [String]? , selectedGroundType : [String]?) {
        
        btnFilters.isSelected = false

        if (indexPath.section == 0) {
        
            if let  arr =  selectedGroundType , let _ = model {
                btnFilters.isSelected = arr.contains(^model?._id)
            }
        }
        
        
        if (indexPath.section == 1 ) {
            
            if let arr1 = selectedAmenities , let _ = model {
                
                    btnFilters.isSelected = arr1.contains(^model?._id)
            }
        }
        
        
    }
      
}
