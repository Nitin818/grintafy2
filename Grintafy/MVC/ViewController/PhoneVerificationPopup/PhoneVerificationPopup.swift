//
//  PhoneVerificationPopup.swift
//  Grintafy
//
//  Created by Apple on 04/02/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import FirebaseAuth

protocol PhoneVerificationPopupDelegate{
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool,isSTC:Bool)
}

extension PhoneVerificationPopupDelegate{
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool,isSTC:Bool = false){
        
    }

}

class PhoneVerificationPopup: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var txtFldPhoneNum: ACFloatingTextfield!
    @IBOutlet weak var btnCountryCode: UIButton!
    @IBOutlet weak var viewPhoneNumbe: UIView!
    @IBOutlet weak var btnSend: UIButton!
    @IBOutlet weak var btnCross: UIButton!

    var delegate:PhoneVerificationPopupDelegate?
    
    var unifonicCodes = UserSingleton.shared.saudiCountries ?? ["+966","+971","+20"]
    var isEmpty = true{
        didSet{
            btnCross?.isHidden = isEmpty
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if self.view.frame.origin.y == 0 {
            if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
                self.view.frame.origin.y -= keyboardSize.height / 2 // Or fixed value
            }
        }
    }

    @objc func keyboardWillHide(_ notification: Notification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
    }
    
    //MARK: - Life Cycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        lblHeader?.text = "Your phone number is required, please enter your phone number.".localized;
        btnSend?.setTitle("Confirm".localized, for: .normal)
        txtFldPhoneNum?.placeholder = "ENTER PHONE NUMBER".localized
        if L102Language.isRTL{
            txtFldPhoneNum?.textAlignment = .right
        }
     //   txtFldPhoneNum?.labelPlaceholder?.textAlignment = .right
        isEmpty = true
        txtFldPhoneNum.delegate = self
      //  txtFldPhoneNum.textAlignment = L102Language.isRTL ? .right : .left
        // Do any additional setup after loading the view.
      //  txtFldPhoneNum.leftPadding = 64
       // self.txtFldPhoneNum.rightPadding = 32
        setCurrentCountryImage()
        
        // Keyboard observers
           NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
           NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        
    }
    
    //MARK: - IBActions
    @IBAction func btnActionCountryCode(_ sender: Any) {
        
        self.view.endEditing(true)
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
        
    }
    
    @IBAction func btnActionVerify(_ sender: UIButton) {
        self.view.endEditing(true)
        let value = Validate()
        switch value {
        case .success:
            linkMobile(btn: sender)
        case .failure(let str):
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            txtFldPhoneNum.showErrorWithText(errorText: ^str)
        }
        
    }
    
    func linkMobile(btn : UIButton) {
        
        APIManager.shared.request(with: LoginEndpoint.linkMobile(countryCode: btnCountryCode.title(for: .normal), mobileNo: txtFldPhoneNum.text), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                self?.handleResponse(response: responseValue)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    @IBAction func btnActionClose(_ sender: Any) {
        view.endEditing(true)
        self.dismiss(animated: false, completion: nil)
    }
    
    func handleResponse(response:AnyObject?){
        // guard let responses = response  as? PlayerLoginModal else {return}
        
        EventsManager.logEvent(withNameString: "PhoneRegistered", infoDictionary: nil)
        
        //   let step = responses.data?.profileSetUpStep
        
        let phoneNo = "(\(^self.btnCountryCode.title(for: .normal))\(^self.txtFldPhoneNum.text))"
        
        print(^self.btnCountryCode.title(for: .normal))
        
        if (unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.saudi != "firebase") || (!unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.outsideSaudi != "firebase"){
            
            self.dismiss(animated: false, completion: nil)
            
            delegate?.otpSent(countryCode:^self.btnCountryCode.title(for: .normal),phoneNum:^self.txtFldPhoneNum.text,isSaudi: true,isSTC:false)
            
        }else{
            PhoneAuthProvider.provider().verifyPhoneNumber(phoneNo, uiDelegate: nil) { (verificationID, error) in
                
                if let error = error {
                    
//                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                    self.txtFldPhoneNum.showErrorWithText(errorText: ^error.localizedDescription)
                    return
                    
                }
                
                UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                

                self.dismiss(animated: false, completion: nil)
                
                self.delegate?.otpSent(countryCode:^self.btnCountryCode.title(for: .normal),phoneNum:^self.txtFldPhoneNum.text,isSaudi: false, isSTC: false)

            }
        }
    }
}

//MARK: - Country Picker Delegates
extension PhoneVerificationPopup: CountryCodeSearchDelegate, UITextFieldDelegate {
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        self.btnCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
        
    }
    
    func setCurrentCountryImage(countryCode:String? = nil){// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            
            let (dialCode,countryName) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            self.btnCountryCode.setTitle("+" + dialCode, for: .normal)
            
        }
    }
    
    //MARK: - UItextField Delegate
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        let updatedText = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? ""
        isEmpty = updatedText.isEmpty
        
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
        txtFldPhoneNum.hideError()
        if textField == txtFldPhoneNum {
            txtFldPhoneNum.textAlignment = .left
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        
        
        if textField == txtFldPhoneNum {
            txtFldPhoneNum.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : .left
        }
    }
    
    
    
    //MARK: - Functions
    func Validate() -> Valid {
        
        let value:Valid = Validation.sharedInstance.validate(registerPhone: txtFldPhoneNum.text, btnCountryCode: btnCountryCode.title(for: .normal))
        return value
        
    }

}
