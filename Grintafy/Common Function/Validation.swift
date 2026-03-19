//
//  Validation.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import PhoneNumberKit

enum FieldType{
    
    case name
    case email
    case phone
}

enum Valid{
    
    case success
    case failure(String)
}

class Validation{
    
    static let sharedInstance = Validation()
    let phoneNumberKit = PhoneNumberKit()

    
    func validate(help  title: String? , description: String?, email: String?) -> Valid {
        
        if (^email).isEmpty{
            
            return .failure("alert.enterEmail".localized)
        }
        if !isValidateEmail(email: ^email){
            
            return .failure("alert.enterValidEmail".localized)
        }
        if (^title).isEmpty{
            return .failure("alert.enterTitle".localized)
        }
        if (^description).isEmpty {
            return.failure("alert.enterDescription".localized)
        }
        return .success
    }
    
    func validate(parentPhone phoneNo : String? , btnCountryCode : String?) -> Valid {
        
        func validateParentPhoneNumber(phone:String) -> Valid{
            
            if phone.isEmpty{
                
                return .failure("Please enter parent's phone number".localized)
                
            }else{
                
                return (phone.count > 12 || phone.count < 6  ) ? .failure("Please enter valid parent's phone number".localized) : .success
            }
        }
        
        if (^phoneNo).isEmpty{
            return .failure("Please enter parent's phone number".localized)
            
        }else if ((^phoneNo).hasPrefix("0")) {
            
            return .failure("Please enter valid parent's phone number".localized)
        }
            
        else if !(^phoneNo).isNumber() {
            return .failure("Parent's phone number must be numeric".localized)
        }
        else if !(^phoneNo).isEmpty {
            return validateParentPhoneNumber(phone: ^phoneNo)
        }
            
        else if !(^btnCountryCode).isBlank{
            return .failure("Please choose parent's phone number country code".localized)
        }
        
        return .success
    }
    
    
    func validateTroutEditProfile(tryout:Tryout?,nationality:String)-> Valid{
        
        let isSaudi = nationality == "SA"
        let isClubSelected = tryout?.clubId != nil
        
        if isSaudi{
            
            if isClubSelected{
                
                 if (tryout?.idCard?.trimmed() ?? "").isBlank{
                    
                    return.failure("Please add national Id card".localized)
                    
                }else if (tryout?.schoolName?.trimmed() ?? "").isBlank{
                    
                    return.failure("School name can't be empty.".localized)
                    
                }else if (tryout?.idNo?.trimmed() ?? "").isBlank{
                    
                    return.failure("National Id number can't be empty.".localized)
                    
                }
                
                
                let valid = self.validate(parentPhone: (tryout?.parentMobileNo?.trimmed() ?? ""), btnCountryCode: tryout?.parentCountryCode ?? "")
                
                switch valid {
                    
                case .success:
                    
                    if (tryout?.address?.trimmed() ?? "").isBlank{
                        
                        return.failure("Address can't be empty".localized)
                        
                    }else{
                        
                        return .success
                    }
                    
                case .failure(let error):
                    
                    return.failure(error.localized)
                    
                }
                
                
            }else{
                
                return .success
                
            }
            
            
        }else{
            
            if isClubSelected{
                
                if (tryout?.iqamaCard?.trimmed() ?? "").isBlank{
                    
                    return.failure("Please add Iqama card".localized)
                    
                }else if (tryout?.birthCard?.trimmed() ?? "").isBlank{
                    
                    return.failure("Please add birth certificate".localized)
                    
                }else if (tryout?.passportCard?.trimmed() ?? "").isBlank{
                    
                    return.failure("Please add passport proof".localized)
                    
                }else if (tryout?.schoolName?.trimmed() ?? "").isBlank{
                    
                    return.failure("School name can't be empty.".localized)
                    
                }else if (tryout?.iqamaNumber?.trimmed() ?? "").isBlank{
                    
                    return.failure("Iqama number can't be empty.".localized)
                    
                }
                
                let valid = self.validate(parentPhone: (tryout?.parentMobileNo?.trimmed() ?? ""), btnCountryCode: tryout?.parentCountryCode ?? "")
                
                switch valid {
                    
                case .success:
                    
                    if (tryout?.address?.trimmed() ?? "").isBlank{
                        
                        return.failure("Address can't be empty".localized)
                        
                    }else{
                        
                        return .success
                    }
                    
                case .failure(let error):
                    
                    return.failure(error.localized)
                    
                }
                
            }else{
                
                return .success
                
            }
            
        }
        
    }

    
    func validate(updateProfile email : String? , nationality : String? ,state : String? , city : String? , Bio : String? , primary : String? , secondary : String?, userName : String?,tryout:Tryout?,nationalityIsoCode:String?) -> Valid {
        
        let email = ^email?.trimmed()
//        let isPhoneChanged = UserSingleton.shared.loggedInUser?.data?.mobileNo ?? "" != ^txtFieldPhone.text
        let isEmailSaved = !(UserSingleton.shared.loggedInUser?.data?.email ?? "").isEmpty
        
        if isEmailSaved && (^email).isEmpty{
            
            return .failure("alert.enterEmail".localized)
        }
        if !(^email.isEmpty){
            if !isValidateEmail(email: ^email){
                
                return .failure("alert.enterValidEmail".localized)
            }
        }
        
//        if (^nationality).isEmpty{
//            return .failure("alert.enterNationality".localized)
//        }
//        if (^state).isEmpty{
//            return .failure("alert.enterState".localized)
//        }
        
        if (^city).isEmpty{
            return .failure("alert.enterCity".localized)
        }
        if (^Bio).isEmpty {
            return.failure("alert.enterBio".localized)
        }
        
        if !(^primary?.isEmpty){
            
            if (^secondary).isEmpty{

                return .failure("alert.enterSecondaryPosition".localized)
            }
            
        }
        
        if !(^secondary?.isEmpty){
            
            if (^primary).isEmpty{

                return .failure("alert.enterPrimaryPosition".localized)
            }
            
        }
        
//        if (^primary).isEmpty{
//            return .failure("alert.enterPrimaryPosition".localized)
//        }
//        if (^secondary).isEmpty{
//
//            return .failure("alert.enterSecondaryPosition".localized)
//        }
        
        if !(^primary?.isEmpty && ^secondary?.isEmpty){
            if (^primary == ^secondary) {
                
                return .failure("alert.PrimarySecondaryPositionCanNotBeSame".localized)
            }
        }
        
        if (^userName).isEmpty{
            return .failure("alert.enterUserName".localized)
        }
        
        return validateTroutEditProfile(tryout: tryout, nationality: ^nationalityIsoCode)
//        if !isValidUserName(name: ^userName) {
//            
//            return .failure("errorArabicUsername".localized)
//        }
//        return .success
    }
    
    func validate(changePassword oldPasswrd : String? , newPasswrd : String? , confirmPasswrd : String?) -> Valid {
        
        if (^oldPasswrd).isEmpty{
            return .failure("alert.enterOldPassword".localized)
        }
        if (^newPasswrd).isEmpty {
            return.failure("alert.enterNewPassword".localized)
        }
        if (^confirmPasswrd).isEmpty {
            return.failure("alert.pleaseConfirmYourPassword".localized)
        }
        
        if !(^newPasswrd).isEmpty {
            return validateUpdatePassword(pswd: ^newPasswrd , textFieldName : "string.newPassword".localized)
        }
        if !(^confirmPasswrd).isEmpty {
            
            return validateUpdatePassword(pswd: ^confirmPasswrd, textFieldName : "string.confirmPassword".localized)
        }
        return .success
    }
    
    func validate(registerPhone phoneNo : String? , btnCountryCode : String?) -> Valid {
        
        if (^phoneNo).isEmpty{
            return .failure("alert.enterPhoneNumber".localized)
            
        }else if ((^phoneNo).hasPrefix("0")) {
        
            return .failure("alert.enterValidPhoneNumber".localized)
        }
            
        else if !(^phoneNo).isNumber() {
            return .failure("alert.phoneNumberIsNumeric".localized)
        }
        else if !(^phoneNo).isEmpty {
            return validatePhoneNumber(phone: ^phoneNo)
        }
        
        else if !(^btnCountryCode).isBlank{
            return .failure("alert.chooseCountryCode".localized)
        }
        
        return .success
    }
    
    func validateSTCCreateGame(registerPhone phoneNo : String? , btnCountryCode : String?) -> Valid {
        
        if (^phoneNo).isEmpty{
            return .failure("alert.enterPhoneNumber".localized)
            
        }else if ((^phoneNo).hasPrefix("0")) {
        
            return .failure("alert.enterValidPhoneNumber".localized)
        }
            
        else if !(^phoneNo).isNumber() {
            return .failure("alert.phoneNumberIsNumeric".localized)
        }
        else if !(^phoneNo).isEmpty {
            return validateSTCPhoneNumber(phone: ^phoneNo)
        }
        
        else if !(^btnCountryCode).isBlank{
            return .failure("alert.chooseCountryCode".localized)
        }
        
        return .success
    }
    
    func validateSTCPayNo(registerPhone phoneNo : String? , btnCountryCode : String?) -> Valid {
        
         if ((^phoneNo).hasPrefix("0")) {
            
            return .failure("Please enter valid STC Pay Number".localized)
        }
            
        else if !(^phoneNo).isEmpty && !(^phoneNo).isNumber() {
            return .failure("STC Pay Number must be numeric".localized)
        }
        else if !(^phoneNo).isEmpty {
            return validateSTCPhoneNumber(phone: ^phoneNo)
        }
        
        return .success
    }
    
    private func validateSTCPhoneNumber(phone:String) -> Valid{
        
        if phone.isEmpty{
            return .failure("Please enter STC Pay Number".localized)
        }else{
            return (phone.count != 9) ? .failure("Please enter valid STC Pay Number".localized) : .success
        }
    }
    
    func validate(registerProfile user : String?,fullName:String? , password : String?,reenterPassword:String?,gender:String?,dob : String?,country: String? ,city : String?,nationality:String?) -> Valid {
        
        if (^fullName).isEmpty{
                return .failure("alert.enterFullName".localized)
        }
        
        if (^user).isEmpty{
            return .failure("alert.enterUserName".localized)
        }
        
        if (^dob).isEmpty{
            return .failure("alert.enterDOB".localized)
        }
       
        if !isValidUserName(name: ^user) {
            return .failure("errorArabicUsername".localized)
        }
        
        if (^country).isEmpty{
            return .failure("alert.enterCountry".localized)
        }
        
        if (^city).isEmpty{
            return .failure("alert.enterCity".localized)
        }

        if (^nationality).isEmpty{
            return .failure("alert.enterNationality".localized)
        }
        
        if(^password).isEmpty{
            return .failure("alert.enterPassword".localized)
        }
        
        if !(^password).isEmpty {
            
            switch validateUpdatePassword(pswd: ^password, textFieldName : "Password".localized) {
                
            case .success:
                
                if (^reenterPassword).isEmpty {
                    
                    return .failure("Please enter Re-Enter Password".localized)

                }
                if (^reenterPassword) != ^password {
                    
                    return .failure("Re-Enter password does not match with the password".localized)

                }else{
                    return .success
                }
                
            case .failure(let str):
                
                return .failure(str)

            }
            
            
        }
        
        
        return .success
    }
    
    
    func validate(createLogin user : String?,fullName:String? , password : String?,reenterPassword:String?,gender:String?,dob : String?) -> Valid {
        
        if (^gender).isEmpty{
         return .failure("Please select gender".localized)
        }
        if (^dob).isEmpty{
            return .failure("alert.enterDOB".localized)
        }
        if (^fullName).isEmpty{
                return .failure("alert.enterFullName".localized)
            }
        
        if (^user).isEmpty{
            return .failure("alert.enterUserName".localized)
        }
        
        if !isValidUserName(name: ^user) {
            return .failure("errorArabicUsername".localized)
        }
        
        if(^password).isEmpty{
            return .failure("alert.enterPassword".localized)
        }
        
        if !(^password).isEmpty {
            
            switch validateUpdatePassword(pswd: ^password, textFieldName : "Password".localized) {
                
            case .success:
                
                if (^reenterPassword).isEmpty {
                    
                    return .failure("Please enter Re-Enter Password".localized)

                }
                if (^reenterPassword) != ^password {
                    
                    return .failure("Re-Enter password does not match with the password".localized)

                }else{
                    return .success
                }
                
            case .failure(let str):
                
                return .failure(str)

            }
            
            
        }
        
        
        return .success
    }
    
    func validate(gender:String?,dob : String?, country: String? ,city : String? , desc : String?,nationality:String?,isCheckForSubmit:Bool = false) -> Valid {
        
        
        if (isCheckForSubmit){
           
            if (^city).isEmpty && !(^country).isEmpty{
                return .failure("alert.enterCity".localized)
            }
            
            return .success

        }else{
            
            if (^country).isEmpty{
                return .failure("alert.enterCountry".localized)
            }
            if (^city).isEmpty{
                return .failure("alert.enterCity".localized)
            }
    //        if (/desc).isEmpty{
    //            return .failure("alert.enterBio".localized)
    //        }
            if (^nationality).isEmpty{
                return .failure("alert.enterNationality".localized)
            }
             return .success
            
        }
        
//        if (/fullName).isEmpty{
//            return .failure("alert.enterFullName".localized)
//        }
//        if (/gender).isEmpty{
//         return .failure("Please select gender".localized)
//        }
//        if (/dob).isEmpty{
//            return .failure("alert.enterDOB".localized)
//        }
       
    }
    
    func validate(confirmDetails country: String? ,city : String? ,nationality:String?,primary : String? , secondary : String?  ) -> Valid {
        
        if (^country).isEmpty{
            return .failure("alert.enterCountry".localized)
        }
        if (^city).isEmpty{
            return .failure("alert.enterCity".localized)
        }

        if (^nationality).isEmpty{
            return .failure("alert.enterNationality".localized)
        }
        
        if (^primary).isEmpty{
            return .failure("alert.enterPrimaryPosition".localized)
        }
        if (^secondary).isEmpty{
            
            return .failure("alert.enterSecondaryPosition".localized)
        }
        
        if (^primary == ^secondary) {
        
            return .failure("alert.PrimarySecondaryPositionCanNotBeSame".localized)
        }
        
        return .success
    }
    
    func validate(confirmCampDetails fullName:String?,dob:String?,country: String? ,city : String? ,nationality:String?,primary : String?, secondary : String?,mobileNum:String?,countryCode:String?  ) -> Valid {
        
        if (^fullName).isEmpty{
            return .failure("alert.enterFullName".localized)
        }
        if (^dob).isEmpty{
            return .failure("alert.enterDOB".localized)
        }
        
        let phoneValid = validate(registerPhone: mobileNum, btnCountryCode: countryCode)
        
        switch phoneValid{
        case .success:
            
            if (^country).isEmpty{
                return .failure("alert.enterCountry".localized)
            }
            if (^city).isEmpty{
                return .failure("alert.enterCity".localized)
            }

            if (^nationality).isEmpty{
                return .failure("alert.enterNationality".localized)
            }
            
            if (^primary).isEmpty{
                return .failure("alert.enterPrimaryPosition".localized)
            }
            if (^secondary).isEmpty{
                
                return .failure("alert.enterSecondaryPosition".localized)
            }
            
            if (^primary == ^secondary) {
            
                return .failure("alert.PrimarySecondaryPositionCanNotBeSame".localized)
            }
            
            return .success
            
        default:
            
            return phoneValid
        }
        
       
    }
    
    func validate(skills primary : String? , secondary : String?  ) -> Valid {
        
        if (^primary).isEmpty{
            return .failure("alert.enterPrimaryPosition".localized)
        }
        if (^secondary).isEmpty{
            
            return .failure("alert.enterSecondaryPosition".localized)
        }
        
        if (^primary == ^secondary) {
        
            return .failure("alert.PrimarySecondaryPositionCanNotBeSame".localized)
        }
        
        return .success
    }
    func validate(login userName : String? , passwrd : String?) -> Valid {
        
        if (^userName).isEmpty{
            return .failure("alert.enterUserName".localized)
        }
        else if (^passwrd).isEmpty {
            return.failure("alert.enterPassword".localized)
        }
        else if !(^passwrd).isEmpty {
            return validatePassword(pswd: ^passwrd)
        }
        return .success
    }
    
    func validate(createPickupGames title: String? , price: String? , playersNeeded: String? , location : String? , fieldType :String?, matchType : String? ,gameDuration : String? , gameDescr : String?,stcGame:Bool = false,year:[String]?) -> Valid {
        
        
        
        if (^title).isEmpty{
            return .failure("alert.enterTitle".localized)
        }
            
        else if (^location).isEmpty{
            return .failure("PleaseEnterLocation".localized)
        }
            
        else if (^price).isEmpty {
            return .failure("alert.enterPrice".localized)
        }
            
        else if (^price?.toDouble() == 0.0 && stcGame){
            return .failure(L102Language.isRTL ? "لا يمكن ان يكون مبلغ التمرين 0  ريال" : "STC Game price cannot be 0 , please enter price again".localized)
        }
            
        else if (^gameDuration).isEmpty {
        
            return .failure( ^UserSingleton.isClubAccount ? "Tryout duration can't be empty".localized : L102Language.isRTL ? "الرجاء إدخال المدة" : "Please enter game duration".localized)
        }
            
        else if (^fieldType).isEmpty{
            return .failure("PleaseEnterFieldType".localized)
        }
        else if (^matchType).isEmpty{
            return .failure("PleaseEnterMatchType".localized)
        }
            
        else if (^playersNeeded).isEmpty {
            return .failure("alert.choosePlayersNeeded".localized)
        }
        
        else if (^gameDescr).isEmpty {
            return .failure("alert.enterDescription".localized)
        }
        
        if ^(year)?.isEmpty{
            return .failure("Please select year".localized)
        }
        
        return .success
    }

    func validate(createPickupGamesDetail title: String? , price: String? , playersNeeded: String? , location : String? , fieldType :String?, matchType : String? ,gameDuration : String? , gameDescr : String?,stcGame:Bool = false) -> Valid {
        
        if (^title).isEmpty{
            return .failure("alert.enterTitle".localized)
        }
        
        else if (^gameDescr).isEmpty {
            return .failure("descriptionGameAlert".localized)
        }
            
        else if (^location).isEmpty{
            return .failure("PleaseEnterLocation".localized)
        }
            
        else if (^gameDuration).isEmpty {
        
            return .failure( ^UserSingleton.isClubAccount ? "Tryout duration can't be empty".localized : L102Language.isRTL ? "الرجاء إدخال المدة" : "Please enter game duration".localized)
        }
        
        else if (^price).isEmpty {
            return .failure("alert.enterPrice".localized)
        }
            
        else if (^price?.toDouble() == 0.0 && stcGame){
            debugPrint(^price?.toDouble())

            return .failure(L102Language.isRTL ? "لا يمكن ان يكون مبلغ التمرين 0  ريال" : "STC Game price cannot be 0 , please enter price again".localized)
        }
            
        else if (^fieldType).isEmpty{
            return .failure("PleaseEnterFieldType".localized)
        }
        else if (^matchType).isEmpty{
            return .failure("PleaseEnterMatchType".localized)
        }
            
        else if (^playersNeeded).isEmpty {
            return .failure("alert.choosePlayersNeeded".localized)
        }
        
        return .success
        
    }
    
    func validate(createPickupTryoutDetail title: String? , price: String? , playersNeeded: String? , location : String? , fieldType :String?, matchType : String? ,gameDuration : String? , gameDescr : String?,stcGame:Bool = false,nationality:String?,gender:String?,year:[String]?,dob:Date?,targetAudienceType:ENUM_TARGET_AUDIENCE) -> Valid {
        
        if (^title).isEmpty{
            return .failure("alert.enterTitle".localized)
        }
        
        else if (^gameDescr).isEmpty {
            return .failure("descriptionGameAlert".localized)
        }
            
        else if (^location).isEmpty{
            return .failure("PleaseEnterLocation".localized)
        }
            
        else if (^gameDuration).isEmpty {
        
            return .failure( ^UserSingleton.isClubAccount ? "Tryout duration can't be empty".localized : L102Language.isRTL ? "الرجاء إدخال المدة" : "Please enter game duration".localized)
        }
        
        else if (^price).isEmpty {
            return .failure("alert.enterPrice".localized)
        }
            
        else if (^price?.toDouble() == 0.0 && stcGame){
            return .failure(L102Language.isRTL ? "لا يمكن ان يكون مبلغ التمرين 0  ريال" : "STC Game price cannot be 0 , please enter price again".localized)
        }
            
        else if (^fieldType).isEmpty{
            return .failure("PleaseEnterFieldType".localized)
        }
        else if (^matchType).isEmpty{
            return .failure("PleaseEnterMatchType".localized)
        }
            
        else if (^playersNeeded).isEmpty {
            return .failure("alert.choosePlayersNeeded".localized)
        }
        
        if (^nationality).isEmpty{
            return .failure("alert.enterNationality".localized)
        }
        
        switch targetAudienceType {
            
        case .age:
            
            break
            
        case .year:
            
            if ((year ?? []).isEmpty){
                return .failure("Please select year".localized)
            }
            
        case .dob:
            
            if (dob == nil){
                return .failure("alert.enterDOB".localized)
            }
            
        }
        
        
        return .success
    }
    
    func validateField(fieldType : FieldType , text:String) -> Valid{
        
        switch fieldType{
        case .name:
            return (self.validateUserName(userName: text))
        case .email:
            return(self.validateEmail(email: text))
        case .phone:
            return(self.validatePhoneNumber(phone: text))
        }
        
    }
    
    func validateEmail(email: String) -> Valid{
        
        if email.isEmpty{
            return .failure("alert.enterEmail".localized)
        }else{
            let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,6}"
            let status = NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
            
            return status ? .success : .failure("alert.enterValidEmail".localized)
        }
        
    }
    
    func validateUpdatePassword(pswd:String , textFieldName : String) -> Valid{
        
        if(pswd.isEmpty){
            
            return .failure("alert.enterPassword".localized)
        }
        return (pswd.count < 6) ? .failure(textFieldName + " " +  "alert.lengthMustBeAtleast6Digit".localized) : .success
    }
    
    func isValidateEmail(email: String) -> Bool{
        
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,6}"
        let status = NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
        return status ? true : false
        
    }
    
    func validateUserName(userName:String) -> Valid{
        
        if userName.isEmpty{
            return .failure("alert.enterUserName".localized)
        }else{
           // let regEx = "^([a-zA-Z]{1,}\\s?[a-zA-z]{1,}'?-?[a-zA-Z]{1,}\\s?([a-zA-Z]{1,})?)"
            let regEx = "^[A-Za-z0-9_]+$"
            let emailTest = NSPredicate(format:"SELF MATCHES %@", regEx)
            let status = emailTest.evaluate(with: userName)
            return status ? .success : .failure("alert.enterValidUserName".localized)
        }
    }
    
    func validatePassword(pswd:String) -> Valid{
        
        if(pswd.isEmpty) {
            return .failure("alert.enterPassword".localized)
        }
        
        return (pswd.count < 6) ? .failure("alert.passwordLength".localized) : .success
    }
    
    func validateLoginPassword(pswd:String) -> Valid{
        
        if(pswd.isEmpty) {
            return .failure("alert.enterPassword".localized)
        }
        
        return .success
    }

    
    func validatePhoneNumber(phone:String) -> Valid{
        
        if phone.isEmpty{
            return .failure("alert.enterPhoneNumber".localized)
        }else{
            return (phone.count > 12 || phone.count < 6  ) ? .failure("alert.enterValidPhoneNumber".localized) : .success
        }
    }
    
    func validatePhoneAndEmail(string:String,countryCode:String,isPhoneNumberField:Bool = false) -> Valid{
        
        if (string.trimmed() == ""){
            return Valid.failure("Field cannot be empty".localized)
        }
        
        if (isPhoneNumberField){
            
            if string.trimmed() == "" || string.trimmed().hasPrefix("0") {
                return Valid.failure("startWithZero".localized)
            }
            
            let length = string.trimmed().length
            
            if countryCode == "+966" {
                if (^length <= 9){
                    do{
                        
                        _ = try phoneNumberKit.parse(^countryCode + ^string)
                        return.success
                        
                        
                    }catch(let error){
                        
                        return .failure("Mobile number not valid".localized)
                                                
                    }
                }else{
                    return Valid.failure("Mobile number not valid".localized)
                }
                
            } else {
                if (^length <= 12){
                    do{
                        
                        _ = try phoneNumberKit.parse(^countryCode + ^string)
                        return.success
                        
                        
                    }catch(let error){
                        
                        return .failure("Mobile number not valid".localized)
                                                
                    }
                }else{
                    return Valid.failure("Mobile number not valid".localized)
                }
            }
            
        }else{
            
            return Validation.sharedInstance.validateEmail(email: string)
            
        }
        
    }
    
    func validateAllFields(name:String , email:String , password : String)-> Valid{

        switch validateEmail(email: email){
            case .success:
                switch validatePassword(pswd: password) {
                    case .success:
                        return .success
                case .failure(let str) :
                        return .failure(str)
                }
                
            case .failure(let str) :
                return  .failure(str)
            }
    }
    
    func isValidUserName(name: String) -> Bool{
        
//        let regEx =  "^[a-zA-Z0-9_]*$"
//        let emailTest = NSPredicate(format:"SELF MATCHES %@", regEx)
//        let status = emailTest.evaluate(with: name)
//        return status ? true : false
        
        let allowedCharacters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_"
        let invertedSet = CharacterSet(charactersIn: allowedCharacters).inverted
        return (name.rangeOfCharacter(from: invertedSet) == nil)
    }
    
    static func validateGroupInfo(name: String?, image: UIImage?) -> Valid {
        if(name?.isEmpty ?? true) {
            return .failure("Please enter group name".localized)
        }
        
        return .success
    }
    
    
    func validateSTCPayment(isRefund:Bool = false,resultCode:String,patternIndex:Int = 0)-> (Valid,String){
       
        let arrayOfRegexPatterns = ["^(000\\.000\\.|000\\.100\\.1|000\\.[36])",
                                    "^(000\\.400\\.0[^3]|000\\.400\\.[0-1]{2}0)",
                                    "^(000\\.400\\.0[^3]|000\\.400\\.100)",
                                    "^(000\\.200)",
                                    "^(800\\.400\\.5|100\\.400\\.500)",
                                    "^(000\\.400\\.[1][0-9][1-9]|000\\.400\\.2)",
                                    "^(800\\.[17]00|800\\.800\\.[123])",
                                    "^(900\\.[1234]00|000\\.400\\.030)",
                                    "^(800\\.[56]|999\\.|600\\.1|800\\.800\\.[84])",
                                    "^(100\\.39[765])",
                                    "^(300\\.100\\.100)",
                                    "^(100\\.400\\.[0-3]|100\\.38|100\\.370\\.100|100\\.370\\.11)",
                                    "^(800\\.400\\.1)",
                                    "^(800\\.400\\.2|100\\.380\\.4|100\\.390)",
                                    "^(100\\.100\\.701|800\\.[32])",
                                    "^(800\\.1[123456]0)",
                                    "^(600\\.[23]|500\\.[12]|800\\.121)",
                                    "^(100\\.[13]50)",
                                    "^(100\\.250|100\\.360)",
                                    "^(700\\.[1345][05]0)",
                                    "^(200\\.[123]|100\\.[53][07]|800\\.900|100\\.[69]00\\.500)",
                                    "^(100\\.800)",
                                    "^(100\\.[97]00)",
                                    "^(100\\.100|100.2[01])",
                                    "^(100\\.55)",
                                    "^(100\\.380\\.[23]|100\\.380\\.101)",
                                    "^(000\\.100\\.2)"
        ]
        
        
        let arrayOfRegexMessages = ["Payment was successfull",
                                    "Payment was successfull",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful",
                                    "Payment was not successful"
        ]
        
        let paymentUnsuccess = isRefund ? "Payment refund was not successful".localized : "Payment was not successful".localized
        
        do{
            let regex = try NSRegularExpression(pattern: arrayOfRegexPatterns[patternIndex])
            let isMatched = regex.matches(resultCode)
            
            if isMatched{
                
                if patternIndex == 0 || patternIndex == 1{ //Success
                    
                    return (Valid.success,arrayOfRegexMessages[patternIndex].localized)
                    
                }else{ // Un Success
                    
                    return (Valid.failure(paymentUnsuccess),paymentUnsuccess)
                }
                
            }else { // Recursion
                
                let nextPtternIndex = patternIndex + 1
                
                if nextPtternIndex < arrayOfRegexPatterns.count {
                    
                   return validateSTCPayment(isRefund: isRefund, resultCode: resultCode, patternIndex: nextPtternIndex)
                    
                }else{ // When all check patterns done then send failure
                    
                    return (Valid.failure(paymentUnsuccess),paymentUnsuccess)
                    
                }
                
            }
            
        }catch let err{
            
            let nextPtternIndex = patternIndex + 1
            
            if nextPtternIndex < arrayOfRegexPatterns.count {
                
               return validateSTCPayment(isRefund: isRefund,resultCode: resultCode, patternIndex: nextPtternIndex)
                
            }else{
                
                return (Valid.failure(paymentUnsuccess),paymentUnsuccess)
                
            }
            
            debugPrint("Failed to evalaute regex expression")
        }
        
        
        return (Valid.failure(paymentUnsuccess),paymentUnsuccess)
    }
    
    func validateAcademyOnlineForm(playerName:String?,iqamaNumber : String?, yearOfBirth: String? ,nationality : String? , address : String?,schoolName:String?,educationLevel:String?,mobileNumber:String?,parentMobileNumber:String?,relation:String?,chronicDisease:Bool?,agreeTerm:Bool?,chronicDescription:String?) -> Valid {
        
//        if (/fullName).isEmpty{
//            return .failure("alert.enterFullName".localized)
//        }
        if (^playerName).isEmpty{
         return .failure("Please enter player name".localized)
        }
        if (^iqamaNumber).isEmpty{
            return .failure("Please enter ID number".localized)
        }
        if (^yearOfBirth).isEmpty{
            return .failure("alert.enterDOB".localized)
        }
        if (^nationality).isEmpty{
            return .failure("alert.enterNationality".localized)
        }
        if (^address).isEmpty{
            return .failure("Please enter address".localized)
        }
        if (^schoolName).isEmpty{
            return .failure("Please enter school name".localized)
        }
        if (^educationLevel).isEmpty{
            return .failure("Please enter education level".localized)
        }
        
        switch validatePhoneNumber(phone: ^mobileNumber) {
        
        case .failure(let msg):
            
            return .failure(msg)
            
        default:
            break
        }
        
        switch validate(parentPhone: parentMobileNumber, btnCountryCode: "+966"){
        
        case .failure(let msg):
            
            return .failure(msg)
            
        default:
            break
        }
        
        if (^relation).isEmpty{
            return .failure("Please enter relative relation".localized)
        }
        if (^chronicDescription?.isEmpty) && ^chronicDisease{
            return .failure("Please write more details".localized)
        }
        if (^agreeTerm == false){
            return .failure("Please agree on all the details".localized)
        }
         return .success
    }
}

extension NSRegularExpression {
    func matches(_ string: String) -> Bool {
        let range = NSRange(location: 0, length: string.utf16.count)
        return firstMatch(in: string, options: [], range: range) != nil
    }
}



