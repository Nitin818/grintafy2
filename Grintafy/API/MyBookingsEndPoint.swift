//
//  MyBookings.swift
//  Grintafy
//
//  Created by Sierra 4 on 13/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import Alamofire

enum MyBookingsEndPoint {
    
    case myBookings(offset : String?)
    
    case cancelBooking (bookingId : String? , isRefund : String? , date : String? , offset :String?)
    
    case addGameToBooking (fieldId : String? , gameId : String?)
    
    case updateLanguage (language : String?)
    
    case refundAmountData (bookingId : String? , date : String? , offset : String?)
    
    case myBookingCalender( offset : String? , isUpcoming : String? , month : Double? , year: Double?)
    
    case getBookingOndate(offset : String? , isUpcoming : String? , date : String?)
}


extension MyBookingsEndPoint : Router {
    
    var route : String  {
        
        switch self {
            
        case .myBookings(_)   : return APIConstants.myBookings
            
        case .cancelBooking(_): return APIConstants.cancelBooking
            
        case .addGameToBooking(_) : return APIConstants.addGameToBooking
            
        case .updateLanguage(_): return APIConstants.updateLanguage
            
        case .refundAmountData(_): return APIConstants.refundAmountData
            
        case .myBookingCalender(_): return APIConstants.myBookingCalender
        
        case .getBookingOndate(_) : return APIConstants.bookingOndate
            
        }
    }
    
    var parameters: OptionalDictionary {
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
            
        case .myBookings( let offset) :
            return Parameters.myBookings.map(values: [ offset])
            
        case .cancelBooking (let bookingId, let isRefund , let date , let offset ):
            return Parameters.cancelBooking.map(values: [bookingId,isRefund , date , offset])
            
        case .addGameToBooking(let fieldId , let gameId) :
            return Parameters.addGameToBooking.map(values : [fieldId ,gameId ])
            
        case .updateLanguage(let language):
            return Parameters.updateLanguage.map(values: [language])
            
        case .refundAmountData(let bookingId , let date , let offset):
            return Parameters.refundAmountData.map(values: [bookingId , date , offset])
            
        case .myBookingCalender(let offset  ,let isUpcoming ,let month, let year ):
            return Parameters.myBookingCalender.map(values: [ offset  , isUpcoming , month,  year])
            
        case .getBookingOndate(let offset, let isUpcoming , let date ) :
            return Parameters.getBookingOndate.map(values: [offset , isUpcoming , date])
        }
    }
    
    var method : Alamofire.HTTPMethod {
        
        switch self {
            
        case .myBookings(_) , .refundAmountData(_) , .myBookingCalender(_) , .getBookingOndate(_):
            return .get
            
        case .cancelBooking(_):
            return .put
            
        default:
            return .post
        }
    }
    
    var baseURL: String{
        
        switch self {
        default:
            return APIConstants.basePath.path(isForSocket: false, endPoint: .player)
        }
    }
    
//    var header : [String: String] {
//
//        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
//        return ["Authorization" : "bearer \(accessToken)"]
//    }
//
    
    var header : [String: String] {
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        return ["Authorization" : "bearer \(accessToken)","timezone":dateOffset.toString,"language":L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN","version": version ?? ""]
    }
}
