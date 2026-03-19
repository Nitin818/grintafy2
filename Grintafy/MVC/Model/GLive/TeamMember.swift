//
//  TeamMember.swift
//  Grintafy
//
//  Created by Apple on 28/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class TeamMember: GroupMember {
    var primaryPosition: LanguageHandlerString?
    var secondaryPosition: LanguageHandlerString?
    
    required init?(map: Map){
        super.init(map: map)
    }
    
    override func mapping(map: Map){
        super.mapping(map: map)
        primaryPosition <- map["position.primary"]
        secondaryPosition <- map["position.secondary"]
    }
}
