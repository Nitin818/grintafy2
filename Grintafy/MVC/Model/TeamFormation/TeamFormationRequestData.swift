//
//  TeamFormationRequestData.swift
//  Grintafy
//
//  Created by Apple on 23/10/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class TeamFormationRequestData: NSObject {

    var formationOne : FormationOne?
    var formationTwo : FormationTwo?
    
    init( formationOne:FormationOne, formationTwo : FormationTwo) {
        self.formationOne = formationOne
        self.formationTwo = formationTwo
      
    }
    
}
