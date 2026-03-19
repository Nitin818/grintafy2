//
//  UtilityFunctions.swift
//  Grintafy
//
//  Created by Sierra 4 on 16/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import Foundation
import EZSwiftExtensions
import AVFoundation
import Photos
import PhotosUI

class UtilityFunctions {
    
    class func appendOptionalStrings(withArray array : [String?]) -> String {
        return array.flatMap{$0}.joined(separator: " ")
    }
    
    
    
    class func show(alert title:String , message:String ,buttonText: String , buttonOk: @escaping () -> ()  ){
        
        let alertController = UIAlertController(title: title, message: message , preferredStyle: UIAlertController.Style.alert)
        alertController.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alertController.addAction(UIAlertAction(title: "alertTitle.cancel".localized , style: UIAlertAction.Style.default, handler: nil))
        alertController.addAction(UIAlertAction(title: buttonText , style: UIAlertAction.Style.default, handler: {  (action) in
            buttonOk()
        }))
        ez.topMostVC?.present(alertController, animated: true, completion: nil)
    }
    
   
    
    class func showAlertWithYesNo(alert title:String , message:String ,buttonText: String,cancelText:String = "No".localized, buttonOk: @escaping () -> ()  ){
        
        let alertController = UIAlertController(title: title, message: message , preferredStyle: UIAlertController.Style.alert)
        alertController.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alertController.addAction(UIAlertAction(title: cancelText.localized , style: UIAlertAction.Style.default, handler: nil))
        alertController.addAction(UIAlertAction(title: buttonText , style: UIAlertAction.Style.default, handler: {  (action) in
            buttonOk()
        }))
        ez.topMostVC?.present(alertController, animated: true, completion: nil)
    }
    
    
    class func showWithCancelAction(alert title:String , message:String ,buttonText: String , buttonOk: @escaping (Bool) -> ()  ){
        
        let alertController = UIAlertController(title: title, message: message , preferredStyle: UIAlertController.Style.alert)
        alertController.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alertController.addAction(UIAlertAction(title: "alertTitle.cancel".localized , style: UIAlertAction.Style.default, handler: {  (action) in
            buttonOk(false)
        }))
        
        alertController.addAction(UIAlertAction(title: buttonText , style: UIAlertAction.Style.default, handler: {  (action) in
            buttonOk(true)
        }))
        
        ez.topMostVC?.present(alertController, animated: true, completion: nil)
    }
    
    
    class func showWithOk(alert title:String , message:String, buttonTitle : String , buttonOk: @escaping () -> ()){
        
        let alertController = UIAlertController(title: title, message: message , preferredStyle: UIAlertController.Style.alert)
        alertController.addAction(UIAlertAction(title: buttonTitle , style: UIAlertAction.Style.default, handler: {  (action) in
            buttonOk()
        }))
        alertController.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        ez.topMostVC?.present(alertController, animated: true, completion: nil)
    }
    
  /*  class func showWithOkWithAlignement(alignement:NSTextAlignment,alert title:String , message:String, buttonTitle : String , buttonOk: @escaping () -> ()){
        
        let alertController = UIAlertController(title: title, message: message , preferredStyle: UIAlertController.Style.alert)
        alertController.addAction(UIAlertAction(title: buttonTitle , style: UIAlertAction.Style.default, handler: {  (action) in
            buttonOk()
        }))
        alertController.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        alertController.setMessageAlignment(alignement)
       
        ez.topMostVC?.present(alertController, animated: true, completion: nil)
    }*/
    
    class func showWithOkWithAlignement(
        alignement: NSTextAlignment,
        alert title: String,
        message: String,
        buttonTitle: String,
        buttonOk: @escaping () -> ()
    ) {
        let alertController = UIAlertController(title: title, message: nil, preferredStyle: .alert)
        
        // Custom font for message
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = alignement
        
        let attributedMessage = NSAttributedString(
            string: message,
            attributes: [
                .font: UIFont.systemFont(ofSize: 16, weight: .medium), // 👈 change size here
                .paragraphStyle: paragraphStyle
            ]
        )
        
        alertController.setValue(attributedMessage, forKey: "attributedMessage")
        
        alertController.addAction(UIAlertAction(title: buttonTitle, style: .default, handler: { _ in
            buttonOk()
        }))
        
        alertController.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light
        ez.topMostVC?.present(alertController, animated: true, completion: nil)
    }

    
    class func showActionSheetWithStringButtons(tintColor:Bool=false,  buttons : [String] , success : @escaping (String) -> ()) {
        
        let controller = UIAlertController(title: nil, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        
        for button in buttons {
            
            let action = UIAlertAction(title: button.localized , style: .default, handler: { (action) -> Void in
                
                success(button)
                
            })
          
            controller.addAction(action)
        }
        controller.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light
        if tintColor {
            controller.view.tintColor = UIColor.colorLightGreen
        }
        let cancel = UIAlertAction(title: "buttonTitle.cancel".localized , style: UIAlertAction.Style.cancel) { (button) -> Void in}
        controller.addAction(cancel)
        ez.topMostVC?.present(controller, animated: true) { () -> Void in
            
        }
    }
    
    class func showActionSheetWithStringButtons2(message:String,buttons : [String] , success : @escaping (String) -> ()) {
        
        let controller = UIAlertController(title: nil, message: message, preferredStyle: UIAlertController.Style.alert)
        
        for button in buttons {
            
            let action = UIAlertAction(title: button.localized , style: .default, handler: { (action) -> Void in
                
                success(button)
                
            })
            
            controller.addAction(action)
        }
        controller.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light
        
        let cancel = UIAlertAction(title: "buttonTitle.cancel".localized , style: UIAlertAction.Style.cancel) { (button) -> Void in}
        controller.addAction(cancel)
        ez.topMostVC?.present(controller, animated: true) { () -> Void in
            
        }
    }
    
    
    class func isCameraPermission() -> Bool {
        
        let cameraMediaType = AVMediaType.video
        let cameraAuthorizationStatus = AVCaptureDevice.authorizationStatus(for: cameraMediaType)
        
        switch cameraAuthorizationStatus {
            
        case .authorized: return true
        case .restricted: return false
        case .denied: return false
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: AVMediaType.video, completionHandler: { (granted) in
            })
            
            return true
        }
    }
    
    class func checkMicPermission() -> Bool {

        var permissionCheck: Bool = false

        switch AVAudioSession.sharedInstance().recordPermission {
        case AVAudioSession.RecordPermission.granted:
            permissionCheck = true
        case AVAudioSession.RecordPermission.denied:
            permissionCheck = false
        case AVAudioSession.RecordPermission.undetermined:
            AVAudioSession.sharedInstance().requestRecordPermission({ (granted) in
                if granted {
                    permissionCheck = true
                } else {
                    permissionCheck = false
                }
            })
        default:
            break
        }

        return permissionCheck
    }
    
   class func toEnglishNumber(number: String) -> String {
        
//        var result:NSNumber = 0
//
//        let numberFormatter = NumberFormatter()
//        numberFormatter.locale = Locale(identifier: "EN")
//
//        if let finalText = numberFormatter.number(from: number) {
//
////            print("Intial text is: ", number)
////            print("Final text is: ", finalText)
//
//            result =  finalText
//        }
    
        return number//result.stringValue
    }
    
    
    class func isMicroPhonePermission () -> Bool {
    
        
        let AVAudioSessionPermission = AVAudioSession.sharedInstance().recordPermission
        
        switch AVAudioSessionPermission {
            
        case AVAudioSession.RecordPermission.granted: return true
            
        case AVAudioSession.RecordPermission.denied: return false
            
        case AVAudioSession.RecordPermission.undetermined : return false
            
        default:
            return false
        }
    }
    
    class func accessToPhotos() -> Bool {
        
        let status = PHPhotoLibrary.authorizationStatus()
        
        switch status {
            
        case .authorized: return true
        case .restricted: return false
            
        case .denied: return false
            
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization({ (newStatus) in
                if (newStatus == PHAuthorizationStatus.authorized) {}else {}
            })
            return true
            
        default:
            return false
        }
    }
    
   class func GetAttributedString(arrStrings : [String],arrColor : [UIColor], arrFont: [String] , arrSize: [CGFloat], arrNextLineCheck: [Bool]) -> NSMutableAttributedString {
        
        var attriString : NSMutableAttributedString?
        let combination = NSMutableAttributedString()
        
        for index in 0..<arrStrings.count {
            
            let yourAttributes = [NSAttributedString.Key.foregroundColor: arrColor[index], NSAttributedString.Key.font:UIFont.init(name: arrFont[index], size: arrSize[index])] as [AnyHashable : NSObject?]
            
            if arrNextLineCheck[index] == true {
                
                attriString = NSMutableAttributedString(string:"\n\(arrStrings[index])" , attributes: yourAttributes as! [NSAttributedString.Key : Any])
                
            }else{
                
                attriString = NSMutableAttributedString(string:" \(arrStrings[index])"  , attributes: yourAttributes as! [NSAttributedString.Key : Any]) }
                combination.append(attriString!)
        }
    
        return combination
    }
    
    class func GetAttributedStringWithUnderline(text:String,underlineText:String) -> NSMutableAttributedString {
       
//        let _: UIColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.5019607843, green: 0.5019607843, blue: 0.5019607843, alpha: 0.77)

        
        let rangeSignUp = NSString(string: text).range(of: underlineText, options: String.CompareOptions.caseInsensitive)
        let rangeFull = NSString(string: text).range(of: text, options: String.CompareOptions.caseInsensitive)
        
        
        let messageAtributes:[NSAttributedString.Key : Any]  = [
            NSAttributedString.Key.foregroundColor: AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.5019607843, green: 0.5019607843, blue: 0.5019607843, alpha: 0.77),
        ]
        
        let underLineColor: UIColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        let underLineStyle = NSUnderlineStyle.single.rawValue
        let underlineAtributes:[NSAttributedString.Key : Any]  = [
            NSAttributedString.Key.foregroundColor: underLineColor,
            NSAttributedString.Key.underlineStyle: underLineStyle,
            NSAttributedString.Key.underlineColor: underLineColor
        ]
        
        
        let attrStr = NSMutableAttributedString.init(string:text)
        attrStr.addAttributes(messageAtributes,range: rangeFull)
        attrStr.addAttributes(underlineAtributes,range: rangeSignUp) // for swift 4 -> Change thick to styleThick
//        let attriString = NSMutableAttributedString(string: text, attributes: messageAtributes)
////        attriString.append(NSAttributedString(string: underlineText, attributes: underlineAtributes))
//        attriString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
//                    NSRange.init(location: 0, length: 18));
            
        return attrStr//NSAttributedString(string: text, attributes: labelAtributes)
//    }
        
//         for index in 0..<arrStrings.count {
//
//             var yourAttributes:[NSAttributedString.Key : Any] = [NSAttributedString.Key.foregroundColor: arrColor[index], NSAttributedString.Key.font:UIFont.init(name: arrFont[index], size: arrSize[index])]
//
//             var atributes:[NSAttributedString.Key : Any] = [
//                NSAttributedString.Key.foregroundColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//             ]
////
////
//             if (arrUnderline[index] == true){
//
//                 yourAttributes = atributes
//
//             }
//
//             if arrNextLineCheck[index] == true {
//
//                 attriString = NSMutableAttributedString(string:"\n\(arrStrings[index])" , attributes: yourAttributes)
//
//             } else {
//
//                 attriString = NSMutableAttributedString(string:" \(arrStrings[index])"  , attributes: yourAttributes)
//
//             }
//
////             if (arrUnderline[index] == true){
////
////                 yourAttributes = labelAtributes
////                 let underlineAttributes = [
////                    NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue,
////                    NSAttributedString.Key.underlineColor: UIColor.orange
////                 ] as [NSAttributedString.Key : Any]
////                 let underlineAttributedString = NSMutableAttributedString(string: "\(arrStrings[index])", attributes: underlineAttributes)
////
////                 attriString = underlineAttributes
////
////                 let underLineColor: UIColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//.lightGray
////                 let underLineStyle = NSUnderlineStyle.single.rawValue
////
////                 attriString = NSMutableAttributedString(string:" \(arrStrings[index])"  , attributes: [NSAttributedString.Key.foregroundColor: underLineColor, NSAttributedString.Key.font:UIFont.init(name: arrFont[index], size: arrSize[index]),NSAttributedString.Key.underlineStyle: underLineStyle,NSAttributedString.Key.underlineColor: underLineColor])
//
////             }
//
//                 combination.append(attriString!)
//         }
     
//         return combination
     }
    
    class func imageWithView(view: UIView) -> UIImage {
        
        UIGraphicsBeginImageContextWithOptions(view.bounds.size, false, 0.0)
        view.drawHierarchy(in: view.bounds, afterScreenUpdates: true)
        let img = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return img!
    }
    
    
    class func convertArrayIntoJson(array: [String]?) -> String? {
        
        do {
            
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            // string = string.replacingOccurrences(of: " ", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
    

}



public extension UIAlertController {

    func setMessageAlignment(_ alignment : NSTextAlignment) {
        let paragraphStyle = NSParagraphStyle.default.mutableCopy() as! NSMutableParagraphStyle
        paragraphStyle.alignment = alignment

        let messageText = NSMutableAttributedString(
            string: self.message ?? "",
            attributes: [
                NSAttributedString.Key.paragraphStyle: paragraphStyle,
                NSAttributedString.Key.font: UIFont.systemFont(ofSize: 12),
                NSAttributedString.Key.foregroundColor: AppMode.isDarkMode ? UIColor.white : UIColor.black
            ]
        )

        self.setValue(messageText, forKey: "attributedMessage")
    }
    
    //MARK: - Get Attributed String
    class func GetAttributedString(arrStrings : [String],arrColor : [UIColor], arrFont: [String] , arrSize: [CGFloat], arrNextLineCheck: [Bool],lineSpacing: CGFloat = 8.0) -> NSMutableAttributedString {
        
        var attriString : NSMutableAttributedString?
        let combination = NSMutableAttributedString()
        let paragraphStyle = NSMutableParagraphStyle()
        
        paragraphStyle.lineSpacing = lineSpacing // Whatever line spacing you want in points
        
        for index in 0..<arrStrings.count {
      
            
            let yourAttributes = [NSAttributedString.Key.foregroundColor: arrColor[index], NSAttributedString.Key.font:UIFont.init(name: arrFont[index], size: arrSize[index])]
            
            if arrNextLineCheck[index] == true {
                
                attriString = NSMutableAttributedString(string:"\n\(arrStrings[index])" , attributes: yourAttributes as [NSAttributedString.Key : Any] )
    
                
            }else{
        
                // *** Apply attribute to string ***
                
                attriString = NSMutableAttributedString(string:" \(arrStrings[index])"  , attributes: yourAttributes as [NSAttributedString.Key : Any])
         
            }
            
            attriString?.addAttribute(NSAttributedString.Key.paragraphStyle, value:paragraphStyle, range:NSMakeRange(0, /attriString?.length))
            
            combination.append(attriString!)
        }
        
        return combination
    }
}
