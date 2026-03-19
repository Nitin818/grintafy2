//
//  FacebookManager.swift
//  ProSwingsUser
//
//  Created by cblmacmini on 4/27/16.
//  Copyright © 2016 Gagan. All rights reserved.
//

import UIKit
import FBSDKLoginKit

typealias FacebookCallback = (_ facebook: Facebook) -> ()
typealias FacebookCallbackError = (_ error: String) -> ()

enum ParamKeys: String {
    case fbFirstName = "first_name"
    case fbLastName = "last_name"
    case emailId = "email"
    case phone = "phone"
    
    case deviceType = "IOS"
}

class FacebookManager: NSObject {
    
    var viewController: UIViewController?
    let permissions = ["public_profile","email"]
    
    var facebookCallback: FacebookCallback?
    var facebookCallbackError: FacebookCallbackError?
    
    static let shared = FacebookManager()
    
    override init() {
        super.init()
    }
    
    
    func configureLoginManager(sender: UIViewController, success: @escaping FacebookCallback , failure: @escaping FacebookCallbackError ){
        
        facebookCallbackError = failure
        facebookCallback = success
        self.viewController = sender
        let loginManager = LoginManager()
        loginManager.logOut()
        
        loginManager.authType = .reauthorize
        loginManager.logIn(permissions: permissions, from: viewController) { [weak self] (result, error) in
            //debugPrint(result)
            if let err = error {
                failure(err.localizedDescription)
                debugPrint(err.localizedDescription)
            }else if (result?.isCancelled)! {
                failure("Cancelled")
                debugPrint("Cancelled")
            }else{
                self?.sendGraphRequest()
            }
        }
    }
    
    
    func sendGraphRequest(){
        
        GraphRequest(graphPath: "me", parameters: ["fields":"first_name,last_name,picture.type(large),email"]).start { (connection, result, error) in
            
            if let err = error {
                if let errorBlock = self.facebookCallbackError{
                    errorBlock(err.localizedDescription)
                }
                debugPrint(err.localizedDescription)
            }else if let block = self.facebookCallback {
                let fbProfile = Facebook(result: result as AnyObject?)
                block(fbProfile)
            }
        }
    }
}



class Facebook: NSObject {
    
    var fbId: String?
    var firstName: String?
    var lastName: String?
    var imageUrl: String?
    var email: String?
    var phone:String?
    var fullName:String?{
        return [^firstName,^lastName].joined(separator: " ")
    }
    
    
    init(result: AnyObject?) {
        super.init()
      
        guard let result = result as? [String: AnyObject] else { return }
        debugPrint(result)
        fbId = AccessToken.current?.userID
        firstName = ^(result[ParamKeys.fbFirstName.rawValue] as? String)
        lastName =  ^(result[ParamKeys.fbLastName.rawValue] as? String)
        phone = (result[ParamKeys.phone.rawValue] as? String)
        let width = Int(UIScreen.main.bounds.size.width)
        imageUrl = "https://graph.facebook.com/".appending(^AccessToken.current?.userID).appending("/picture??width=" + "\(width)" + "&height=362")
        email = (result[ParamKeys.emailId.rawValue] as? String)
        
    }
    
    override init() {
        super.init()
    }
}



