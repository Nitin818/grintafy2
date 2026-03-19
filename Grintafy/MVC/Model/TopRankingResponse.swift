//
//  TopRankingResponse.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/31/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class TopRankingResponse: Mappable {
    
    var topPlayers: [PlayerData]?
    var totw: Feeds?
    var totm: Feeds?
    var filter: Bool?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        topPlayers <- map["topPlayers"]
        totw <- map["totw"]
        totm <- map["totm"]
        filter <- map["filter"]
    }
}

class FilterTeamDataResponse: Mappable {
    
    var team: [JoinedPosition]?
    var _id: String?

    required init?(map: Map){
    }

    func mapping(map: Map){

        team <- map["team"]
        _id <- map["_id"]
    }
}
