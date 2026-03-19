//
//  PlayerLogin.swift
//  Grintafy
//
//  Created by Sierra 4 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper


class RegistrationModal: Mappable {
    
    var message: String?
    var data: RegistrationModalData?
    var statusCode: Int?
    
    required init?( map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class RegistrationModalData: Mappable {
    
    var phoneNo:String?
    var email:String?
    var countryCode:String?
    var dialingCode:String?
    var status: String?
    var userId: String?
    var firebase: Bool?
    
    init(userId:String) {
        self.userId = userId
    }
    
    required init?( map: Map){
    }
    func mapping(map: Map){
        status <- map["status"]
        userId <- map["userId"]
        firebase <- map["firebase"]
    }
}

class PlayerLoginModal: Mappable {
    
    var message: String?
    var data: PlayerLoginData?
    var statusCode: Int?
    
    required init?( map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}
class PlayerLoginData: Mappable{
    
    var status:String?
    var countryCode: String?
    var isDeleted: Bool?
    var gPlusForCashGame: Bool?
    var city: LanguageHandlerString?
    var district: LanguageHandlerString?
    var profileSetUpStep: String?
    var isLogin: Int?
    var state: LanguageHandlerString?
    var isAgreeToTerms: Int?
    var email: String?
    var isVerified: Int?
    var description: String?
    var nationalityObj: CountryObj?
    var nationality: LanguageHandlerString?
    var fullName: String?
    var currentLocation: [Float]?
    var userName: String?
    var profilePicURL: ProfilePicUrl?
    var coverPic : CoverPic?
    var language: String?
    var accessToken: String?
    var dob: String?
    var mobileNo: String?
    var skills: Skills?
    var position: Position?
    var _id: String?
    var rating : String?
    var following : Int?
    var follower : Int?
    var ratedBy : Int?
    var deviceToken : String?
    var isFollowing: Bool?
    var attitude: Double?
    var shooting: Double?
    var speed: Double?
    var dribbling: Double?
    var avgRating: String?
    var liveRating:String?
    var passing: Double?
    var defence:Double?
    var goalKeeping:Double?
    var nationalityCode: String?
    var nationalityCC: String?
    var nationalityName: String?
    var jersey: Int?
    var weight: Int?
    var stamina:Double?
    var teams: [Team]?
    var foot: String?
    var height: Int?
    var footUsed: FootUsed = .other
    var favBrand:Brands?
    var favClub:Clubs?
    var tryOut:Tryout?
    var clubAccount:Bool?
    var clubColor:String?
    var stcPayNo:String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var grintafyPlus:Bool = false
    var frame:String?
    var followingList: [String]?
    var profilePercent:Double?
    var leftPercent:[LeftPercent]?
    var myAgeGroup:String?{
        get{
            
            let dob = dob?.stringToFullDateFormat()
            let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
            
            let ageGroup = checkAgeGroup(age:myDOB.age)
            
            return ageGroup
            
        }
    }
    var nationalityNameCustom:String{
        get{
            let pickedNationality = Country.countryBy(countryCode: /nationalityCC)
            
            let countryObj = CountryPicker.shared.getCountryObj(pickedNationality)
            
            return L102Language.isRTL ? /countryObj?.nameArabic : /countryObj?.name
        }
    }
    
    var coins:AnyObject?
    
    func checkAgeGroup(age:Int) -> String{
        if age >= 13 && age < 14{
            return "U14"
        }else if age >= 14 && age < 15{
            return "U15"
        }else if age >= 15 && age < 16{
            return "U16"
        }else if age >= 16 && age < 17{
            return "U17"
        }else if age >= 17 && age < 18{
            return "U18"
        }else if age >= 18 && age < 19{
            return "U19"
        }else if age >= 19 && age < 20{
            return "U20"
        }else if age >= 20 && age < 24{
            return "20+"
        }else if age >= 24{
            return "24+"
        }
        return "U13"
    }
    
    init(_id : String? ,  userName : String? , profilePicURL : ProfilePicUrl? ) {
        self._id  = _id
        self.userName  = userName
        self.profilePicURL  = profilePicURL
        
    }
    
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        status <- map["status"]
        goalKeeping <- map["goalKeeping"]
        liveRating <- map["liveRating"]
        gPlusForCashGame <- map["gPlusForCashGame"]
        defence <- map["defence"]
        stamina <- map["stamina"]
        grintafyPlus <- map["grintafyPlus"]
        shield <- map["shield"]
        frame <- map["frame"]

        leftPercent <- map["leftPercent"]
        profilePercent <- map["profilePercent"]
        gender <- map["gender"]
        clubColor <- map["clubColor"]
        clubAccount <- map["clubAccount"]
        tryOut <- map["tryOut"]
        countryCode <- map["countryCode"]
        isDeleted <- map["isDeleted"]
        city <- map["city"]
        district <- map["district"]
        profileSetUpStep <- map["profileSetUpStep"]
        isLogin <- map["isLogin"]
        state <- map["state"]
        isAgreeToTerms <- map["isAgreeToTerms"]
        email <- map["email"]
        isVerified <- map["isVerified"]
        description <- map["description"]
        nationality <- map["nationality"]
        fullName <- map["fullName"]
        currentLocation <- map["currentLocation"]
        userName <- map["userName"]
        profilePicURL <- map["profilePicURL"]
        language <- map["language"]
        accessToken <- map["accessToken"]
        dob <- map["dob"]
        mobileNo <- map["mobileNo"]
        skills <- map["skills"]
        position <- map["position"]
        _id <- map["_id"]
        rating <- map["rating"]
        following <- map["following"]
        follower <- map["follower"]
        ratedBy <- map["ratedBy"]
        coverPic <- map["coverPic"]
        
        isFollowing <- map["isFollowing"]
        attitude <- map["attitude"]
        shooting <- map["shooting"]
        speed <- map["speed"]
        dribbling <- map["dribbling"]
        avgRating <- map["avgRating"]
        passing <- map["passing"]
        nationalityCode <- map["nationalityCode"]
        nationalityName <- map["nationalityName"]
        nationalityCC <- map["nationalityCountryCode"]
        jersey <- map["jersey"]
        weight <- map["weight"]
        teams <- map["teams"]
        foot <- map["foot"]
        height <- map["height"]
        favBrand   <- map["favBrand"]
        favClub  <- map["favClub"]
        stcPayNo <- map["stcPayNo"]
        followingList <- map["followingList"]
        coins <- map["coins"]
        
        footUsed = FootUsed(rawValue: /foot?.lowercased()) ?? .other
        if avgRating == nil {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
        
        if rating == nil {
            var floatValue: Double = 0.0
            floatValue  <- map["rating"]
            rating = floatValue.toString
        }
        
        let c = Country.countryBy(countryCode: nationalityCC ?? "SA")
        nationalityObj = CountryPicker.shared.getCountryObj(c)
        
//        if liveRating?.isEmpty ?? true {
//            var floatValue: Double = 0.0
//            floatValue  <- map["liveRating"]
//            liveRating = floatValue.toString
//        }
    }
}

class ProfilePicUrl: Mappable{
    
    var thumbnail: String?
    var original: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map){
    }
    
    init(thumbnail : String? ,  original : String?  ) {
        
        self.thumbnail  = thumbnail
        self.original  = original
        
    }
    
    
    
    func mapping(map: Map){
        shield <- map["shield"]
        frame <- map["frame"]

        gender <- map["gender"]
        thumbnail <- map["thumbnail"]
        original <- map["original"]
    }
}



class Suggestion:Mappable{
    
    var data:String?
    
    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        data <- map["data"]
    }
    
}

class Contacts:Mappable{
    
    var contacts:[ContactsData]?
    
    init(contacts:[ContactsData]) {
        self.contacts = contacts
    }
    
    required init?(map: Map) {
        
    }
    
    func mapping(map: Map) {
        contacts <- map["contacts"]
    }
    
}

//class ContactsData:Mappable{
//    
//    var mobileNo:String?
//    var name:String?
//    
//    init(contact:String,name:String?) {
//        self.name = name
//        self.mobileNo = contact
//    }
//    
//    required init?(map: Map) {
//        
//    }
//    
//    func mapping(map: Map) {
//        name <- map["name"]
//        mobileNo <- map["mobileNo"]
//    }
//    
//}

class ContactsData: Mappable, Codable {
    var mobileNo: String?
    var name: String?

    init(contact: String, name: String?) {
        self.name = name
        self.mobileNo = contact
    }

    required init?(map: Map) {}
    
    func mapping(map: Map) {
        name     <- map["name"]
        mobileNo <- map["mobileNo"]
    }
}


class BiometricLink: Mappable {
    
    var biometricId: String?
    var email:String?
    var phonenumber:String?
    var countryCode:String?

    required init?( map: Map){
    }
    
    func mapping(map: Map){

        biometricId <- map["biometricId"]
         email <- map["email"]
         phonenumber <- map["phonenumber"]
         countryCode <- map["countryCode"]
    }
}
