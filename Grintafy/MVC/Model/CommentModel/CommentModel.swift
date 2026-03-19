//
//  CommentModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 23/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class Commentmodel: Mappable{
    var message: String?
    var data: [CommentList]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

//class CommentData: Mappable {
//    
//    var comment: String?
//    var userName: String?
//    var userId: String?
//    var userImage: NSObject?
//    var _id: String?
//    var commentedOn: String?
//    
//    required init?(map: Map){
//    }
//    
//    init(){
//    }
//    
//    func mapping(map: Map){
//        comment <- map["comment"]
//        userName <- map["userName"]
//        userId <- map["userId"]
//        userImage <- map["userImage"]
//        _id <- map["_id"]
//        commentedOn <- map["commentedOn"]
//    }
//}
