//
//  ResetPasswordViewController.swift
//  Grintafy
//
//  Created by OSX on 13/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class ResetPasswordViewController: BaseViewController {
    
    @IBOutlet weak var btnReset: UIButton!
    @IBOutlet weak var textFieldEmailAddr: ACFloatingTextfield!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        textFieldEmailAddr.textAlignment = L102Language.isRTL ? .right : .left
        // textFieldEmailAddr.placeholderTextAlignment = L102Language.isRTL ? .right : .left
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        btnReset.layer.cornerRadius = btnReset.frame.size.width/2
        btnReset.layer.masksToBounds = true
        
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    
    func isValidateEmail(email: String) -> Bool{
        
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,6}"
        let status = NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
        
        return status ? true : false
    }
    
    
    //MARK: - api reset ResetPassword
    func apiResetPassword () {
        
        APIManager.shared.request(with: LoginEndpoint.forgetPassword(email: textFieldEmailAddr.text?.lowercased() , app: "1", countryCode: nil, mobileNo: nil)  , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                self?.textFieldEmailAddr.text = ""
                
                if let dict = responseValue as? Dictionary<AnyHashable, Any> {
                    
                    if let value = dict["data"] as? String {
                        
                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: value , type: .info)
                        self?.popVC()
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: true)
        
    }
    
    @IBAction func actionResetPassword(_ sender: Any) {
        
        textFieldEmailAddr.text = textFieldEmailAddr.text?.trim().lowercased()
        
        if textFieldEmailAddr.text?.lowercased() == "" {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "alert.enterEmail".localized, type: .info)
            
        } else if !isValidateEmail(email: ^textFieldEmailAddr.text?.lowercased()) {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.enterValidEmail".localized, type: .info)
            
        } else {
            
            self.apiResetPassword()
        }
        
    }
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destinationViewController.
     // Pass the selected object to the new view controller.
     }
     */
    
}
