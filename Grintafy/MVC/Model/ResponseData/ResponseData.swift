//
//  ResponseData.swift
//  Yeto
//
//  Created by MACMINI_CBL on 8/14/18.
//

import UIKit
import ObjectMapper


class ResponseData < T: Mappable > : Mappable{
    
    var message: String?
    var object: T?
    var array : [T]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        message <- map["message"]
        object <- map["data"]
        array <- map["data"]
        statusCode <- map["statusCode"]
        
    }
}

class MyActivityStatus: Mappable {
    var bookings: Bool?
    var payments: Bool?
    var tryouts: Bool?
    var games: Bool?
    var likedFields: Bool?
    var likedVideos:Bool?
    var camps:Bool?
    
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        camps <- map["camps"]
        likedVideos <- map["likedVideos"]
        bookings <- map["bookings"]
        payments <- map["payments"]
        tryouts <- map["tryouts"]
        games <- map["games"]
        likedFields <- map["likedFields"]
    }
}

class PlayerCount: Mappable {
    var players: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        players <- map["players"]
    }
}

class NoNearByPush: Mappable {
    var noNearByPush: Bool?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        noNearByPush <- map["noNearbyPush"]
    }
}

