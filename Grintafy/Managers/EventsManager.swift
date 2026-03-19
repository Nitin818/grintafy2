//
//  EventsManager.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 11/27/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import FBSDKCoreKit
//import AppsFlyerLib
import AppsFlyerLib
import FirebaseAnalytics

class EventsManager: NSObject {

    static func logEvent(withNameString: String, infoDictionary: [String: Any]?) {
        
        Analytics.logEvent(withNameString, parameters: nil)

        
        if let params: Dictionary = infoDictionary {
//            var dict = [AppEventParameterName : AppEventParameterValueType]()
//            for (key, value) in params {
//                dict[AppEventParameterName.init(key)] = (value as! AppEventParameterValueType)
//            }
//            AppEventsLogger.log(withNameString, parameters: dict, valueToSum: nil, accessToken: nil)
            
            AppEvents.logEvent(AppEvents.Name(rawValue: withNameString), valueToSum: nil, parameters: infoDictionary ?? [:], accessToken: nil)
            
            //KochavaTracker.shared.sendEvent(withNameString: withNameString, infoDictionary: params)
            AppsFlyerLib.shared().logEvent(withNameString, withValues: params)
//            AppsFlyerTracker.shared().trackEvent(withNameString, withValues: params)
            
        } else {
            
            AppEvents.logEvent(AppEvents.Name(withNameString))
            
//            AppEventsLogger.log(withNameString)
            //KochavaTracker.shared.sendEvent(withNameString: withNameString, infoDictionary: nil)
//            AppsFlyerTracker.shared().trackEvent(withNameString, withValues: [:])
            AppsFlyerLib.shared().logEvent(withNameString, withValues: [:])

        }
    }
}

  
