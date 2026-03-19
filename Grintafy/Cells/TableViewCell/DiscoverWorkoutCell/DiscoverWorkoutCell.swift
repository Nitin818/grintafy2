//
//  DiscoverWorkoutCell.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 23/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class DiscoverWorkoutCell:UITableViewCell {
    
    @IBOutlet weak var imgExcercise: UIImageView!
    @IBOutlet weak var lblWorkoutName: UILabel!
    
    @IBOutlet weak var lblExcerciseCount: UILabel!
    
    var item:Any?{
        didSet{
            guard let mItem = item as? Workouts else { return }
            imgExcercise.loadImageWithUrl(with: URL(string : ^mItem.coverImage), placeholderImage: nil, options: .highPriority, completed: nil)
            
            lblWorkoutName.text = L102Language.isRTL ? ^mItem.nameAr : ^mItem.name
            if L102Language.isRTL{
                if ^mItem.workouts?.count == 1{
                    lblExcerciseCount.text = "\(^mItem.workouts?.count)" + " تمرين"
                }else{
                    lblExcerciseCount.text = "\(^mItem.workouts?.count)" + " تمرين"
                }
                
            }else{
                if ^mItem.workouts?.count == 1{
                    lblExcerciseCount.text = "\(^mItem.workouts?.count)" + " Excercise"
                }else{
                    lblExcerciseCount.text = "\(^mItem.workouts?.count)" + " Excercises"
                }
                
            }
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
    }
    
}
