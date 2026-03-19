//
//  BiometricsNewVC.swift
//  Grintafy
//
//  Created by admin on 31/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class BiometricsNewVC: UIViewController {

    @IBOutlet weak var tbleViewBiometric: UITableView!
    @IBOutlet weak var lbltitleHeade: UILabel!
    @IBOutlet weak var btnBackBio: UIButton!
    
    var ChangeLanguageDataSource : TableViewDataSource?

    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        lbltitleHeade?.text = "Enable Biometrics".localized
        if L102Language.isRTL {
            btnBackBio?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        configureBiomatricTableView()
    }
    
    func configureBiomatricTableView () {
        
        ChangeLanguageDataSource = TableViewDataSource.init(items: [1] , tableView: tbleViewBiometric, cellIdentifier: CellIdentifiers.ChangeLanguageTableCell.rawValue, configureCellBlock: {(cell, item, indexpath) in
            
            let cell = cell as? ChangeLanguageTableCell
            cell?.lblText.text = "Enable Biometrics".localized
            cell?.btnSwitchGameNotification.isOn = (cell?.btnSwitchGameNotification.isHidden == false) && (UserSingleton.shared.isMyBiometricEnabled())
            cell?.btnSwitchGameNotification.addTarget(self, action: #selector(self.biometricSwitchValueChanged(_:)), for: .valueChanged)
            cell?.lblText.textColor = .white
            // cell?.delegate = self
            //            themeService.rx
            //                .bind({ $0.cellBackgroundColor }, to: (cell?.rx.backgroundColor)!)
            //                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblText.rx.textColor)!)
//                .disposed(by: self.disposeBag)

        }, aRowSelectedListener: { (indexPath, cell) in
          
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tbleViewBiometric.delegate = ChangeLanguageDataSource
        tbleViewBiometric.dataSource = ChangeLanguageDataSource
    }
    
    @objc func biometricSwitchValueChanged(_ sender: UISwitch) {
        // Handle the switch value change here
        if sender.isOn {
            authenticateBiometric(sender: sender)
            // Switch is ON
        } else {
            
            UserSingleton.shared.biometricData = nil
            // Switch is OFF
        }
    }
    
    
    func authenticateBiometric(sender:UISwitch){
        
        BioMetricAuthenticator.authenticateWithBioMetrics(reason: "") { [weak self] (result) in
                
            switch result {
            case .success( _):
                
                self?.biometricSuccess()
                debugPrint("Success")
                break
                
            case .failure(let error):
                
                switch error {
                    
                // device does not support biometric (face id or touch id) authentication
                case .biometryNotAvailable:
                    
                    sender.isOn = false
                    UtilityFunctions.showWithOk(alert: "Alert".localized, message: error.message(), buttonTitle: "Ok") {
                        
                    }
                    
                // No biometry enrolled in this device, ask user to register fingerprint or face
                case .biometryNotEnrolled:
                    sender.isOn = false
                    UtilityFunctions.showWithOk(alert: "Settings".localized, message: error.message(), buttonTitle: "Go To Settings") {
                        
                    }
                    
                // show alternatives on fallback button clicked
                case .fallback:
                    sender.isOn = false
                    break
                    // Biometry is locked out now, because there were too many failed attempts.
                // Need to enter device passcode to unlock.
                case .biometryLockedout:
                    self?.showPasscodeAuthentication(message: error.message())
                    
                // do nothing on canceled by system or user
                case .canceledBySystem, .canceledByUser:
                    sender.isOn = false
                    break
                    
                // show error for any other reason
                default:
                    
                    sender.isOn = false
                    UtilityFunctions.showWithOk(alert: "Alert".localized, message: error.message(), buttonTitle: "Ok") {
                        
                    }
                }
            }
        }
        
    }
    
    // show passcode authentication
    func showPasscodeAuthentication(message: String) {
        
        BioMetricAuthenticator.authenticateWithPasscode(reason: message) { [weak self] (result) in
            switch result {
            case .success( _):
                self?.biometricSuccess()
                debugPrint("Success")
                break
            case .failure(let error):
                print(error.message())
            }
        }
    }
    
    func biometricSuccess(){
        
        APIManager.shared.request(with: LoginEndpoint.biometricLink, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                if let data = responseValue as? BiometricLink{
                 
                    data.email = UserSingleton.shared.loggedInUser?.data?.email
                    data.phonenumber = UserSingleton.shared.loggedInUser?.data?.mobileNo
                    data.countryCode = UserSingleton.shared.loggedInUser?.data?.countryCode
                    
                    UserSingleton.shared.biometricData = data
                    
                }
                
                break
                
            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    

    @IBAction func backclick(_ sender: UIButton) {
        self.popVC()
    }
    
}
