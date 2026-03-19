//
//  ChangePasswordViewController.swift
//  Grintafy
//
//  Created by OSX on 28/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class ChangePasswordViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var txtFieldOldPassword: UITextField!
    @IBOutlet weak var txtFieldNewPassword: UITextField!
    @IBOutlet weak var txtFieldConfirmPassword: UITextField!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnDone: UIButton!

    //MARK: - Properties
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        initialSetup()
        self.addBottomView()
    }
    
    let disposeBag = DisposeBag()
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldOldPassword.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldNewPassword.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldConfirmPassword.rx.textColor))
            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnDone.rx.backgroundColor))
            .disposed(by: self.disposeBag)

    }


    func initialSetup() {
        
        txtFieldOldPassword.delegate = self
        txtFieldNewPassword.delegate = self
        txtFieldConfirmPassword.delegate = self
        
    }
    
    //MARK: - API Update Password
    func apiChangePassword() {
        
        APIManager.shared.request(with: LoginEndpoint.updatePassword(oldPassword: txtFieldOldPassword.text?.trim() , newPassword: txtFieldNewPassword.text?.trim()), completion: { (response) in
            
            switch response {
                
            case .success(_):
                self.txtFieldOldPassword.text = ""
                self.txtFieldNewPassword.text = ""
                self.txtFieldConfirmPassword.text = ""
                
                
                Alerts.shared.show(alert: Alert.success.getLocalised(), message: "alert.passwordUpdated".localized, type: .info)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        }, loader: true)
        
    }
    
    
    //MARK: - Functions
    func Validate() -> Valid {
        
        let value : Valid = Validation.sharedInstance.validate(changePassword: txtFieldOldPassword.text?.trim(), newPasswrd: txtFieldNewPassword.text?.trim(), confirmPasswrd: txtFieldConfirmPassword.text?.trim())
        
        return value
    }
    
    //MARK: - UItextField Delegate
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        let newLength = text.count + string.count - range.length
        return newLength <= 15
    }

    
    //MARK: - Action Done Button
    @IBAction func actionbtnDone(_ sender: UIButton) {
        
        let value = Validate()
        switch value {
            
        case .success:
            
            txtFieldNewPassword.text?.trim() == txtFieldConfirmPassword.text?.trim() ?  apiChangePassword() : Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "alert.newAndConfirmedPasswordDonotMatch".localized , type: .info)
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
            
        }
        
    }
    
}
