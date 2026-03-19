//
//  RegistrationLandingPasswordViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 03/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class RegistrationLandingPasswordViewController: RegisterLandingPageViewController {

    //MARK:- Outlets
    @IBOutlet weak var textFieldPassword: ACFloatingTextfield!
    var registrationModal:RegistrationModalData?
    var isPhone:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        hideError()
        btnCross.isHidden = false
        isPhoneNumberField = isPhone

        textFieldPhoneOrEmail.textAlignment = .left
        textFieldPhoneOrEmail.text = isPhone ? ^registrationModal?.phoneNo : ^registrationModal?.email
        btnCountryCode.setTitle(registrationModal?.dialingCode, for: .normal)
        
        textFieldPassword.delegate = self
        changeTextFieldAlignment(textFields: [textFieldPassword])
        
        ez.runThisAfterDelay(seconds: 0.1) {
            self.isPhoneNumberField = self.isPhone
        }
    }
    
    override func setupBackgroundImage() {
        
    }
    
    func isValidPassword(string:String)-> Bool{
        
        switch Validation.sharedInstance.validateLoginPassword(pswd: string){
            
        case .failure(let error):
            
            if (isShowErrorOnTyping){
                textFieldPassword.showErrorWithText(errorText: error)
            }else{
                textFieldPassword.showError()
                showError(message: error)
            }
            
            return false
        default:
            
            textFieldPassword.hideError()
            return true
            
        }
        
    }
    
    func isValidPage() -> Bool {
        
        var isValidPhoneOrEmail = false
        var isValidPassoword = false
        
        switch Validation.sharedInstance.validatePhoneAndEmail(string: ^textFieldPhoneOrEmail.text?.trimmed(), countryCode: ^btnCountryCode.titleLabel?.text,isPhoneNumberField: isPhoneNumberField){
            
        case .failure(let error):

            if (isShowErrorOnTyping){
                textFieldPhoneOrEmail.showErrorWithText(errorText: error)
            }else{
                textFieldPhoneOrEmail.showError()
                showError(message: error)
                return false
            }

            
            isValidPhoneOrEmail = false
        default:
            
            textFieldPhoneOrEmail.hideError()
            isValidPhoneOrEmail = true
            
        }
        
        
        switch Validation.sharedInstance.validateLoginPassword(pswd: ^textFieldPassword.text){
            
        case .failure(let error):
            
            
            if (isShowErrorOnTyping){
                textFieldPassword.showErrorWithText(errorText: error)
            }else{
                textFieldPassword.showError()
                showError(message: error)
                return false
            }
            
            isValidPassoword = false
        default:
            
            textFieldPassword.hideError()
            isValidPassoword = true
            
        }
        
        return (isValidPhoneOrEmail && isValidPassoword)
    }
    
    override func didTapGo(_ sender: UIButton) {
        
        if (isValidPage()){
            
            self.view.endEditing(true)
            apiLogin()
            
        }
        
    }
    
    @IBAction func btnShowPassword(_ sender: CheckBox) {
        
        sender.isChecked ? (self.textFieldPassword.isSecureTextEntry = true) : (self.textFieldPassword.isSecureTextEntry = false)
        
    }
    
    @IBAction func didTapForgotPassword(_ sender: UIButton) {
        
        switch Validation.sharedInstance.validatePhoneAndEmail(string: ^textFieldPhoneOrEmail.text?.trimmed(), countryCode: ^btnCountryCode.titleLabel?.text,isPhoneNumberField: isPhoneNumberField){
            
        case .success:
            textFieldPhoneOrEmail.hideError()
            apiForgotPassword()

        case .failure(let error):
            
            if (isShowErrorOnTyping){
                textFieldPhoneOrEmail.showErrorWithText(errorText: error)
            }else{
                textFieldPhoneOrEmail.showError()
                showError(message: error)
            }
      
        }
        
    }
    
    func apiLogin(){
        
        APIManager.shared.request(with: LoginEndpoint.loginWithPassword(countryCode: isPhoneNumberField ? ^btnCountryCode.titleLabel?.text : nil, mobileNo: isPhoneNumberField ? ^textFieldPhoneOrEmail.text?.trimmed() : nil, password: ^textFieldPassword.text, deviceToken: HelperNames.deviceToken.get(), deviceType: HelperNames.deviceType.get(), email: isPhoneNumberField ? nil : ^textFieldPhoneOrEmail.text), completion:  { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                self?.changeWindowRootViewController()
                self?.initializeChatListners()
                break
                
            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                self?.showError(message: ^str)
            }
        }, loader: true)
        
    }
    
    func apiForgotPassword(){
        
        let router = LoginEndpoint.forgotPassword(countryCode: isPhoneNumberField ? ^btnCountryCode.titleLabel?.text : nil, mobileNo: isPhoneNumberField ? ^textFieldPhoneOrEmail.text?.trimmed() : nil, email: isPhoneNumberField ? nil : ^textFieldPhoneOrEmail.text)
        
        APIManager.shared.request(with: router, completion:  { [weak self] (response) in
            switch response {
                
            case .success(let response):
                
                self?.handleForgotPasswordResponse(response: response)
                break
                
            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                self?.showError(message: ^str)
            }
        }, loader: true)
        
    }
    
    
    func handleForgotPasswordResponse(response:AnyObject?){
        
        guard let responses = response as? RegistrationModal else {return}
        
        if (isPhoneNumberField){
            
            let phoneNoWithCountryCode = "\(^self.btnCountryCode.titleLabel?.text)\(^self.textFieldPhoneOrEmail.text?.trimmed())"
            
            GIFLoader.shared.hideGIFLoaderXib()
            let vc = StoryboardScene.Registration.otpVerificationViewController.instantiate()
            
            let data = responses.data
            data?.phoneNo = ^self.textFieldPhoneOrEmail.text?.trimmed()
            data?.email = ^self.textFieldPhoneOrEmail.text?.trimmed()
            data?.dialingCode = ^self.btnCountryCode.titleLabel?.text
            data?.countryCode = ^self.countryCode
            vc.registrationModal = responses.data
            vc.phoneNumber = ^self.textFieldPhoneOrEmail.text?.trimmed()
            vc.isSaudiNumber = true
            vc.isFromForgot = true
            self.pushVC(vc)
        }else{
            
            GIFLoader.shared.hideGIFLoaderXib()
            
            let vc = StoryboardScene.Registration.otpVerificationViewController.instantiate()
            let data = responses.data
            data?.email = "\(^textFieldPhoneOrEmail.text)"
            vc.registrationModal = data
            vc.email = "\(^textFieldPhoneOrEmail.text)"
            vc.isFromForgot = true
            self.pushVC(vc)
            
        }
    }
    
}

extension RegistrationLandingPasswordViewController{
 
    override func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        
        // This method is called whenever the user enters or deletes a character in the text field.
        // We can use it to check the input and set the boolean accordingly.
        
        // Combine the current text with the replacement string to get the updated text.
        let updatedText = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? ""
        
        if (textField == textFieldPhoneOrEmail){
            
            // Check if the updated text is empty.
            if updatedText.isEmpty {
                // If the field is empty, consider it as "not a phone number."
                isPhoneNumberField = false
                isEmpty = true
            } else {
                // Check if the updated text contains only digits (numbers) by using a character set.
                let digitSet = CharacterSet.decimalDigits
                let containsOnlyDigits = updatedText.rangeOfCharacter(from: digitSet.inverted) == nil
                
                // Update the boolean flag based on whether the text contains only digits or not.
                isPhoneNumberField = containsOnlyDigits
                isEmpty = false
                
            }
            
            if (isShowErrorOnTyping){
                _ = isValidPage(string: updatedText)
            }
            
        }else if textField == textFieldPassword{
            
            if (isShowErrorOnTyping){
                
                isValidPassword(string: updatedText)
            }
        }
        // Return true to allow the text change to occur.
        return true
        
    }
    
   
    override func textFieldDidBeginEditing(_ textField: UITextField) {
        
        if (isShowErrorOnTyping){
            
            
            if (textField == textFieldPhoneOrEmail){
                
                if (textField.text?.trimmed() != ""){
                    _ = isValidPage(string: ^textFieldPhoneOrEmail.text?.trimmed())
                    //                textFieldPhoneOrEmail.textAlignment = .left
                }else{
                    textFieldPhoneOrEmail.hideError()
                    //                textFieldPhoneOrEmail.textAlignment = L102Language.isRTL ? .right : .left
                }
                
                textFieldPhoneOrEmail.textAlignment = .left
                
            }else if (textField == textFieldPassword){
                
                if (textField.text?.trimmed() != ""){
                    _ = self.isValidPassword(string: ^textField.text?.trimmed())
                }else{
                    self.textFieldPassword.hideError()
                }
            }
        }else{
            
            if (textField == textFieldPhoneOrEmail){
                
                if (textField.text?.trimmed() != ""){
                    self.textFieldPassword.hideError()
                    //                textFieldPhoneOrEmail.textAlignment = .left
                }else{
                    textFieldPhoneOrEmail.hideError()
                    //                textFieldPhoneOrEmail.textAlignment = L102Language.isRTL ? .right : .left
                }
                
                textFieldPhoneOrEmail.textAlignment = .left
                
            }else if (textField == textFieldPassword){
                
                if (textField.text?.trimmed() != ""){
                    self.textFieldPassword.hideError()
//                    _ = self.isValidPassword(string: ^textField.text?.trimmed())
                }else{
                    self.textFieldPassword.hideError()
                }
            }
        }
        
    }
    
    override func textFieldDidEndEditing(_ textField: UITextField) {
        
        if (isShowErrorOnTyping){
            
            if (textField == textFieldPhoneOrEmail){
                
                if (textField.text?.trimmed() != ""){
                    _ = isValidPage(string: ^textFieldPhoneOrEmail.text?.trimmed())
                    textFieldPhoneOrEmail.textAlignment = .left
                }else{
                    textFieldPhoneOrEmail.hideError()
                    textFieldPhoneOrEmail.textAlignment = L102Language.isRTL ? .right : .left
                    isPhoneNumberField = false
                }
                
            }else if (textField == textFieldPassword){
                
                if (textField.text?.trimmed() != ""){
                    _ = self.isValidPassword(string: ^textField.text?.trimmed())
                }else{
                    self.textFieldPassword.hideError()
                }
            }
            
        }else{
            
            if (textField == textFieldPhoneOrEmail){
                
                if (textField.text?.trimmed() != ""){
                    textFieldPhoneOrEmail.textAlignment = .left
                }else{
                    textFieldPhoneOrEmail.hideError()
                    textFieldPhoneOrEmail.textAlignment = L102Language.isRTL ? .right : .left
                    isPhoneNumberField = false
                }
                
            }else if (textField == textFieldPassword){
                
                if (textField.text?.trimmed() != ""){
                    
                }else{
                    self.textFieldPassword.hideError()
                }
            }
            
        }
        
    }
   
}
