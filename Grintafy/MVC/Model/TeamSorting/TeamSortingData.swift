//
//  TeamSortingData.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/7/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class TeamSortingData: Mappable {
    var teamOne : TeamData?
    var teamTwo : TeamData?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        teamOne <- map["teamOne"]
        teamTwo <- map["teamTwo"]
    }
}

class TeamData: Mappable {
    var name : String?
    var color : Int = 0
    var players: [JoinedPeople]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        name <- map["name"]
        color <- map["color"]
        players <- map["players"]
    }
}
