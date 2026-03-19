//
//  Utility.swift
//  Grintafy
//
//  Created by Sierra 4 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import GooglePlaces
import EZSwiftExtensions
import PullToRefreshKit


typealias success = (_ coordinates: CLLocationCoordinate2D, _ fullAddress: String?, _ name : String?, _ city : String?,_ state : String?, _ subLocality: String? ) -> ()


class Utility: NSObject , GMSAutocompleteViewControllerDelegate  {
    
    static let shared = Utility()
    
    var responseBack : success?
    let geoCoder = CLGeocoder()
    var shouldShowPhoneregistrationScreenAfterLanguageChange = false
    
    override init() {
        super.init()
    }
    
   
    
    
    func getNotSet(playerId:String,forSkills:Bool = false) -> String{
        
        if forSkills{
            if (playerId == ^UserSingleton.shared.loggedInUser?.data?._id){
            
               return "NOT SET".localized
                
            }else{
                
                return L102Language.isRTL ? "لايوجد تقييم" : "NOT SET".localized
                
            }
        }else{
            return "-"
        }
        
        
    }
    
    //MARK: - Guest Login
    func guestLogin() -> Bool {
        
        if (/UserSingleton.shared.loggedInUser?.data?.userName == "guest"){
            
            UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed

            return true
        }else{
            return false
        }
        
//        return UserDefaults.standard.bool(forKey: Keys.isGuestLogin.rawValue)
    }
    
    func isMe(_ id: String?) -> Bool {
        return UserSingleton.shared.loggedInUser?.data?._id == id
    }
    
    static func GetRefreshFooterView()-> DefaultRefreshFooter{
        
        let footerRefreshView = DefaultRefreshFooter.footer()
        footerRefreshView.setText("", mode: .scrollAndTapToRefresh)
        footerRefreshView.setText("", mode: .pullToRefresh)
        footerRefreshView.setText("", mode: .tapToRefresh)
        
        footerRefreshView.refreshMode = .scroll
        footerRefreshView.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footerRefreshView.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        return footerRefreshView
    }
    
    static func GetRefreshHeaderView()-> DefaultRefreshHeader{
        
        let view = DefaultRefreshHeader.header()
        view.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        view.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        view.imageRenderingWithTintColor = true
//        view.imageView.image = view.imageView.image?.withRenderingMode(.alwaysTemplate)
        view.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        

        return view
    }
    
    func showGuestLoginPopUp() {
        
//        if ez.topMostVC is CustomPopUpViewController {
//            return
//        }
        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
        vc.popUpType = PopType.GuestLoginPopUp
        ez.topMostVC?.presentVC(vc)
    }
    
    //MARK: - Google Place Picker
   /* func getPlacePicker(responseBlock : @escaping success){
        
        responseBack = responseBlock
        
        let placePicker = GMSPlacePickerViewController(config: GMSPlacePickerConfig(viewport: nil))
        placePicker.delegate = self
        placePicker.accessibilityLanguage = L102Language.isRTL ? "ar-AE" : "en-US"
        ez.topMostVC?.presentVC(placePicker)
        
    }*/
    
    func getPlacePicker(responseBlock : @escaping success) {
        responseBack = responseBlock
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = self
        ez.topMostVC?.presentVC(autocompleteController)
       // present(autocompleteController, animated: true, completion: nil)
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        //dismiss(animated: true, completion: nil)
        ez.topMostVC?.dismissVC(completion: nil)
        
        let coordinate = place.coordinate
        let name = place.name
        let address = place.formattedAddress
        
        // Continue with your callback here
        print("Picked place: \(name ?? "") at \(coordinate), \(address ?? "")")
        
        if let address = place.formattedAddress,let components = place.addressComponents{
            var city,state : String?
            
            for component in components {
                if component.type == "city" || component.type == "postal_town" {
                    city = component.name
                }
                if component.type == "state" || component.type == "administrative_area_level_1" || component.type == "administrative_area_level_2"{
                    state = component.name
                }
            }
            
            responseBack?(place.coordinate, address , place.name, city,state,nil)
            
        }else{
            
            calculateAddress(lat: place.coordinate.latitude, long: place.coordinate.longitude, responseBlock: {[weak self] (coordinates, fullAddress,name,city,state,subLocality) in
                self?.responseBack?(coordinates, fullAddress, name, city,state,subLocality)
            })
        }
    }
    
  /*  func placePicker(_ viewController: GMSPlacePickerViewController, didPick place: GMSPlace) {
        
        ez.topMostVC?.dismissVC(completion: nil)
        
        if let address = place.formattedAddress,let components = place.addressComponents{
            var city,state : String?
            
            for component in components {
                if component.type == "city" || component.type == "postal_town" {
                    city = component.name
                }
                if component.type == "state" || component.type == "administrative_area_level_1" || component.type == "administrative_area_level_2"{
                    state = component.name
                }
            }
            
            responseBack?(place.coordinate, address , place.name, city,state,nil)
            
        }else{
            
            calculateAddress(lat: place.coordinate.latitude, long: place.coordinate.longitude, responseBlock: {[weak self] (coordinates, fullAddress,name,city,state,subLocality) in
                self?.responseBack?(coordinates, fullAddress, name, city,state,subLocality)
            })
        }
    }*/
    
//    func placePickerDidCancel(_ viewController: GMSPlacePickerViewController) {
//        
//        ez.topMostVC?.dismissVC(completion: nil)
//    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: Error) {
        //  dismiss(animated: true, completion: nil)
        ez.topMostVC?.dismissVC(completion: nil)
          print("Error: ", error.localizedDescription)
      }

      func wasCancelled(_ viewController: GMSAutocompleteViewController) {
          ez.topMostVC?.dismissVC(completion: nil)
//          dismiss(animated: true, completion: nil)
      }
    
    func calculateAddress(lat : CLLocationDegrees , long : CLLocationDegrees , responseBlock : @escaping success)
    {
        let localeStr = L102Language.isRTL ? "ar-AE" : "en-US"
        geoCoder.accessibilityLanguage = L102Language.isRTL ? "ar-AE" : "en-US"
        if #available(iOS 11.0, *) {
            geoCoder.reverseGeocodeLocation(CLLocation(latitude: lat, longitude: long), preferredLocale: Locale(identifier: localeStr)) { (placemarks, error) -> Void in
                
                let placeMark = placemarks?[0]
                guard let address = placeMark?.addressDictionary?["FormattedAddressLines"] as? [String] else {return}
                let fullAddress = address.joined(separator: ", ")
                let name = placeMark?.addressDictionary?["Name"] as? String
                let city = placeMark?.addressDictionary?["City"] as? String
                let state = placeMark?.addressDictionary?["State"] as? String
                let subLocality = placeMark?.addressDictionary?["SubLocality"] as? String
                responseBlock(CLLocationCoordinate2D(latitude: lat, longitude: long), fullAddress,name,city,state,subLocality)
            }
        } else {
            geoCoder.reverseGeocodeLocation( CLLocation(latitude: lat, longitude: long), completionHandler: { (placemarks, error) -> Void in
                
                let placeMark = placemarks?[0]
                guard let address = placeMark?.addressDictionary?["FormattedAddressLines"] as? [String] else {return}
                let fullAddress = address.joined(separator: ", ")
                let name = placeMark?.addressDictionary?["Name"] as? String
                let city = placeMark?.addressDictionary?["City"] as? String
                let state = placeMark?.addressDictionary?["State"] as? String
                let subLocality = placeMark?.addressDictionary?["SubLocality"] as? String
                responseBlock(CLLocationCoordinate2D(latitude: lat, longitude: long), fullAddress,name,city,state,subLocality)
            })
        }
        
        func showActionSheetWithStringButtons(  buttons : [String] , success : @escaping (String) -> ()) {
            
            let controller = UIAlertController(title: nil, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
            controller.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

            for button in buttons{
                let action = UIAlertAction(title: button , style: .default, handler: { (action) -> Void in
                    success(button)
                })
                controller.addAction(action)
            }
            
            let cancel = UIAlertAction(title: "Cancel" , style: UIAlertAction.Style.cancel) { (button) -> Void in}
            controller.addAction(cancel)
            ez.topMostVC?.present(controller, animated: true) { () -> Void in
                
            }
        }
        
        
    }
    
    //MARK: - Open Browser
    func openLinkInBrowser (url : URL) {
        
        let strURL = url.absoluteString
        var link = "http://"
        
        if strURL.contains("http") || strURL.contains("Http") {
            link = strURL
            
        } else {
            link.append(strURL)
        }
        
        guard let url = URL(string: link) else {
            return //be safe
        }
        DispatchQueue.main.async(execute: {
            
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
        })
    }
    
    func timeString(time:TimeInterval) -> String {
        let hours = Int(time) / 3600
        let minutes = Int(time) / 60 % 60
        let seconds = Int(time) % 60
        return String(format:"%02i:%02i:%02i", hours, minutes, seconds)
    }
    
    func timeHoursMinutesSecondsString(time:TimeInterval) -> (String,String,String) {
        let hours = Int(time) / 3600
        let minutes = Int(time) / 60 % 60
        let seconds = Int(time) % 60
        return (String(format:"%02i", hours),String(format:"%02i",minutes),String(format:"%02i",seconds))
    }
    
    func timeStringfromDays(time:TimeInterval) -> String {
        
        let days = (Int(time) / 86400)
        let hours = (Int(time) % 86400) / 3600
        let minutes = (Int(time) % 3600) / 60
        let seconds = (Int(time) % 3600) % 60
        
        if (days == 0){
            return String(format:"%02i \(hours > 1 ? "hrs".localized : "hr".localized) %02i \(minutes > 1 ? "mins".localized : "min".localized) %02i \(seconds > 1 ? "secs".localized : "sec".localized)", hours, minutes, seconds)
        }else{
            return String(format:"%1i \(days > 1 ? "days".localized : "day".localized) %02i \(hours > 1 ? "hrs".localized : "hr".localized) %02i \(minutes > 1 ? "mins".localized : "min".localized)",days, hours, minutes)
        }
        
    }
    
    func timeStringfromDays2(time:TimeInterval) -> (Int,Int,Int,Int) {
        
        let days = (Int(time) / 86400)
        let hours = (Int(time) % 86400) / 3600
        let minutes = (Int(time) % 3600) / 60
        let seconds = (Int(time) % 3600) % 60
        
        return (days,hours,minutes,seconds)
        
        
//        if (days == 0){
//            return String(format:"%02i \(hours > 1 ? "hrs" : "hr") %02i \(minutes > 1 ? "mins" : "min") %02i \(seconds > 1 ? "secs" : "sec")", hours, minutes, seconds)
//        }else{
//            return String(format:"%1i \(days > 1 ? "days" : "day") %02i \(hours > 1 ? "hrs" : "hr") %02i \(minutes > 1 ? "mins" : "min")",days, hours, minutes)
//        }
        
    }
    
    func timeDaysHoursMinutesSecondsString(time: TimeInterval) -> (String, String, String, String) {
        let days = Int(time) / 86400
        let hours = (Int(time) / 3600) % 24
        let minutes = (Int(time) / 60) % 60
        let seconds = Int(time) % 60
        return (
            String(format: "%02i", days),
            String(format: "%02i", hours),
            String(format: "%02i", minutes),
            String(format: "%02i", seconds)
        )
    }
    
    
    func generateRandomColor() -> UIColor {
        let hue : CGFloat = CGFloat(arc4random() % 256) / 256 // use 256 to get full range from 0.0 to 1.0
        let saturation : CGFloat = CGFloat(arc4random() % 128) / 256 + 0.5 // from 0.5 to 1.0 to stay away from white
        let brightness : CGFloat = CGFloat(arc4random() % 128) / 256 + 0.5 // from 0.5 to 1.0 to stay away from black
        
        return UIColor(hue: hue, saturation: saturation, brightness: brightness, alpha: 1)
    }
    
    func getCountryCallingCode(countryRegionCode:String)->(String,String){
          
    
        if let countryDialingCode = prefixCodes[countryRegionCode]{
            
            return (countryDialingCode,countryRegionCode)
            
        }else{
            
            return ("966","SA")
            
        }
          
//          let countryName = self.countryName(from: countryRegionCode)
          
          
          
      }
    
    let prefixCodes = ["AF": "93", "AE": "971", "AL": "355", "AN": "599", "AS":"1", "AD": "376", "AO": "244", "AI": "1", "AG":"1", "AR": "54","AM": "374", "AW": "297", "AU":"61", "AT": "43","AZ": "994", "BS": "1", "BH":"973", "BF": "226","BI": "257", "BD": "880", "BB": "1", "BY": "375", "BE":"32","BZ": "501", "BJ": "229", "BM": "1", "BT":"975", "BA": "387", "BW": "267", "BR": "55", "BG": "359", "BO": "591", "BL": "590", "BN": "673", "CC": "61", "CD":"243","CI": "225", "KH":"855", "CM": "237", "CA": "1", "CV": "238", "KY":"345", "CF":"236", "CH": "41", "CL": "56", "CN":"86","CX": "61", "CO": "57", "KM": "269", "CG":"242", "CK": "682", "CR": "506", "CU":"53", "CY":"537","CZ": "420", "DE": "49", "DK": "45", "DJ":"253", "DM": "1", "DO": "1", "DZ": "213", "EC": "593", "EG":"20", "ER": "291", "EE":"372","ES": "34", "ET": "251", "FM": "691", "FK": "500", "FO": "298", "FJ": "679", "FI":"358", "FR": "33", "GB":"44", "GF": "594", "GA":"241", "GS": "500", "GM":"220", "GE":"995","GH":"233", "GI": "350", "GQ": "240", "GR": "30", "GG": "44", "GL": "299", "GD":"1", "GP": "590", "GU": "1", "GT": "502", "GN":"224","GW": "245", "GY": "595", "HT": "509", "HR": "385", "HN":"504", "HU": "36", "HK": "852", "IR": "98", "IM": "44", "IL": "972", "IO":"246", "IS": "354", "IN": "91", "ID":"62", "IQ":"964", "IE": "353","IT":"39", "JM":"1", "JP": "81", "JO": "962", "JE":"44", "KP": "850", "KR": "82","KZ":"77", "KE": "254", "KI": "686", "KW": "965", "KG":"996","KN":"1", "LC": "1", "LV": "371", "LB": "961", "LK":"94", "LS": "266", "LR":"231", "LI": "423", "LT": "370", "LU": "352", "LA": "856", "LY":"218", "MO": "853", "MK": "389", "MG":"261", "MW": "265", "MY": "60","MV": "960", "ML":"223", "MT": "356", "MH": "692", "MQ": "596", "MR":"222", "MU": "230", "MX": "52","MC": "377", "MN": "976", "ME": "382", "MP": "1", "MS": "1", "MA":"212", "MM": "95", "MF": "590", "MD":"373", "MZ": "258", "NA":"264", "NR":"674", "NP":"977", "NL": "31","NC": "687", "NZ":"64", "NI": "505", "NE": "227", "NG": "234", "NU":"683", "NF": "672", "NO": "47","OM": "968", "PK": "92", "PM": "508", "PW": "680", "PF": "689", "PA": "507", "PG":"675", "PY": "595", "PE": "51", "PH": "63", "PL":"48", "PN": "872","PT": "351", "PR": "1","PS": "970", "QA": "974", "RO":"40", "RE":"262", "RS": "381", "RU": "7", "RW": "250", "SM": "378", "SA":"966", "SN": "221", "SC": "248", "SL":"232","SG": "65", "SK": "421", "SI": "386", "SB":"677", "SH": "290", "SD": "249", "SR": "597","SZ": "268", "SE":"46", "SV": "503", "ST": "239","SO": "252", "SJ": "47", "SY":"963", "TW": "886", "TZ": "255", "TL": "670", "TD": "235", "TJ": "992", "TH": "66", "TG":"228", "TK": "690", "TO": "676", "TT": "1", "TN":"216","TR": "90", "TM": "993", "TC": "1", "TV":"688", "UG": "256", "UA": "380", "US": "1", "UY": "598","UZ": "998", "VA":"379", "VE":"58", "VN": "84", "VG": "1", "VI": "1","VC":"1", "VU":"678", "WS": "685", "WF": "681", "YE": "967", "YT": "262","ZA": "27" , "ZM": "260", "ZW":"263"]
}

