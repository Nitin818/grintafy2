//
//  TeamSaveRequestModel.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/8/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class TeamSaveRequestData: Mappable {
    var name : String?
    var color : Int = 0
    var players: [String]?
    var playerModel : [JoinedPeople]?
    var gameDetail : GameDetailModel?
    
    init(name: String, color: Int, players: [String], playerModel:[JoinedPeople]?, gameDetail : GameDetailModel?) {
        self.name = name
        self.color = color
        self.players = players
        self.playerModel = playerModel
        self.gameDetail = gameDetail
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        name <- map["name"]
        color <- map["color"]
        players <- map["players"]
    }
}
