//
//  extensions.swift
//  Grintafy
//
//  Created by Sierra 4 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import UIKit
import AVFoundation
//import Branch
import BranchSDK
import IBAnimatable

typealias UnixTime = Int

func += <KeyType, ValueType> ( left: inout Dictionary<KeyType, ValueType>, right: Dictionary<KeyType, ValueType>) {
    for (k, v) in right {
        left.updateValue(v, forKey: k)
    }
}

extension String {
    func NSRangeFromRange(range: Range<String.Index>) -> NSRange {
        let utf16view = self.utf16
        let from = String.UTF16View.Index(range.lowerBound, within: utf16view)
        let to = String.UTF16View.Index(range.upperBound, within: utf16view)
        return NSMakeRange(utf16view.distance(from: utf16view.startIndex, to: from!),
                           utf16view.distance(from: from!, to: to!))
    }
    
    mutating func dropTrailingNonAlphaNumericCharacters() {
        var nonAlphaNumericCharacters = NSCharacterSet.alphanumerics.inverted
        nonAlphaNumericCharacters.remove(Unicode.Scalar("_"))
        let characterArray = components(separatedBy: nonAlphaNumericCharacters)
        if let first = characterArray.first {
            self = first
        }
    }
}

extension UITextView {
    
    func resolveHashTags2(forceDarkMode:Bool = false) {
        
        let mention = "mention"
        let hashTag = "hash"
        
        let hashtags = self.text.tokens(matchedWith: HashtagTokenizer())
        let mentions = self.text.tokens(matchedWith: MentionsTokenizer())
        
        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = L102Language.isRTL ? .right : .left
            
        // turn string in to NSString
        //        let nsText = NSString(string: self.text)
        //        let attributedString = attributedText.mutableCopy() as! NSMutableAttributedString
        // you can staple URLs onto attributed strings
        let attrString = NSMutableAttributedString(string: self.text, attributes: [NSAttributedString.Key.font:R.font.circularStdMedium(size: 16.0),NSAttributedString.Key.foregroundColor:forceDarkMode ? UIColor.white : (AppMode.isDarkMode ? UIColor.white : UIColor.black),.paragraphStyle: paragraph])
        
        //            attrString.setAttributedString(self.attributedText)
        //        attributedString.addAttribute(NSAttributedString.Key.link, value: "\(schemeMatch):\(escapedString)", range: text.NSRangeFromRange(range: matchRange))
        // tag each word if it has a hashtag
        for word in hashtags {
            
            var wordWithTagRemoved = String(word.text.dropFirst())
            // Drop any trailing punctuation
            wordWithTagRemoved.dropTrailingNonAlphaNumericCharacters()
            
            let escapedString = wordWithTagRemoved.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
            
            attrString.addAttribute(NSAttributedString.Key.link, value: "\(hashTag):\(String(describing: ^escapedString))", range: self.text.NSRangeFromRange(range: word.range))
            
        }
        
        
        for word in mentions {
            
            var wordWithTagRemoved = String(word.text.dropFirst())
            // Drop any trailing punctuation
            wordWithTagRemoved.dropTrailingNonAlphaNumericCharacters()
            let escapedString = wordWithTagRemoved.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
            
            attrString.addAttribute(.link, value: "\(mention):\(String(describing: ^escapedString))", range: NSRange(word.range, in: self.text))
            
        }
        
        // we're used to textView.text
        // but here we use textView.attributedText
        // again, this will also wipe out any fonts and colors from the storyboard,
        // so remember to re-add them in the attrs dictionary above
        
        var previouslySelectedCursorPosition = self.selectedTextRange
        
//        debugPrint(attrString)
        self.attributedText = attrString
        
        self.selectedTextRange = previouslySelectedCursorPosition
    }
    
    
    public func resolveHashTags(possibleUserDisplayNames:[String]? = nil) {
        
        let schemeMap = [
            "#":"hash",
            "@":"mention"
        ]
        
        // Separate the string into individual words.
        // Whitespace is used as the word boundary.
        // You might see word boundaries at special characters, like before a period.
        // But we need to be careful to retain the # or @ characters.
        let words = self.text.components(separatedBy: NSCharacterSet.whitespacesAndNewlines)
        let attributedString = attributedText.mutableCopy() as! NSMutableAttributedString
        
        // keep track of where we are as we interate through the string.
        // otherwise, a string like "#test #test" will only highlight the first one.
        var bookmark = text.startIndex
        
        // Iterate over each word.
        // So far each word will look like:
        // - I
        // - visited
        // - #123abc.go!
        // The last word is a hashtag of #123abc
        // Use the following hashtag rules:
        // - Include the hashtag # in the URL
        // - Only include alphanumeric characters.  Special chars and anything after are chopped off.
        // - Hashtags can start with numbers.  But the whole thing can't be a number (#123abc is ok, #123 is not)
        for word in words {
            
            var scheme:String? = nil
            
            if word.hasPrefix("#") {
                scheme = schemeMap["#"]
            } else if word.hasPrefix("@") {
                scheme = schemeMap["@"]
            }
            
            // Drop the # or @
            var wordWithTagRemoved = String(word.dropFirst())
            
            // Drop any trailing punctuation
            wordWithTagRemoved.dropTrailingNonAlphaNumericCharacters()
            
            // Make sure we still have a valid word (i.e. not just '#' or '@' by itself, not #100)
            guard let schemeMatch = scheme, Int(wordWithTagRemoved) == nil && !wordWithTagRemoved.isEmpty
            else { continue }
            
            let remainingRange = Range(uncheckedBounds: (bookmark,text.endIndex))
            
//            debugPrint("Word->",word)
            // URL syntax is http://123abc
            
            // Replace custom scheme with something like hash://123abc
            // URLs actually don't need the forward slashes, so it becomes hash:123abc
            // Custom scheme for @mentions looks like mention:123abc
            // As with any URL, the string will have a blue color and is clickable
            
            if let matchRange = text.range(of: word, options: .literal, range: remainingRange),
               let escapedString = wordWithTagRemoved.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
                debugPrint("Escaped->",escapedString)
                attributedString.addAttribute(NSAttributedString.Key.link, value: "\(schemeMatch):\(escapedString)", range: text.NSRangeFromRange(range: matchRange))
            }
            
            // just cycled through a word. Move the bookmark forward by the length of the word plus a space
            bookmark = text.index(bookmark, offsetBy: word.count)
        }
        
//        debugPrint(attributedString)
        self.attributedText = attributedString
    }
    
    func convertHashtags(text:String){
        let attrString = NSMutableAttributedString(string: text)
        attrString.beginEditing()
        // match all hashtags
        do {
            // Find all the hashtags in our string
            let regex = try NSRegularExpression(pattern: "(?:\\s|^)(#(?:[a-zA-Z].*?|\\d+[a-zA-Z]+.*?))\\b", options: NSRegularExpression.Options.anchorsMatchLines)
            let results = regex.matches(in: text,
                                        options: NSRegularExpression.MatchingOptions.withoutAnchoringBounds, range: NSMakeRange(0, text.count))
            let array = results.map { (text as NSString).substring(with: $0.range) }
            for hashtag in array {
                // get range of the hashtag in the main string
                let range = (attrString.string as NSString).range(of: hashtag)
                // add a colour to the hashtag
                attrString.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.red , range: range)
            }
            attrString.endEditing()
        }
        catch {
            attrString.endEditing()
        }
        self.attributedText = attrString
    }
}


extension UIImage {
    func flipHorizontally() -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(self.size, true, self.scale)
        let context = UIGraphicsGetCurrentContext()!
        
        context.translateBy(x: self.size.width/2, y: self.size.height/2)
        context.scaleBy(x: -1.0, y: 1.0)
        context.translateBy(x: -self.size.width/2, y: -self.size.height/2)
        
        self.draw(in: CGRect(x: 0, y: 0, width: self.size.width, height: self.size.height))
        
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage
    }

    func imageWithColor(color1: UIColor) -> UIImage {
           UIGraphicsBeginImageContextWithOptions(self.size, false, self.scale)
           color1.setFill()

           let context = UIGraphicsGetCurrentContext()
           context?.translateBy(x: 0, y: self.size.height)
           context?.scaleBy(x: 1.0, y: -1.0)
           context?.setBlendMode(CGBlendMode.normal)

           let rect = CGRect(origin: .zero, size: CGSize(width: self.size.width, height: self.size.height))
           context?.clip(to: rect, mask: self.cgImage!)
           context?.fill(rect)

           let newImage = UIGraphicsGetImageFromCurrentImageContext()
           UIGraphicsEndImageContext()

           return newImage!
       }

    func imageByApplyingMaskingBezierPath(_ path: UIBezierPath, _ pathFrame: CGRect) -> UIImage {
        
        UIGraphicsBeginImageContext(self.size)
        let context = UIGraphicsGetCurrentContext()!
        
        context.addPath(path.cgPath)
        context.clip()
        draw(in: CGRect(x: 0, y: 0, width: self.size.width, height: self.size.height))
        
        let maskedImage = UIGraphicsGetImageFromCurrentImageContext()!
        
        UIGraphicsEndImageContext()
        
        return maskedImage
    }  

}

extension GMSMapView {
    func enableTheme() {
        do {
            if let styleURL = Bundle.main.url(forResource: "MapJson", withExtension: "json") {
                mapStyle = try GMSMapStyle(contentsOfFileURL: styleURL)
            } else {
                debugPrint("Unable to find style.json")
            }
        } catch {
            debugPrint("One or more of the map styles failed to load. \(error)")
        }
    }
}

extension UnixTime {
    
    private func formatType(form: String) -> DateFormatter {
        
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US")
        dateFormatter.dateFormat = form
        return dateFormatter
    }
    
    var dateFull: Date {
        
        return Date(timeIntervalSince1970: Double(self / 1000))
    }
    
    var toHour: String {
        
        return formatType(form: "HH:mm").string(from: dateFull)
    }
    
    var toDay: String {
        
        return formatType(form: "dd MMM").string(from: dateFull)
    }
    
    var toDayFullDate: String {
        
        return formatType(form: "dd MMMM YYYY").string(from: dateFull)
    }
    
}

///MARK: - Date extension
extension Date{
    
    public func toString(format:String, locale:String = "en_US")-> String{
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format  //Your New Date format as per requirement change it own
        dateFormatter.locale = Locale(identifier: locale)
        let newDate = dateFormatter.string(from: self)
        return newDate
        
    }
    
    var millisecondsSince1970: Double {
        return ((self.timeIntervalSince1970 * 1000.0).rounded()).abs
    }
    
    var isTimeLessThan12Noon: Bool {
        let calendar = Calendar.current
        var dateComponents = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: self)
        dateComponents.hour = 12
        dateComponents.minute = 0
        dateComponents.second = 0
        guard let newDate = calendar.date(from: dateComponents) else { return false }
        let status = self < newDate
        return status
    }
    
    func dateOfYearsGap(years: Int) -> Date? {
        return Calendar.current.date(byAdding: .year, value: years, to: self)
    }
    
    //date to string
    func dateToString(format:String)->String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format  //Your New Date format as per requirement change it own
        dateFormatter.locale = Locale(identifier: "en_US")
        let newDate = dateFormatter.string(from: self)
        return newDate
    }
    
    func dateToStringArabic(format:String) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format  //Your New Date format as per requirement change it own
        dateFormatter.locale = Locale(identifier: Keys.localeAr.rawValue)
        let newDate = dateFormatter.string(from: self)
        return newDate
    }
    
    func string(_ format: String, locale: String? = nil) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        if let locale = locale {
            dateFormatter.locale = Locale(identifier: locale)
        }
        else {
            let localeShouldbe = L102Language.isRTL ? Keys.localeAr.locale : Keys.localeEN.locale
            dateFormatter.locale = localeShouldbe
        }
        let newDate = dateFormatter.string(from: self)
        return newDate
    }
    
    func dateToStringWithLocale(format:String , locale : String = "en_US")->String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format  //Your New Date format as per requirement change it own
        dateFormatter.locale = Locale(identifier: locale)
        
        let newDate = dateFormatter.string(from: self)
        return newDate
    }
    
    //Calculate Age
    
    var yearDifference: Int {
        let myDOB = Calendar.current.date(from: DateComponents(year: self.year, month: self.month, day: self.day))!
        return Calendar.current.dateComponents([.year], from: myDOB, to: Date()).year!
    }
    
    var monthDifference:Int{
        let myDOB = Calendar.current.date(from: DateComponents(year: self.year, month: self.month, day: self.day))!
        return Calendar.current.dateComponents([.month], from: myDOB, to: Date()).month!
    }
    
    var age: Int {
        return Calendar.current.dateComponents([.year], from: self, to: Date()).year!
    }
    
    public func timeElapsed() -> String {
        
        let date = Date()
        let calendar = Calendar.autoupdatingCurrent
        let components = (calendar as NSCalendar).components([.year, .month, .day, .hour, .minute, .second], from: self, to: date, options: [])
        var str: String
        
        if components.year! >= 1 {
            components.year == 1 ? (str = "year".localized) : (str = "years".localized)
            return "\(components.year!) \(str) \("ago".localized)"
        } else if components.month! >= 1 {
            components.month == 1 ? (str = "month".localized) : (str = "months".localized)
            return "\(components.month!) \(str) \("ago".localized)"
        } else if components.day! >= 1 {
            components.day == 1 ? (str = "day".localized) : (str = "days".localized)
            return "\(components.day!) \(str) \("ago".localized)"
        } else if components.hour! >= 1 {
            components.hour == 1 ? (str = "hour".localized) : (str = "hours".localized)
            return "\(components.hour!) \(str) \("ago".localized)"
        } else if components.minute! >= 1 {
            components.minute == 1 ? (str = "minute".localized) : (str = "minutes".localized)
            return "\(components.minute!) \(str) \("ago".localized)"
        } else if components.second! >= 1 {
            components.second == 1 ? (str = "second".localized) : (str = "seconds".localized)
            return "\(components.second!) \(str) \("ago".localized)"
        } else {
            return "Just now".localized
        }
    }
    
    public func timeElapsedAr() -> String {
        let date = Date()
        let calendar = Calendar.autoupdatingCurrent
        let components = (calendar as NSCalendar).components([.year, .month, .day, .hour, .minute, .second], from: self, to: date, options: [])
        var str: String
        
        if components.year! >= 1 {
            components.year == 1 ? (str = "year".localized) : (str = "years".localized)
            return "\(components.year!) \(str)"
        } else if components.month! >= 1 {
            components.month == 1 ? (str = "month".localized) : (str = "months".localized)
            return "\(components.month!) \(str)"
        } else if components.day! >= 1 {
            components.day == 1 ? (str = "day".localized) : (str = "days".localized)
            return "\(components.day!) \(str)"
        } else if components.hour! >= 1 {
            components.hour == 1 ? (str = "hour".localized) : (str = "hours".localized)
            return "\(components.hour!) \(str)"
        } else if components.minute! >= 1 {
            components.minute == 1 ? (str = "minute".localized) : (str = "minutes".localized)
            return "\(components.minute!) \(str)"
        } else if components.second! >= 1 {
            components.second == 1 ? (str = "second".localized) : (str = "seconds".localized)
            return "\(components.second!) \(str)"
        } else {
            return "Just now".localized
        }
    }
}

//MARK: - String extension
import EZSwiftExtensions
extension String {
    
    //string to date
    func stringToDate(format:String)->Date {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US")
        dateFormatter.dateFormat = format //Your date format
        let date1 = dateFormatter.date(from: String(self)) //according to date format your date string
        return date1 ?? Date()
    }
    
    func dateFromMiliseconds() -> Date {
        guard let miliScnd = Double(String(self)) else {return Date() }
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval(miliScnd/1000))
        return dateVar
    }
    
    func stringToFullDateFormat() -> Date {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'" //Your date format
        let date1 = dateFormatter.date(from: String(self)) //according to date format your date string
        return date1 ?? Date()
    }
    
    func stringToFullDateFormatForChat(locale:String = "en_US")->Date {
        
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: locale)
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'" //Your date format
        let date1 = dateFormatter.date(from: String(self)) //according to date format your date string
        return date1 ?? Date()
    }
    
    //string to date
    func stringToDateWithFormat(format:String)->Date {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format //Your date format
        dateFormatter.locale = Locale(identifier: "en_US")
        let date1 = dateFormatter.date(from: String(self)) //according to date format your date string
        return date1 ?? Date()
    }
    
    //string to date
    func stringToDateWithFormatWithLocale(format:String , locale : String = "en_US")->Date {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format //Your date format
        dateFormatter.locale = Locale(identifier: locale)
        let date1 = dateFormatter.date(from: String(self)) //according to date format your date string
        return date1 ?? Date()
    }
    
    func miliSecondToDateString(format: String) -> String{
        
        guard let miliScnd = Double(String(self)) else {return ""}
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval(miliScnd/1000))
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale(identifier: "en_US")
        return dateFormatter.string(from: dateVar)
    }
    
    func stringToDateWithFormatArabic(format:String)->Date {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format //Your date format
        dateFormatter.locale = Locale(identifier: "ar_AE")
        let date1 = dateFormatter.date(from: String(self)) //according to date format your date string
        return date1 ?? Date()
    }
    
    func miliSecondToDateStringWithLocale(format: String , locale : String) -> String{
        
        guard let miliScnd = Double(String(self)) else {return ""}
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval(miliScnd/1000))
        //Date.init(NSTimeIntervalSince1970: TimeInterval(miliScnd/1000))
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale(identifier: locale)
        return dateFormatter.string(from: dateVar)
    }
    
    //string to date
    func stringToDateWithFormatWithLocaleAndTimeZone(format:String , locale : String = "en_US")->Date {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format //Your date format
        dateFormatter.locale = Locale(identifier: locale)
        let date1 = dateFormatter.date(from: String(self)) //according to date format your date string
        return date1 ?? Date()
    }
    
    func stringToDateWithFormatWithLocaleAndTimeZone1(
        format: String,
        locale: String = "en_US"
    ) -> Date {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale(identifier: locale)
        dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)   // ⬅️ Important for Z/UTC
        return dateFormatter.date(from: self) ?? Date()
    }
    
    
    func getPlayerPositionCode () -> String {
        
        let arrString : [String?] = self.components(separatedBy: " ")
        
        var finalCode : String = ""
        
        for str in arrString {
            
            let str1 = str!.first?.toString
            
            finalCode.append(^str1)
        }
        
        return finalCode
        
    }
    
    func localizeWithFormat(arguments: CVarArg...) -> String{
        return String(format: self.localized, arguments: arguments)
    }
    
    
    //    // Localised String
    var localized: String {
        return NSLocalizedString(self, comment:"")
    }
    
    // Trim String
    func trim() -> String {
        return self.trimmingCharacters(in: NSCharacterSet.whitespacesAndNewlines)
    }
    
    func capitalizingFirstLetter() -> String {
        
        let first = String(self.prefix(1)).capitalized
        let other = String(self.dropFirst()).lowercased()
        return first + other
    }
    
    func alert(title: String?, options: String..., completion: @escaping (_ returnedString: String) -> ()) {
        let alert = UIAlertController(title: title, message: self, preferredStyle: .alert)
        for obj in options {
            alert.addAction(UIAlertAction(title: obj, style: .default, handler: { (_) in
                completion(obj)
            }))
        }
        alert.overrideUserInterfaceStyle = AppMode.isDarkMode ? .dark : .light

        ez.topMostVC?.presentVC(alert)
    }
    
    mutating func capitalizeFirstLetter() {
        self = self.capitalizingFirstLetter()
    }
    
    var CGFloatValue: CGFloat {
        return ^CGFloat(^self.toDouble())
    }
    
    var darkThemeURL: URL? {
        let style = "&maptype=roadmap&style=element:geometry%7Ccolor:0x212121&style=element:labels.icon%7Cvisibility:off&style=element:labels.text.fill%7Ccolor:0x757575&style=element:labels.text.stroke%7Ccolor:0x212121&style=feature:administrative%7Celement:geometry%7Ccolor:0x757575&style=feature:administrative.country%7Celement:labels.text.fill%7Ccolor:0x9e9e9e&style=feature:administrative.land_parcel%7Cvisibility:off&style=feature:administrative.locality%7Celement:labels.text.fill%7Ccolor:0xbdbdbd&style=feature:poi%7Celement:labels.text.fill%7Ccolor:0x757575&style=feature:poi.park%7Celement:geometry%7Ccolor:0x181818&style=feature:poi.park%7Celement:labels.text.fill%7Ccolor:0x616161&style=feature:poi.park%7Celement:labels.text.stroke%7Ccolor:0x1b1b1b&style=feature:road%7Celement:geometry.fill%7Ccolor:0x2c2c2c&style=feature:road%7Celement:labels.text.fill%7Ccolor:0x8a8a8a&style=feature:road.arterial%7Celement:geometry%7Ccolor:0x373737&style=feature:road.highway%7Celement:geometry%7Ccolor:0x3c3c3c&style=feature:road.highway.controlled_access%7Celement:geometry%7Ccolor:0x4e4e4e&style=feature:road.local%7Celement:labels.text.fill%7Ccolor:0x616161&style=feature:transit%7Celement:labels.text.fill%7Ccolor:0x757575&style=feature:water%7Celement:geometry%7Ccolor:0x000000&style=feature:water%7Celement:labels.text.fill%7Ccolor:0x3d3d3d&size=480x360"
        let url = (self.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)! + style).url
        return url
    }
    
    var mapURL: URL? {
        return (self + "&size=480x360").addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)?.url
    }
}


extension String {
    var isMe: Bool {
        return Utility.shared.isMe(self)
    }
    
    var avoidArabicIssue: String {
        return ["\u{200E}", self].joined()
    }
    
    var isAlphanumeric: Bool {
        return !isEmpty && range(of: "[^a-zA-Z0-9]", options: .regularExpression) == nil
    }
    
    var usernameFormat: String {
        return ["@", self].joined()
    }
    
    //    var url: URL? {
    //        return URL(string: self)
    //    }
    
    var oneDecimalPlace: String {
        return String(format: "%.1f", ^self.toDouble())
    }
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = self
        return formatter
    }
    func date(_ format: String) -> Date? {
        let formatter = format.dateFormatter
        return formatter.date(from: self)
    }
    
}

extension Double {
    var oneDecimalPlace: String {
        return String(format: "%.1f", self)
    }
}

extension Double{
    var ratingMultiplyTwenty:String{
        return String(Int(self * 20))
    }
}

extension String {
    func findMentionText() -> [String] {
        var arr_hasStrings:[String] = []
        let regex = try? NSRegularExpression(pattern: "(#[a-zA-Z0-9_\\p{Arabic}\\p{N}]*)", options: [])
        if let matches = regex?.matches(in: self, options:[], range:NSMakeRange(0, self.count)) {
            for match in matches {
                arr_hasStrings.append(NSString(string: self).substring(with: NSRange(location:match.range.location, length: match.range.length )))
            }
        }
        return arr_hasStrings
    }
}

import SDWebImage
extension UIImageView {
    func updateProfileImage(_ strUrl: String?) {
        
        
        self.loadImageWithUrl(with: strUrl?.url, placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
        
        //        self.loadImageWithUrl(with: strUrl?.url, placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, progress: nil, completed: nil)
    }
    
    func setImage(_ strUrl: String?, completed: SDExternalCompletionBlock? = nil,placeHolderImage:UIImage? = #imageLiteral(resourceName: "ic_place_holder")) {
        loadImageWithUrl(with: strUrl?.url, placeholderImage: placeHolderImage, options: .highPriority, completed: completed)
    }
}

extension UIPickerView {
    
    func addKeyboardToolBar() {
        
        
        let toolBar = UIToolbar()
        toolBar.barStyle = UIBarStyle.default
        toolBar.isTranslucent = true
        toolBar.tintColor = UIColor(red: 76/255, green: 217/255, blue: 100/255, alpha: 1)
        toolBar.sizeToFit()
        
        
        let doneButton = UIBarButtonItem(title: "Done", style: UIBarButtonItem.Style.plain, target: self, action: Selector(("donePicker")))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        let cancelButton = UIBarButtonItem(title: "Cancel", style: UIBarButtonItem.Style.plain, target: self, action: Selector(("donePicker")))
        toolBar.setItems([cancelButton, spaceButton, doneButton], animated: false)
        toolBar.isUserInteractionEnabled = true
    }
}

extension Int {
    
    func toString() -> String {
        
        let myString = String(self)
        return myString
    }
}


//MARK:- Render Image

public extension UIImage {
    
    convenience init(view: UIView) {
        
        UIGraphicsBeginImageContext(view.frame.size)
        view.layer.render(in: UIGraphicsGetCurrentContext()!)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        self.init(cgImage: (image?.cgImage)!)
    }
    
    convenience init?(color: UIColor, size: CGSize = CGSize(width: 1, height: 1)) {
        let rect = CGRect(origin: .zero, size: size)
        UIGraphicsBeginImageContextWithOptions(rect.size, false, 0.0)
        color.setFill()
        UIRectFill(rect)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        guard let cgImage = image?.cgImage else { return nil }
        self.init(cgImage: cgImage)
    }
    
}


extension Double {
    
    var clean: String {
        
        return self.truncatingRemainder(dividingBy: 1) == 0 ? String(format: "%.0f", self) : String(self)
    }
}


extension UITextView {
    
    func setPlaceholder(str: String, fontSize: CGFloat) {
        // Remove old placeholder (avoid duplicates)
        self.viewWithTag(222)?.removeFromSuperview()

        let placeholderLabel = UILabel()
        placeholderLabel.text = str
        placeholderLabel.font = UIFont(name: HelperNames.fontName.get(), size: fontSize)
        placeholderLabel.textColor = .lightGray
        placeholderLabel.numberOfLines = 0
        placeholderLabel.lineBreakMode = .byWordWrapping
        placeholderLabel.textAlignment = L102Language.isRTL ? .right : .left
        placeholderLabel.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        placeholderLabel.tag = 222

        let xPadding: CGFloat = 8
        let yPadding: CGFloat = (self.font?.pointSize ?? 14) / 2

        placeholderLabel.frame = CGRect(
            x: xPadding,
            y: yPadding,
            width: self.frame.size.width - (2 * xPadding),
            height: 30
        )

        placeholderLabel.isHidden = !self.text.isEmpty
        self.addSubview(placeholderLabel)
    }

    
    /*func setPlaceholder(str : String , fontSize : CGFloat) {
        
        let placeholderLabel = UILabel()
        placeholderLabel.text = str
        
        placeholderLabel.font =  UIFont(name: HelperNames.fontName.get(), size: fontSize)
        placeholderLabel.sizeToFit()
        placeholderLabel.tag = 222
        //        placeholderLabel.frame = CGRect(x: 5, y: (self.font?.pointSize)! / 2, width: Screen.WIDTH - 16 , height: 30)
        
        if fontSize == 16.0 {
            guard let point = (self.font?.pointSize) else {return}
            placeholderLabel.frame = CGRect(x: 5, y: (point/2) - 0, width: self.frame.size.width - 10 , height: 30)
            
        }else {
            
            guard let point = (self.font?.pointSize) else {return}
            placeholderLabel.frame.origin = CGPoint(x: 5, y: point / 2)
            placeholderLabel.frame = CGRect(x: 5, y: (point/2) - 4, width: self.frame.size.width - 10 , height: 30)
            
            //txtView Trailing + X point of PlaceholderFrame  + 2 pixel to make cursor before placeholder = 24+5 + 15
        }
        
        
        placeholderLabel.textAlignment = L102Language.isRTL ? .right : .left
        
        placeholderLabel.textColor = UIColor.lightGray
        placeholderLabel.isHidden = !self.text.isEmpty
        
        self.addSubview(placeholderLabel)
    }*/
    
    func checkPlaceholder() {
        
        let placeholderLabel = self.viewWithTag(222) as! UILabel
        placeholderLabel.isHidden = !self.text.isEmpty
    }
    
    //call from did layout, not for font size 16
    func updatePlaceholderFrame () {
        guard let placeholderLabel = self.viewWithTag(222) as? UILabel else {return}
        guard let point = (self.font?.pointSize) else {return}
        placeholderLabel.frame.origin = CGPoint(x: 5, y: point / 2)
        placeholderLabel.frame = CGRect(x: 5, y: (point/2) - 4, width: self.frame.size.width - 10 , height: 30)
    }
    
    func updatePlaceholderFrameForFont16 () {
        guard let placeholderLabel = self.viewWithTag(222) as? UILabel else {return}
        guard let point = (self.font?.pointSize) else {return}
        placeholderLabel.frame = CGRect(x: 5, y: (point/2) - 0, width: self.frame.size.width - 10 , height: 30)
    }
}

extension Date {
    
    var yesterday: Date {
        return Calendar.current.date(byAdding: .day, value: -1, to: noon)!
    }
    var tomorrow: Date {
        return Calendar.current.date(byAdding: .day, value: 1, to: noon)!
    }
    var noon: Date {
        return Calendar.current.date(bySettingHour: 12, minute: 0, second: 0, of: self)!
    }
    var month: Int {
        return Calendar.current.component(.month,  from: self)
    }
    var isLastDayOfMonth: Bool {
        return tomorrow.month != month
    }
    

}
extension UIApplication {
    class func topViewController(base: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let nav = base as? UINavigationController {
            return topViewController(base: nav.visibleViewController)
        }
        if let tab = base as? UITabBarController {
            if let selected = tab.selectedViewController {
                return topViewController(base: selected)
            }
        }
        if let presented = base?.presentedViewController {
            return topViewController(base: presented)
        }
        return base
    }
    
    func topMostViewController() -> UIViewController? {
        return self.keyWindow?.rootViewController?.topMostViewController()
    }
}

extension UIScreen {
    var safeAreaHeightTop: CGFloat {
        guard let window = UIApplication.shared.keyWindow else {return 0}
        let topPadding = window.safeAreaInsets.top
        return topPadding
    }
    
    var safeAreaHeightBottom: CGFloat {
        guard let window = UIApplication.shared.keyWindow else {return 0}
        let bottomPadding = window.safeAreaInsets.bottom
        return bottomPadding
    }
}

extension UIView {
    
    @IBInspectable var cornerRadius: CGFloat {
        get {
            return layer.cornerRadius
        }
        set {
            layer.cornerRadius = newValue
            clipsToBounds = true
        }
    }
    
    @IBInspectable var cornerRadiusCustom: CGFloat {
        get {
            return layer.cornerRadius
        }
        set {
            layer.cornerRadius = newValue
            clipsToBounds = true
        }
    }
    
    @IBInspectable var borderWidth: CGFloat {
        get {
            return layer.borderWidth
        }
        set {
            layer.borderWidth = newValue
        }
    }
    
    @IBInspectable var borderColor: UIColor? {
        get {
            return UIColor(cgColor: layer.borderColor!)
        }
        set {
            layer.borderColor = newValue?.cgColor
        }
    }
    
    @IBInspectable
    var shadowRadius: CGFloat {
        get {
            return layer.shadowRadius
        }
        set {
            layer.shadowRadius = newValue
        }
    }
    
    @IBInspectable
    var shadowOpacity: Float {
        get {
            return layer.shadowOpacity
        }
        set {
            layer.shadowOpacity = newValue
        }
    }
    
    @IBInspectable
    var shadowOffset: CGSize {
        get {
            return layer.shadowOffset
        }
        set {
            layer.shadowOffset = newValue
        }
    }
    
    @IBInspectable
    var shadowColor: UIColor? {
        get {
            if let color = layer.shadowColor {
                return UIColor(cgColor: color)
            }
            return nil
        }
        set {
            if let color = newValue {
                layer.shadowColor = color.cgColor
            } else {
                layer.shadowColor = nil
            }
        }
    }
}


extension Double {
    var cleanValue: String {
        return self.truncatingRemainder(dividingBy: 1.0) == 0 ? String(format: "%.0f", self) : String(self)
    }
}

extension Int64 {
    var toString: String { return String(self) }
}

extension UIImage {
    func saveToPhotoLibrary() {
        UIImageWriteToSavedPhotosAlbum(self, nil, nil, nil)
    }
    
    
}
extension UIColor {
    func image(_ size: CGSize = CGSize(width: 1, height: 1)) -> UIImage {
        return UIGraphicsImageRenderer(size: size).image { rendererContext in
            self.setFill()
            rendererContext.fill(CGRect(origin: .zero, size: size))
        }
    }
}

extension UIView {
    func addDashedBorder() -> CAShapeLayer {
        let color = UIColor.white.cgColor
        
        let shapeLayer:CAShapeLayer = CAShapeLayer()
        let frameSize = self.frame.size
        let shapeRect = CGRect(x: 0, y: 0, width: frameSize.width, height: frameSize.height)
        
        shapeLayer.bounds = shapeRect
        shapeLayer.position = CGPoint(x: frameSize.width/2, y: frameSize.height/2)
        shapeLayer.fillColor = UIColor.clear.cgColor
        shapeLayer.strokeColor = color
        shapeLayer.lineWidth = 1
        shapeLayer.lineJoin = CAShapeLayerLineJoin.round
        shapeLayer.lineDashPattern = [6,3]
        shapeLayer.path = UIBezierPath(roundedRect: shapeRect, cornerRadius: 5).cgPath
        
        self.layer.addSublayer(shapeLayer)
        
        return shapeLayer
    }
    func captureImage() -> UIImage? {
        
        UIGraphicsBeginImageContextWithOptions(bounds.size, isOpaque, 0.0)
        #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0).setFill()
        defer { UIGraphicsEndImageContext() }
        if let context = UIGraphicsGetCurrentContext() {
            layer.render(in: context)
            let image = UIGraphicsGetImageFromCurrentImageContext()
            return image
        }
        return nil
    }
}

extension UICollectionView {
    //pass viewcontrollers view here
    func centerCellIndexPath(view: UIView?) -> IndexPath? {
        if let center = view?.convert(self.center, to: self), let centerIndexPath = self.indexPathForItem(at: center) {
            return centerIndexPath
        }
        return nil
    }
    
    func registerNibs(nibNames: [CellIdentifiers]) {
        for str in nibNames {
            let nib = UINib(nibName: str.rawValue, bundle: nil)
            register(nib, forCellWithReuseIdentifier: str.rawValue)
        }
    }
    
    func registerHeaderReusableNibs(nibNames: [CellIdentifiers]) {
        for str in nibNames {
            let nib = UINib(nibName: str.rawValue, bundle: nil)
            register(nib,
                     forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
                     withReuseIdentifier: str.rawValue)
        }
    }
    
    func registerFooterReusableNibs(nibNames: [CellIdentifiers]) {
        for str in nibNames {
            let nib = UINib(nibName: str.rawValue, bundle: nil)
            register(nib,
                     forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter,
                     withReuseIdentifier: str.rawValue)
        }
    }
    
    func registerHeaderReusableNibs(nibNames: [String]) {
        for str in nibNames {
            let nib = UINib(nibName: str, bundle: nil)
            register(nib,
                     forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
                     withReuseIdentifier: str)
        }
    }
    
}

extension UILabel {
    
    func underlineText() {
        if let text = self.text {
            let attributedString = NSMutableAttributedString(string: text)
            attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: text.count))
            self.attributedText = attributedString
        }
    }
    
    
    func addStrikethroughWithColor(_ color: UIColor, textColor: UIColor, font: UIFont) {
        guard let text = self.text else { return }
        
        let attributedString = NSMutableAttributedString(string: text)
        
        let range = NSRange(location: 0, length: attributedString.length)
        
        attributedString.addAttribute(.strikethroughStyle, value: 2, range: range)
        attributedString.addAttribute(.strikethroughColor, value: color, range: range)
        attributedString.addAttribute(.foregroundColor, value: textColor, range: range)
        attributedString.addAttribute(.font, value: font, range: range)
        
        self.attributedText = attributedString
    }
    
    func calculateMaxLines() -> Int {
        let maxSize = CGSize(width: frame.size.width, height: CGFloat(Float.infinity))
        let charSize = font.lineHeight
        let text = (self.text ?? "") as NSString
        let textSize = text.boundingRect(with: maxSize, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)
        let linesRoundedUp = Int(ceil(textSize.height/charSize))
        return linesRoundedUp
    }
    
    func setGrintafyPlusGradient(){
        self.textColor = UIColor.colorGrintafyPlusYellow
//        func getGradientLayer(bounds : CGRect) -> CAGradientLayer{
//            let gradient = CAGradientLayer()
//            gradient.frame = bounds
//            //order of gradient colors
//
//            gradient.colors = [UIColor(hexString: "#F9C924").cgColor,UIColor(hexString: "#E4AF18").cgColor,UIColor(hexString: "#FFF98C").cgColor,UIColor(hexString: "#FFD440").cgColor]
//            // start and end points
//            gradient.startPoint = CGPoint(x: 0.0, y: 0.5)
//            gradient.endPoint = CGPoint(x: 1.0, y: 0.5)
//            return gradient
//        }
//
//        func gradientColor(bounds: CGRect, gradientLayer :CAGradientLayer) -> UIColor? {
//            UIGraphicsBeginImageContext(gradientLayer.bounds.size)
//            //create UIImage by rendering gradient layer.
//            gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
//            let image = UIGraphicsGetImageFromCurrentImageContext()
//            UIGraphicsEndImageContext()
//            //get gradient UIcolor from gradient UIImage
//            return UIColor(patternImage: image!)
//        }
//
//        let gradient = getGradientLayer(bounds: self.bounds)
//        self.textColor = gradientColor(bounds: self.bounds, gradientLayer: gradient)
        
    }
    
    func setFormattedText(text: String, targetSubstring: String, color: UIColor, font: UIFont) {
        let attributedString = NSMutableAttributedString(string: text)
        let range = (text as NSString).range(of: targetSubstring)
        attributedString.addAttribute(.foregroundColor, value: color, range: range)
        attributedString.addAttribute(.font, value: font, range: range)
        self.attributedText = attributedString
    }
    
    
    func getGradientColor()-> UIColor?{
        
        func getGradientLayer(bounds : CGRect) -> CAGradientLayer{
            let gradient = CAGradientLayer()
            gradient.frame = bounds
            //order of gradient colors

            gradient.colors = [UIColor(hexString: "#F9C924").cgColor,UIColor(hexString: "#E4AF18").cgColor,UIColor(hexString: "#FFF98C").cgColor,UIColor(hexString: "#FFD440").cgColor]
            // start and end points
            gradient.startPoint = CGPoint(x: 0.0, y: 0.5)
            gradient.endPoint = CGPoint(x: 1.0, y: 0.5)
            return gradient
        }
        
        func gradientColor(bounds: CGRect, gradientLayer :CAGradientLayer) -> UIColor? {
            UIGraphicsBeginImageContext(gradientLayer.bounds.size)
            //create UIImage by rendering gradient layer.
            gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
            let image = UIGraphicsGetImageFromCurrentImageContext()
            UIGraphicsEndImageContext()
            //get gradient UIcolor from gradient UIImage
            return UIColor(patternImage: image!)
        }
        let gradient = getGradientLayer(bounds: self.bounds)
        return gradientColor(bounds: self.bounds, gradientLayer: gradient)
    }
}

extension AVPlayer {
    var isPlaying: Bool {
        return rate != 0 && error == nil
    }
}

extension Branch {
    class var instance:Branch {
        get {
            
            //            #if DEBUG
            //            Branch.setUseTestBranchKey(true)
            //            #endif
            return Branch.getInstance()
        }
    }
}

extension UIViewController {
    
    func addBottomView() {
        guard UIScreen.main.bounds.height >= 812 else { return }
        
        let height: CGFloat = 15.0 //keep same as bottom constraint
        let subView = UIView(frame: CGRect(x: 0, y: UIScreen.main.bounds.size.height - height, width: UIScreen.main.bounds.size.width, height: height))
        subView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) // Constants.greenThemeColor
        subView.layer.zPosition = 123321
        self.view.addSubview(subView)
    }
}


import FaveButton
import UIKit
import StoreKit

extension UIButton {
    
    func setGrintafyPlusColor(needShine:Bool = true){
        
        self.backgroundColor = Color.colorGrintafyPlusYellow
        self.setTitleColor(UIColor.black, for: .normal)
        self.borderColor = UIColor.clear
        
        if (needShine){
            self.layer.masksToBounds = false
            self.layer.shadowColor = UIColor(red: 1, green: 0.976, blue: 0.549, alpha: 1).cgColor
            self.layer.shadowOffset = CGSize(width: 0, height: 0)
            self.layer.shadowOpacity = 1
            self.layer.shadowRadius = 4
            
        }
    }
    
    func setGrintafyPlusWithBorder(){
        
        self.backgroundColor = UIColor.clear
        self.setTitleColor(Color.colorGrintafyPlusYellow, for: .normal)
        self.borderColor = Color.colorGrintafyPlusYellow
        
    }
    
    func setGrintafyPlusGradient(){
        
        self.backgroundColor = Color.colorGrintafyPlusYellow
        self.setTitleColor(UIColor.black, for: .normal)
        self.borderColor = UIColor.clear
        
//        func getGradientLayer(bounds : CGRect) -> CAGradientLayer{
//            let gradient = CAGradientLayer()
//            gradient.frame = bounds
//            //order of gradient colors
//            gradient.colors = [UIColor(hexString: "#F9C924").cgColor,UIColor(hexString: "#E4AF18").cgColor,UIColor(hexString: "#FFF98C").cgColor,UIColor(hexString: "#FFD440").cgColor]
//            // start and end points
//            gradient.startPoint = CGPoint(x: 0.0, y: 0.5)
//            gradient.endPoint = CGPoint(x: 1.0, y: 0.5)
//            return gradient
//        }
//
//        func gradientColor(bounds: CGRect, gradientLayer :CAGradientLayer) -> UIColor? {
//            UIGraphicsBeginImageContext(gradientLayer.bounds.size)
//            //create UIImage by rendering gradient layer.
//            gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
//            let image = UIGraphicsGetImageFromCurrentImageContext()
//            UIGraphicsEndImageContext()
//            //get gradient UIcolor from gradient UIImage
//            return UIColor(patternImage: image!)
//        }
//
//        let gradient = getGradientLayer(bounds: self.bounds)
//        self.backgroundColor = gradientColor(bounds: self.bounds, gradientLayer: gradient)
        
    }
    
    var favColors: [DotColors] {
        return  [
            DotColors(first: color(0x7DC2F4), second: color(0xE2264D)),
            DotColors(first: color(0xF8CC61), second: color(0x9BDFBA)),
            DotColors(first: color(0xAF90F4), second: color(0x90D1F9)),
            DotColors(first: color(0xE9A966), second: color(0xF8C852)),
            DotColors(first: color(0xF68FA7), second: color(0xF6A2B8))
        ]
    }
    
    func color(_ rgbColor: Int) -> UIColor{
        return UIColor(
            red:   CGFloat((rgbColor & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbColor & 0x00FF00) >> 8 ) / 255.0,
            blue:  CGFloat((rgbColor & 0x0000FF) >> 0 ) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    
    @IBInspectable
    open var exclusiveTouchEnabled : Bool {
        get {
            return self.isExclusiveTouch
        }
        set(value) {
            self.isExclusiveTouch = value
        }
    }
    
}

extension UITableView {
    
    func registerCell(_ nibname: String) {
        let nib = UINib(nibName: nibname, bundle: nil)
        register(nib, forCellReuseIdentifier: nibname)
    }
    
    
    func scrollToBottom(isAnimated:Bool = true){
        
        DispatchQueue.main.async {
            let indexPath = IndexPath(
                row: self.numberOfRows(inSection:  self.numberOfSections-1) - 1,
                section: self.numberOfSections - 1)
            if self.hasRowAtIndexPath(indexPath: indexPath) {
                self.scrollToRow(at: indexPath, at: .bottom, animated: isAnimated)
            }
        }
    }
    
    func scrollToTop(isAnimated:Bool = true) {
        
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: 0)
            if self.hasRowAtIndexPath(indexPath: indexPath) {
                self.scrollToRow(at: indexPath, at: .top, animated: isAnimated)
            }
        }
    }
    
    func hasRowAtIndexPath(indexPath: IndexPath) -> Bool {
        return indexPath.section < self.numberOfSections && indexPath.row < self.numberOfRows(inSection: indexPath.section)
    }
    
    
}


extension UIImage{
    //Draws the top indicator by making image with filling color
    class func drawTabBarIndicator(color: UIColor, size: CGSize, onTop: Bool) -> UIImage? {
        let indicatorHeight = size.height / 28
        let yPosition = onTop ? 0 : (size.height - indicatorHeight)
        
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        
        color.setFill()
        UIRectFill(CGRect(x: 0, y: yPosition, width: size.width, height: indicatorHeight))
        
        
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return image
    }
}

/**
 Custom UITabBarController class which draw line indicator
 with custom color above or below the selected tab bar item using
 selectionIndicatorImage property on the UITabBar class
 **/
@IBDesignable class KBTabBarViewController: UITabBarController {
    /*
     color of the indicator
     */
    //    @IBInspectable var indicatorColor: UIColor = #colorLiteral(red: 0.2980392157, green: 0.4078431373, blue: 0.2078431373, alpha: 1)
    @IBInspectable var indicatorColor: UIColor = .clear
    
    var slider: UIImageView!
    var imageSize: CGSize {
        guard let tabs = tabBar.items?.count else {
            return .zero
        }
        let imgSize = CGSize(width:UIScreen.main.bounds.size.width / CGFloat(tabs),
                             height: tabBar.frame.height)
        return imgSize
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        let indicatorImage = UIImage.drawTabBarIndicator(color: indicatorColor,
                                                         size: imageSize,
                                                         onTop: true)
        
        slider = UIImageView(frame: CGRect(origin: .zero, size: imageSize))
        slider.image = indicatorImage
        tabBar.addSubview(slider)
        
    }
    
    public func shiftTheSliderToIndex(_ newIndex: Int) {
        var index = newIndex
        if L102Language.isRTL {
            index = (^tabBar.items?.count - index - 1)
        }
        ez.runThisAfterDelay(seconds: 0.2) {
            let origin = CGPoint(x: (self.imageSize.width * CGFloat(index)), y: 0)
            let frame = CGRect(origin: origin, size: self.imageSize)
            UIView.animate(withDuration: 0.3) {
                self.slider?.frame = frame
            }
        }
    }
    
    //MARK:- View Controller Life Cycle
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        let origin = CGPoint(x: imageSize.width * CGFloat(selectedIndex), y: 0)
        let frame = CGRect(origin: origin, size: imageSize)
        print("tabbar item frame", frame)
        slider.frame = frame
    }
    
    override func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
        let index = tabBar.items?.firstIndex(of: item) ?? 0
        shiftTheSliderToIndex(index)
    }
}



extension NSObject{
    

    
    func fmGetDirectoryPathOf(folderName:String)->URL{
        
        let fileManager = FileManager.default
        // then lets create your document folder url
        var documentsDirectoryURL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        
        documentsDirectoryURL.appendPathComponent(folderName)
        
        print(documentsDirectoryURL)
        
        //if folder exists
        if fileManager.fileExists(atPath: documentsDirectoryURL.path) {
            
            //             print("The \(folderName) folder already exists")
            
            // if the file doesn't exist
        }else{
            
            do{
                
                //create taal folder
                try fileManager.createDirectory(at: documentsDirectoryURL, withIntermediateDirectories: true, attributes: nil)
                print("taal folder path:-",documentsDirectoryURL)
                
                return documentsDirectoryURL
                
                
            }catch let error{
                
                print(error)
                
            }
            
        }
        
        return documentsDirectoryURL
        
    }
    
    func fmFilePath(fileName:String,fromFolder:URL)->URL?{
        
        var filePath = fromFolder
        filePath.appendPathComponent(fileName)
        
        if FileManager.default.fileExists(atPath: filePath.path){
            
            return filePath
            
        }
        
        return nil
    }
    
    func fmSaveFileTo(fromLocation:URL,toLocation:URL){
        
        do {
            // after downloading your file you need to move it to your destination url
            try FileManager.default.moveItem(at: fromLocation, to: toLocation)
            print("File moved to documents folder")
            
        } catch let error as NSError {
            
            print(error.localizedDescription)
            
        }
        
    }
    
    //    func saveVideoData(data:Data,playerItem:CachingPlayerItem){
    //
    //        var path = ez.topMostVC?.fmGetDirectoryPathOf(folderName: "FeedVideos")
    //        print(path)
    //        path?.appendPathComponent(/playerItem.filename)
    //
    //        if let saveLocation = path {
    //
    //            do{
    //
    //                try data.write(to: saveLocation, options: .atomic)
    //
    //                print("Saved to \(path)÷")
    //
    //            }catch let error{
    //
    //            }
    //        }
    //
    //    }
}

extension UIView {
    
    
    func takeScreenshot() -> UIImage {
        
        // Begin context
        UIGraphicsBeginImageContextWithOptions(self.bounds.size, false, UIScreen.main.scale)
        
        // Draw view in that context
        drawHierarchy(in: self.bounds, afterScreenUpdates: true)
        
        // And finally, get image
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        if (image != nil)
        {
            return image!
        }
        return UIImage()
    }
}

extension UIStackView{
    
    @objc open override func layoutSubviews() {
        
        self.backgroundColor = UIColor.clear
        
    }
    
}

extension UIView{
    
    open override class func awakeFromNib() {
        
    }
    
}

extension UIImageView{
    
    func loadImageWithUrl(with:URL?,for:UIControl.State? = .none,placeholderImage:UIImage? = nil,options:SDWebImageOptions = .highPriority,completed:SDExternalCompletionBlock? = nil){
        
        if (self as? GrintafyPlayerCardImageView) != nil {
            (self as? GrintafyPlayerCardImageView)?.imageData = ImageSDData(url: with, placeHolderImage: placeholderImage, options: options, completed: completed)
            
        }else{
            self.sd_setImage(with: with, placeholderImage: placeholderImage, options: .highPriority, completed: completed)
        }
        
    }
    
    
    
}

extension UIImage {
    
    func isEqualToImage(_ image: UIImage) -> Bool {
        let data1 = self.pngData()
        let data2 = image.pngData()
        return data1 == data2
    }
    
}

extension UIImage {
    class func image(with color: UIColor) -> UIImage {
        let rect = CGRect(origin: CGPoint(x: 0, y:0), size: CGSize(width: 1, height: 1))
        UIGraphicsBeginImageContext(rect.size)
        let context = UIGraphicsGetCurrentContext()!

        context.setFillColor(color.cgColor)
        context.fill(rect)

        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        return image!
    }
    
    static func image(with color: UIColor, size: CGSize = CGSize(width: 1, height: 1)) -> UIImage {
           let rect = CGRect(origin: .zero, size: size)
           UIGraphicsBeginImageContextWithOptions(size, false, 0)
           color.setFill()
           UIRectFill(rect)
           let image = UIGraphicsGetImageFromCurrentImageContext()
           UIGraphicsEndImageContext()
           return image ?? UIImage()
       }
}

extension UITextField{
    @IBInspectable var placeHolderColor2: UIColor? {
        get {
            return self.placeHolderColor2
        }
        set {
            self.attributedPlaceholder = NSAttributedString(string:self.placeholder != nil ? self.placeholder! : "", attributes:[NSAttributedString.Key.foregroundColor: newValue!])
        }
    }
}

struct HashtagTokenizer: TokenizerType, DefaultTokenizerType {
    
    // start of token is identified by '#'
    func tokenCanStart(with scalar: UnicodeScalar) -> Bool {
        return scalar == UnicodeScalar(35) // ('35' is scalar value for the # character)
    }
    
    // all remaining characters must be letters
    public func tokenCanTake(_ scalar: UnicodeScalar) -> Bool {
       return Unicode.Scalar("_") == scalar || CharacterSet.letters.contains(scalar)
       // return CharacterSet.letters.contains(scalar)

    }
}

struct MentionsTokenizer: TokenizerType, DefaultTokenizerType {
    
    // start of token is identified by '#'
    func tokenCanStart(with scalar: UnicodeScalar) -> Bool {
        return scalar == UnicodeScalar(64) // ('35' is scalar value for the # character)
    }
    
    // all remaining characters must be letters
    public func tokenCanTake(_ scalar: UnicodeScalar) -> Bool {
        return CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789^&()!~`-=+-").contains(scalar)
    }
}

extension UIView {
    var firstResponder: UIView? {
        guard !isFirstResponder else { return self }
        return subviews.first(where: {$0.firstResponder != nil })
    }
}

extension UIView {
    var textFieldsInView: [UITextField] {
        return subviews
            .filter ({ !($0 is UITextField) })
            .reduce (( subviews.compactMap { $0 as? UITextField }), { summ, current in
                return summ + current.textFieldsInView
            })
    }
    var selectedTextField: UITextField? {
        return textFieldsInView.filter { $0.isFirstResponder }.first
    }
}

extension Double {
    func removeZerosFromEnd() -> String {
        let formatter = NumberFormatter()
        let number = NSNumber(value: self)
        formatter.locale = Locale(identifier: "en_US")
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 16 //maximum digits in Double after dot (maximum precision)
        return String(formatter.string(from: number) ?? "")
    }
}

extension UITapGestureRecognizer {
  
  func didTapAttributedTextInLabel(label: UILabel, inRange targetRange: NSRange) -> Bool {
    // Create instances of NSLayoutManager, NSTextContainer and NSTextStorage
    let layoutManager = NSLayoutManager()
    let textContainer = NSTextContainer(size: CGSize.zero)
    let textStorage = NSTextStorage(attributedString: label.attributedText!)
    
    // Configure layoutManager and textStorage
    layoutManager.addTextContainer(textContainer)
    textStorage.addLayoutManager(layoutManager)
    
    // Configure textContainer
    textContainer.lineFragmentPadding = 0.0
    textContainer.lineBreakMode = label.lineBreakMode
    textContainer.maximumNumberOfLines = label.numberOfLines
    let labelSize = label.bounds.size
    textContainer.size = labelSize
    
    // Find the tapped character location and compare it to the specified range
    let locationOfTouchInLabel = self.location(in: label)
    let textBoundingBox = layoutManager.usedRect(for: textContainer)
    let textContainerOffset = CGPoint(x:(labelSize.width - textBoundingBox.size.width) * 0.5 - textBoundingBox.origin.x,y:
      (labelSize.height - textBoundingBox.size.height) * 0.5 - textBoundingBox.origin.y);
    let locationOfTouchInTextContainer = CGPoint(x:locationOfTouchInLabel.x - textContainerOffset.x,y:
      locationOfTouchInLabel.y - textContainerOffset.y);
    let indexOfCharacter = layoutManager.characterIndex(for: locationOfTouchInTextContainer, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
    
    return NSLocationInRange(indexOfCharacter, targetRange)
  }
  
}

extension UIButton{
    
    func ownExclusiveTouch(delay:Double = 1.2){
        
        self.isUserInteractionEnabled = false
        ez.runThisAfterDelay(seconds: delay) {
            self.isUserInteractionEnabled = true
        }
        
    }
    
}
extension Calendar {

    func roundedDays(from a: Date, to b: Date) -> Int {
        let aymd = dateComponents([.year, .month, .day], from: a)
        let bymd = dateComponents([.year, .month, .day], from: b)
        let diff = dateComponents([.day], from: aymd, to: bymd).day!
        return diff
    }

}

protocol Blurable {
    func addBlur(_ alpha: CGFloat)
}

extension Blurable where Self: UIView {
    func addBlur(_ alpha: CGFloat = 1) {
        // create effect
        let effect = UIBlurEffect(style: .dark)
        let effectView = UIVisualEffectView(effect: effect)
        
        // set boundry and alpha
        effectView.frame = self.bounds
        effectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        effectView.alpha = alpha
        
        self.addSubview(effectView)
    }
}

extension UIImage {
    func blurImage() -> UIImage? {
        let context = CIContext(options: nil)
        let inputImage = CIImage(image: self)
        
        // Apply Gaussian blur filter with radius of 10
        let filter = CIFilter(name: "CIGaussianBlur", parameters: [kCIInputImageKey: inputImage!, kCIInputRadiusKey: 40.0])
        
        guard let outputImage = filter?.outputImage else { return nil }
        
        // Render the output image
        if let cgImage = context.createCGImage(outputImage, from: outputImage.extent) {
            return UIImage(cgImage: cgImage, scale: self.scale, orientation: self.imageOrientation)
        }
        
        return nil
    }
}
// Conformance
extension UISearchBar {
    func setPlaceholderColor(_ color: UIColor) {
        if let textFieldInsideSearchBar = self.value(forKey: "searchField") as? UITextField {
            let placeholderAttributes: [NSAttributedString.Key: Any] = [
                .foregroundColor: color,
            ]
            let attributedPlaceholder = NSAttributedString(string: self.placeholder ?? "", attributes: placeholderAttributes)
            textFieldInsideSearchBar.attributedPlaceholder = attributedPlaceholder
        }
    }
}

extension UIView: Blurable {}

extension UIViewController {
    func getTabBarController() -> UITabBarController? {
        if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
            return appDelegate.window?.rootViewController as? UITabBarController
        }
        return nil
    }
}

extension SKProduct {

    private static let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        return formatter
    }()
    
    private static let formatter2: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter
    }()

    var isFree: Bool {
        price == 0.00
    }

    var localizedPrice: String? {
        guard !isFree else {
            return nil
        }
        
        let formatter = SKProduct.formatter
        formatter.locale = priceLocale

        return formatter.string(from: price)
    }
    
    var localizedPrice2: String? {
        
        guard !isFree else {
            return nil
        }
        
        let formatter = SKProduct.formatter
        formatter.locale = priceLocale

        return formatter.string(from: price)
    }

}

extension SKProductDiscount {
    var localizedPrice: String? {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = priceLocale

        return price == 0 ? "Free".localized : formatter.string(from: price)
    }
}
