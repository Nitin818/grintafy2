//
//  OrderSummaryModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 08/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class OrderSummaryModel : Mappable{
    var message: String?
    var data: PaymentModel?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class PaymentModel: Mappable{
    var name: String?
    var price: Float?
    var slotDuration: String?
    var time: String?
    var date: [String]?
    var downpayment: Float?
    var orderId : String?
    var gLiveFieldCost:Float?
    var gLiveExists:Bool?
    var isFullPayment : Bool?
    var isDownPayment : Bool?
    var isNoPayment : Bool?
    var onlinePayment : Bool?
    var guardName: String?
    var guardContactNo: String?
    var gliveSelected:Bool?
    var onlineFee:Float?
    var downpaymentVat:Float?
    var priceVat:Float?
    var onlineFeeVat:Float?
    
    var getTotalFieldDownpayment:Float{
        return (/downpayment - /downpaymentVat)
    }
    
    var getTotalFieldCashPrice:Float{
        return /price
    }
    
    var getTotalFieldFullPayment:Float{
        return (/price - /priceVat)
    }
    
    var getOnlineFee:Float{
        return (/onlineFee - /onlineFeeVat)
    }
    
    var getFullPaymentVat:Float{
        return (/onlineFeeVat + /priceVat)
    }
    
    var getDownPaymentVat:Float{
        return (/onlineFeeVat + /downpaymentVat)
    }
    
    var TotalAmountFullPayment:Float{
        return (/price + /onlineFee)
    }
    
    var TotalAmountDownPayment:Float{
        return (/downpayment + /onlineFee)
    }
    
    var TotalAmountCash:Float{
        return /price
    }
    //guardImage key for future
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        
       
//        priceWithoutVat <- map["priceWithoutVat"]
//        vat <- map["vat"]
        onlineFee <- map["onlineFee"]
        name <- map["name"]
        price <- map["price"]
        gLiveExists <- map["gLiveExists"]
        gLiveFieldCost <- map["gLiveFieldCost"]
        slotDuration <- map["slotDuration"]
        time <- map["time"]
        date <- map["date"]
        downpayment <- map["downpayment"]
        orderId <- map["bookingId"]
        
        isFullPayment <- map["fullPayment"]
        isDownPayment <- map["downPayment"]
        isNoPayment <- map["noPayment"]
        onlinePayment <- map["onlinePayment"]
        guardName <- map["guardName"]
        guardContactNo <- map["guardContactNo"]
        
        priceVat <- map["priceVat"]
        onlineFeeVat <- map["onlineFeeVat"]
        downpaymentVat <- map["downpaymentVat"]
    }
}
