//
//  GLiveUpcomingGames.swift
//  Grintafy
//
//  Created by Apple on 28/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class GLiveUpcomingGames: NSObject, Mappable {
    var games: [DiscoverGameData]?
    var isGliveEnabled: Bool?
    var count: Int = 0
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        games <- map["data.data"]
        isGliveEnabled <- map["data.data"]
        count <- map["data.count"]
    }
}

class GLiveGames: NSObject, Mappable {
    var games: [DiscoverGameData]?
    var isGliveEnabled: Bool?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        games <- map["data.games"]
        isGliveEnabled <- map["data.glive"]
    }
}

