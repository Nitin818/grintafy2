//
//  Alerts.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
//import ISMessages

typealias AlertBlock = (_ success: AlertTag) -> ()

enum Alert : String {
    
    case success = "Success"
    case oops = "Oops"
    case login = "Login Successfull"
    case alert = "Alert"
    case ok = "Ok"
    case cancel = "Cancel"
    case error = "Error"
    case logout = "Are you sure you want to Logout?"
    case confirm = "Confirm"
    
    func getLocalised() -> String {

        switch self {
        case .success:  return "alertTitle.success".localized
            
        case .oops: return "alertTitle.oops".localized
        
        case .login: return "alertTitle.login".localized
            
        case .alert: return "alertTitle.alert".localized
            
        case .ok: return "buttonTitle.ok".localized
            
        case .cancel: return "alertTitle.cancel".localized
            
        case .error: return "alertTitle.error".localized
            
        case .logout: return "alertTitle.logout".localized
            
        case .confirm: return "Confirm".localized
            
        }
    
    }
}

enum AlertTag {
    
    case done
    case yes
    case no
}

class Alerts: NSObject {
    
    static let shared = Alerts()
    
    //MARK: - Show ISMessages Alert
//    func show(alert title : Alert , message : String , type : ISAlertType){
//        
//        ISMessages.showCardAlert(withTitle: title.rawValue, message: message, duration: 3.0, hideOnSwipe: true, hideOnTap: true, alertType: type, alertPosition: .bottom, didHide: nil)
//    }
    
    func show(alert title : String , message : String , type : ISAlertType){
        if message == "connectionFailed" || message == "cancelled" {
            return
        }
        ISMessages.showCardAlert(withTitle: title , message: message, duration: 3.0, hideOnSwipe: true, hideOnTap: true, alertType: type, alertPosition: .bottom, didHide: nil)
    }
    
    func showOnTop(alert title : String , message : String , type : ISAlertType){
        
        ISMessages.showCardAlert(withTitle: title , message: message, duration: 3.0, hideOnSwipe: true, hideOnTap: true, alertType: type, alertPosition: .top, didHide: nil)
    }
    
    func showAlert(alert Title: String , message: String , buttonTitles : [String] , viewController : UIViewController){
    
        let alert = UIAlertController(title: Title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alert.addAction(UIAlertAction(title: buttonTitles[0]  , style: UIAlertAction.Style.default , handler: { action in
        }))
        
        
         viewController.present(alert, animated: true, completion: nil)
        
    }
    
    
    func showAlertView(alert Title: String , message: String , buttonTitles : [String] , viewController : UIViewController){
    
        let alert = UIAlertController(title: Title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alert.addAction(UIAlertAction(title: buttonTitles[0]  , style: UIAlertAction.Style.default , handler: { action in
            
            switch action.style{
            
            case .default:
                guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
                    return
                }
                
                if UIApplication.shared.canOpenURL(settingsUrl) {
                    
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(settingsUrl, options: [:], completionHandler: { (success) in
                            print("Settings opened: \(success)")
                        })
                    } else {
                        // Fallback on earlier versions
                    }
                }            
            
            case .cancel:
            print("cancel")
            
            case .destructive:
            print("destructive")
                
            }}))
        
        if buttonTitles.count != 1 {
        
            alert.addAction(UIAlertAction(title: buttonTitles[1]  , style: UIAlertAction.Style.cancel , handler: nil))
        }
        
         viewController.present(alert, animated: true, completion: nil)
        
    }
    
    
    func showAlertWithActionBlock (title : String , message : String , actionTitle : String , viewController : UIViewController , action1: @escaping () -> ()) {
    
        
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alert.addAction(UIAlertAction(title:actionTitle  , style: UIAlertAction.Style.default , handler: { action in

            action1()
        }))
        
        alert.addAction(UIAlertAction(title: Alert.cancel.getLocalised()  , style: UIAlertAction.Style.cancel , handler: nil))
        
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func showConfirmationAlertWithActionBlock (title : String , message : String , actionTitleYes : String, actionTitleNo : String , viewController : UIViewController , actionYes: @escaping () -> (), actionNo: @escaping () -> ()) {
        
        
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alert.addAction(UIAlertAction(title:actionTitleYes  , style: UIAlertAction.Style.default , handler: { action in
            
            actionYes()
        }))
        alert.addAction(UIAlertAction(title:actionTitleNo  , style: UIAlertAction.Style.cancel , handler: { action in
            
            actionNo()
        }))
        
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func popUp(with title: String?, message desc: String?, btnTitle: String?,isFromSTCPay:Bool = false,isPopOnClick:Bool = true) {
        guard let vc = R.storyboard.loginAndSignup.successConfirmationPopUpVC() else { return }
        vc.strTitle = title
        vc.strDesc = desc
        vc.btnTitle = btnTitle
        vc.isFromStcPay = isFromSTCPay
        vc.isPopOnClick = isPopOnClick
        vc.modalPresentationStyle = .overCurrentContext
        ez.topMostVC?.present(vc, animated: false, completion: nil)
        
        if isPopOnClick{
            
            vc.popTheView = {
                
                ez.topMostVC?.popVC()
                
            }
        }
    }
}
