//
//  Login.swift
//  APISampleClass
//
//  Created by cbl20 on 2/23/17.
//  Copyright © 2017 Taran. All rights reserved.
//

import UIKit
import Alamofire

enum LoginEndpoint {

    case addPositionAndSkills(speed:String?,shooting:String?,dribbling:String?,goalKeeping:String?,defense:String?,passing:String?,stamina:String?,attitude:String?,primary:String?,secondary:String?,avgRating:Double?)
    
    case socialLoginSignup(googleId:String?,facebookId:String?,appleId:String?,mobileNo:String?,email:String?,countryCode:String?,deviceType:String?,deviceToken:String?,deviceId:String?)
    case forgotPassword(countryCode:String?,mobileNo:String?,email:String?)
    case SetPassword(userId:String?,password:String?)
    
    case loginWithPassword(countryCode:String?,mobileNo:String?,password:String?,deviceToken:String?,deviceType:String,email:String?)
    
    case registerDetails(deviceType:String? , deviceToken:String? , userId:String?,gender:String?,userName:String?,fullname:String?,dob:String?,country:String?,city:String?,nationalityCountryCode:String?,password:String?,whatsappAgreed:Bool?,nationalityCode:String?,nationalityName:String?,socialPic:String?,idNo:String?)

    
    case guestLogin
    case resendOtp(userId:String? ,countryCode:String? ,mobileNo:String?,email:String?)

    
    case otpVerify(userId:String?, otp: String?, firebase:Bool?,forgot:Bool?,deviceToken : String? , deviceType : String?)
    
    case playerLogin(userName : String? , password : String? , lat : Double? , lng : Double? , deviceToken : String? , deviceType : String? , language : String?)
    
    case playerLoginWithPhone(mobileNo : String? , countryCode : String?,password:String? , lat : Double? , lng : Double? , deviceToken : String? , deviceType : String? , language : String?)
    
    case loginV2(countryCode : String? , mobileNo : String? , deviceToken : String?, deviceType : String?,email:String?,deviceId:String?)
    
    case register(countryCode : String? , mobileNo : String? , language : String? , deviceToken : String?, deviceType : String?)
    
    case registerWithEmail(email:String?, language : String? , deviceToken : String?, deviceType : String?)
    
    case verifyMobileNo(verificationCode : String?)
    
    case verifyMobileWithNumber(verificationCode:String?,mobileNo:String?,countryCode:String?,email:String?,stcPay:Bool?)
    
    case reSendVerificationcode
    
    case sponsorslist(app : String?,locale : String?)
    case linkMobile(countryCode:String?,mobileNo:String?)
    
    case profilesetUp(dob : String? , city : String?, state : String? , nationality : String? , speed : String? , shooting : String? , dribbling : String? , passing : String? , stamina : String?, attitude : String? , primary : String? , secondary : String? , lat : String? , lng : String?, deviceType : String?, deviceToken : String?, defense : String?, goalKeeping : String?, referralCode: String?, nationalityName: String?, nationalityCode: String?, nationalityCountryCode: String?,gender:String?,fullName:String?, userName : String? , password : String?,skip:Bool?,whatsappAgreed:Bool?)
 
    case fillLogInDetails(fullName:String?, userName : String? , password : String? , lat : Double? , lng : Double?)
    
    case agreeToTerms(action : String? , lat : Double? , lng : Double? )
    
    case countryList
    
    case statesLists
    
    case districtsLists(stateId : String?)
    
    case citiesList(stateId : String?)
   
    case getCitiesList(year:Double?, type:String?)
    
    case getSuccessStories(pageNo:Double?)
    
    case getVideos(pageNo:Double?, playerId:String?,featuredSkill:Bool?,featuredGoal:Bool?,successStory:Bool?)

    case checkUniqueUsername(userName : String?)
    
    case positionListing
    
    case updatePassword(oldPassword : String? , newPassword : String?)
    
    case updateProfile(email : String? , fullname : String? , city : String? , state : String? , nationality : String? , profilePicURL : Any? , coverPic : Any? , description : String? , language : String? ,  primary : String? , secondary : String? , dob : String?, nationalityName : String?,nationalityCode:String?, nationalityCountryCode: String?, foot: String?, height: String?, weight: String?, jersey: String?,favClub:String?,favBrand:String?, userName:String?,tryOut:Any?,clubChampions:Int?,clubEstablishYear:Int?,stcPayNo:String?,gender:String?,skip:Bool?,verifyProfilePopup:Bool?)
    
    
    case getDashBoard(playerId:String?, compare:Bool, gameNoGraph: String?, avgGraph:String?, percentGraph:String?,timeGraph:String?)
 
    case playerLogOut
    
    case accesstokenlogIn(deviceToken : String?)
    
    case forgetPassword(email : String? , app : String? , countryCode : String? , mobileNo : String? )
    
    case updateLocation( lat : Double? , lng : Double? )
    
    case getInfoBrands
    case getInfoClubs
    case getClubAccounts
    case changeEmail(email:String?)
    case socialSignup(email:String?,countryCode:String?,mobileNo:String?,facebookId:String?,googleId:String?,appleId:String?,language:String?,deviceToken:String?,deviceType:String?)
    case getSuggestions(fullName:String?)
    case linkSTCMobile(countryCode:String?,mobileNo:String?)
    case syncContacts(removeContacts:Any?,contacts:Any?)
    case getAchievements(playerId:String?)
    case getAchievedPoints(pageNo:Int?,playerId:String?)
    case updateShares(type:String?)
    
    case getCards
    case removeCard(madaToken:String?,visaToken:String?)
    case biometricLink
    case biometricLogin(biometricID:String?)

}


extension LoginEndpoint : Router {
    
    var route : String  {
        
        switch self {
        
        case .biometricLogin(let biometricID):
            return APIConstants.biometricLogin
            
        case .biometricLink:
            return APIConstants.accountBiometricLink
            
        case .addPositionAndSkills(_):
            return APIConstants.addPositionAndSkills
            
        case .socialLoginSignup(_):
            return APIConstants.socialLoginSignup
            
        case .SetPassword(_):
            return APIConstants.SetPassword
            
        case .forgotPassword(_):
            return APIConstants.forgotPassword
            
        case .loginWithPassword(_):
            return APIConstants.loginWithPassword
            
        case .registerDetails(_):
            return APIConstants.accountDetails
            
        case .resendOtp(_):
            return APIConstants.resendOtp
            
        case .otpVerify(_):
            return APIConstants.verifyOtp
            
        case .loginV2(_): return APIConstants.loginV2
            
        case .getCards: return APIConstants.getCards
            
        case .removeCard(_): return APIConstants.removeCard
            
        case .linkSTCMobile(_): return APIConstants.linkSTCMobile
        
        case .getSuccessStories(_): return APIConstants.getSuccessStories
        
        case .changeEmail(_): return APIConstants.changeEmail
        case .guestLogin: return APIConstants.guestLogin
            
        case .playerLogin(_),.playerLoginWithPhone: return APIConstants.playerLogin
        case .register(_)   : return APIConstants.register
            
        case .registerWithEmail(_): return APIConstants.register
            
        case .fillLogInDetails(_): return APIConstants.fillLogInDetails
        case .verifyMobileNo(_),.verifyMobileWithNumber: return APIConstants.verifyMobileNo
        case .profilesetUp(_)    : return APIConstants.profilesetUp
            
        case .agreeToTerms(_) : return APIConstants.agreeToTerms
        case .countryList  : return APIConstants.countryList
        case .statesLists  : return APIConstants.statesLists
        case .citiesList(_)   : return APIConstants.citiesList
        case .sponsorslist(_)  : return APIConstants.sponsorslist

        case .districtsLists(_)  : return APIConstants.districtsLists
        case .positionListing : return APIConstants.positionListing
            
            
        case .checkUniqueUsername(_)   : return APIConstants.checkUniqueUsername
        case .reSendVerificationcode: return APIConstants.reSendVerificationcode
            
        case .updatePassword(_): return APIConstants.updatePassword
            
            case .updateProfile(_): return APIConstants.updateProfile
            
        case .playerLogOut: return APIConstants.playerLogOut
            
        case .accesstokenlogIn(_): return APIConstants.accesstokenlogIn
            
        case .forgetPassword(_): return APIConstants.forgetPassword
            
        case .updateLocation(_): return APIConstants.updateLocation

        case .getDashBoard(_) : return APIConstants.getDashboard
        
        case .getInfoBrands : return APIConstants.getBrands
            
        case .getInfoClubs : return APIConstants.getClubs
            
        case .getCitiesList(_): return APIConstants.citiesList
            
        case .getVideos(_): return APIConstants.getVideos
            
        case .linkMobile: return APIConstants.linkMobile
        case .getClubAccounts: return APIConstants.getClubAccounts
        case .socialSignup(_): return APIConstants.socialSignup
        case .getSuggestions(_): return APIConstants.getSuggestions
        case .syncContacts(_): return APIConstants.syncContacts
        case .getAchievements : return APIConstants.getAchievements
        case .getAchievedPoints(_) : return APIConstants.getAchievedPoints
        case .updateShares(_) : return APIConstants.updateShares
            
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        switch self {
        
        case .biometricLink:
            return Parameters.blank.map(values: [])
            
        case .resendOtp(let userId,let countryCode,let mobileNo,let email):
            return Parameters.resendOtp.map(values: [userId,countryCode,mobileNo,email])
            
        case .otpVerify(let userId,let otp,let firebase,let forgot,let deviceToken ,let deviceType):
            return Parameters.verifyOtp.map(values: [userId,otp,^firebase ? "true" : "false",^forgot ? "true" : "false",deviceToken,deviceType])
            
        case .removeCard(let madaToken,let visaToken):
            return Parameters.removeCard.map(values: [madaToken,visaToken])
            
        case .getCards:
            return Parameters.getCards.map(values: [])
            
        case .syncContacts(let removeContacts,let contacts):
            return Parameters.syncContacts.map(values: [removeContacts,contacts])
        
        case .getSuccessStories(let pageNo):
            return Parameters.getSuccessStories.map(values: [pageNo])
        
        case .getSuggestions(let fullName):
            return Parameters.getSuggestions.map(values: [fullName])
            
        case .changeEmail(let email):
            return Parameters.changeEmail.map(values: [email])

        case .playerLogin(let userName , let password , let lat , let lng , let deviceToken , let deviceType , let language):
            return Parameters.playerLogin.map(values: [userName , password , lat , lng , deviceToken ,deviceType , language])
        case .playerLoginWithPhone(let mobileNo,let countryCode , let password , let lat , let lng , let deviceToken , let deviceType , let language):
            return Parameters.playerLoginWithPhone.map(values: [mobileNo,countryCode , password , lat , lng , deviceToken ,deviceType , language])
            
        case .register(let countryCode , let mobileNo , let language , let deviceToken , let deviceType ):
            return Parameters.register.map(values: [ countryCode ,  mobileNo ,  language ,  deviceToken ,  deviceType ])
            
        case .registerWithEmail(let email,let language,let deviceToken,let deviceType):
            return Parameters.registerWithEmail.map(values: [email,language,deviceToken,deviceType])
            
        case .linkMobile(let countryCode, let mobileNo):
            return Parameters.linkMobile.map(values: [countryCode,mobileNo])
            
        case .linkSTCMobile(let countryCode, let mobileNo):
            return Parameters.linkSTCMobile.map(values: [countryCode,mobileNo])
            
        case .verifyMobileNo(let verifyMobileNo):
            return Parameters.verifyMobileNo.map(values: [ verifyMobileNo ])
        case .verifyMobileWithNumber(let verificationCode, let mobileNo, let countryCode,let email,let stcPay):
            return Parameters.verifyMobileWithNumber.map(values: [verificationCode,countryCode,mobileNo,email,^stcPay ? "true" : "false"])
            
        case .reSendVerificationcode :
            return Parameters.reSendVerificationcode.map(values: [])
            
        case .profilesetUp(let dob , let city , let state , let nationality , let speed , let shooting , let dribbling , let passing , let stamina , let attitude , let primary ,let secondary , let lat , let lng , let deviceType , let deviceToken , let defense , let  goalKeeping,let referralCode, let nationalityName, let nationalityCode, let nationalityCountryCode,let gender,let fullName, let userName ,let password,let skip,let whatsappAgreed) :
            var dict: OptionalDictionary = Parameters.profilesetUp.map(values: [ dob , city  , state , nationality  , speed , shooting , dribbling , passing , stamina , attitude , primary ,secondary , lat , lng , deviceType , deviceToken, nationalityName, nationalityCode, nationalityCountryCode,gender,fullName,userName,password,^skip ? "true" : "false",^whatsappAgreed ? "true" : "false"])
            if let defense = defense {
                dict?[Keys.defense.rawValue] = defense
            }
            if let goalKeeping = goalKeeping {
                dict?[Keys.goalKeeping.rawValue] = goalKeeping
            }
            if let referralCode = referralCode, !referralCode.isEmpty {
                dict?[Keys.referralCode.rawValue] = referralCode
            }
            return dict
            
        case .fillLogInDetails(let fullName,let userName , let password , let lat , let lng ):
            let language = L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN"
            return Parameters.fillLogInDetails.map(values: [fullName, userName ,password ,  lat ,  lng, language])
            
        case .agreeToTerms(let action , let lat , let lng ):
            return Parameters.agreeToTerms.map(values: [ action , lat , lng ])
            
        case .checkUniqueUsername(let userName):
            let language = L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN"
            return Parameters.checkUniqueUsername.map(values: [userName, language])
            
        case .countryList :
            return Parameters.reSendVerificationcode.map(values: [])
            
        case .statesLists:
            return Parameters.statesLists.map(values: [])
            
        case .districtsLists(let stateId):
            return Parameters.districtsLists.map(values: [ stateId])
            
        case .citiesList(let stateId ):
            return Parameters.citiesList.map(values: [ stateId])
            
        case .positionListing :
            return Parameters.positionListing.map(values: [])
            
        case .updatePassword(let oldPassword , let newPassword) :
            return Parameters.updatePassword.map(values: [oldPassword , newPassword])
            
        case .updateProfile(let email , let fullname , let city , let state , let nationality , let profilePicURL , let coverPic , let description , let language , let primary ,let secondary , let dob, let nationalityName,let nationalityCode, let nationalityCountryCode, let foot, let height, let weight, let jersey, let favClub, let favBrand, let userName,let tryOut,let clubChampions,let clubEstablishYear,let stcPayNo,let gender,let skip,let verifyProfilePopup) :
            return Parameters.updateProfile.map(values: [ email ,  fullname ,  city ,  state ,  nationality ,profilePicURL , coverPic , description ,  language ,  primary , secondary , dob, nationalityName, nationalityCode, nationalityCountryCode, foot, height, weight, jersey, favClub,favBrand, userName,tryOut,clubChampions,clubEstablishYear,stcPayNo,gender,/skip ? "true" : "false",verifyProfilePopup == nil ? nil : ^verifyProfilePopup ? "true" : "false"])
            
        case .sponsorslist(let app, let locale):
            return  Parameters.sponsorslist.map(values: [app,locale])
            
        case .playerLogOut:
            return nil
            
        case .guestLogin:
            
            let deviceToken = ^(UserDefaults.standard.value(forKey: "deviceToken") as? String)
            let uniqueDeviceId = UIDevice.current.getUUID()
            
            debugPrint("Device token-------",deviceToken)
            debugPrint("UUID-------",uniqueDeviceId)
            
            return Parameters.guestLogin.map(values: [uniqueDeviceId,deviceToken == "" ? nil : deviceToken,"IOS"])
            
        case .accesstokenlogIn(let deviceToken):
            return  Parameters.accesstokenlogIn.map(values: [deviceToken])
            
        case .forgetPassword(let forgetPassword , let app ,let countryCode , let mobileNo) :
            let language = L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN"
            return Parameters.forgetPassword.map(values: [forgetPassword , app , countryCode , mobileNo, language])
            
        case .updateLocation(let lat ,let lng ):
            return Parameters.updateLocation.map(values : [lat , lng])
            
        case .getDashBoard(let playerId, let compare, let gameNoGraph, let avgGraph, let percentGraph, let timeGraph):
            return Parameters.getDashboard.map(values: [playerId, compare ? "true" : "false",gameNoGraph,avgGraph,percentGraph,timeGraph])
            
        case .getInfoBrands , .getInfoClubs:
            return nil
           
        case .getCitiesList(let year, let type):
            return Parameters.getCitiesList.map(values: [year, type])
        
        case .getVideos(let pageNo,let playerId,let featuredSkill,let featuredGoal,let successStory):
            return Parameters.getVideos.map(values: [pageNo,playerId,featuredSkill == nil ? nil : String(/featuredSkill),featuredGoal == nil ? nil : String(/featuredGoal),successStory == nil ? nil : String(/successStory)])
            
        case .getClubAccounts:
            return nil
        case .socialSignup(let email, let countryCode, let mobileNo, let facebookId, let googleId, let appleId,  let language, let deviceToken, let deviceType):
            
            let language1 = L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN"
            let deviceToken1 = ^(UserDefaults.standard.value(forKey: "deviceToken") as? String)

            return Parameters.socialSignup.map(values: [ email,countryCode,mobileNo,facebookId,googleId,appleId,language1,deviceToken1,"IOS"])
            
        case .getAchievements(let playerId):
            return Parameters.getAchievements.map(values: [playerId])
            
        case .getAchievedPoints(let pageNo,let playerId):
            return Parameters.getAchievedPoints.map(values: [pageNo,playerId])
            
        case .updateShares(let type):
            return Parameters.updateShares.map(values: [type])
            
            
        case .loginV2(let countryCode,let mobileNo,let deviceToken,let deviceType,let email,let deviceId):
            return Parameters.loginV2.map(values: [ countryCode ,  mobileNo ,  deviceToken ,  deviceType, email, deviceId])
        case .registerDetails(deviceType: let deviceType, deviceToken: let deviceToken, userId: let userId, gender: let gender, userName: let userName, fullname: let fullname, dob: let dob, country: let country, city: let city, nationalityCountryCode: let nationalityCountryCode, password: let password, whatsappAgreed: let whatsappAgreed,let nationalityCode,let nationalityName,let socialPic,let idNo):
            return Parameters.accountDetails.map(values: [ deviceType ,  deviceToken ,  userId ,  gender, userName,fullname,dob,country,city,nationalityCountryCode,password,^whatsappAgreed ? "true" : "false",nationalityCode,nationalityName,socialPic,idNo])

        case .loginWithPassword(countryCode: let countryCode, mobileNo: let mobileNo, password: let password, deviceToken: let deviceToken, deviceType: let deviceType,let email):
            return Parameters.loginWithPassword.map(values: [countryCode,mobileNo,password,deviceToken,deviceType,email])
        case .forgotPassword(countryCode: let countryCode, mobileNo: let mobileNo, email: let email):
            return Parameters.forgotPassword.map(values: [countryCode,mobileNo,email])
        case .SetPassword(userId: let userId, password: let password):
            return Parameters.SetPassword.map(values: [userId,password])
        case .socialLoginSignup(googleId: let googleId, facebookId: let facebookId, appleId: let appleId, mobileNo: let mobileNo, email: let email, countryCode: let countryCode, deviceType: let deviceType, deviceToken: let deviceToken,let deviceId):
            return Parameters.socialLoginSignup.map(values: [googleId,facebookId,appleId,mobileNo,email,countryCode,deviceType,deviceToken,deviceId])
            
        case .addPositionAndSkills(let speed,let shooting,let dribbling,let goalKeeping,let defense,let passing,let stamina,let attitude,let primary,let secondary,let avgRating):
            return Parameters.addPositionAndSkills.map(values: [speed, shooting, dribbling, goalKeeping, defense, passing, stamina, attitude, primary, secondary, avgRating])

        case .biometricLogin(biometricID: let biometricID):
            return Parameters.biometricLogin.map(values: [biometricID,HelperNames.deviceToken.get(),HelperNames.deviceType.get()])
        }
        
    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
        case .citiesList(_) ,.districtsLists(_), .statesLists, .countryList , .positionListing, .checkUniqueUsername(_) , .sponsorslist(_) , .playerLogOut , .guestLogin, .getDashBoard(_), .getInfoBrands, .getInfoClubs , .getCitiesList(_) , .getVideos(_),.getClubAccounts,.getSuggestions(_),.getSuccessStories(_),.getAchievements(_), .getAchievedPoints(_),.getCards:
            return .get
            
        case .updatePassword(_),.updateLocation(_),.updateShares(type: _),.resendOtp(_),.registerDetails(_),.SetPassword(_),.addPositionAndSkills(_),.biometricLink:
            return .put
            
        default:
            return .post
        }
    }
    
    var baseURL: String{
        return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
    }

    var header : [String: String] {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
        
    }
}
