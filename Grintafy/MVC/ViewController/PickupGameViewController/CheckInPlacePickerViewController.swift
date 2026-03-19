//
//  CheckInPlacePickerViewController.swift
//  Aceros
//
//  Created by Apple on 23/08/19.
//  Copyright © 2019 Apple. All rights reserved.
//

import UIKit
import GoogleMaps
import EZSwiftExtensions

protocol CheckInPlacePickerViewControllerDelegate:class {
    func CheckInPlaceAndCoordinateSelected(address:String, coordinates: CLLocationCoordinate2D,countryCode:String?)
}

class CheckInPlacePickerViewController: UIViewController ,UISearchBarDelegate, GMSMapViewDelegate{
    
    //MARK:- OUTLETS
    
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var mapView: GMSMapView!
    
    //MARK:- VARIABLES
    var currentMarker:GMSMarker?
    var delegate:CheckInPlacePickerViewControllerDelegate?
    var addressSelected :String?
    var cordinatesSelected :CLLocationCoordinate2D?
    var isMarkerSetInitialy = false
    var mapCurrentZoom = 15.0
    var countryCodeSelected:String? = nil
    
    //MARK:- VIEW LIFE CYCLE
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if L102Language.isRTL {
            searchBar.placeholder =  "ابحث هنا"
        }
        else{
            searchBar.placeholder = "Search here"
        }
        
        setupSearchBar()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        if currentMarker == nil{
            DispatchQueue.main.async {
                self.zoomAndPinInitialCurrentLocation()
            }
        }
       
    }
    
    func setupSearchBar () {
           if L102Language.isRTL{
               searchBar?.semanticContentAttribute = .forceRightToLeft
               if #available(iOS 13.0, *) {
                   searchBar?.searchTextField.textAlignment = .right
               } else {
                   // Fallback on earlier versions
               }
           }else{
               searchBar?.semanticContentAttribute = .forceLeftToRight
               if #available(iOS 13.0, *) {
                   searchBar?.searchTextField.textAlignment = .left
               } else {
                   // Fallback on earlier versions
               }
           }
           searchBar?.setSearchTextcolor(color: UIColor.black)
//           searchBar?.becomeFirstResponder()
       }
    
    //MARK:- CUSTOM FUNCTIONS
    
    //MARK: - Zoom And Pin To Current Location
    
    @objc func zoomAndPinInitialCurrentLocation(){
        
            let long = LocationManager.shared.longitude
            let lat =  LocationManager.shared.latitude
            let loc  = CLLocation.init(latitude: lat, longitude: long)
            self.setupMarker(loc: loc)
        
        // start Location manager // get  current location
        
//        LocationManager.shared.getLocation { [weak self](location, error) in
//            if error == nil{
//                guard let loc = location else{return}
//                DispatchQueue.main.async {
//                    self?.setupMarker(loc: loc)
//                }
//            }
//            else{
//                switch /error?.code{
//                case 2:
//                    UtilityFunctions.show(alert: R.string.localizable.popLocTitle(), message: R.string.localizable.popNoLocation(), buttonOk: {
//                        let settingsUrl = NSURL(string:UIApplication.openSettingsURLString)
//                        if let url = settingsUrl {
//                            UIApplication.shared.open(url as URL, options: [:], completionHandler: nil)
//                        }
//                    }, viewController: /self, buttonText: R.string.localizable.popSetting())
//
//                default:
//                    UtilityFunctions.makeToast(text: "\(/error?.localizedDescription)", type: .error)
//                }
//            }
//        }
    }
    
    func setupMarker(loc:CLLocation,getAddress:Bool = true){
        self.mapView.clear()
        currentMarker?.map = nil
        currentMarker = GMSMarker(position: loc.coordinate)
        currentMarker?.icon = AppMode.isDarkMode ? R.image.ic_marker_green_dark() : R.image.ic_map_marker()
        currentMarker?.map = mapView
        currentMarker?.zIndex = 1
        self.mapView.camera = GMSCameraPosition(target: loc.coordinate, zoom: Float(mapCurrentZoom), bearing: 0, viewingAngle: 0)
        mapView.selectedMarker = currentMarker
        isMarkerSetInitialy = true
        if getAddress{
            getPlaceNameFromRevereseGeocoding(location: loc)
        }
    }
    
    //MARK:-  MAPVIEW DELGATES
    
    func mapView(_ mapView: GMSMapView, didTapAt coordinate: CLLocationCoordinate2D) {
        let loc = CLLocation.init(latitude: coordinate.latitude, longitude: coordinate.longitude)
        self.setupMarker(loc: loc)
    }
    
    func mapView(_ mapView: GMSMapView, idleAt position: GMSCameraPosition) {
        
        if isMarkerSetInitialy{
            let coordinate = mapView.camera.target
            self.mapCurrentZoom = Double(mapView.camera.zoom)
            self.setupMarker(loc: CLLocation.init(latitude: coordinate.latitude, longitude: coordinate.longitude))
        }
    }
    
    
    func getPlaceNameFromRevereseGeocoding(location:CLLocation){
        
        LocationManager.shared.getReverseGeoCodedLocation(location: location) { [weak self](location, placemark, error) in
            var addresstext = ""
            if let subThoroughfare  =  placemark?.subThoroughfare {
                addresstext.append(subThoroughfare)
            }
            
            if let thoroughfare  =  placemark?.thoroughfare {
                addresstext.append(" \(thoroughfare)")
            }
            if let sublocality  =  placemark?.subLocality {
                addresstext.append(" \(sublocality)")
            }
            
            if let locality  =  placemark?.locality {
                addresstext.append(" \(locality)")
            }
            
            if let postalCode  =  placemark?.postalCode {
                addresstext.append(" \(postalCode)")
            }
            
            if let administrativeArea  =  placemark?.administrativeArea {
                addresstext.append(" \(administrativeArea)")
            }
            
            if let country  =  placemark?.country {
                addresstext.append(" \(country)")
            }
            
            self?.countryCodeSelected = placemark?.isoCountryCode
            self?.currentMarker?.snippet = addresstext
            self?.addressSelected = addresstext
            self?.cordinatesSelected = location?.coordinate
        }
    }
    
    //MARK:-  BUTTON ACTIONS
    
    @IBAction func actionBAck(_ sender: Any) {
        ez.topMostVC?.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func actionDoneSelectingCheckInPlace(_ sender: Any) {
        if let address = addressSelected , let coord  = cordinatesSelected {
            delegate?.CheckInPlaceAndCoordinateSelected(address: address, coordinates: coord,countryCode: self.countryCodeSelected)
            ez.topMostVC?.dismiss(animated: true, completion: nil)
        }
    }
    
    //MARK:-  SEARCH BAR DELEGATES
    
    func searchBarShouldBeginEditing(_ searchBar: UISearchBar) -> Bool {
        LocationManager.shared.showAutocomplete(vc: self)
        LocationManager.shared.placeCompletionHandler = { [weak self] item in
            guard let item = item else{return}
            var completeName = ""
            if let name = item.name{
                completeName.append(name)
            }
            if let address = item.formattedAddress{
                completeName.append(", \(address)")
            }
            
            self?.addressSelected = completeName
            self?.cordinatesSelected = item.coordinate
            self?.setupMarker(loc: CLLocation.init(latitude: item.coordinate.latitude, longitude: item.coordinate.longitude), getAddress: false)
            self?.currentMarker?.snippet = completeName
        }
        return true
    }
    
}
