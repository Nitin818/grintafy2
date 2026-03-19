//
//  PromoCodeModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 17/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class PromoCodeModel: Mappable{
    var message: String?
    var data: PromoData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class PromoData: Mappable{
    var priceWithoutVat:Float?
    var promoId: String?
    var price: Float?
    var downpayment : Float?
    var onlineFee:Float?
    var onlinePayment:Bool?
    var gLiveFieldCost:Float?
    var priceVat:Float?
    var onlineFeeVat:Float?
    var downpaymentVat:Float?
    
    required init?(map: Map){
    }
    func mapping(map: Map){

        priceVat <- map["priceVat"]
        onlineFeeVat <- map["onlineFeeVat"]
        downpaymentVat <- map["downpaymentVat"]
        
        priceWithoutVat <- map["priceWithoutVat"]
        gLiveFieldCost <- map["gLiveFieldCost"]
        onlinePayment <- map["onlinePayment"]
        onlineFee <- map["onlineFee"]
        promoId <- map["promoId"]
        price <- map["price"]
        downpayment <- map["downpayment"]
    }
}

class PromoData2: Mappable{
    
    var _id:String?
    var viewId: String?
    var endDate: String?
    var code : String?
    var type:String?
    var amount:Int?
    var discount:Double?
    var error:String?
    var stcFee:Double?
    var vat:Double?
    var discountedAmount:Double?
    var premium:Bool?
    var tryOut:Bool?
    init() {
        
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        tryOut <- map["tryOut"]
        premium <- map["premium"]
        stcFee <- map["stcFee"]
        vat <- map["vat"]
        discountedAmount <- map["discountedAmount"]
        error <- map["error"]
        discount <- map["discount"]
        _id <- map["_id"]
        viewId <- map["viewId"]
        endDate <- map["endDate"]
        
        code <- map["code"]
        type <- map["type"]
        amount <- map["amount"]
    
    }
}
