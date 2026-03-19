//
//  ExcerciseDescCell.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 28/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class ExcerciseDescCell: UITableViewCell {
    
    
    @IBOutlet weak var lblDesc: UILabel!
    
    var item:Any?{
        didSet{
            lblDesc.text = item as? String
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
}
