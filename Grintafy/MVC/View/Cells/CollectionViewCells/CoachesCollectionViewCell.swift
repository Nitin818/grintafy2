//
//  CoachesCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class CoachesCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var lblSubtitle: LabelTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var imageViewCoach: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imageViewCoach.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageViewCoach.image = nil
    }
    
    func configureCell(data:Any?){
        
        guard let data =  data as? CampCoachData else { return }
        
        lblSubtitle.text = ^data.designation
        lblTitle.text = ^data.name
        imageViewCoach.setImage(^data.image)
    }

}
