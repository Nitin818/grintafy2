
//
//  SettingsViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 12/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable

enum ENUM_SETTINGS_TYP:String{
    case edit_profile = "edit_profile"
    case change_password = "change_password"
    case manage_payment = "manage_payment"
    case manage_Subscription = "Manage Subscription"
    case change_language = "change_language"
    case blocked_Users = "blocked_Users"
    case change_nearby_game_notifications = "change_nearby_game_notifications"
    case delete_account = "Delete Account"
    case report_a_problem = "report_a_problem"
    case privacy_policy = "privacy_policy"
    case terms_of_service = "terms_of_service"
    case restore_purchases = "Restore Purchases"
    case enable_biometrics = "Enable Biometrics"
    case Contact_Us = "Contact us"
    case Logout = "Logout"
}

class SettingsViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var tableViewSettings: UITableView!
    @IBOutlet weak var imageViewProfilePic: GrintafyPlayerCardImageView!
    @IBOutlet var btnSwitchDarkMode: UISwitch!
    @IBOutlet weak var vwHeader: AnimatableView!
    @IBOutlet weak var lblTitle: UILabel!
    
    
    //MARK: - Properties
    var arrSettings:[Any] = []
    var arrSettingsImages:[Any] = []
    var settingsDataSource : SettingsTableViewDataSource?
    var noNearByPushValue:Bool?
    var firstTime = true

    //MARK: - Life Cycle Functions
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()
        
        arrSettings = getArray()
        arrSettingsImages = getArrayImage()

        configureCommentsTable()
      //  self.tableViewSettings.tableFooterView = UIView(frame: .zero)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
       // if firstTime == true{
           // firstTime = false
           // getNoNearByPush()
       // }
//        imageViewProfilePic.image = #imageLiteral(resourceName: "ic_place_holder")
//        imageViewProfilePic.data = UserSingleton.shared.loggedInUser?.data
//        if let model = UserSingleton.shared.loggedInUser?.data, let imageURL = model.profilePicURL?.thumbnail {
//            imageViewProfilePic.updateProfileImage(imageURL)
//            imageViewProfilePic?.shield = model.shield
//            imageViewProfilePic?.isFemale = model.isFemale
//        }

        tableDatasource?.items = getArray()
        tableViewSettings.reloadData()

    }
    
    func getArray()-> [Any]{
        
        var arrayGrintafyPlus:[[String]] = []
        var arrayNormalUser:[[String]] = []
        
//        let guestLogin = [["edit_profile","change_password","Contact us","manage_payment" , "change_language" , "blocked_Users" , "change_nearby_game_notifications","Logout"]]
        let guestLogin = [["Contact us","manage_payment" , "change_language" , "blocked_Users" , "change_nearby_game_notifications","Logout"]]
        
        if (BioMetricAuthenticator.shared.faceIDAvailable() || BioMetricAuthenticator.shared.touchIDAvailable()){
            
            arrayGrintafyPlus = [["Contact us","manage_payment","Manage Subscription", "change_language" , "blocked_Users" , "change_nearby_game_notifications","Delete Account","Restore Purchases","Enable Biometrics"],["report_a_problem","privacy_policy","terms_of_service","Logout"]]
            
            arrayNormalUser = [["Contact us","manage_payment", "change_language" , "blocked_Users", "change_nearby_game_notifications","Delete Account","Restore Purchases","Enable Biometrics"],["report_a_problem","privacy_policy","terms_of_service","Logout"]]
        }else{
            
//            arrayGrintafyPlus = [["edit_profile","change_password","manage_payment","Manage Subscription", "change_language" , "blocked_Users" , "change_nearby_game_notifications","Delete Account","Restore Purchases"],["report_a_problem","privacy_policy","terms_of_service"]]
//            arrayNormalUser = [["edit_profile","change_password","manage_payment", "change_language" , "blocked_Users", "change_nearby_game_notifications","Delete Account","Restore Purchases"],["report_a_problem","privacy_policy","terms_of_service"]]
            
            
            arrayGrintafyPlus = [["Contact us","manage_payment","Manage Subscription", "change_language" , "blocked_Users" , "change_nearby_game_notifications","Delete Account","Restore Purchases"],["report_a_problem","privacy_policy","terms_of_service","Logout"]]
            arrayNormalUser = [["Contact us","manage_payment", "change_language" , "blocked_Users", "change_nearby_game_notifications","Delete Account","Restore Purchases"],["report_a_problem","privacy_policy","terms_of_service","Logout"]]
            
            
        }
        
        
        return Utility.shared.guestLogin() ? guestLogin : (UserSingleton.shared.isGrintafyPlus && ^UserSingleton.shared.menuModal?.gplus?.freePackage == false) ? arrayGrintafyPlus : arrayNormalUser
    }
    
    func getArrayImage()-> [Any]{
        
        var arrayGrintafyPlus:[[String]] = []
        var arrayNormalUser:[[String]] = []
       
        
        let arrGuestImagess = ["messageSettingnew","paymentSettingManagenew","LanguageNew","blockSettNew","notnewSetting",""]

        
        if (BioMetricAuthenticator.shared.faceIDAvailable() || BioMetricAuthenticator.shared.touchIDAvailable()){
            
            arrayGrintafyPlus = [["messageSettingnew","paymentSettingManagenew","paymentSettingManagenew", "LanguageNew" , "blockSettNew" , "notnewSetting","DeleteSettingNewIcon","RestoreNewIconss","BiometriNewImage"],["","","",""]]
            
//            let arrGuestImagess = ["messageSettingnew","ic_password","messageSettingnew","paymentSettingManagenew","LanguageNew","blockSettNew","notnewSetting","notnewSetting"]
            
            arrayNormalUser = [["messageSettingnew","paymentSettingManagenew", "LanguageNew" , "blockSettNew", "notnewSetting","DeleteSettingNewIcon","RestoreNewIconss","BiometriNewImage"],["","","",""]]
        }else{
            
//            arrayGrintafyPlus = [["edit_profile","change_password","manage_payment","Manage Subscription", "change_language" , "blocked_Users" , "change_nearby_game_notifications","Delete Account","Restore Purchases"],["report_a_problem","privacy_policy","terms_of_service"]]
//            arrayNormalUser = [["edit_profile","change_password","manage_payment", "change_language" , "blocked_Users", "change_nearby_game_notifications","Delete Account","Restore Purchases"],["report_a_problem","privacy_policy","terms_of_service"]]
            
            arrayGrintafyPlus = [["messageSettingnew","paymentSettingManagenew","paymentSettingManagenew", "LanguageNew" , "blockSettNew" , "notnewSetting","DeleteSettingNewIcon","RestoreNewIconss"],["","","",""]]
            
            arrayNormalUser = [["messageSettingnew","paymentSettingManagenew", "LanguageNew" , "blockSettNew", "notnewSetting","DeleteSettingNewIcon","RestoreNewIconss"],["","","",""]]
        }
        
        return Utility.shared.guestLogin() ? arrGuestImagess : (UserSingleton.shared.isGrintafyPlus && ^UserSingleton.shared.menuModal?.gplus?.freePackage == false) ? arrayGrintafyPlus : arrayNormalUser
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
    
    @IBAction func backClick(_ sender: UIButton) {
        self.popVC()
    }
    
    
    //MARK:- Configure Table View
    func configureCommentsTable() {
        
        settingsDataSource = SettingsTableViewDataSource.init(items: arrSettings , tableView: tableViewSettings, cellIdentifier: CellIdentifiers.SettingsTableViewCell.rawValue, configureCellBlock: { [self] (cell, item, indexpath) in
            
            let cell = cell as? SettingsTableViewCell
            
            cell?.lblSettings.text = (item as? String)?.localized
            
            let imagesss = arrSettingsImages[indexpath!.section] as? [AnyObject]
            
            let imhh = imagesss?[indexpath!.item]
            
            cell?.imgSetting.image = UIImage(named: imhh as? String ?? "")
            
            if (item as? String)?.localized == "report_a_problem".localized || (item as? String)?.localized == "privacy_policy".localized || (item as? String)?.localized == "terms_of_service".localized || (item as? String)?.localized == "Logout".localized{
                cell?.imgSettingWidthConstraints.constant = 0
                cell?.lblSettingLeadingConstraint.constant = 0
            }else{
                cell?.imgSettingWidthConstraints.constant = 24
                cell?.lblSettingLeadingConstraint.constant = 10
            }
            
           // cell?.btnMore.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_sl_small") , for: .normal)
            
          //  cell?.btnSwitch.isHidden = (item as? String)?.localized != "Enable Biometrics".localized
//            cell?.btnSwitch.isOn = (cell?.btnSwitch.isHidden == false) && (UserSingleton.shared.isMyBiometricEnabled())
//            cell?.btnSwitch.addTarget(self, action: #selector(self.biometricSwitchValueChanged(_:)), for: .valueChanged)
            
//            themeService.rx
//                .bind({ $0.cellBackgroundColor }, to: (cell?.rx.backgroundColor)!)
//                .bind({ $0.cellLabelBackgroundColor }, to: (cell?.lblSettings.rx.backgroundColor)!)
//                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblSettings.rx.textColor)!)
//                .disposed(by: self.disposeBag)

            
            if L102Language.isRTL {
                cell?.btnMore.transform = CGAffineTransform(rotationAngle: -CGFloat.pi)
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            let isGuestLogin =  Utility.shared.guestLogin()
            
            if (indexPath.section == 0) {
                
                let type = ^(self?.arrSettings[indexPath.section] as? [String])?[indexPath.row]
                
                let switchType = ENUM_SETTINGS_TYP(rawValue: type) ?? .delete_account
                
                if isGuestLogin && (switchType == .edit_profile || switchType == .change_password || switchType == .manage_payment || switchType == .blocked_Users) {
                    
                    Utility.shared.showGuestLoginPopUp()
                    
                    return
                }
                
                switch (switchType){
                    
                case .manage_Subscription:
                    
                    let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubsibedViewController.instantiate()
                    vc.modalPresentationStyle = .overFullScreen
                    self?.pushVC(vc)
                    
                case .edit_profile:
                    let vc = StoryboardScene.SideMenu.editProfileViewController.instantiate()
                    self?.pushVC(vc)
                case .change_password:
                    let vc = StoryboardScene.SideMenu.changePasswordViewController.instantiate()
                    self?.pushVC(vc)
                case .manage_payment:
                    let vc = StoryboardScene.SideMenu.managePaymentViewController.instantiate()
                    self?.pushVC(vc)
                    
                case .change_language:
                    let vc = StoryboardScene.SideMenu.changeLanguageViewController.instantiate()
                    vc.isComingFromVC = IsComingFrom.changeLanguageVC
                    self?.pushVC(vc)
                    
                case .blocked_Users:
                    let vc = StoryboardScene.OtherVC.blockedUserListViewController.instantiate()
                    self?.pushVC(vc)
                    
                case .change_nearby_game_notifications:
                    if Utility.shared.guestLogin() {
                        Utility.shared.showGuestLoginPopUp()
                        return
                    }
                    
                    let vc = StoryboardScene.SideMenu.changeLanguageViewController.instantiate()
                    vc.isComingFromVC = IsComingFrom.nearByGameNotificationVC
                //    vc.nearbyGameValue = ^self?.noNearByPushValue
                    self?.pushVC(vc)
                    
                case .delete_account:
                    let vc = StoryboardScene.New.deactivateAccountViewController.instantiate()
                    self?.pushVC(vc)
                  
                case .restore_purchases:
                    
                    IAPManager.shared.restorePurchases()
                    
                    break
                    
                case .enable_biometrics:
                    
                    if Utility.shared.guestLogin() {
                        Utility.shared.showGuestLoginPopUp()
                        return
                    }
                    
                    let vc = StoryboardScene.SideMenu.biometricsNewVC.instantiate()
                  //  vc.isComingFromVC = IsComingFrom.BiometricNotificationVC
                   // vc.nearbyGameValue = ^self?.noNearByPushValue
                    self?.pushVC(vc)
                    
                case .Contact_Us:
                    if let vc = R.storyboard.sideMenu.contactUsViewController() {
                        self?.pushVC(vc)
                    }
                case .Logout:
                    
                    Alerts.shared.showAlertWithActionBlock(title: "alertTitle.sureToLogout".localized , message: "", actionTitle: "alertTitle.logout".localized, viewController: self!) { [weak self] in
                        
                        UserSingleton.shared.isShowGrintafyPlusActiveLabel = false
                        if !Utility.shared.guestLogin(){
                            self?.apiLogout()
                        }else{
                            self?.onLogout()
                        }
                        
                    }
                    
                default:
                    break
                }
                
                /*
                switch indexPath.row {
                    
                case 0:
                    let vc = StoryboardScene.SideMenu.editProfileViewController.instantiate()
                    self?.pushVC(vc)
                    
                case 1: 
                    let vc = StoryboardScene.SideMenu.changePasswordViewController.instantiate()
                    self?.pushVC(vc)
                    
                case 2:
                    let vc = StoryboardScene.SideMenu.managePaymentViewController.instantiate()
                    self?.pushVC(vc)
                    
                case 3:
                    let vc = StoryboardScene.SideMenu.changeLanguageViewController.instantiate()
                    vc.isComingFromVC = IsComingFrom.changeLanguageVC
                    self?.pushVC(vc)
                    
                case 4:
                    let vc = StoryboardScene.OtherVC.blockedUserListViewController.instantiate()
                    self?.pushVC(vc)
                    
                case 5:
                    
                    if Utility.shared.guestLogin() {
                        Utility.shared.showGuestLoginPopUp()
                        return
                    }
                    
                    let vc = StoryboardScene.SideMenu.changeLanguageViewController.instantiate()
                    vc.isComingFromVC = IsComingFrom.nearByGameNotificationVC
                    vc.nearbyGameValue = ^self?.noNearByPushValue
                    self?.pushVC(vc)
                
                case 6:
//                    let vc = StoryboardScene.SideMenu.changeLanguageViewController.instantiate()
//                    vc.isComingFromVC = IsComingFrom.changeAppMode
//                    self?.pushVC(vc)
                    
                    let vc = StoryboardScene.New.deactivateAccountViewController.instantiate()
                    self?.pushVC(vc)
                    
                case 7:
                    
//                    let vc = StoryboardScene.New.deactivateAccountViewController.instantiate()
//                    self?.pushVC(vc)
                    break
                    
//                    UtilityFunctions.showWithCancelAction(alert: Alert.confirm.getLocalised(), message: "Are you sure you want to deactivate your account?" , buttonText: "Deactivate".localized) { [weak self] (value) in
//
//                        if value {
//
//                            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
//                            vc.popUpType = PopType.selectReason
//                            vc.cancelReasonType = .players
//                            vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
//
//                                let reason = selectedReason?._id != nil ? /selectedReason?._id : text
//
////                                self?.adminDeletePost(reasonEn: /selectedReason?.en, reasonAr:/selectedReason?.ar)
//                                self?.apiDeactivateAccount(reasonId: selectedReason?._id, reason: text)
//                            }
//
//                            self?.presentVC(vc)
//
//
//                        }
//                    }

                default : break
                }
                */
            } else {
                
                let type = ^(self?.arrSettings[indexPath.section] as? [String])?[indexPath.row]
                
                let switchType = ENUM_SETTINGS_TYP(rawValue: type) ?? .delete_account
                
                if isGuestLogin && (switchType == .report_a_problem) {
                    Utility.shared.showGuestLoginPopUp()
                    return
                }
                
                switch switchType {
                    
                case .report_a_problem:
                    let vc = StoryboardScene.OtherVC.reportAProblemViewController.instantiate()
                    self?.pushVC(vc)
                    
                case .privacy_policy:
                    let vc = StoryboardScene.SideMenu.privacyPolicyViewController.instantiate()
                    self?.pushVC(vc)
                    
                case .terms_of_service:
                    let vc = StoryboardScene.SideMenu.termsOfServiceViewController.instantiate()
                    self?.pushVC(vc)
                    
                case .Logout:
                    
                    Alerts.shared.showAlertWithActionBlock(title: "alertTitle.sureToLogout".localized , message: "", actionTitle: "alertTitle.logout".localized, viewController: self!) { [weak self] in
                        
                        UserSingleton.shared.isShowGrintafyPlusActiveLabel = false
                        if !Utility.shared.guestLogin(){
                            self?.apiLogout()
                        }else{
                            self?.onLogout()
                        }
                        
                    }
                    
                default : break
                }
            }
            }, willDisplayCell: { (indexPath,cell,item) in
                
        }, viewforHeaderInSection: { (section) -> UIView? in
            
            if section == 0 {
                return nil
            }
            
            let headerView = UIView()
            let headerChildView = UIView(frame: CGRect(x: 0, y: 0, width: self.tableViewSettings.frame.width, height: self.tableViewSettings.frame.height))
            let topView = UILabel(frame : CGRect(x: 0, y: 0, w: self.tableViewSettings.frame.width, h: 1))
            let bottomView = UILabel(frame : CGRect(x: 0, y: 59, w: self.tableViewSettings.frame.width, h: 1))

//            topView.theme.backgroundColor = themed { $0.tableHeaderTopAndBottomColor }
//            bottomView.theme.backgroundColor = themed { $0.tableHeaderTopAndBottomColor }

            
            let label = UILabel(frame : CGRect(x: 16, y: 24, w: self.tableViewSettings.frame.width - 32, h: 24))
            label.font = UIFont(name: HelperNames.fontMediumName.get() , size: 12)
            label.textColor = UIColor(hexString: "D9F3DE")
            label.textAlignment = L102Language.isRTL ? .right : .left
            
            headerChildView.addSubview(label)
           // headerChildView.addSubview(topView)
          //  headerChildView.addSubview(bottomView)
            
//            label.text = section == 0 ?  SectionHeaderText.account.get().localized : SectionHeaderText.other.get().localized
            label.text = SectionHeaderText.other.get().localized

          //  headerView.theme.backgroundColor = themed { $0.tableHeaderBackgroundColor }

            headerView.addSubview(headerChildView)
            
            return headerView
        })
        tableViewSettings.delegate = settingsDataSource
        tableViewSettings.dataSource = settingsDataSource
        tableViewSettings.reloadData()
    }
    
    func apiLogout() {
        
        APIManager.shared.request(with: LoginEndpoint.playerLogOut , completion: { [weak self] (response) in
            
            switch response {
            case .success(_):

                self?.onLogout()
                
                break
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    func onLogout(){
        
        for item in positionsArr ?? [] {
            item.isSelected1 = false
        }
        for item in countriesArr ?? [] {
            item.isSelected1 = false
        }
        for item in citiesArr ?? [] {
            item.isSelected1 = false
        }
        for item in categoriesArr ?? [] {
            item.isSelected1 = false
        }
        selectedCategoryIds.removeAll()
        selectedAgeGroups.removeAll()
        selectedFeedGender = nil
        selectedFeedFoot = nil
        selectNationalityText = nil
        selectedGenderTag = nil
        selectedFootTag = nil
        applyFeedFilter = nil
        
        UserSingleton.shared.unreadChatCount = 0
        UserDefaults.standard.set(false, forKey: Keys.isGuestLogin.rawValue)
        UserDefaults.standard.set(false, forKey: "profileUpdatePopUp")
        UserDefaults.standard.set(true, forKey: "checkMiddleTab")
        UserDefaults.standard.removeObject(forKey: "GrintafyUser")
        UserDefaults.standard.removeObject(forKey: "Contacts")
        UserDefaults.standard.removeObject(forKey: "setCenterTabButton")
        UserDefaults.standard.removeObject(forKey: "checkChildTab")
     //   UserDefaults.standard.removeObject(forKey: "TutorialMenu")
        UserDefaults.standard.removeObject(forKey: "MenuButtonSelected")
        UserDefaults.standard.removeObject(forKey: "MenuButtonFirstSelected")
        UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
        UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
        UserDefaults.standard.removeObject(forKey: "showAnimationOneTime")
        UserDefaults.standard.removeObject(forKey: "PurchaseDataGrintafyy")
        UserDefaults.standard.removeObject(forKey: "ChangeCardDataGrintafyy")
        UserDefaults.standard.removeObject(forKey: "pushtotryout")
        UserDefaults.standard.removeObject(forKey: "pushtoChallenge")
        UserDefaults.standard.removeObject(forKey: "battleDeepLinkSwitch")
        UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
        UserDefaults.standard.removeObject(forKey:  "checkIndexx")
        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
        UserDefaults.standard.removeObject(forKey: "SelectedForYouAll")
        UserDefaults.standard.removeObject(forKey: "selectedUpcoming")
        UserDefaults.standard.removeObject(forKey: "selectedChallengeUpcoming")
        UserDefaults.standard.removeObject(forKey: "SaveotherUserId")
        UserDefaults.standard.removeObject(forKey: "adscreen")
        UserDefaults.standard.synchronize()
        
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
        if tutorialMenu == false{
             UserDefaults.standard.set(true, forKey: "checkChildTab")
        }
        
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
                
                vc.leftVc?.homeTabVC?.selectedIndex = 3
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
                redDotFeeds = nil
                redDotNotif = nil
            }

        }
        
    }
    
    func getNoNearByPush() {
        
        APIManager.shared.request(with: GameEndPoint.getNoNearbyPush, completion: { [weak self](response) in
            switch response{
                
            case .success(let responseValue):
                self?.noNearByPushValue = (responseValue as? NoNearByPush)?.noNearByPush
                
            case .failure(let err):
                 Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^err.0 , type: .info)
            }
            }, loader: false)
    }

    
    @IBAction func stateChanged(_ sender: UISwitch) {
        if btnSwitchDarkMode.isOn {
            themeService.switch(.dark)
        } else {
            themeService.switch(.light)
        }

       // imageViewProfilePic.borderColor = btnSwitchDarkMode.isOn ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        imageViewProfilePic.border
//        imageViewProfilePic.border
//        imageViewProfilePic.layer
        
//        let border = CAShapeLayer()
//        border.path          = path.cgPath
//        border.lineWidth     = 3.0
//        border.strokeColor   = borderLayerColor.cgColor
//        border.fillColor     = UIColor.clear.cgColor
//        layer.addSublayer(border)

        tableViewSettings.reloadData()
    }
    
    let disposeBag = DisposeBag()

    func setUpTheme() {

//        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
//         
//        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        
//        themeService.rx
//            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
//            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
//            .bind({ $0.headerProfilePicBorderColor }, to: (imageViewProfilePic.rx.borderColor))
//            .disposed(by: self.disposeBag)

    }
}
