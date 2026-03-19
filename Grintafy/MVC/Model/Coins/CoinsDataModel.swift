//
//  CoinsDataModel.swift
//  Grintafy
//
//  Created by CBL-MacMini on 14/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation
import ObjectMapper
import StoreKit

enum StoreType{
    case Open
    case NotOpen
    case Popup
}

class CoinsDataModel : Mappable {
    var data : [CoinsModel]?
    var statusCode : Int?
    var message : String?
   

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        data <- map["data"]
        statusCode <- map["statusCode"]
        message <- map["message"]
    }

}

class CoinsIAPDataModel : Mappable {

    var IAPPrice : String?
    var IAPText : String?
    var IAPCoinImage : String?
    var skproductID : SKProduct?
    
    required init?() {

    }
    
    required init?(map: ObjectMapper.Map) {
        
    }
    
    func mapping(map: ObjectMapper.Map) {
        
    }
    
}

class CoinsModel : Mappable {
    var package : Int?
    var amount : AnyObject?
    var coins : AnyObject?
    var coinsUrl : String?
    var coinsValue: AnyObject?
    var type: String?
    var playerId: String?
    var _id: String?
    var spend: Bool?
    var name: String?
    var imageUrl: String?
    var message: String?
    var selectGift = 0
    var createOn: String?
    var thumbnail: String?
    var title: String?
    
    required init?(map: Map) {

    }

    func mapping(map: Map) {
        package <- map["package"]
        amount <- map["amount"]
        coins <- map["coins"]
        coinsUrl <- map["coinsUrl"]
        coinsValue <- map["coinsValue"]
        type <- map["type"]
        playerId <- map["playerId"]
        _id <- map["_id"]
        spend <- map["spend"]
        name <- map["name"]
        imageUrl <- map["imageUrl"]
        message <- map["message"]
        createOn <- map["createOn"]
        thumbnail <- map["thumbnail"]
        title <- map["title"]
    }

}


class CodeDataModel : Mappable {
    var data : CodeListData?
    var statusCode : Int?
    var message : String?
    var count : Int?

    required init?(map: Map) {

    }

    func mapping(map: Map) {
        data <- map["data"]
        statusCode <- map["statusCode"]
        message <- map["message"]
        count <- map["count"]
    }
}

class CodeListData : Mappable {
    var list : [CodeListDataModel]?

    required init?(map: Map) {

    }

    func mapping(map: Map) {
        list <- map["list"]
    }
}

class CodeListDataModel : Mappable {
    var _id : String?
    var name :String?
    var barcode:Bool?
    var type :String?
    var value :String?
    var expire :String?
    var referenceId :String?
    var coins :Int?
    var pin : String?
    
    required init?(map: Map) {

    }

    func mapping(map: Map) {
        _id <- map["_id"]
        name <- map["name"]
        barcode <- map["barcode"]
        type <- map["type"]
        value <- map["value"]
        expire <- map["expire"]
        referenceId <- map["referenceId"]
        coins <- map["coins"]
        pin <- map["pin"]
    }
}

class GiftCategoryModel: Mappable {
    var statusCode:Int?
    var message:String?
    var data: GiftInnerCategory?
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        statusCode <- map["statusCode"]
        message <- map["message"]
        data <- map["data"]
    }
}

class GiftInnerCategory: Mappable {
    var parentCategory:GiftParentCategory?
    var categories:[GiftMainCategory]?
    var products:[GiftProductCategory]?
    var count:Int?
    var code:String?
    var pin:String?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        parentCategory <- map["parentCategory"]
        categories <- map["categories"]
        products <- map["products"]
        count <- map["count"]
        code <- map["code"]
        pin <- map["pin"]
    }
}

class GiftProductCategory: Mappable {
    var _id:String?
    var id:String?
    var category:String?
    var image:String?
    var name:String?
    var vatPercent:Int?
    var available:Bool?
    var premium: Bool?
    var currency: String?
    var coins:Int?
    var price:GiftProductCategoryPrice?
    var sellPrice:GiftProductCategoryPrice?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        _id <- map["_id"]
        id <- map["id"]
        category <- map["category"]
        image <- map["image"]
        name <- map["name"]
        vatPercent <- map["vatPercent"]
        available <- map["available"]
        premium <- map["premium"]
        currency <- map["currency"]
        coins <- map["coins"]
        price <- map["price"]
        sellPrice <- map["sellPrice"]
    }
}

class GiftProductCategoryPrice: Mappable {
    var base:Double?
    var vat:Double?

    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        base <- map["base"]
        vat <- map["vat"]
    }
}

class GiftParentCategory: Mappable {
    var _id:String?
    var image:String?
    var name:String?
    var description:String?
    var howToRedeem:String?
    var terms:String?
    var premium:Bool?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        _id <- map["_id"]
        image <- map["image"]
        name <- map["name"]
        description <- map["description"]
        howToRedeem <- map["howToRedeem"]
        terms <- map["terms"]
        premium <- map["premium"]
    }
}

class GiftMainCategory: Mappable {
    var _id:String?
    var id:String?
    var image:String?
    var name:String?
    var childs:Bool?
    var premium:Bool?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        _id <- map["_id"]
        id <- map["id"]
        image <- map["image"]
        name <- map["name"]
        childs <- map["childs"]
        premium <- map["premium"]
    }
}


class ResalProductModel: Mappable {
    var data: [ResalProductDataModel]?
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        data <- map["data"]
    }
}

class ResalProductDataModel: Mappable {
   // let types : [Types]?
    var id : Int?
    var title : String?
    var photo : String?
    var description : String?
    var begin_price : String?
    var display : Bool?
    var variants : [ResalProductVariantModel]?
    var clickStatus = StoreType.NotOpen
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        id <- map["id"]
        title <- map["title"]
        photo <- map["photo"]
        description <- map["description"]
        begin_price <- map["begin_price"]
        display <- map["display"]
        variants <- map["variants"]
    }
}

class ResalProductVariantModel: Mappable {
   // let types : [Types]?
    var id : Int?
    var value : String?
    var price : Int?
    var price_with_vat : Double?
    var stock :StockProduct?
    var country : CountryData?
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        id <- map["id"]
        value <- map["value"]
        price <- map["price"]
        price_with_vat <- map["price_with_vat"]
        stock <- map["stock"]
        country <- map["country"]
    }
}
  
  class EgiftLineItems: Mappable {
      var variant_id : Int?
      var redemption_id : String?
      
      required init?(map: Map) {
      }
      
      func mapping(map: Map) {
          variant_id <- map["variant_id"]
          redemption_id <- map["redemption_id"]
      }
  }


class StockProduct: Mappable {
   // let types : [Types]?
    var quantity : Int?
    var status : String?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        quantity <- map["quantity"]
        status <- map["status"]
    }
}

class CountryData: Mappable {
   // let types : [Types]?
    var full_name : String?
    var flag : String?
    var code : String?
    var name : String?
    var id : Int?
    var coins: Int?
    var currencyNotFound: Bool?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        full_name <- map["full_name"]
        flag <- map["flag"]
        code <- map["code"]
        name <- map["name"]
        id <- map["id"]
    }
}


class CoinsHistoryDataModel : Mappable {
    var data : CoinsHistoryModel?
    var statusCode : Int?
    var message : String?
   

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        data <- map["data"]
        statusCode <- map["statusCode"]
        message <- map["message"]
    }

}

class CoinsHistoryModel : Mappable {
    var coins : [CoinsModel]?
    var coinsSingle : AnyObject?
    var userCoins: AnyObject?
 //   var playerCoins: AnyObject?
    var playerId: String?
    var userId: String?
    var count:Int?
    required init?(map: Map) {

    }

    func mapping(map: Map) {

        coins <- map["coins"]
        coinsSingle <- map["coins"]
        userCoins <- map["userCoins"]
    //    playerCoins <- map["playerCoins"]
        playerId <- map["playerId"]
        userId <- map["userId"]
        count <- map["count"]
    }

}

class CoinEarnDescModel:Mappable{
    var data : [CampDescriptionData]?
    var statusCode : Int?
    var message : String?
   
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        data <- map["data"]
        statusCode <- map["statusCode"]
        message <- map["message"]
    }
    
}
