//
//  uploadImageOrVideoModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 20/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class UploadImageOrVideoModel: Mappable {
    
    var message: String?
    var data: uploadImageOrVideoData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping (map: Map) {
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class UploadMultipleImagesModel: Mappable {
    
    var message: String?
    var data: [uploadImageOrVideoData]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping (map: Map) {
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class uploadImageOrVideoData: Mappable{
    var original: String?
    var thumbnail: String?
    var mediaType : String?
    var type : String?
    var name : String?
    var size : Int64?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        original <- map["original"]
        thumbnail <- map["thumbnail"]
        mediaType <- map["mediaType"]
        type <- map["type"]
        name <- map["name"]
        size <- map["size"]
    }
    
}
