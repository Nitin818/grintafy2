//
//  GameListModel.swift
//  Grintafy
//
//  Created by OSX on 06/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class GameListModel: NSObject , Mappable {

    var message: String?
    var data: [GamesListData]?
    var statusCode: Int?
    
    required init?(map: Map){
        
    }
    
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}
