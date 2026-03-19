// Made by Samuel Beek (github.com/samuelbeek)

import RxSwift
import UIKit
/**
    Country object
    contains a name, iso country code and emoji, all strings.
*/
public struct CountryObj {
    
    /// Name of the country
    public let name : String
    
    public let nameArabic:String
    
    /// ISO country code of the country
    public let iso : String
    
    /// Emoji flag of the country
    public let emoji: String
    
   
    func getCountryLanguageInputHanlder() -> LanguageHandlerString {
//        
//        let first = LanguageHandlerString.init(_id: ^self.name, ar: ^self.nameArabic, en: ^self.name,emoji: ^self.emoji,iso:^self.iso)
//        
//        return first
      //  func getCountryLanguageInputHanlder() -> LanguageHandlerString {
               let handler = LanguageHandlerString()
               handler._id = iso // ✅ Make _id unique
               handler.en = name
               handler.ar = nameArabic
               handler.emoji = emoji
               handler.iso = iso
               return handler
          // }
    }
}


public protocol CountryPickerDelegate : UIPickerViewDelegate {
    
    /**
     Called by the CountryPicker when the user selects a country
     
     - parameter picker:  An object representing the CounrtyPicker requesting the data.
     - parameter country: The Selected Country
     */
    func countryPicker(_ picker: CountryPicker, didSelectCountry country: CountryObj)
}

/** 
 The CountryPicker class uses a custom subclass of UIPickerView to display country names and flags (emoji flags) in a slot machine interface. The user can choose a pick a country.
*/
open class CountryPicker : UIPickerView {
  
    /// The current picked Country
    open var pickedCountry : CountryObj?
    
    /// The delegate for the CountryPicker
    open var countryDelegate : CountryPickerDelegate?
    
    /// The Content of the CountryPicker
    internal var countryData = [CountryObj]()
    
    static var shared = CountryPicker()
    
    var isAllowAll = false{
        didSet{
            if (isAllowAll){
                let country = CountryObj(name: "All".localized, nameArabic: "All".localized, iso: "", emoji: "")
                
                countryData.insertFirst(country)
                self.reloadAllComponents()
            }
        }
    }
    
    
    
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        self.dataSource = self
        self.delegate = self
        loadData()
    }

    required public init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    /**
     Loads content from .json file
     */
    fileprivate func loadData() {
        let bundle = Bundle(for: CountryPicker.self)
//        guard let path = bundle.url(forResource: "EmojiCountryCodes", withExtension: "json") else {
//            print("could not find EmojiCountryCodes.json")
//            return
//        }
        
        guard let path = bundle.url(forResource: "CountriesName", withExtension: "json") else {
            print("could not find EmojiCountryCodes.json")
            return
        }
        
        do {
            let jsonData = try Data(contentsOf: path, options: .mappedIfSafe)
            let json = try JSONSerialization.jsonObject(with: jsonData, options: .allowFragments)

            var countryCode: String?

            if let local = (Locale.current as NSLocale).object(forKey: NSLocale.Key.countryCode) as? String {
                countryCode = local
            }
            
            guard let countries = json as? NSArray else {
                print("countries is not an array")
                return
            }
            
            for subJson in countries{
                
                guard let subJson = subJson as? [String: String], let name = subJson["name"], let nameArabic = subJson["name_ar"] ,let iso = subJson["code"], let emoji = subJson["emoji"] else {
                    print("couldn't parse json")
                    break
                }
                
                let country = CountryObj(name: name, nameArabic: nameArabic, iso: iso, emoji: emoji)
                
                // set current country if it's the local countr y
                if country.iso == countryCode {
                    pickedCountry = country
                }
                
                // append country
                countryData.append(country)
            }
            
            countryData.sort { $1.name > $0.name }
            
            
            self.reloadAllComponents()
            
        } catch {
            print("error reading file")
            
        }
    }
    
    func GetAllList() -> [CountryObj] {
        
        if (!countryData.isEmpty){
            return self.countryData
        }
        
        let bundle = Bundle(for: CountryPicker.self)
//        guard let path = bundle.url(forResource: "EmojiCountryCodes", withExtension: "json") else {
//            print("could not find EmojiCountryCodes.json")
//            return
//        }
        
        guard let path = bundle.url(forResource: "CountriesName", withExtension: "json") else {
            print("could not find EmojiCountryCodes.json")
            return []
        }
        
        do {
            let jsonData = try Data(contentsOf: path, options: .mappedIfSafe)
            let json = try JSONSerialization.jsonObject(with: jsonData, options: .allowFragments)

            var countryCode: String?

            if let local = (Locale.current as NSLocale).object(forKey: NSLocale.Key.countryCode) as? String {
                countryCode = local
            }
            
            guard let countries = json as? NSArray else {
                print("countries is not an array")
                return []
            }
            
            for subJson in countries{
                
                guard let subJson = subJson as? [String: String], let name = subJson["name"], let nameArabic = subJson["name_ar"] ,let iso = subJson["code"], let emoji = subJson["emoji"] else {
                    print("couldn't parse json")
                    break
                }
                
                let country = CountryObj(name: name, nameArabic: nameArabic, iso: iso, emoji: emoji)
                
                // set current country if it's the local countr y
                if country.iso == countryCode {
                    pickedCountry = country
                }
                
                // append country
                countryData.append(country)
            }
            
            countryData.sort { $1.name > $0.name }
            
            return countryData
            
//            self.reloadAllComponents()
            
            
            
        } catch {
            return []
            print("error reading file")
            
        }
    }
    
    func getCountryObj(_ country: Country?) -> CountryObj? {
        let first = countryData.first(where: {$0.iso == country?.countryCode})
        return first
    }
    
  
}

extension CountryPicker : UIPickerViewDataSource {
    
    public func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if L102Language.isRTL{
            
            let emoji = countryData[row].emoji.description
            let name = countryData[row].nameArabic.description
            let fullText = emoji == "" ? name : "\(emoji) - \(name)"
            
            return fullText
        }else{
            
            let emoji = countryData[row].emoji.description
            let name = countryData[row].name.description
            let fullText = emoji == "" ? name : "\(emoji) - \(name)"
            
            return fullText
        }
    }
    
    public func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return countryData.count
    }
    
    open override func numberOfRows(inComponent component: Int) -> Int {
        return countryData.count
    }
    
    // The number of columns of data
    func numberOfComponentsInPickerView(pickerView: UIPickerView) -> Int {
        return 1
    }
    
    public func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

}

extension CountryPicker : UIPickerViewDelegate {

    public func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        pickedCountry = countryData[row]
        if let countryDelegate = self.countryDelegate {
            countryDelegate.countryPicker(self, didSelectCountry: countryData[row])
        }
    }
    
    @objc func onDoneSelection(){
        
        
        pickedCountry = countryData[self.selectedRow(inComponent: 0)]
        if let countryDelegate = self.countryDelegate {
            countryDelegate.countryPicker(self, didSelectCountry: countryData[self.selectedRow(inComponent: 0)])
        }
        
    }

}

