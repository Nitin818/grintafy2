//
//  FieldReviewModal.swift
//  Grintafy
//
//  Created by NAVEEN on 24/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper


class FieldReviewModal: NSObject , Mappable {

    var message: String?
    var data: [FieldReviewData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
    
}


class FieldReviewData: Mappable{
    
    var rating: Float?
    var review: String?
    var _id: String?
    var ratedOn: String?
    var ratedBy: Ratedby?
    var stars :Double?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        rating <- map["rating"]
        review <- map["review"]
        _id <- map["_id"]
        ratedOn <- map["ratedOn"]
        ratedBy <- map["ratedBy"]
        stars <- map["stars"]
    }
}

