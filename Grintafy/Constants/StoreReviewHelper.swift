//
//  StoreReviewHelper.swift
//  Grintafy
//
//  Created by Apple on 13/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import Foundation
import StoreKit

struct StoreReviewHelper {
    
    static var shared = StoreReviewHelper()
    
    func rateTheApp() {
        #if DEBUG
        requestReview()
        #else
        let isRated = UserDefaults.standard.bool(forKey: UserDefaultsKeys.RATED_THE_APP)
        if !isRated {
            requestReview()
        }
        #endif
    }
    fileprivate func requestReview() {
        SKStoreReviewController.requestReview()
        UserDefaults.standard.set(true, forKey: UserDefaultsKeys.RATED_THE_APP)
    }
}




struct UserDefaultsKeys {
    static let RATED_THE_APP = "RATED THE APP"
}
