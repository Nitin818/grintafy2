//
//  BookAFieldEndPoint.swift
//  Grintafy
//
//  Created by Aseem 14 on 02/08/17.
//  Copyright © 2017 com.example. All rights reserved.


import Foundation
import Alamofire

enum BookAFieldEndPoint {
    
    case getTimeSlot(date : Any , bookingType: String? , period : String? , frequency : String? , fieldId : String?, glive: Bool)
    
    case bookingStep1( date : Any , time : String? , bookingType : String? , period : String? , frequency : String? , skip : Double? , limit : Double? , lat : Double? , lng : Double? , sortType : String? , maxPrice : String? , minPrice : String? , maxDistance : String? , minDistance : String? , maxSize : String? , minSize : String? , groundType : Any? , Amenities : Any?, glive: Bool )

    case getFieldDetails(groundId : String? , date : Any , bookingType : String? , frequency : String? , period : String?)
    
    case discoverField(skip : Double?, limit :Double? , lat : Double? , lng : Double? , sortType : String? , maxPrice : String? , minPrice : String? , maxDistance : String? , minDistance : String? , maxSize : String? , minSize : String? , groundType : Any? , Amenities : Any? , fieldDate : String?, glive: Bool)
    
    case likeFields (fieldId : String? , isLike : String?)
    
    case getFieldReviews (groundId : String?)
    
    case applyPromoCode(date : Any , frequency : String? , time : String? , period : String? , promoCode : String? , fieldId : String?)
    
    case makeBooking(fieldId : String? ,date : Any , time : String? ,duartion : String? , bookingType : String? ,frequency : String? , period : String? , paymentType : String? , paymentMode : String? ,downpaymentAmount : Double? ,amountPaid : Double? , promoCode : String? , OriginalAmount : Double? , transactionId : String? , bookingId: String?  , offset : String?,enableGlive:String,onlineFee:Double?,paymentMethod:String?,onlineFeeVat:Double?,priceVat:Double?,downpaymentVat:Double?)
    
    case unavailableDiscovery (fieldId : String? , month : Double? , year : Double? , offset : String?)
    
    case getAmenitiesAndtypes 
    
    case getOrderSummary(groundId : String? , date : Any, bookingType : String? , frequency : String? , period : String? , time : String? , offset : String? )
    
    case academiesList(lat : Double? , lng : Double?,minDistance:String?,maxDistance:String?,minPrice:String?,maxPrice:String?,type:String?,cityId:String?,ageGroup:String?,fdl:Bool?)
    case academiesDetail(_id:String?,lat : Double? , lng : Double?)
    case academyStatus
    
    case academyRegister(academyId:String?,joinDate:String?,subscriptionPeriod:String?,name:String?,dob:String?,yob:Double?,nationalNo:String?,address:String?,schoolName:String?,educationLevel:String?,countryCode:String?,mobileNo:String?,parentCountryCode:String?,parentMobileNo:String?,relativeRelation:String?,chronicDisease:String?,chronicDiseaseDesc:String?,transactionId:String?,price:Double?,duration:String?,paymentType:String?,paymentMethod:String?)
    case getNumberStatus
    
    case academyManage(registrationId:String?,transactionId:String?,price:Double?,duration:Double?,paymentMethod:String?)
    //.lat, .lng,.price,.minDistance,.maxDistance,.minPrice,.maxPrice,.type,.cityId,.ageGroup
    
}


extension BookAFieldEndPoint : Router {
    
    var route : String  {
        
        switch self {
            
        case .getNumberStatus: return APIConstants.getNumberStatus
        case .academyRegister(_) : return APIConstants.academyRegister
        case .academyStatus : return APIConstants.academyStatus
        case .academiesList(_)     : return APIConstants.academiesList
        case .academiesDetail(_)     : return APIConstants.academiesDetail
            
        case .getTimeSlot(_)     : return APIConstants.getAvialableSlot
        case .bookingStep1(_)    : return APIConstants.bookingStep1
            
        case .getFieldDetails(_) : return APIConstants.getFieldDetails
        case .discoverField(_)   : return APIConstants.discoverField
            
        case .applyPromoCode(_)  : return APIConstants.applyPromo
            
        case .makeBooking(_)     : return APIConstants.makeBooking
        case .likeFields(_)      : return APIConstants.likeFields
        case .getFieldReviews(_)  : return APIConstants.getFieldReviews
            
        case .getOrderSummary(_)  : return APIConstants.getOrderSummary

        case .unavailableDiscovery (_) : return APIConstants.unavailableDiscovery
        case .getAmenitiesAndtypes : return APIConstants.getAmenitiesAndtypes
            
        case .academyManage(_) : return APIConstants.academyManage
       
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        switch self {

            
        case .getTimeSlot(let date ,let bookingType , let period ,let  frequency , let fieldId, let glive):
            return Parameters.getTimeSlot.map(values: [date , bookingType , period , frequency , fieldId, glive ? "true" : "false"])
            
        case .bookingStep1(let date, let time, let bookingType, let period, let frequency, let skip , let limit, let lat , let lng , let sortType ,let maxPrice  ,let minPrice  ,let maxDistance  ,let minDistance  ,let maxSize  ,let minSize  ,let groundType  ,let Amenities, let glive) :
            
            return Parameters.bookingStep1.map(values: [date , time , bookingType  , period , frequency , skip , limit, lat , lng , sortType ,maxPrice ,minPrice ,maxDistance , minDistance, maxSize , minSize , groundType , Amenities, glive ? "true" : "false"])
            
        case .getFieldDetails(let groundId , let date , let bookingType , let  frequency , let period ) :
            return Parameters.getFieldDetails.map(values: [groundId , date ,bookingType, frequency ,period])
            
        case .discoverField(let skip , let limit , let lat , let lng ,let sortType ,let maxPrice  ,let minPrice  ,let maxDistance  ,let minDistance  ,let maxSize  ,let minSize  ,let groundType  ,let Amenities , let fieldDate, let glive) :
            return Parameters.discoverField.map(values: [skip , limit , lat , lng , sortType ,maxPrice ,minPrice ,maxDistance , minDistance, maxSize , minSize , groundType , Amenities , fieldDate, glive ? "true" : "false"])
            
        case .applyPromoCode(let date, let frequency, let time ,let period, let promoCode, let fieldId) :
            return Parameters.promoCode.map(values : [date , frequency , time ,period, promoCode,fieldId ])
            
        case .makeBooking( let fieldId , let date ,let time , let duartion , let bookingType , let frequency , let period, let paymentType, let paymentMode, let downpaymentAmount, let amountPaid, let promoCode, let OriginalAmount ,let transactionId , let bookingId , let offset, let enableGlive,let onlineFee,let paymentMethod,let onlineFeeVat,let priceVat,let downpaymentVat) :
            
            return Parameters.makeBooking.map(values: [fieldId, date, time, duartion, bookingType, frequency, period, paymentType, paymentMode, downpaymentAmount, amountPaid, promoCode, OriginalAmount , transactionId , bookingId , offset,enableGlive,onlineFee,paymentMethod,onlineFeeVat,priceVat,downpaymentVat])
            
        case .unavailableDiscovery(let fieldId , let month ,let  year , let offset) :
            return Parameters.unavailableDiscovery.map(values : [fieldId, month, year , offset])
            
        case .likeFields(let fieldId , let isLike) :
            return Parameters.likeFields.map(values: [fieldId , isLike])
            
        case .getFieldReviews(let groundId):
            return Parameters.getFieldReviews.map(values: [groundId])
            
        case .getOrderSummary(let groundId,let  date, let bookingType, let frequency, let period, let time , let offset):
            return Parameters.getOrderSummary.map(values: [groundId , date ,bookingType, frequency ,period , time , offset])
            
        case  .getAmenitiesAndtypes,.academyStatus,.getNumberStatus:
            return nil
            
        case .academiesList(let lat,let lng,let minDistance,let maxDistance,let minPrice,let maxPrice,let type,let cityId,let ageGroup,let fdl):
            return Parameters.academiesList.map(values: [lat ,lng, minDistance, maxDistance, minPrice, maxPrice, type, cityId, ageGroup,/fdl ? "true" : "false"])
            
        case .academiesDetail(let _id,let lat,let lng):
            return Parameters.academiesDetail.map(values: [_id , lat ,lng])
            
        case .academyRegister(let academyId,let  joinDate,let  subscriptionPeriod,let  name,let  dob,let  yob,let  nationalNo,let  address,let  schoolName,let  educationLevel,let  countryCode,let  mobileNo,let  parentCountryCode,let  parentMobileNo,let  relativeRelation,let  chronicDisease,let  chronicDiseaseDesc,let  transactionId,let  price,let  duration,let  paymentType,let  paymentMethod):
            
            return Parameters.academyRegister.map(values: [academyId, joinDate, subscriptionPeriod, name, dob, yob, nationalNo, address, schoolName, educationLevel, countryCode, mobileNo, parentCountryCode, parentMobileNo, relativeRelation, chronicDisease, chronicDiseaseDesc, transactionId, price, duration, paymentType, paymentMethod])
            
        case .academyManage(let registrationId, let transactionId, let price, let duration,let paymentMethod):
            return Parameters.academyManage.map(values: [registrationId , transactionId ,price,duration,paymentMethod])
        }
    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
        case .discoverField(_) ,.getFieldDetails(_) , .applyPromoCode(_) , .unavailableDiscovery(_) , .getAmenitiesAndtypes , .getOrderSummary(_) , .getFieldReviews(_),.academiesList(_),.academiesDetail(_),.academyStatus,.getNumberStatus:
            return .get
            
        default:
            return .post
        }
    }
    
    var baseURL: String{
        
        switch self {
            
        case .academyStatus:
            
            return APIConstants.basePath.path(isForSocket: false, endPoint: .prapp,isAcademy: true)
            
        default:
            
            return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
            
        }
        
    }
    
    var header : [String: String] {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = ^UserSingleton.shared.loggedInUser?.data?.accessToken
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
    }
    
}

//0 - lowest to H
//1- Highest to L
//2- Distance nearest first

//cityId = "All" by default



//minDistance,maxDistance,minPrice,maxPrice,type, cityId, ageGroup
