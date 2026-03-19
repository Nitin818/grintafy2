//
//  LocationManager.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 18/01/17.
//  Copyright © 2017 Taran. All rights reserved.
//

import UIKit
import CoreLocation
import EZSwiftExtensions
import GooglePlaces


protocol LocationManagerDelegate: class {
    func didUpdatelocation()
    func locationDenied()
}

class LocationManager: NSObject,CLLocationManagerDelegate {
    
    
    enum LocationErrors: String {
        case denied = "Locations are turned off. Please turn it on in Settings"
        case restricted = "Locations are restricted"
        case notDetermined = "Locations are not determined yet"
        case notFetched = "Unable to fetch location"
        case invalidLocation = "Invalid Location"
        case reverseGeocodingFailed = "Reverse Geocoding Failed"
    }
    
    var locationManager : CLLocationManager?
    var currentLoc : CLLocation?
    var latitude = CLLocationDegrees()
    var longitude = CLLocationDegrees()
    weak var delegate: LocationManagerDelegate?
    let geoCoder = CLGeocoder()

    
    typealias LocationClosure = ((_ location:CLLocation?,_ error: NSError?)->Void)
    private var locationCompletionHandler: LocationClosure?
    
    typealias PlaceClosure = ((_ place: GMSPlace?)->Void)
    var placeCompletionHandler: PlaceClosure?
    
    typealias ReverseGeoLocationClosure = ((_ location:CLLocation?, _ placemark:CLPlacemark?,_ error: NSError?)->Void)
    private var geoLocationCompletionHandler: ReverseGeoLocationClosure?
    
    private var reverseGeocoding = false
    
    override init() {
        super.init()
        
        locationInitializer()
        updateLocation()
        
    }
    
    static let shared = LocationManager()
    
    func updateUserLocation(){
        locationInitializer()
        updateLocation()
    }
    
    func updateLocation(){
        locationManager?.delegate = self
        locationManager?.startUpdatingLocation()
    }
    
    func locationInitializer(){
        
        locationManager = CLLocationManager()
        locationManager?.delegate = self
        locationManager?.desiredAccuracy = kCLLocationAccuracyBest
        locationManager?.requestWhenInUseAuthorization()
        
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        
        switch status {
            
        case .authorizedWhenInUse,.authorizedAlways:
            
            debugPrint("User give consent of authorized")
            locationManager?.startUpdatingLocation()
//            delegate?.didUpdatelocation()
            
        case .notDetermined:
            
            locationManager?.requestWhenInUseAuthorization()
            debugPrint("User give consent of not determined")
            
            
        case .restricted,.denied:
            
            delegate?.locationDenied()
            debugPrint("User give consent of denied")
//            settingsAlert()
        }
    }
    
    func settingsAlert () {
        
//        Alerts.shared.showAlertView(alert: Alert.alert.getLocalised(), message: "alert.TurnOnLocationPermission".localized, buttonTitles: ["buttonTitle.settings".localized , "buttonTitle.cancel".localized], viewController: ez.topMostVC!)
        
//        UIApplication.shared.openURL(NSURL(string:UIApplicationOpenSettingsURLString)! as URL)

    }
    
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLoc = locations.last
        
        if let lat = currentLoc?.coordinate.latitude ,let lng = currentLoc?.coordinate.longitude {
            latitude = lat
            longitude = lng
            delegate?.didUpdatelocation()
            
            geoCoder.reverseGeocodeLocation(currentLoc ?? CLLocation(latitude: 0.0, longitude: 0.0)) { (placemarks, error) in
                guard let currentLocPlacemark = placemarks?.first else { return }
                
                UserSingleton.currentCountryCode = currentLocPlacemark.isoCountryCode ?? ""
                
//                print("Country------------" + (currentLocPlacemark.country ?? "No country found"))
//                print("Country Code------------" + (currentLocPlacemark.isoCountryCode ?? "No country code found"))
            }
        }
    }
    
    func stopUpdatingLocation () {
        
        locationManager?.stopUpdatingLocation()
        locationManager?.delegate = nil
    }
    
    
    
    /// Get Reverse Geocoded Placemark address by passing CLLocation
    ///
    /// - Parameters:
    ///   - location: location Passed which is a CLLocation object
    ///   - completionHandler: will return CLLocation object and CLPlacemark of the CLLocation and NSError in case of error
    func getReverseGeoCodedLocation(location:CLLocation,completionHandler:@escaping ReverseGeoLocationClosure) {
        
        //Cancelling the previous selector handlers if any
        NSObject.cancelPreviousPerformRequests(withTarget: self)
        
        self.geoLocationCompletionHandler = nil
        self.geoLocationCompletionHandler = completionHandler
        if !reverseGeocoding {
            reverseGeocoding = true
            self.reverseGeoCoding(location: location)
        }
        
    }
    
    
    //MARK:- Reverse GeoCoding
    private func reverseGeoCoding(location:CLLocation?) {
        CLGeocoder().reverseGeocodeLocation(location!, completionHandler: {(placemarks, error)->Void in
            
            if (error != nil) {
                //Reverse geocoding failed
                self.didCompleteGeocoding(location: nil, placemark: nil, error: NSError(
                    domain: self.classForCoder.description(),
                    code:Int(CLAuthorizationStatus.denied.rawValue),
                    userInfo:
                    [NSLocalizedDescriptionKey:LocationErrors.reverseGeocodingFailed.rawValue,
                     NSLocalizedFailureReasonErrorKey:LocationErrors.reverseGeocodingFailed.rawValue,
                     NSLocalizedRecoverySuggestionErrorKey:LocationErrors.reverseGeocodingFailed.rawValue]))
                return
            }
            if placemarks!.count > 0 {
                let placemark = placemarks![0]
                if let _ = location {
                    self.didCompleteGeocoding(location: location, placemark: placemark, error: nil)
                } else {
                    self.didCompleteGeocoding(location: nil, placemark: nil, error: NSError(
                        domain: self.classForCoder.description(),
                        code:Int(CLAuthorizationStatus.denied.rawValue),
                        userInfo:
                        [NSLocalizedDescriptionKey:LocationErrors.invalidLocation.rawValue,
                         NSLocalizedFailureReasonErrorKey:LocationErrors.invalidLocation.rawValue,
                         NSLocalizedRecoverySuggestionErrorKey:LocationErrors.invalidLocation.rawValue]))
                }
                if(!CLGeocoder().isGeocoding){
                    CLGeocoder().cancelGeocode()
                }
            }else{
                print("Problem with the data received from geocoder")
            }
        })
    }
    
    private func didCompleteGeocoding(location:CLLocation?,placemark: CLPlacemark?,error: NSError?) {
        locationManager?.stopUpdatingLocation()
        geoLocationCompletionHandler?(location,placemark,error)
        locationManager?.delegate = nil
        locationManager = nil
        reverseGeocoding = false
    }
    
    // Present the Autocomplete view controller when the button is pressed.
    func showAutocomplete(vc : UIViewController) {
        
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = self
        
        vc.present(autocompleteController, animated: false) {
//            let views = autocompleteController.view.subviews
//            let subviewsOfSubview = views.first!.subviews
//            let subOfNavTransitionView = subviewsOfSubview[1].subviews
//            let subOfContentView = subOfNavTransitionView[2].subviews
//            let searchBar = subOfContentView[0] as! UISearchBar
//            searchBar.placeholder = "Search place"
        }
        
        //        vc.present(autocompleteController, animated: true, completion: nil)
    }
    
}


//
////MARK:- GMSAutocompleteViewControllerDelegate
//
extension LocationManager: GMSAutocompleteViewControllerDelegate {
    
    // Handle the user's selection.
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        
        viewController.dismiss(animated: true, completion: nil)
        
        if let block = self.placeCompletionHandler {
            block(place)
        }
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: Error) {
        // TODO: handle the error.
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        viewController.dismiss(animated: true, completion: nil)
    }
    
    // Turn the network activity indicator on and off again.
    func didRequestAutocompletePredictions(_ viewController: GMSAutocompleteViewController) {
        UIApplication.shared.isNetworkActivityIndicatorVisible = true
    }
    
    func didUpdateAutocompletePredictions(_ viewController: GMSAutocompleteViewController) {
        UIApplication.shared.isNetworkActivityIndicatorVisible = false
    }
}
