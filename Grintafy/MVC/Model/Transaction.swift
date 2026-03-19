//
//  Transaction.swift
//  Grintafy
//
//  Created by Manpreet Sains on 12/12/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class SubscriptionActive:Mappable{
    
    var active: Bool?
    var sign:String?
    var timeStamp:Double?
    var nounce:String?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        nounce <- map["nounce"]
        timeStamp <- map["timeStamp"]
        sign <- map["sign"]
        active <- map["active"]
  
    }
    
}

class PaymentCardRoot:Mappable{
    
    var madaCards: [PaymentCardData]?
    var visaCards: [PaymentCardData]?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        madaCards <- map["madaCards"]
        visaCards <- map["visaCards"]
  
    }
    
}

class TransactionRoot:Mappable{
    
    var transactions: [Transaction]?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        transactions <- map["transactions"]
  
    }
    
}

class Transaction:Mappable,Hashable{
    
    static func == (lhs: Transaction, rhs: Transaction) -> Bool {
        lhs._id == rhs._id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(_id)
    }
    
    var _id: String?
    var amount:Double?
    var gameId:String?
    var fieldId:String?
    var academyId:String?
    var title:String?
    var image:String?
    var createdOn:String?
    var receiptId:String?
 
    init(id:String) {
        _id = id
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        receiptId <- map["receiptId"]
        academyId <- map["academyId"]
        fieldId <- map["fieldId"]
        _id <- map["_id"]
        amount <- map["amount"]
        gameId <- map["gameId"]
        title <- map["title"]
        image <- map["image"]
        createdOn <- map["createdOn"]
  
    }
    
}



class Title:Mappable{
    
    var en: String?
    var ar: String?
 
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        en <- map["en"]
        ar <- map["ar"]
  
    }
    
}


class PaymentCardData:Mappable,Hashable{
    
    static func == (lhs: PaymentCardData, rhs: PaymentCardData) -> Bool {
        lhs.token == rhs.token
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(token)
    }
    
    var name: String?
    var token: String?
    var last4Digits: String?
    var expiryMonth: String?
    var expiryYear:String?
    var paymentBrand:String?
    var expired:Bool?
    var cvv:String?
 
    required init?(map: Map){
    }
    
    init(id:String?){
        self.token = id
    }
    
    func mapping(map: Map){
        name <- map["name"]
        token <- map["token"]
        last4Digits <- map["last4Digits"]
        expiryMonth <- map["expiryMonth"]
        expiryYear <- map["expiryYear"]
        paymentBrand <- map["paymentBrand"]
        expired <- map["expired"]
  
    }
    
}
