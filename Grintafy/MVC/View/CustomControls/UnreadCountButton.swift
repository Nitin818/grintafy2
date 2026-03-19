//
//  UnreadCountButton.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/30/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class UnreadCountButton: UIButton {
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.isUserInteractionEnabled = false
        setupUI()
        NotificationCenter.default.addObserver(self, selector: #selector(updateCount), name: NSNotification.Name(rawValue:NotificationNames.updateUnreadChatCount.get()), object: nil)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        self.layer.cornerRadius = self.frame.size.height/2
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc private func updateCount(notif: NSNotification) {
        guard let count = notif.object as? Int else {return}
        UserSingleton.shared.unreadChatCount = count
        setupUI()
    }
    
    private func setupUI() {
        self.isHidden = UserSingleton.shared.unreadChatCount <= 0
        self.setTitle("\(UserSingleton.shared.unreadChatCount)", for: .normal)
    }
}
