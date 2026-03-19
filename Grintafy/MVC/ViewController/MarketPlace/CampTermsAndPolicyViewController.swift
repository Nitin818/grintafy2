//
//  CampTermsAndPolicyViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class CampTermsAndPolicyViewController: BaseViewController {
    
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var lblLastUpdatedAt: LabelSubTitle!
    @IBOutlet var lblBody: [UILabel]!
    
    var titlePopup:String?
    var body:String?
    var lastUpdatedAt:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        lblTitle.text = titlePopup
      
        lblBody.forEach { lbl in
            lbl.text = self.body
            lbl.textAlignment = .left
        }
        
        lblLastUpdatedAt.textAlignment = .left
        lblTitle.textAlignment = .left
        
        let dateAndTime = lastUpdatedAt?.stringToFullDateFormatForChat().toString(format: "MMM dd yyyy",locale: L102Language.isRTL ? Keys.localeEN.rawValue : Keys.localeEN.rawValue)
        lblLastUpdatedAt.text = "\("Last updated on") \(String(describing: ^dateAndTime))"
    }
    

    @IBAction func didTapClose(_ sender: Any) {
        
        self.dismiss(animated: false, completion: nil)
        
    }
    
}
