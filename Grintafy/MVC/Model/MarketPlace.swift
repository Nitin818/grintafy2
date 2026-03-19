//
//  MarketPlace.swift
//  Grintafy
//
//  Created by admin on 29/08/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class CampDetailData:Mappable{
    
    var images:CampImageData?
    var seats: CampSeatsData?
    var price:Double?
    var filters:CampFilterData?
    var privacy:CampTermsData?
    var location:CampLocationData?
    var terms:CampTermsData?
    var _id:String?
    var currencyId:CampCurrencyData?
    var date:CampDateData?
    var title:String?
    var description:[CampDescriptionData]?
    var clubId:Clubs?
    var vat:Double?
    var hyperpayCountries:[String]?
    var joined:Bool?
    var receiptId:String?
    var isCreator:Bool?
    var distance:Double?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        isCreator <- map["isCreator"]
        receiptId <- map["receiptId"]
        joined <- map["joined"]
        hyperpayCountries <- map["hyperpayCountries"]
        vat <- map["vat"]
        images <- map["images"]
        seats <- map["seats"]
        price <- map["price"]
        filters <- map["filters"]
        privacy <- map["privacy"]
        location <- map["location"]
        terms <- map["terms"]
        _id <- map["_id"]
        currencyId <- map["currencyId"]
        date <- map["date"]
        title <- map["title"]
        description <- map["description"]
        clubId <- map["clubId"]
        distance <- map["distance"]
    }
    
}



class MarketPlaceSummerCampRoot:Mappable{
    
    var ads:Advertisement?
    var data: [MarketPlaceSummerCampList]?
    var campDetail:CampDetailData?
    var pastCamps:Bool?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        pastCamps <- map["pastCamps"]
        ads <- map["ad"]
        data <- map["data"]
        campDetail <- map["data"]
  
    }
    
}

class MarketPlaceSummerCampList:Mappable{
    
    var club: Clubs?
    var camps: [CampData]?
    var clubs:[Clubs]?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        clubs <- map["clubs"]
        club <- map["club"]
        camps <- map["camps"]
  
    }
    
}

class CampData:Mappable,Hashable{
    
    static func == (lhs: CampData, rhs: CampData) -> Bool {
        lhs._id == rhs._id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(_id)
    }
    
    var _id: String?
    var price: Double?
    var title:String?
    var location:CampLocationData?
    var date:CampDateData?
    var filters:CampFilterData?
    var images:CampImageData?
    var currencyId:CampCurrencyData?
    var distance:Double?
    var joined:Bool?
    var played:Bool?
    var campLocation:CampLocationData?
    var clubId:Clubs?
    var showReport:Bool?
    var report:String?
    var isCreator:Bool?
    
   
    required init?(map: Map){
        if map.JSON["campLocation"] == nil && map.JSON["title"] == nil{
            return nil
        }
    }
    
    func mapping(map: Map){
        
        isCreator <- map["isCreator"]
        clubId <- map["clubId"]
        showReport <- map["showReport"]
        report <- map["report"]
        played <- map["played"]
        campLocation <- map["campLocation"]
        joined <- map["joined"]
        distance <- map["distance"]
        _id <- map["_id"]
        price <- map["price"]
        title <- map["title"]
        location <- map["location"]
        date <- map["date"]
        filters <- map["filters"]
        images <- map["images"]
        currencyId <- map["currencyId"]

    }
    
}

class CampDateData:Mappable{
    
    var end: String?
    var start:String?
    var join:String?
    var duration:String?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        end <- map["end"]
        start <- map["start"]
        join <- map["join"]
        duration <- map["duration"]
  
    }
    
}

class CampLocationData:Mappable{
    
    var address:String?
    var city: String?
    var country:String?
    var code:String?
    var nationality:Country?
    var longLat:[Double]?
    var latitude:Double?{
        get{
            
            if (^longLat?.count > 0){
                return longLat?[1]
            }else{
                return 0
            }
        }
    }
    var longitude:Double?{
        get{
            
            if (^longLat?.count > 0){
                return longLat?[0]
            }else{
                return 0
            }
            
        }
    }
    var customAddress:String{
        get {return [^city,^country].joined(separator: ", ")}
    }
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        address <- map["address"]
        longLat <- map["longLat"]
        city <- map["city"]
        country <- map["country"]
        code <- map["code"]
        nationality = Country.countryBy(countryCode: code ?? "SA")

    }
    
}

class CampFilterData:Mappable{
    
    var ageGroups: [String]?
    var gender:String?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        ageGroups <- map["ageGroups"]
        gender <- map["gender"]
    }
    
}

class CampImageData:Mappable{
    
    var coverPic: String?
    var coverPics:[String]?
    var sample:CampSampleData?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        coverPic <- map["coverPic"]
        coverPics <- map["coverPics"]
        sample <- map["sample"]
    }
    
}

class CampCurrencyData:Mappable{
    
    var _id: String?
    var nameAr:String?
    var nameEn:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        _id <- map["_id"]
        nameAr <- map["nameAr"]
        nameEn <- map["nameEn"]
    }
    
}

class CampDescriptionData:Mappable{
    
    var title: String?
    var detail:String?
    var description:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        title <- map["title"]
        detail <- map["detail"]
        description <- map["description"]
    }
    
}

class CampTermsData:Mappable{
    
    var updated: String?
    var detail:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        updated <- map["updated"]
        detail <- map["detail"]
    }
    
}


class CampSeatsData:Mappable{
    
    var total: Int?
    var joined:Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        total <- map["total"]
        joined <- map["joined"]
    }
    
}

class CampSampleData:Mappable{
    
    var image:String?
    var video:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        image <- map["image"]
        video <- map["video"]
    }
    
}

class CoachesList:Mappable{
    
    var coaches:[CampCoachData]?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        coaches <- map["coaches"]
  
    }
    
}

class CampCoachData:Mappable{
    
    var createdOn:String?
    var experience:String?
    var name:String?
    var _id:String?
    var image:String?
    var designation:String?
    var about:String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        createdOn <- map["createdOn"]
        experience <- map["experience"]
        name <- map["name"]
        _id <- map["_id"]
        image <- map["image"]
        designation <- map["designation"]
        about <- map["about"]
    }
    
}

class GalleryList:Mappable{
    
    var gallery:[GalleryData]?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        gallery <- map["gallery"]
  
    }
    
}

class GalleryData:NSObject,Mappable{
    

    var _id:String?
    var title:String?
    var createdOn:String?
    var media:[ActivityImage]?

    
    override init() {
        
        super.init()
        
    }
   
    required init?(map: Map) {
        
        
        
    }
 
    func mapping(map: Map){
        
        _id <- map["_id"]
        
        title <- map["title"]
        
        createdOn <- map["createdOn"]
        
        media <- map["media"]
        
    }
    
    
    
}


class MarketPlaceMyCampList:Mappable{
    
    var type: String?
    var title:String?
    var data: [CampData]?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        type <- map["type"]
        title <- map["title"]
        data <- map["data"]
  
    }
    
}
