//
//  GrintafyPremiumSubsibedViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 28/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class GrintafyPremiumSubsibedViewController: BaseViewController {

    @IBOutlet weak var lblExpiryDate: LabelSubTitle!
    @IBOutlet weak var btnManageSubscribtion: UIButton!
    @IBOutlet weak var lblMemberSince: UILabel!
    @IBOutlet weak var lblPackageName: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let dateOfMemberMillis = ^UserSingleton.shared.menuModal?.gplus?.grintafyPlusSince//^UserSingleton.shared.discoverhomeData?.constants?.grintafyPlusSince
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval(dateOfMemberMillis)/1000)
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMM yyyy"
        dateFormatter.locale = Locale(identifier: "en_US")
//        print(dateFormatter.string(from: dateVar))
        
        let dateOfMemberMillis2 = ^UserSingleton.shared.menuModal?.gplus?.validTo
        let dateVar2 = Date.init(timeIntervalSince1970: TimeInterval(dateOfMemberMillis2)/1000)
        let dateFormatter2 = DateFormatter()
        dateFormatter2.dateFormat = "dd MMM yyyy"
        dateFormatter2.locale = Locale(identifier: "en_US")
        
        lblExpiryDate.text = dateFormatter2.string(from: dateVar2)
        lblMemberSince.text = ["Member since".localized,dateFormatter.string(from: dateVar)].joined(separator: " ")
        lblPackageName.text = ^UserSingleton.shared.menuModal?.packageEnum.getTitle()
        lblPackageName.setGrintafyPlusGradient()
    }   

    @IBAction func didTapManageSubscribtion(_ sender: UIButton) {
        
        if let url = URL(string: "itms-apps://buy.itunes.apple.com/WebObjects/MZFinance.woa/wa/manageSubscriptions") {
            
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:])
            }
            
        }
        
    }
}
