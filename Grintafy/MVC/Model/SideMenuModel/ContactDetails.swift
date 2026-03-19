//
//  ContactDetails.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/11/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class ContactDetails: Mappable {
    var twitter: String?
    var instagram: String?
    var youtube: String?
    var facebook: String?
    var linkdin: String?
    var email: String?
    var website: String?
    var phoneNo: String?
    var snapchat: String?
    var support:PlayerData?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        support <- map["support"]
        twitter <- map["twitter"]
        instagram <- map["instagram"]
        youtube <- map["youtube"]
        facebook <- map["facebook"]
        linkdin <- map["linkdin"]
        email <- map["email"]
        website <- map["website"]
        phoneNo <- map["phoneNo"]
        snapchat <- map["snapchat"]
        
    }
}
