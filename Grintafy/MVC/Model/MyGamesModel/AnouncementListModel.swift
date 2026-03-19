//
//  AnouncementListModel.swift
//  Grintafy
//
//  Created by OSX on 02/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class AnouncementListModel: NSObject , Mappable{

    var message: String?
    var data: [AnouncementListData]?
    var dataWithoutArr : AnouncementListData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        dataWithoutArr <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class AnouncementListData: NSObject , Mappable{
    
    var date: String?
    var _id :String?
    var title : String?
    var descriptionMsg : String?
    var isCreator : Bool?
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        date <- map["createdOn"]
        _id <- map["_id"]
        
        title <- map["title"]
        
        descriptionMsg <- map["description"]
        isCreator <- map["isCreator"]
    }
}
