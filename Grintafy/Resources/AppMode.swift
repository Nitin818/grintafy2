//
//  AppMode.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 19/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation

let APP_MODE_KEY = "APP_MODE_KEY"

@objc public class AppMode: NSObject {
    
    class func currentAppMode() -> String {
        
        let userdef = UserDefaults.standard
        
        if userdef.object(forKey: APP_MODE_KEY) != nil {
            let currentMode = userdef.object(forKey: APP_MODE_KEY) as! String
            return currentMode
        }
        return "dark" //dark //light
    }

    class func setAppMode(mode: String) {
        
        let userdef = UserDefaults.standard
        userdef.set(mode, forKey: APP_MODE_KEY)
        userdef.synchronize()
    }
    
    
    @objc class var isDarkMode : Bool {
        return AppMode.currentAppMode() == "dark"
    }
}

