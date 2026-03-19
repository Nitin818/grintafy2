//
//  FeedsVCExtension.swift
//  Grintafy
//
//  Created by OSX on 23/01/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import Foundation
import UIKit
import EZSwiftExtensions


extension FeedsViewController {
    
    func checkForLocationPermissoion(isShowAdds : Bool) {
        
        if CLLocationManager.locationServicesEnabled() {
            
            switch(CLLocationManager.authorizationStatus()) {
                
            case  .restricted, .denied:
                
//                guard let topMostVC = ez.topMostVC else{
//                    return
//                }
//
//                Alerts.shared.showAlertView(alert: Alert.alert.getLocalised(), message: "alert.TurnOnLocationPermission".localized, buttonTitles: ["buttonTitle.settings".localized ], viewController: topMostVC)
                
                debugPrint("No location permission")
                
            case .authorizedAlways, .authorizedWhenInUse:
                if isShowAdds {
                    AdsManager.shared.apiAdvertisement(type: 1.0, fieldId: nil)
                    //                    self.apiAdvertisement(type: 1.0, fieldId: nil)
                }
                ez.runThisAfterDelay(seconds: 5.0, after: { [weak self] in
                    self?.apiUpdateLocation()
                })
            case .notDetermined:
                break
            }
        } else {
            print("Location services are not enabled")
        }
    }
    
    //MARK: - updateDeviceToken
    func apiUpdateLocation () {
        
        APIManager.shared.request(with:  LoginEndpoint.updateLocation(lat: Locations.lat.getLoc().toDouble(), lng: Locations.longitutde.getLoc().toDouble()) , completion: { (response) in
            switch response {
                
            case .success(_): break
                
            case.failure(_): break
            }
        }, loader: false)
    }
    
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (arrDataSource.count == 0) {
            
            viewBackgroundPlaceHolder.isHidden = false
            
            self.feedDataSource?.items = []
            self.tableViewFeeds.reloadData()
            
        }else {
            
            viewBackgroundPlaceHolder.isHidden = true
            
        }
        
    }

    
}
