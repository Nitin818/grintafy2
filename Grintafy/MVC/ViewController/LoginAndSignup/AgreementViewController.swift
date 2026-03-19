//
//  AgreementViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import IBAnimatable

class AgreementViewController: BaseViewController {

    //MARK: - Outlets
    @IBOutlet weak var btnCheck: CheckBox!
    
    //MARK: - Properties
    var action = "false"
    var latitude = LocationManager.shared.latitude, long =  LocationManager.shared.longitude
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    func agreeToTerms() {
        
        APIManager.shared.request(with: LoginEndpoint.agreeToTerms(action: self.action, lat: Double(latitude), lng: Double(long)), completion: { (response) in
            
            switch response {
                
            case .success(_):
                
                let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
                self.pushVC(vc)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true) }
}

//MARK: - Actions
extension AgreementViewController{
    
 //   MARK: - Done Button Action
    @IBAction func btnDone(_ sender: UIButton) {
        
        if !btnCheck.isChecked{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.agreeTermsConditions".localized , type: .info)
            
        }else{
            self.action = "true"
            self.agreeToTerms()
       }
    }
}
