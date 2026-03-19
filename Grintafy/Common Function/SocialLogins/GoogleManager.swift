//
//  GoogleManager.swift
//  Referral Network
//
//  Created by Rebel Lab on 27/08/18.
//  Copyright © 2018 Rebel Labs. All rights reserved.
//

import Foundation
import GoogleSignIn
import Firebase
import FirebaseCore

/*class GoogleManager: NSObject {
    
    static let shared : GoogleManager = GoogleManager()

    var completionHandler: ((_ googleAuthentication: GIDAuthentication?,
        _ error: Error?)->())? = nil

    override init() {
        super.init()
        GIDSignIn.sharedInstance().delegate = self
    }
    
    static func initializeGoogleSignIn() {
        
        GIDSignIn.sharedInstance().clientID = FirebaseApp.app()?.options.clientID
    }
    
    static func signoutUser() {
        GIDSignIn.sharedInstance()?.signOut()
        GIDSignIn.sharedInstance().disconnect()
    }
    
    func getUserData() -> GIDGoogleUser? {
        if let _user = GIDSignIn.sharedInstance().currentUser {
            return _user
        }
        return nil
    }
    
    func getAccessToken() -> String? {
        if let _userToken = GIDSignIn.sharedInstance().currentUser.authentication.accessToken {
            return _userToken
        }
        return nil
    }

    func signIn(vc : UIViewController, completionHandler: @escaping (_ googleAuthentication: GIDAuthentication?,
        _ error: Error?)->()) {
        
        GoogleManager.signoutUser()
        
        self.completionHandler = completionHandler
        
        GIDSignIn.sharedInstance().presentingViewController = vc//todo firebase app check
        GIDSignIn.sharedInstance().delegate = self
        GIDSignIn.sharedInstance().signIn()
        //GIDSignIn.sharedInstance()?.scopes = [RNConstants.googleSignInScope]
    }
}

extension GoogleManager: GIDSignInDelegate {
    
    func sign(_ signIn: GIDSignIn!, didSignInFor user: GIDGoogleUser!, withError error: Error?) {
        guard let _user = user else {
            completionHandler?(nil, error)
            return
        }
        guard let authentication = _user.authentication else {
            completionHandler?(nil, error)
            return
        }
        completionHandler?(authentication, nil)
    }
    
    func sign(_ signIn: GIDSignIn!, didDisconnectWith user: GIDGoogleUser!, withError error: Error!) {
        completionHandler?(nil, error)
    }
    
    
    func sign(_ signIn: GIDSignIn!, present viewController: UIViewController!) {
        
    }
    
    
}*/

//class GoogleManager: NSObject {
//    
//    static let shared = GoogleManager()
//
//    var completionHandler: ((_ googleAuthentication: GIDAuthentication?, _ error: Error?) -> ())? = nil
//
//    // Configure during app launch
//    static func initializeGoogleSignIn() {
//        // No longer needed to manually set clientID if using Firebase
//        // But you can still set it if needed explicitly like this:
//        // GIDSignIn.sharedInstance.clientID = FirebaseApp.app()?.options.clientID
//    }
//
//    static func signoutUser() {
//        GIDSignIn.sharedInstance.signOut()
//    }
//
//    func getUserData() -> GIDGoogleUser? {
//        return GIDSignIn.sharedInstance.currentUser
//    }
//
//    func getAccessToken() -> String? {
//        return GIDSignIn.sharedInstance.currentUser?.accessToken.tokenString
//    }
//
//    func signIn(vc: UIViewController, completionHandler: @escaping (_ googleAuthentication: GIDAuthentication?, _ error: Error?) -> ()) {
//        GoogleManager.signoutUser()
//        self.completionHandler = completionHandler
//
//        guard let clientID = FirebaseApp.app()?.options.clientID else {
//            completionHandler(nil, NSError(domain: "GoogleSignIn", code: -1, userInfo: [NSLocalizedDescriptionKey: "Missing clientID"]))
//            return
//        }
//
//        let config = GIDConfiguration(clientID: clientID)
//
//        GIDSignIn.sharedInstance.signIn(with: config, presenting: vc) { user, error in
//            if let error = error {
//                completionHandler(nil, error)
//                return
//            }
//
//            guard let user = user else {
//                completionHandler(nil, NSError(domain: "GoogleSignIn", code: -2, userInfo: [NSLocalizedDescriptionKey: "No user object returned"]))
//                return
//            }
//
//            completionHandler(user.authentication, nil)
//        }
//    }
//}

class GoogleManager: NSObject {
    
    static let shared = GoogleManager()

    var completionHandler: ((_ user: GIDGoogleUser?, _ error: Error?) -> ())? = nil

    static func initializeGoogleSignIn() {
        // Nothing needed here with Firebase now
    }

    static func signoutUser() {
        GIDSignIn.sharedInstance.signOut()
    }

    func getUserData() -> GIDGoogleUser? {
        return GIDSignIn.sharedInstance.currentUser
    }

    func getAccessToken() -> String? {
        return GIDSignIn.sharedInstance.currentUser?.accessToken.tokenString
    }

  /*  func signIn(vc: UIViewController, completionHandler: @escaping (_ user: GIDGoogleUser?, _ error: Error?) -> ()) {
        GoogleManager.signoutUser()
        self.completionHandler = completionHandler

        guard let clientID = FirebaseApp.app()?.options.clientID else {
            completionHandler(nil, NSError(domain: "GoogleSignIn", code: -1, userInfo: [NSLocalizedDescriptionKey: "Missing clientID"]))
            return
        }

        let config = GIDConfiguration(clientID: clientID)

        
        GIDSignIn.sharedInstance.signIn(with: config, presenting: vc) { user, error in
            if let error = error {
                completionHandler(nil, error)
                return
            }

            guard let user = user else {
                completionHandler(nil, NSError(domain: "GoogleSignIn", code: -2, userInfo: [NSLocalizedDescriptionKey: "No user object returned"]))
                return
            }

            completionHandler(user, nil)
        }
    }*/
    
    func signIn(vc: UIViewController, completion: @escaping (_ user: GIDGoogleUser?, _ error: Error?) -> ()) {
        GoogleManager.signoutUser()
        self.completionHandler = completion
        GIDSignIn.sharedInstance.signIn(withPresenting: vc) { result, error in
            if let error = error {
                completion(nil, error)
                return
            }
            
            guard let result = result else {
                completion(nil, NSError(domain: "GoogleSignIn", code: -1, userInfo: [NSLocalizedDescriptionKey: "Sign-in result is nil"]))
                return
            }
            
            completion(result.user, nil)
        }
    }
}
