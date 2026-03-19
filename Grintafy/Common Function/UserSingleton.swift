//
//  UserSingleton.swift
//  Grintafy
//
//  Created by Sierra 4 on 21/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper
import SideMenu

class UserSingleton:NSObject{
    
    static let shared = UserSingleton()
    
    var loggedInUser : PlayerLoginModal? {
        
        get{
            
            guard let data = UserDefaults.standard.value(forKey: "GrintafyUser") else{
                
                let mappedModel = Mapper<PlayerLoginModal>().map(JSON: [:] )
                return mappedModel
            }
            let mappedModel = Mapper<PlayerLoginModal>().map(JSON: data as! [String : Any])
            return mappedModel
            
        }set{
            
            if let value = newValue {
                
                UserDefaults.standard.set(value.toJSON(), forKey: "GrintafyUser")
                
            } else {
                
                UserDefaults.standard.removeObject(forKey: "GrintafyUser")
            }
        }
    }
    
    var loggedInUserWithFollowing : UserFollowingDataModel? {
        
        get{
            
            guard let data = UserDefaults.standard.value(forKey: "GrintafyUserFollowing") else{
                
                let mappedModel = Mapper<UserFollowingDataModel>().map(JSON: [:] )
                return mappedModel
            }
            let mappedModel = Mapper<UserFollowingDataModel>().map(JSON: data as? [String : Any] ?? [:])
            return mappedModel
            
        }set{
            
            if let value = newValue {
                
                UserDefaults.standard.set(value.toJSON(), forKey: "GrintafyUserFollowing")
                
            } else {
                
                UserDefaults.standard.removeObject(forKey: "GrintafyUserFollowing")
            }
        }
    }
    
    var contacts:Contacts?{
        
        get{
            
            guard let data = UserDefaults.standard.value(forKey: "Contacts") else{
                
                let mappedModel = Mapper<Contacts>().map(JSON: [:])
                return mappedModel
            }
            
            let mappedModel = Mapper<Contacts>().map(JSON: data as! [String : Any])
            return mappedModel
            
        }set{
            
            if let value = newValue {
                
                UserDefaults.standard.set(value.toJSON(), forKey: "Contacts")
                
            } else {
                
                UserDefaults.standard.removeObject(forKey: "Contacts")
            }
        }
        
    }
    
    var isLangChange : Bool? {
        get{
            return UserDefaults.standard.value(forKey: "GrintafyisLangChange") as? Bool
        }set{
                UserDefaults.standard.set(newValue, forKey: "GrintafyisLangChange")
        }
    }
    
    var isGliveEnabled : Bool? {
        get {
            return UserDefaults.standard.value(forKey: "GrintafyGliveEnabled") as? Bool
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "GrintafyGliveEnabled")
        }
    }
    
    var isPaymentSafetyPopupDisplayed : Bool? {
        get {
            return UserDefaults.standard.value(forKey: "isPaymentSafetyPopupDisplayed") as? Bool
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "isPaymentSafetyPopupDisplayed")
        }
    }
    
    var biometricData : BiometricLink? {
        
        get{
            
            guard let data = UserDefaults.standard.value(forKey: "biometricData") else{
                
                let mappedModel = Mapper<BiometricLink>().map(JSON: [:] )
                return mappedModel
            }
            let mappedModel = Mapper<BiometricLink>().map(JSON: data as! [String : Any])
            return mappedModel
            
        }set{
            
            if let value = newValue {
                
                UserDefaults.standard.set(value.toJSON(), forKey: "biometricData")
                
            } else {
                
                UserDefaults.standard.removeObject(forKey: "biometricData")
            }
        }
    }
    
    var expandLookingFor:Bool = false
    
    var isShowVoteManOfMatch = false
    var isShowSurvey = false
    var isShowPromo = false
    
    var popupVoteData:[GameForVoters]?
    var isShowFieldsInDiscover = true
    var isShowMarketPlaceInDiscover = true
    var sampleSummarCampVideo:String?
    var unreadChatCount: Int = 0
    var unreadChatCountStringValue: String? {
        return (unreadChatCount > 0) ? unreadChatCount.toString : nil
    }
    
    var isShowFeedDot:Bool = false
    var isShowChatDot:Bool = false
    var blockDataUpdate:(()->())?
    var isWorkOutEnabled:Bool = false
    var isTryoutEnabled:Bool? = nil{
        didSet{
//            if isAcademiesEnabled != nil{
//                blockDataUpdate?()
//            }
        }
    }
    var isPhoneRequiredPopup:Bool = false
    var isAcademiesEnabled:Bool? = nil{
        didSet{
//            if isTryoutEnabled != nil{
//                blockDataUpdate?()
//            }
        }
    }
    var isHideRating:Bool = false
    var isConfirmDetails:Bool = false
    var isSummaryRating:Bool = false
    var vatPercent:Double?

    var resendTimerLastTimeStamp:Date?{
        get{
            return (UserDefaults.standard.value(forKey: "resend_timer") as? Date)
        }set{
            
            UserDefaults.standard.setValue(newValue, forKeyPath: "resend_timer")

        }
    }
    var resendTimerLastCounterValue:Int{
        get{
            
            return UserDefaults.standard.value(forKey: "resend_timer_last_value") as! Int

        }set{
            
            UserDefaults.standard.setValue(newValue, forKeyPath: "resend_timer_last_value")

        }
    }
    
    class func resendTimerValueLeftInSeconds()->Int{
        
        if UserSingleton.shared.resendTimerLastTimeStamp == nil{
            
            return 0
            
        }else{
           
            let diffComponents = Calendar.current.dateComponents([.hour,.minute,.second], from: UserSingleton.shared.resendTimerLastTimeStamp!, to: Date())
            
            let hr = diffComponents.hour
            let min = diffComponents.minute
            let sec = diffComponents.second
            
//            let leftTimerValue = Date().millisecondsSince1970 - /UserSingleton.shared.resendTimerLastTimeStamp?.millisecondsSince1970
            
            return (^min > 0 || ^hr > 0) ? 0 : ^sec
            
        }
    
    }
    
    static var isClubAccount:Bool{
        return ^UserSingleton.shared.loggedInUser?.data?.clubAccount
    }
    
    static func canJoinCamp(isCreator:Bool) ->Bool{
        
        var arrayUsernames = ["grintafyegypt","grintafy","grintafygames","grintafysupport","grintatv","grintafycairo","grintafyegyptsupport"]
        
        return !(UserSingleton.isClubAccount || ^arrayUsernames.contains(^UserSingleton.shared.loggedInUser?.data?.userName) || isCreator)
    }
    
    var isStcPaymentEnabled:Bool{
        return true
    }
    
    var isSummerCampSampleOpened:Bool?{
        get{
            return (UserDefaults.standard.value(forKey: "isSummerCampSampleOpened") as? Bool)
        }set{
            
            UserDefaults.standard.setValue(newValue, forKeyPath: "isSummerCampSampleOpened")

        }
    }
    
    var unifonic:[String]?
    var saudiCountries:[String]?
    var outsideSaudi:String?
    var saudi:String?
    var isAppEnteredToHomePage = false
    var menuModal:MenuUserData?{
        didSet{
            if (menuModal != nil){
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "XP_UPDATE"), object: nil)
            }
        }
    }
    var challenge:Challenge?
    
    var unreadNotificationCount:Int = 0
    
    static var currentCountryCode:String?
    
    var confirmProfilePopupData:ProfilePopupData?
    var subcribtionBrought:SubscriptionModelData?
    var isShowGrintafyPlusActiveLabel = false
    
    var discoverhomeData:DiscoverHomeData?{
        didSet{
            blockDataUpdate?()
        }
    }
    
    var isGrintafyPlus:Bool{
        return menuModal?.gplus?.grintafyPlus ?? ^discoverhomeData?.constants?.grintafyPlus
    }
//    var canPinGame:Bool{
//        if  (UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.isGrintafyPlusAvail == false || ^UserSingleton.shared.discoverhomeData?.constants?.package == "dreamer"){
//            return false
//        }else{
//            return true
//        }
//    }
    
    var canPinGame:Bool{
        if  (UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.isGrintafyPlusAvail == false){
            return false
        }else{
            return true
        }
    }
    
    var defaultHomeSelectedIndex = 2
    
    var isPromoOpenedOnce = false
    
    var currentSelectedPromoId:String? = nil
    
    var isCameFromNotification:Bool = false

    var arrayEligibleAccounts = ["grintafyegypt","grintafy","grintafygames","grintafysupport","grintatv","grintafycairo","grintafyegyptsupport"]
    
    var isAdminAccount:Bool{
        get {
            
            return arrayEligibleAccounts.contains(^UserSingleton.shared.loggedInUser?.data?.userName)
            
        }
    }
    
    var isGrintafyPlusAvail:Bool{
        get {
            
            return ^UserSingleton.shared.loggedInUser?.data?.clubAccount == false && arrayEligibleAccounts.contains(^UserSingleton.shared.loggedInUser?.data?.userName) == false
            
        }
    }
    
    var isLanguageChangedInAppSession = false
    var isAppOpenedInRTL = false
    
    var supportChatData:ChatLogData?
    var isShowAchievements = false
    var showLiveStream = false
    var myProfileData:ProfileData?
    var framesSequence:[String] = []
    var packagesData:[PackageDiscountedData] = []
    var onboardingBanners:[String] = []
    var isCardChangedFromEditProfile = false
    var lastLoggingUser:RegistrationModalData?
    var splashData:SponsorData?
    var tabbarController:UITabBarController?
//    var adsViewedId:[String:String] = [:]
    
    func getOnBoardings()-> [String]{
        
        var language = L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN"
        
        var new:[String] = []
        
        onboardingBanners.forEach { str in
            var string = str
            string = str.replacingOccurrences(of: "EN", with: language)
            string = string.replacingOccurrences(of: "AR", with: language)
            string = string.replacingOccurrences(of: "ES", with: language)
            
            new.append(string)
        }
        
        return new
        
    }
    
    func isMyBiometricEnabled()-> Bool{
        
        return ((^UserSingleton.shared.loggedInUser?.data?.mobileNo == ^UserSingleton.shared.biometricData?.phonenumber && ^UserSingleton.shared.loggedInUser?.data?.countryCode == ^UserSingleton.shared.biometricData?.countryCode && ^UserSingleton.shared.biometricData?.phonenumber != "") || (UserSingleton.shared.loggedInUser?.data?.email == ^UserSingleton.shared.biometricData?.email && ^UserSingleton.shared.biometricData?.email != ""))
    }
    
    
}
