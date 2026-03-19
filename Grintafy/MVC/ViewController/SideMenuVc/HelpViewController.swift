//
//  HelpViewController.swift
//  Grintafy
//
//  Created by OSX on 28/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class HelpViewController: BaseViewController {

    //MARK: - Outlets
    @IBOutlet weak var txtFieldTitle: UITextField!
    @IBOutlet weak var txtViewDescription: GrowingTextView!
    @IBOutlet var txtEmail: UITextField!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnHelp: UIButton!
    @IBOutlet weak var lblHowCan: UILabel!
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        btnHelp.setBackgroundColor( AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (txtFieldTitle.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (txtViewDescription.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (txtEmail.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblHowCan.rx.textColor))

            .disposed(by: self.disposeBag)


    }


    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        txtFieldTitle.text = ""
        txtViewDescription.text = ""
        automaticallyAdjustsScrollViewInsets = false
        
        if L102Language.isRTL {
        
            txtFieldTitle.textAlignment = .right
            txtEmail.textAlignment = .right
            txtViewDescription.textAlignment = .right

        } else {
            txtFieldTitle.textAlignment = .left
            txtEmail.textAlignment = .left
            txtViewDescription.textAlignment = .left
        }
        
        if let email = UserSingleton.shared.loggedInUser?.data?.email , !email.isEmpty {
            txtEmail.text = email
            txtEmail.isUserInteractionEnabled = false
        }
        self.addBottomView()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        setupGrowingTxtView()
    }
    
    func setupGrowingTxtView() {
        txtViewDescription?.placeholder = L102Language.isRTL == true ? "اكتب وصف للمشكلة" : "EnterDescription".localized
        txtViewDescription?.maxHeight = (Screen.HEIGHT / 3.5)
    }

    //MARK: - Functions
    func Validate() -> Valid {
        let value : Valid = Validation.sharedInstance.validate(help : txtFieldTitle.text?.trim() , description: txtViewDescription.text.trim(), email: txtEmail.text?.trim())
        return value
    }

    //MARK: - Api Function - help
    func apiReportOrHelp() {
        APIManager.shared.request(with:HomeEndPoint.reportOrHelp(title: txtFieldTitle.text?.trim(), description: txtViewDescription.text.trim(), attachment: nil, email: txtEmail.text?.trim()) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(_):
                
              self?.txtFieldTitle.text = ""
              self?.txtViewDescription.text = ""
              //Alerts.shared.show(alert: Alert.success.getLocalised() , message: "alertHelpSuceess".localized, type: .info)
              let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
              vc.popUpType = .HelpPopup
              self?.presentVC(vc)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    //MARK: - Button submit action
    @IBAction func actionBtnSubmit(_ sender: Any) {
        let value = Validate()
        switch value {
            
        case .success:
            
            apiReportOrHelp()
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
            
        }
    }
 }
