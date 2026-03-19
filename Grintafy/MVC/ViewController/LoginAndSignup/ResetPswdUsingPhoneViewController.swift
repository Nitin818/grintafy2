//
//  ResetPswdUsingPhoneViewController.swift
//  Grintafy
//
//  Created by cbl16 on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class ResetPswdUsingPhoneViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var textFieldPhoneNumber: EnglishOnlyTextFieldForPhone!
    @IBOutlet weak var btnCountryCode: UIButton!
    @IBOutlet weak var viewPhoneNumber: UIView!

    @IBOutlet weak var btnReset: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        textFieldPhoneNumber.delegate = self
        if(L102Language.isRTL == true) {
            viewPhoneNumber.semanticContentAttribute = .forceLeftToRight
            //TextFieldAlignMent Change for different language
        }
        textFieldPhoneNumber.textAlignment = L102Language.isRTL ? .right : .left
//        textFieldPhoneNumber.placeholderTextAlignment = L102Language.isRTL ? .right : .left
        
        setCurrentCountryImage()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        DispatchQueue.main.async {
            let _ =  self.textFieldPhoneNumber.becomeFirstResponder()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        self.btnReset.layer.cornerRadius = self.btnReset.frame.size.width/2
        self.btnReset.layer.masksToBounds = true
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        
        let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
        let compSepByCharInSet = string.components(separatedBy: aSet)
        let numberFiltered = compSepByCharInSet.joined(separator: "")
        
        if  string == numberFiltered {
            
            if text == "" && string == "0" {
                return false
            }
            
            let newLength = text.count + string.count - range.length
            
            if btnCountryCode.title(for: .normal) == "+966" {
                return newLength <= 9
            } else {
                return newLength <= 12
            }
            
        } else {
            
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "alertTitle.PhoneNoEnglish".localized , type: .info)
            return false
        }
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == textFieldPhoneNumber {
            textFieldPhoneNumber.textAlignment = .left
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == textFieldPhoneNumber {
            textFieldPhoneNumber.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : .left
        }
    }
    
    //MARK: - Functions
    func Validate() -> Valid {
        
        let value : Valid = Validation.sharedInstance.validate(registerPhone: textFieldPhoneNumber.text, btnCountryCode: btnCountryCode.title(for: .normal))
        return value
    }
    
    
    //MARK: - api reset ResetPassword
    func apiResetPassword () {
        
        APIManager.shared.request(with: LoginEndpoint.forgetPassword(email: nil , app: "1", countryCode: btnCountryCode.title(for: .normal), mobileNo: textFieldPhoneNumber.text)  , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                self?.textFieldPhoneNumber.text = ""
                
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
    
}

//MARK: - Actions
extension ResetPswdUsingPhoneViewController {
    
    @IBAction func btnCountryCode(_ sender: Any) {
        
        self.view.endEditing(true)
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
        
    }
    
    //MARK: - Login Button Action
    @IBAction func btnMoveToLogin(_ sender: UIButton) {
        popVC()
    }
    
 
    
    //MARK: -  SendCode button action
    @IBAction func btnSendCode(_ sender: UIButton) {
        
        self.view.endEditing(true)
        let value = Validate()
        
        switch value {
            
        case .success: self.apiResetPassword()
        case .failure(let str): Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func setCurrentCountryImage(countryCode:String? = nil){// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            
            let (dialCode,_) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            self.btnCountryCode.setTitle("+" + dialCode, for: .normal)
            
        }
    }
}

//MARK: - Country Picker Delegates
extension ResetPswdUsingPhoneViewController : CountryCodeSearchDelegate {
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        
        self.btnCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
    }
    
}

