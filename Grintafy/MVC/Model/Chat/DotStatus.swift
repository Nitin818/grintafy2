//
//  DotStatus.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/31/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class DotStatus: Mappable {
    var dot: Bool = false
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        dot <- map["dot"]
    }
}
