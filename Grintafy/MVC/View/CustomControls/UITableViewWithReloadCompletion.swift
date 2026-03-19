//
//  UITableViewWithReloadCompletion.swift
//  Yeto
//
//  Created by MACMINI_CBL on 8/8/18.
//

import UIKit

class UITableViewWithReloadCompletion: UITableView {
    private var reloadDataCompletionBlock: (() -> Void)?
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        self.reloadDataCompletionBlock?()
        self.reloadDataCompletionBlock = nil
    }
    
    func reloadDataWithCompletion(completion:@escaping () -> Void) {
        reloadDataCompletionBlock = completion
        super.reloadData()
    }
}
