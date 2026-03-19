//
//  LeftMenuTableViewCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class LeftMenuTableViewCell: UITableViewCell {

    //MARK:- IBOutlets
    @IBOutlet weak var lblRenew: GrintafyPlusGradientLabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblBadgeCount: AnimatableLabel!
    @IBOutlet var separator: UIView!
    @IBOutlet var imgView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        lblRenew.text = "Renew".localized
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }

    
}
