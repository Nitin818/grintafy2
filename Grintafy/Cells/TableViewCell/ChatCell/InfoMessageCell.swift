//
//  InfoMessageCell.swift
//  Grintafy
//
//  Created by sandeep on 24/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class InfoMessageCell: UITableViewCell {

    @IBOutlet weak var lblInfo: UILabel!
    @IBOutlet var infoView: UIView?

    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.infoView?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.8588235294, green: 0.9803921569, blue: 0.7568627451, alpha: 1)
//        self.subViewChatBubble?.backgroundColor = AppMode.isDarkMode ? .red : .black
    }

    func setMessage(info: InfoMessage?) {
        lblInfo.text = L102Language.isRTL ? info?.ar : info?.en
    }
}
