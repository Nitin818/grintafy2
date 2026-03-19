//
//  DeactivateAccountViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 21/06/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions

class DeactivateAccountViewController: BaseViewController {

    @IBOutlet weak var textViewReason: GrowingTextView!
    @IBOutlet var viewWriteReason: UIView!
    @IBOutlet weak var tableViewReasons: UITableView!
    var dataSource:TableViewDataSource?
    var resendOTP = false
    var arrayReasons:[LanguageHandlerString] = []{
        didSet{
            
            arrayReasons.append(LanguageHandlerString.init(ar: "اخرى", en: "Other"))

            dataSource?.items = arrayReasons
            tableViewReasons.reloadData()
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        configureDataSource()
        apiGetReasons()
        setUpUI()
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
    
    func setUpUI(){
        
        textViewReason.placeholder = "Write the reason".localized
        textViewReason.textColor = AppMode.isDarkMode ? .white : .black
        textViewReason.textAlignment = L102Language.isRTL ? .right : .left
        
        textViewReason.placeholderColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor.colorPlaceholderLightGray
        textViewReason.tintColor = AppMode.isDarkMode ? .white : .black
    }
    

    //MARK: - Configure MyGamesCreated TableView
    func configureDataSource() {
        
        tableViewReasons.registerCell(ReasonsTableViewCell.className)
        
        dataSource = TableViewDataSource.init(items: [], tableView: tableViewReasons, cellIdentifier: ReasonsTableViewCell.className, configureCellBlock: { [weak self] (cell, item, indexpath) in
          
            guard let self = self else{ return }
            
            if let cell = (cell as? ReasonsTableViewCell){
                
                cell.btnRadio.tag = ^indexpath?.row
                cell.btnRadio.addTarget(self, action: #selector(self.didTapRadioButton(sender:)), for: .touchUpInside)
                cell.data = self.arrayReasons[^indexpath?.row]
                cell.btnRadio.isUserInteractionEnabled = false
            }
          
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            guard let self = self else{ return }
            
            self.arrayReasons.forEach({$0.isSelected = false})
            
            self.arrayReasons[indexPath.row].isSelected = true
            
            self.tableDatasource?.items = self.arrayReasons
            
            self.tableViewReasons.reloadData()
            
            if (indexPath.row == self.arrayReasons.count - 1){
                
                self.tableViewReasons.tableFooterView = self.viewWriteReason
                
            }else{
                
                self.tableViewReasons.tableFooterView = nil
                
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        
        tableViewReasons.delegate   = dataSource
        tableViewReasons.dataSource = dataSource
        
    }
    
    //MARK: - Api Ads CLick
    func apiGetReasons() {
        
        APIManager.shared.request(with:  GameEndPoint.getCancelReasons(type: ENUM_CANCEL_REASONS.players.rawValue) , completion: {
            (response) in
            
            switch response {
                
            case .success(let data):
                
                self.arrayReasons = (data as? [LanguageHandlerString]) ?? []
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    
    @objc func didTapRadioButton(sender:UIButton){
        
//        self.arrayReasons.forEach({$0.isSelected = false})
//
//        self.arrayReasons[sender.tag].isSelected = true
//
//        self.tableDatasource?.items = self.arrayReasons
//
//        self.tableViewReasons.reloadData()
//
//        if (sender.tag == arrayReasons.count - 1){
//
//            tableViewReasons.tableFooterView = viewWriteReason
//
//        }else{
//
//            tableViewReasons.tableFooterView = nil
//
//        }
        
    }
    
    @IBAction func didTapSubmit(_ sender: UIButton) {
        
        if (arrayReasons.filter({$0.isSelected == true}).count == 0){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Select reason for deleting account".localized, type: .info)
            return
        }
        
        if ^arrayReasons.last?.isSelected == true && ^textViewReason.text.trimmed().isEmpty{
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please write your reason for deleting account".localized, type: .info)
            return
        }
        
        if (UserSingleton.shared.menuModal?.socialLink != nil){
            
            Alerts.shared.showAlertWithActionBlock(title: "Are you sure you want to delete your account?".localized , message: "When you delete your account, photos comment and likes and all other data will be removed permanently.".localized, actionTitle: "Yes".localized, viewController: self) { [weak self] in
                
                guard let self = self else {return}
                
                self.apiDeactivate(value: nil)
                
                
            }
            
            
        }else{
            
            apiOtpDelete()
            
          /*  let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .deleteAccount
            vc.popupData = (reasonId:arrayReasons.filter({/$0.isSelected}).first?._id,otherReason:textViewReason.text.trimmed())
            vc.blockDataUpdate = { [weak self] (_) in
                
                guard let self = self else {return}
                
                self.actionLogout()
                
            }
            
            ez.topMostVC?.present(vc, animated: false)*/
            
            
        }
    }
    
    
    func apiOtpDelete(){
        
     //  let reasonId = arrayReasons.filter({/$0.isSelected}).first?._id
       let router = DiscoverPlayerEndPoint.otpForDelete

        APIManager.shared.request(with: router , completion: { [weak self] (response) in

            switch response {
                
            case .success(let responseValue):
                
                guard let self = self else {return}
                
                let data = responseValue as? [String:Any]
                let otpData = data?["data"] as? [String:Any]
                let type = otpData?["type"] as? String
                let countryCode = otpData?["countryCode"] as? String
                let mobileNo = otpData?["mobileNo"] as? String
                
                let firebase = otpData?["firebase"] as? Bool
                // print(type)
                if resendOTP == false{
                    let vc = StoryboardScene.LoginAndSignup.deleteAccountVerificationPopup.instantiate()
                    vc.modalPresentationStyle = .overFullScreen
                    vc.type = type ?? ""
                    vc.countryCode = countryCode
                    vc.firebase = firebase ?? false
                    vc.phoneNumber = mobileNo
                    vc.confirmClouser = { value,value1 in
                        if value1 == "resend"{
                            self.resendOTP = true
                            self.apiOtpDelete()
                        }else{
                            self.resendOTP = false
                            self.apiDeactivate(value: value)
                        }
                    }
                
                self.present(vc, animated: false, completion: nil)
                
                }else{
                    Alerts.shared.showOnTop(alert:  Alert.success.getLocalised(), message: "alert.newVerificationCodeSent".localized , type: .info)
                }
//                self.removeBiometricOfThisUser()
//                
//                self.actionLogout()

              break

            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)

                break
            }

        }, loader: true)
        
    }
    
    
    func apiDeactivate(value:String?){
        
       let reasonId = arrayReasons.filter({/$0.isSelected}).first?._id
       let router = DiscoverPlayerEndPoint.deleteAccount(reasonId: reasonId, reason: reasonId == nil ? textViewReason.text.trimmed() : nil, otp: value)

        APIManager.shared.request(with: router , completion: { [weak self] (response) in

            switch response {

            case .success(let responseValue):

                guard let self = self else {return}
                self.removeBiometricOfThisUser()
                self.actionLogout()
                
//                self.dismiss(animated: false)


              break

            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)

                break
            }

        }, loader: true)
        
    }
    
    func removeBiometricOfThisUser(){
        
        if UserSingleton.shared.isMyBiometricEnabled(){
            
            UserSingleton.shared.biometricData = nil
        }
        
    }
    
    func actionLogout() {
        
        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.popUpType = .alertBox
        vc.alertBoxTitle = "Account deleted successfully".localized
        vc.alertBoxMessage = "Your account will be logged out automatically.".localized
        vc.alertBoxOkButtonText = "Done".localized
        vc.blockDataUpdate = { [weak self] (_) in

            guard let self = self else {return}

            UserSingleton.shared.unreadChatCount = 0
            UserDefaults.standard.set(false, forKey: Keys.isGuestLogin.rawValue)
            UserDefaults.standard.set(false, forKey: "profileUpdatePopUp")

            UserDefaults.standard.removeObject(forKey: "GrintafyUser")
            UserDefaults.standard.removeObject(forKey: "Contacts")
            SocketIOManager.sharedInstance.disconnectSocketOnLogout()
            if let appdelegate =  UIApplication.shared.delegate as? AppDelegate {
                appdelegate.logout()
                //TO DO Phase 3
                if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
                    
                    NotificationCenter.default.removeObserver(vc)
                    NotificationCenter.default.removeObserver(vc.leftVc as Any)
                    NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC as Any)
                    
                    for index in  0...4 {
                        NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC?.viewControllers?[index] as Any)
                    }
                    
                    if  let bookVc = vc.leftVc?.homeTabVC?.viewControllers?[1] as? BookingViewController {
                        NotificationCenter.default.removeObserver(bookVc.segmentedViewController)
                    }
                    
                    if  let MyGameVc = vc.leftVc?.homeTabVC?.viewControllers?[3] as? BookingViewController {
                        NotificationCenter.default.removeObserver(MyGameVc.segmentedViewController)
                    }
                    
                    NotificationCenter.default.removeObserver(vc.leftVc?.settingVC as Any)
                    NotificationCenter.default.removeObserver(vc.leftVc?.profileVC as Any)
                    NotificationCenter.default.removeObserver(vc.leftVc?.promotionVC as Any)
                    NotificationCenter.default.removeObserver(vc.leftVc?.LikedFiledVC as Any)
                    NotificationCenter.default.removeObserver(vc.leftVc?.displayModeVC as Any)
                    
                    vc.leftVc?.homeTabVC?.setViewControllers([], animated:false)
                    
                    vc.leftVc = nil
                    vc.leftVc?.homeTabVC = nil
                    vc.leftVc?.settingVC = nil
                    vc.leftVc?.displayModeVC = nil
                    vc.leftVc?.profileVC = nil
                    vc.leftVc?.promotionVC = nil
                    vc.leftVc?.paymentHistory = nil
                    vc.leftVc?.LikedFiledVC = nil
                    vc.contentViewController = nil
                }

            }

        }
        
        ez.topMostVC?.present(vc, animated: false)

    }
}
