//
//  AppleLoginManager.swift
//  Auction Platform
//
//  Created by Manpreet Sains on 27/04/20.
//  Copyright © 2020 codebrewLabs. All rights reserved.
//

import Foundation
import AuthenticationServices

class AppleLoginData:NSObject{
    
    var fullName:String?
    var email:String?
    var userId:String?
    
    init(fullName:String?,email:String?,userId:String?) {
        self.fullName = fullName
        self.email = email
        self.userId = userId
    }
}

@available(iOS 13.0, *)
class AppleLoginManager:NSObject,ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding{
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return ASPresentationAnchor()
    }
    
    
    static let shared = AppleLoginManager()
    
    typealias CompletionBlockAppleLogin = ((AppleLoginData)->())
    typealias ErrorBlockAppleLogin = ((Error)->())

    
    private var blockCompletionAppleLogin:CompletionBlockAppleLogin?
    private var blockErrorAppleLogin:ErrorBlockAppleLogin?
    
    override init() {
    }
    
    @available(iOS 13.0, *)
    func continueWithAppleLogin(didCompleteWithAuthorization:@escaping ((AppleLoginData)->()),didCompleteWithError:@escaping (Error)->()){
        
        self.blockCompletionAppleLogin = didCompleteWithAuthorization
        self.blockErrorAppleLogin = didCompleteWithError
        handleAppleIdRequest()
    }
    
    @available(iOS 13.0, *)
    @objc private func handleAppleIdRequest() {
        
        UserDefaults.standard.removeObject(forKey: "appleUserID")
          UserDefaults.standard.synchronize()
        
        let appleIDProvider = ASAuthorizationAppleIDProvider()
        let request = appleIDProvider.createRequest()
        request.requestedScopes = [.fullName, .email]
        let authorizationController = ASAuthorizationController(authorizationRequests: [request])
        authorizationController.delegate = self
        authorizationController.presentationContextProvider = self
        authorizationController.performRequests()
        
    }
    
    @available(iOS 13.0, *)
    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        
//         self.blockErrorAppleLogin?(error)
        
    }
    
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        
         if let appleIDCredential = authorization.credential as?  ASAuthorizationAppleIDCredential {
            
            let userIdentifier = appleIDCredential.user
            let fullName = ^appleIDCredential.fullName?.givenName + " " +  ^appleIDCredential.fullName?.familyName
            let email = appleIDCredential.email
            
            let message = "User id is \(userIdentifier) \n Full Name is \(String(describing: fullName)) \n Email id is \(String(describing: email))"
            debugPrint(message)
            
            
            
            let appleData = AppleLoginData(fullName: String(describing:fullName), email: email, userId: userIdentifier)
            
            self.blockCompletionAppleLogin?(appleData)

            
//            DispatchQueue.main.async {
//
//                let appleIDProvider = ASAuthorizationAppleIDProvider()
//                appleIDProvider.getCredentialState(forUserID: userIdentifier) { (state, error) in
//
//
//                    switch state{
//
//                    case .authorized:
//
//                        self.blockCompletionAppleLogin?(appleData)
//
//                        debugPrint("authorized")
//
//                    case .notFound:
//
//
//                        self.blockErrorAppleLogin?(NSError(domain: "", code: 404, userInfo: [:]))
//
//                        debugPrint("notFound")
//
//                    case .revoked:
//
//                        self.blockErrorAppleLogin?(NSError(domain: "", code: 404, userInfo: [:]))
//                        debugPrint("revoked")
//
//                    case .transferred:
//
//                        self.blockErrorAppleLogin?(NSError(domain: "", code: 404, userInfo: [:]))
//
//                        debugPrint("transferred")
//                    }
//
//                }
//
//            }
            
            
            
        }
        
        
        
    }
    
}








