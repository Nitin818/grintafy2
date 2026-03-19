//
//  MapLocation.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/8/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class MapLocation: Mappable {
    var currentLocation : [Double]?
    var lat: Double = 0.0
    var lng: Double = 0.0
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        currentLocation <- map["currentLocation"]
        
        lat = ^currentLocation?.last
        lng = ^currentLocation?.first
    }
}
