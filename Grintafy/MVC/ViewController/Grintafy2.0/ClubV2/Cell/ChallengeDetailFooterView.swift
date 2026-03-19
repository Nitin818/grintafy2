//
//  ChallengeDetailFooterView.swift
//  Grintafy
//
//  Created by admin on 04/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class ChallengeDetailFooterView: UIView {

    @IBOutlet weak var viewSubmit: UIView!
    @IBOutlet weak var btnSubmit: UIButton!
    
    var submitClick:((UIButton)->())?
    
    // Load from XIB
//      class func loadFromNib() -> ChallengeDetailFooterView {
//          let nib = UINib(nibName: "ChallengeDetailFooterView", bundle: nil)
//          return nib.instantiate(withOwner: nil, options: nil).first as! ChallengeDetailFooterView
//      }
    
    class func loadFromNib() -> ChallengeDetailFooterView {
          return UINib(nibName: "ChallengeDetailFooterView", bundle: nil)
              .instantiate(withOwner: nil, options: nil)
              .first as! ChallengeDetailFooterView
      }
    
    @IBAction func submitAction(_ sender: UIButton) {
        submitClick?(sender)
    }
}
