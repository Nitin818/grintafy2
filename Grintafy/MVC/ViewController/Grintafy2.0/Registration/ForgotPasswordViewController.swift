//
//  ForgotPasswordViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 09/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class ForgotPasswordViewController: BaseViewController {

    @IBOutlet weak var btnShowReEnterShowPassowrd: CheckBox!
    @IBOutlet weak var btnshowPaswd: CheckBox!
    @IBOutlet weak var textFieldConfirmPassword: ACFloatingTextfield!
    @IBOutlet weak var textFieldPassword: ACFloatingTextfield!
    var registrationModal:RegistrationModalData?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        hideError()
        textFieldConfirmPassword.delegate = self
        textFieldPassword.delegate = self
        
        textFieldPassword.textAlignment = L102Language.isRTL ? .right : .left
        textFieldConfirmPassword.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    override func btnBack(_ sender: UIButton) {
        self.popVC(to: RegistrationLandingPasswordViewController.self)
    }
  
    @IBAction func didTapReset(_ sender: UIButton) {
        
        if validatePage(password: ^textFieldPassword.text, reenterPassword: ^textFieldConfirmPassword.text){
            
            apiForgot()
            
        }
        
    }
    
    @IBAction func btnShowPassword(_ sender: UIButton) {
        
        if sender == btnShowReEnterShowPassowrd{
            
            btnShowReEnterShowPassowrd.isChecked ? (self.textFieldConfirmPassword.isSecureTextEntry = true) : (self.textFieldConfirmPassword.isSecureTextEntry = false)
            
        }else{
            
            btnshowPaswd.isChecked ? (self.textFieldPassword.isSecureTextEntry = true) : (self.textFieldPassword.isSecureTextEntry = false)
            
        }
    }
    
    func apiForgot(){
        
        APIManager.shared.request(with: LoginEndpoint.SetPassword(userId: registrationModal?.userId, password: textFieldPassword.text), completion:  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                self.popVC(to: RegistrationLandingPasswordViewController.self)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
}
//MARK: - UItextField Delegate
extension ForgotPasswordViewController {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        print("String is ",string)
        
        let updatedText = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? ""
        
        guard let text = textField.text else { return true }
        
        if (isShowErrorOnTyping){
            checkForError(string: updatedText, textField: textField)
        }
        let newLength = text.count + string.count - range.length
        
        if(textField == textFieldPassword) {
            
            return newLength <= 15
            
        }else {
            
            return true
            
        }
        
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if (textField == textFieldPassword){
            textFieldPassword.hideError()
        }else{
            textFieldConfirmPassword.hideError()
        }
    }
    
    func checkForError(string:String,textField:UITextField){
        
        var valid = true
        if (textField == textFieldPassword){
            validatePassword(string: string, &valid)
        }else if (textField == textFieldConfirmPassword){
            validateReenterPassword(string: string, &valid)
        }
        
    }
    
    func validatePassword(string:String,_ isValid:inout Bool){
        
        if (^string).isEmpty {
            isValid = false
            if isShowErrorOnTyping{
                textFieldPassword.showErrorWithText(errorText: "Please enter the password".localized)
            }else{
                textFieldPassword.showError()
                showError(message: "Please enter the password".localized)
            }

        }else{
            textFieldPassword.hideError()
        }
        
    }
    
    func validateReenterPassword(string:String,_ isValid:inout Bool){
        
        let password = ^textFieldPassword.text

        if(^string).isEmpty{
            if (isShowErrorOnTyping){
                textFieldConfirmPassword.showErrorWithText(errorText: "Please enter Re-Enter Password".localized)
            }else{
                textFieldConfirmPassword.showError()
                showError(message: "Please enter Re-Enter Password".localized)
            }
            isValid = false
            return
        }else{
            textFieldConfirmPassword.hideError()
        }
        
        if !(^password).isEmpty {
            
            switch Validation.sharedInstance.validateUpdatePassword(pswd: ^password, textFieldName : "Password".localized) {
                
            case .success:
                
                if (^string) != ^password {
                    isValid = false
                    if (isShowErrorOnTyping){
                        textFieldConfirmPassword.showErrorWithText(errorText: "Re-Enter password does not match with the password".localized)
                    }else{
                        textFieldConfirmPassword.showError()
                        showError(message: "Re-Enter password does not match with the password".localized)
                    }
                }else{
                    textFieldConfirmPassword.hideError()
                    
                }
                
            case .failure(let str):
                isValid = false
                if (isShowErrorOnTyping){
                    
                    textFieldPassword.showErrorWithText(errorText: str)
                }else{
                    textFieldPassword.showError()
                    showError(message: str)
                }
            }
            
        }
        
    }
    
    func validatePage(password : String?,reenterPassword:String?) -> Bool {
        
        var isValid = true
 
        validatePassword(string: ^password, &isValid)
        
        if (isValid == false){
            return isValid
        }
        
        validateReenterPassword(string: ^reenterPassword, &isValid)
        
        if (isValid == false){
            return isValid
        }
        
        return isValid
    }
}
